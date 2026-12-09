#!/usr/bin/env bash
set -o pipefail

API_LEVEL=29
WORK_DIR="."

RED='\033[0;31m'
GREEN='\033[0;32m'
BLUE='\033[0;34m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

log_info()    { echo -e "${BLUE}[INFO]${NC} $1"; }
log_success() { echo -e "${GREEN}[SUCCESS]${NC} $1"; }
log_warn()    { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error()   { echo -e "${RED}[ERROR]${NC} $1"; }

# Helper to expand selections like "1 3 5", "1, 3, 5", "1-4", or "all"
parse_selection() {
    local total="$1"
    local raw_input="$2"
    local -a resolved=()

    # Trim leading/trailing whitespace
    raw_input="$(echo "$raw_input" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"

    if [[ "$raw_input" =~ ^[Aa][Ll][Ll]$ ]]; then
        for ((i=1; i<=total; i++)); do
            resolved+=("$i")
        done
        echo "${resolved[@]}"
        return 0
    fi

    # Replace commas with spaces to allow "1, 2, 3" or "1,2,3" format
    local cleaned_input="${raw_input//,/ }"

    for token in $cleaned_input; do
        if [[ "$token" =~ ^([0-9]+)-([0-9]+)$ ]]; then
            local start="${BASH_REMATCH[1]}"
            local end="${BASH_REMATCH[2]}"
            if (( start > end )); then
                local tmp=$start; start=$end; end=$tmp
            fi
            for ((i=start; i<=end; i++)); do
                if (( i >= 1 && i <= total )); then
                    resolved+=("$i")
                fi
            done
        elif [[ "$token" =~ ^[0-9]+$ ]]; then
            if (( token >= 1 && token <= total )); then
                resolved+=("$token")
            fi
        fi
    done

    # Deduplicate and sort numerically
    if [ ${#resolved[@]} -gt 0 ]; then
        echo "${resolved[@]}" | tr ' ' '\n' | sort -n -u | tr '\n' ' '
    fi
}

install_jar_wrapper() {
    local bin_name="$1"
    local jar_name="$2"
    local wrapper_path="$INSTALL_DIR/$bin_name"
    local script_content

    script_content="#!/usr/bin/env bash
exec java \${URT_JAVA_OPTS:-} -jar \"\$(dirname \"\$(readlink -f \"\$0\" 2>/dev/null || echo \"\$0\")\")/${jar_name}\" \"\$@\""

    printf '%s\n' "$script_content" | sudo tee "$wrapper_path" >/dev/null 2>&1 || printf '%s\n' "$script_content" > "$wrapper_path"
    sudo chmod +x "$wrapper_path" 2>/dev/null || chmod +x "$wrapper_path" 2>/dev/null || true
}

get_java_xmx() {
    if [ -n "${URT_JAVA_XMX:-}" ]; then
        echo "-Xmx${URT_JAVA_XMX}"
        return 0
    fi

    local mem_kb=0
    if [ -r /proc/meminfo ]; then
        mem_kb=$(awk '/^MemTotal:/ {print $2; exit}' /proc/meminfo 2>/dev/null || echo 0)
    fi

    if [[ "$mem_kb" =~ ^[0-9]+$ ]] && [ "$mem_kb" -gt 0 ]; then
        local mem_mb=$((mem_kb / 1024))
        local heap_mb=$((mem_mb * 75 / 100))
        if [ "$heap_mb" -lt 512 ]; then
            heap_mb=512
        fi
        echo "-Xmx${heap_mb}m"
    else
        echo "-Xmx2048m"
    fi
}

run_apkeditor() {
    local xmx_flag
    xmx_flag=$(get_java_xmx)

    local apkeditor_bin
    apkeditor_bin=$(command -v apkeditor 2>/dev/null || true)
    local jar_path=""

    if [ -n "$apkeditor_bin" ]; then
        local resolved_bin
        resolved_bin=$(readlink -f "$apkeditor_bin" 2>/dev/null || echo "$apkeditor_bin")
        local bin_dir
        bin_dir=$(dirname "$resolved_bin")
        if [ -f "$bin_dir/APKEditor.jar" ]; then
            jar_path="$bin_dir/APKEditor.jar"
        fi
    elif [ -f "${INSTALL_DIR:-/usr/local/bin}/APKEditor.jar" ]; then
        jar_path="${INSTALL_DIR:-/usr/local/bin}/APKEditor.jar"
    fi

    if [ -n "$jar_path" ]; then
        java "$xmx_flag" -jar "$jar_path" "$@"
    elif [ -n "$apkeditor_bin" ]; then
        JAVA_TOOL_OPTIONS="$xmx_flag ${JAVA_TOOL_OPTIONS:-}" "$apkeditor_bin" "$@"
    else
        log_error "apkeditor command not found. Run option 1 (Install Dependencies) or install APKEditor.jar."
        return 1
    fi
}

install_dependencies() {
    log_info "Updating system packages and installing prerequisites..."
    if command -v apt-get >/dev/null 2>&1; then
        sudo apt-get update && sudo apt-get install -y default-jre unzip zip zipalign apksigner curl jq
    elif command -v apt >/dev/null 2>&1; then
        sudo apt update && sudo apt install -y default-jre unzip zip zipalign apksigner curl jq
    else
        log_warn "apt package manager not found. Please ensure Java, unzip, zip, zipalign, apksigner, curl, and jq are installed manually."
    fi

    INSTALL_DIR="${INSTALL_DIR:-/usr/local/bin}"
    sudo mkdir -p "$INSTALL_DIR" 2>/dev/null || mkdir -p "$INSTALL_DIR" 2>/dev/null || true

    local baksmali_url="https://github.com/baksmali/smali/releases/download/3.0.10/baksmali-3.0.10-fat.jar"
    local smali_url="https://github.com/baksmali/smali/releases/download/3.0.10/smali-3.0.10-fat.jar"

    log_info "Downloading baksmali from: $baksmali_url"
    sudo curl -fL -o "$INSTALL_DIR/baksmali.jar" "$baksmali_url" 2>/dev/null || curl -fL -o "$INSTALL_DIR/baksmali.jar" "$baksmali_url"

    log_info "Downloading smali from: $smali_url"
    sudo curl -fL -o "$INSTALL_DIR/smali.jar" "$smali_url" 2>/dev/null || curl -fL -o "$INSTALL_DIR/smali.jar" "$smali_url"

    local apkeditor_url="https://github.com/REAndroid/APKEditor/releases/download/V1.4.9/APKEditor-1.4.9.jar"
    log_info "Downloading APKEditor from: $apkeditor_url"
    sudo curl -fL -o "$INSTALL_DIR/APKEditor.jar" "$apkeditor_url" 2>/dev/null || curl -fL -o "$INSTALL_DIR/APKEditor.jar" "$apkeditor_url"

    log_info "Creating executable wrappers in $INSTALL_DIR..."
    install_jar_wrapper "baksmali" "baksmali.jar"
    install_jar_wrapper "smali" "smali.jar"
    if [ -f "$INSTALL_DIR/APKEditor.jar" ]; then
        install_jar_wrapper "apkeditor" "APKEditor.jar"
    fi

    log_success "All dependencies (including smali, baksmali, APKEditor, zipalign & apksigner) successfully installed."
}

ensure_signing_keystore() {
    local ks_path="$1"
    local key_alias="$2"
    local store_pass="$3"
    local key_pass="$4"

    if [ -f "$ks_path" ]; then
        return 0
    fi

    if [ -n "${URT_KEYSTORE:-}" ]; then
        log_error "Specified URT_KEYSTORE does not exist: $ks_path"
        return 1
    fi

    if ! command -v keytool >/dev/null 2>&1; then
        log_error "keytool command not found (install default-jre / JDK) to generate signing keystore."
        return 1
    fi

    mkdir -p "$(dirname "$ks_path")"
    log_info "Generating debug signing keystore at $ks_path..."
    if ! keytool -genkeypair -noprompt \
        -keystore "$ks_path" \
        -storetype PKCS12 \
        -storepass "$store_pass" \
        -alias "$key_alias" \
        -keypass "$key_pass" \
        -keyalg RSA \
        -keysize 2048 \
        -validity 10000 \
        -dname "CN=URT, OU=Android, O=MODTools, L=Unknown, ST=Unknown, C=US" >/dev/null 2>&1; then
        log_error "Failed to generate signing keystore at $ks_path."
        return 1
    fi
}

align_apk() {
    local apk_path="$1"
    local aligned_apk="${apk_path%.*}_aligned.apk"

    if ! command -v zipalign >/dev/null 2>&1; then
        log_error "zipalign command not found. Run option 1 (Install Dependencies) or install zipalign."
        return 1
    fi

    local -a align_flags=(-f -p 4)
    if zipalign 2>&1 | grep -qE '(^|[[:space:]])-P([[:space:]<]|$)'; then
        align_flags=(-f -P 16 4)
        log_info "Aligning $apk_path with 16KB page alignment (-P 16)..."
    else
        log_warn "Installed zipalign does not support -P 16; falling back to 4KB page alignment (-p)."
    fi

    if ! zipalign "${align_flags[@]}" "$apk_path" "$aligned_apk"; then
        rm -f "$aligned_apk"
        log_error "zipalign failed for $apk_path."
        return 1
    fi

    mv "$aligned_apk" "$apk_path"
    log_success "APK aligned successfully."
}

sign_apk() {
    local apk_path="$1"
    local signed_apk="${apk_path%.*}_signed.apk"

    if ! command -v apksigner >/dev/null 2>&1; then
        log_error "apksigner command not found. Run option 1 (Install Dependencies) or install apksigner."
        return 1
    fi

    local default_ks_dir="${HOME:-$WORK_DIR}/.urt"
    local ks_path="${URT_KEYSTORE:-$default_ks_dir/debug.keystore}"
    local key_alias="${URT_KEY_ALIAS:-urt}"
    local store_pass="${URT_STORE_PASS:-android}"
    local key_pass="${URT_KEY_PASS:-android}"

    ensure_signing_keystore "$ks_path" "$key_alias" "$store_pass" "$key_pass" || return 1

    log_info "Signing $apk_path with apksigner..."
    if ! apksigner sign \
        --ks "$ks_path" \
        --ks-key-alias "$key_alias" \
        --ks-pass "pass:$store_pass" \
        --key-pass "pass:$key_pass" \
        --out "$signed_apk" \
        "$apk_path"; then
        rm -f "$signed_apk" "${signed_apk}.idsig"
        log_error "apksigner failed to sign $apk_path."
        return 1
    fi

    rm -f "${signed_apk}.idsig" "${apk_path}.idsig"
    mv "$signed_apk" "$apk_path"

    if ! apksigner verify "$apk_path" >/dev/null 2>&1; then
        log_error "apksigner verification failed for $apk_path."
        return 1
    fi

    log_success "APK signed and verified successfully."
}

finalize_apk() {
    local apk_file="$1"
    local do_align="${2:-true}"
    local do_sign="${3:-true}"

    if [ "$do_align" = "true" ]; then
        align_apk "$apk_file" || return 1
    else
        log_info "Skipping zipalign (disabled by user)."
    fi

    if [ "$do_sign" = "true" ]; then
        sign_apk "$apk_file" || return 1
    else
        log_info "Skipping apksigner (disabled by user)."
    fi
}

calc_sha256() {
    local target="$1"
    [ -f "$target" ] || return 0

    if command -v sha256sum >/dev/null 2>&1; then
        sha256sum "$target" 2>/dev/null | awk '{print $1}'
    elif command -v shasum >/dev/null 2>&1; then
        shasum -a 256 "$target" 2>/dev/null | awk '{print $1}'
    elif command -v python3 >/dev/null 2>&1; then
        python3 -c "import hashlib, sys; print(hashlib.sha256(open(sys.argv[1], 'rb').read()).hexdigest())" "$target" 2>/dev/null || true
    elif command -v python >/dev/null 2>&1; then
        python -c "import hashlib, sys; print(hashlib.sha256(open(sys.argv[1], 'rb').read()).hexdigest())" "$target" 2>/dev/null || true
    fi
}

save_smali_snapshot() {
    local smali_dir="$1"
    local snapshot_file="$2"
    rm -f "$snapshot_file"
    if [ ! -d "$smali_dir" ]; then
        return 0
    fi

    if command -v sha256sum >/dev/null 2>&1; then
        (cd "$smali_dir" && find . -type f -exec sha256sum {} + 2>/dev/null | sort -k2) > "$snapshot_file" 2>/dev/null || true
    elif command -v shasum >/dev/null 2>&1; then
        (cd "$smali_dir" && find . -type f -exec shasum -a 256 {} + 2>/dev/null | sort -k2) > "$snapshot_file" 2>/dev/null || true
    else
        (cd "$smali_dir" && find . -type f | sort | while read -r f; do
            local h
            h=$(calc_sha256 "$f")
            echo "$h  $f"
        done) > "$snapshot_file" 2>/dev/null || true
    fi
}

is_smali_modified() {
    local smali_dir="$1"
    local snapshot_file="$2"
    if [ ! -f "$snapshot_file" ]; then
        # No previous snapshot recorded; treat as modified to be safe
        return 0
    fi
    local current_snapshot
    current_snapshot=$(mktemp 2>/dev/null || echo "$WORK_DIR/.tmp_snap_$$")
    save_smali_snapshot "$smali_dir" "$current_snapshot"
    if cmp -s "$snapshot_file" "$current_snapshot"; then
        rm -f "$current_snapshot"
        return 1 # Untouched
    else
        rm -f "$current_snapshot"
        return 0 # Modified
    fi
}

unpack_component() {
    local target_dir="$1"
    local file_name="$2"
    local base_name="$3"
    local apk_mode="${4:-raw}"
    local full_file_path="$target_dir/$file_name"
    local dest_dir="$target_dir/$base_name"
    local hashes_dir="$dest_dir/hashes"

    log_info "Unpacking $file_name (API target: $API_LEVEL)..."
    rm -rf "$dest_dir" && mkdir -p "$dest_dir/input" "$hashes_dir"

    # Direct DEX Unpack
    if [[ "$file_name" =~ \.dex$ ]]; then
        cp "$full_file_path" "$dest_dir/input/$file_name"
        local hash_file="$hashes_dir/dex_hashes.sha256"
        rm -f "$hash_file"
        local dex_hash
        dex_hash=$(calc_sha256 "$dest_dir/input/$file_name")
        echo "${file_name}:${dex_hash}" >> "$hash_file"

        local smali_folder_name="smali_classes"
        if [[ "$base_name" =~ ^classes([0-9]*)$ ]]; then
            local num="${BASH_REMATCH[1]}"
            smali_folder_name="smali_classes${num}"
        fi

        log_info "Disassembling $file_name into $smali_folder_name..."
        baksmali d --api "$API_LEVEL" "$dest_dir/input/$file_name" -o "$dest_dir/$smali_folder_name"
        save_smali_snapshot "$dest_dir/$smali_folder_name" "$hashes_dir/snapshot_${smali_folder_name}.sha256"
        log_success "Finished unpacking: $file_name -> $dest_dir"
        return 0
    fi

    local use_apkeditor=false
    local apke_type="$apk_mode"
    [ "$apk_mode" = "xml_res_only" ] && apke_type="xml"

    if [[ "${file_name,,}" =~ \.apk$ ]] && { [ "$apk_mode" = "raw" ] || [ "$apk_mode" = "xml" ] || [ "$apk_mode" = "xml_res_only" ]; }; then
        if ! command -v apkeditor >/dev/null 2>&1 && [ ! -f "${INSTALL_DIR:-/usr/local/bin}/APKEditor.jar" ]; then
            log_error "apkeditor command not found. Run option 1 (Install Dependencies) or install APKEditor.jar."
            rm -rf "$dest_dir"
            return 1
        fi
        use_apkeditor=true
        local xmx_flag
        xmx_flag=$(get_java_xmx)
        log_info "Unpacking APK container with APKEditor (-t $apke_type -dex, JVM $xmx_flag)..."
        if ! run_apkeditor d -f -dex -t "$apke_type" -i "$full_file_path" -o "$dest_dir/apkeditor"; then
            log_error "APKEditor failed to decode $file_name."
            log_warn "Tip: APKEditor loads resources.arsc into RAM even in -t raw. Set URT_JAVA_XMX (e.g. 3584m) or add swap if heap space is exhausted."
            rm -rf "$dest_dir"
            return 1
        fi
        echo "apkeditor:$apk_mode" > "$hashes_dir/unpack_mode"

        if [ "$apk_mode" = "xml_res_only" ]; then
            log_success "Finished unpacking resources only (-t xml, DEX skipped): $file_name -> $dest_dir"
            return 0
        fi
    else
        echo "smali" > "$hashes_dir/unpack_mode"
    fi

    # Archive (.jar / .apk) DEX Unpack (selective baksmali + SHA-256 baseline)
    if ! unzip -q "$full_file_path" 'classes*.dex' -d "$dest_dir/input" 2>/dev/null; then
        if [ "$use_apkeditor" = true ]; then
            log_warn "No classes*.dex found in $file_name (resource-only APKEditor workspace kept)."
            log_success "Finished unpacking: $file_name -> $dest_dir"
            return 0
        fi
        log_warn "No classes*.dex found in $file_name."
        rm -rf "$dest_dir"
        return 0
    fi

    # Snapshot baseline SHA-256 hashes of original input DEX files
    local hash_file="$hashes_dir/dex_hashes.sha256"
    rm -f "$hash_file"
    for dex in "$dest_dir"/input/classes*.dex; do
        [ -e "$dex" ] || continue
        local dex_name
        dex_name=$(basename "$dex")
        local dex_hash
        dex_hash=$(calc_sha256 "$dex")
        echo "${dex_name}:${dex_hash}" >> "$hash_file"
    done

    local count=0
    for dex in "$dest_dir"/input/classes*.dex; do
        [ -e "$dex" ] || continue
        local name
        name=$(basename "$dex" .dex)
        log_info "Disassembling $name for $base_name..."
        baksmali d --api "$API_LEVEL" "$dex" -o "$dest_dir/smali_$name"
        save_smali_snapshot "$dest_dir/smali_$name" "$hashes_dir/snapshot_smali_$name.sha256"
        count=$((count + 1))
    done

    if [ "$count" -eq 0 ] && [ "$use_apkeditor" = false ]; then
        log_warn "No dex files disassembled for $file_name."
        return 0
    fi

    log_success "Finished unpacking: $file_name -> $dest_dir"
}

unpack_files() {
    local -a files=()
    for item in "$WORK_DIR"/*.jar "$WORK_DIR"/*.apk "$WORK_DIR"/*.dex; do
        [ -f "$item" ] || continue
        files+=("$(basename "$item")")
    done

    local total=${#files[@]}
    if [ "$total" -eq 0 ]; then
        log_warn "No .jar, .apk, or .dex files found in '$WORK_DIR'."
        return 0
    fi

    echo ""
    echo -e "${CYAN}Available files to unpack in '$WORK_DIR':${NC}"
    for i in "${!files[@]}"; do
        printf "  [%2d] %s\n" "$((i + 1))" "${files[$i]}"
    done
    echo ""
    read -rp "Select file(s) to unpack (e.g. 1 3, 1-4, 'all', or 'c' to cancel): " choice

    [[ "$choice" =~ ^[Cc]$ ]] && return 0

    local selected_indices
    selected_indices=$(parse_selection "$total" "$choice")
    if [ -z "$selected_indices" ]; then
        log_warn "No valid files selected."
        return 0
    fi

    local has_apk=false
    for idx in $selected_indices; do
        if [[ "${files[$((idx - 1))],,}" =~ \.apk$ ]]; then
            has_apk=true
            break
        fi
    done

    local apk_mode="raw"
    if [ "$has_apk" = true ]; then
        echo ""
        echo -e "${CYAN}APK unpack mode:${NC}"
        echo "  [1] Just smali (-t raw)                [APKEditor raw resources + selective baksmali/smali]"
        echo "  [2] Only resource decoding (-t xml)    [APKEditor XML resources only — skip dex disassembly]"
        echo "  [3] Full resource + smali (-t xml)     [APKEditor XML resources + selective baksmali/smali]"
        echo "  [c] Cancel"
        echo ""
        read -rp "Select APK unpack mode [1-3, or 'c' to cancel]: " mode_choice
        [[ "$mode_choice" =~ ^[Cc]$ ]] && return 0
        case "$mode_choice" in
            1) apk_mode="raw" ;;
            2) apk_mode="xml_res_only" ;;
            3) apk_mode="xml" ;;
            *)
                log_warn "Invalid mode selection."
                return 0
                ;;
        esac
    fi

    local had_error=0
    for idx in $selected_indices; do
        local file_name="${files[$((idx - 1))]}"
        local base_name="${file_name%.*}"
        if ! unpack_component "$WORK_DIR" "$file_name" "$base_name" "$apk_mode"; then
            had_error=1
        fi
    done

    if [ "$had_error" -eq 0 ]; then
        log_success "Completed unpacking selected components."
    else
        log_warn "Completed with errors on one or more components."
        return 1
    fi
}

repack_component() {
    local target_dir="$1"
    local file_name="$2"
    local base_name="$3"
    local file_type="$4"
    local do_align="${5:-true}"
    local do_sign="${6:-true}"
    local full_file_path="$target_dir/$file_name"
    local work_dir="$target_dir/$base_name"
    local hashes_dir="$work_dir/hashes"

    log_info "Repacking $file_name (API target: $API_LEVEL)..."
    rm -rf "$work_dir/output" && mkdir -p "$work_dir/output"

    # Baseline original DEX hashes from hashes/ folder
    local hash_file="$hashes_dir/dex_hashes.sha256"
    if [ ! -f "$hash_file" ]; then
        if [ -f "$work_dir/.dex_hashes" ]; then
            hash_file="$work_dir/.dex_hashes"
        elif [ -d "$work_dir/input" ]; then
            mkdir -p "$hashes_dir"
            hash_file="$hashes_dir/dex_hashes.sha256"
            for dex in "$work_dir"/input/*.dex; do
                [ -e "$dex" ] || continue
                echo "$(basename "$dex"):$(calc_sha256 "$dex")" >> "$hash_file"
            done
        fi
    fi

    local -a modified_dexes=()
    local -a untouched_dexes=()
    local assembled=0

    # Direct DEX repack workflow
    if [ "$file_type" = "dex" ]; then
        local smali_dir=""
        if [ -d "$work_dir/smali_$base_name" ]; then
            smali_dir="$work_dir/smali_$base_name"
        elif [ -d "$work_dir/smali_classes" ]; then
            smali_dir="$work_dir/smali_classes"
        else
            for s in "$work_dir"/smali_classes* "$work_dir"/smali_*; do
                if [ -d "$s" ]; then smali_dir="$s"; break; fi
            done
        fi

        if [ -z "$smali_dir" ] || [ ! -d "$smali_dir" ]; then
            log_warn "No smali folder found in $work_dir. Nothing to assemble."
            return 0
        fi

        local folder_name
        folder_name=$(basename "$smali_dir")
        local snapshot_file="$hashes_dir/snapshot_${folder_name}.sha256"
        if [ ! -f "$snapshot_file" ] && [ -f "$work_dir/.snapshot_${folder_name}" ]; then
            snapshot_file="$work_dir/.snapshot_${folder_name}"
        fi

        if is_smali_modified "$smali_dir" "$snapshot_file"; then
            log_info "Selective reassembly: $folder_name is MODIFIED -> reassembling $file_name..."
            smali a --api "$API_LEVEL" "$smali_dir" -o "$work_dir/output/$file_name"
            if [ ! -s "$work_dir/output/$file_name" ]; then
                log_error "Failed to reassemble $file_name from $folder_name."
                return 1
            fi
            modified_dexes+=("$file_name")
        else
            log_info "Selective reassembly: $folder_name is UNTOUCHED -> preserving original $file_name..."
            if [ -f "$work_dir/input/$file_name" ]; then
                cp "$work_dir/input/$file_name" "$work_dir/output/$file_name"
            else
                log_warn "Original $file_name missing in input cache. Falling back to assembly."
                smali a --api "$API_LEVEL" "$smali_dir" -o "$work_dir/output/$file_name"
                modified_dexes+=("$file_name")
            fi
            if [ ${#modified_dexes[@]} -eq 0 ]; then
                untouched_dexes+=("$file_name")
            fi
        fi

        # Untouched DEX integrity verification
        if [ ${#untouched_dexes[@]} -gt 0 ]; then
            log_info "Verifying untouched DEX byte-level integrity against original artifact hashes..."
            local expected_hash=""
            if [ -f "$hash_file" ]; then
                expected_hash=$(grep "^${file_name}:" "$hash_file" | head -n 1 | cut -d: -f2 || true)
            fi
            local actual_hash
            actual_hash=$(calc_sha256 "$work_dir/output/$file_name")
            if [ -n "$expected_hash" ]; then
                if [ "$actual_hash" != "$expected_hash" ]; then
                    log_error "Untouched DEX integrity verification FAILED for $file_name!"
                    log_error "  Expected SHA-256: $expected_hash"
                    log_error "  Actual SHA-256:   $actual_hash"
                    return 1
                fi
                log_success "Integrity verified for untouched $file_name [SHA-256: ${actual_hash:0:16}...]"
            else
                log_warn "No baseline hash recorded for untouched $file_name [SHA-256: ${actual_hash:0:16}...]"
            fi
        fi

        log_success "Repack complete: $work_dir/output/$file_name"
        return 0
    fi

    # 1. Selective Reassembly: Only reassemble modified smali folders (for .jar and .apk)
    for smali_dir in "$work_dir"/smali_classes*; do
        [ -d "$smali_dir" ] || continue
        local folder_name
        folder_name=$(basename "$smali_dir")
        local num="${folder_name##*classes}"
        local dex_name="classes${num}.dex"
        local snapshot_file="$hashes_dir/snapshot_${folder_name}.sha256"

        if [ ! -f "$snapshot_file" ] && [ -f "$work_dir/.snapshot_${folder_name}" ]; then
            snapshot_file="$work_dir/.snapshot_${folder_name}"
        fi

        if is_smali_modified "$smali_dir" "$snapshot_file"; then
            log_info "Selective reassembly: $folder_name is MODIFIED -> reassembling $dex_name..."
            smali a --api "$API_LEVEL" "$smali_dir" -o "$work_dir/output/$dex_name"
            if [ ! -s "$work_dir/output/$dex_name" ]; then
                log_error "Failed to reassemble $dex_name from $folder_name."
                return 1
            fi
            modified_dexes+=("$dex_name")
            assembled=$((assembled + 1))
        else
            log_info "Selective reassembly: $folder_name is UNTOUCHED -> preserving original $dex_name..."
            if [ -f "$work_dir/input/$dex_name" ]; then
                cp "$work_dir/input/$dex_name" "$work_dir/output/$dex_name"
            else
                log_warn "Original $dex_name missing in input cache. Falling back to assembly."
                smali a --api "$API_LEVEL" "$smali_dir" -o "$work_dir/output/$dex_name"
                modified_dexes+=("$dex_name")
                assembled=$((assembled + 1))
                continue
            fi
            untouched_dexes+=("$dex_name")
            assembled=$((assembled + 1))
        fi
    done

    local unpack_mode="smali"
    if [ -f "$hashes_dir/unpack_mode" ]; then
        unpack_mode=$(cat "$hashes_dir/unpack_mode" 2>/dev/null || echo "smali")
    fi

    if [ "$assembled" -eq 0 ] && ! { [ "$file_type" = "apk" ] && [[ "$unpack_mode" == apkeditor:* ]] && [ -d "$work_dir/apkeditor" ]; }; then
        log_warn "No smali folders found inside $work_dir. Nothing to assemble."
        return 0
    fi

    # 2. Untouched DEX Integrity Verification: Byte-level SHA-256 verification
    if [ ${#untouched_dexes[@]} -gt 0 ]; then
        log_info "Verifying untouched DEX byte-level integrity against original artifact hashes..."
        for dex_name in "${untouched_dexes[@]}"; do
            local expected_hash=""
            if [ -f "$hash_file" ]; then
                expected_hash=$(grep "^${dex_name}:" "$hash_file" | head -n 1 | cut -d: -f2 || true)
            fi

            local actual_hash
            actual_hash=$(calc_sha256 "$work_dir/output/$dex_name")

            if [ -n "$expected_hash" ]; then
                if [ "$actual_hash" != "$expected_hash" ]; then
                    log_error "Untouched DEX integrity verification FAILED for $dex_name!"
                    log_error "  Expected SHA-256: $expected_hash"
                    log_error "  Actual SHA-256:   $actual_hash"
                    return 1
                fi
                log_success "Integrity verified for untouched $dex_name [SHA-256: ${actual_hash:0:16}...]"
            else
                log_warn "No baseline hash recorded for untouched $dex_name [SHA-256: ${actual_hash:0:16}...]"
            fi
        done
    fi

    if [ "$unpack_mode" = "apkeditor:xml_res_only" ]; then
        log_info "Resource-only APKEditor mode: keeping raw DEX files untouched."
    else
        log_info "DEX reassembly summary: ${#modified_dexes[@]} modified (reassembled), ${#untouched_dexes[@]} untouched (verified & preserved)"
    fi

    local abs_work_dir
    abs_work_dir=$(readlink -f "$work_dir" 2>/dev/null || (cd "$work_dir" && pwd))

    if [ "$file_type" = "apk" ] && [[ "$unpack_mode" == apkeditor:* ]] && [ -d "$abs_work_dir/apkeditor" ]; then
        if ! command -v apkeditor >/dev/null 2>&1 && [ ! -f "${INSTALL_DIR:-/usr/local/bin}/APKEditor.jar" ]; then
            log_error "apkeditor command not found. Run option 1 (Install Dependencies) or install APKEditor.jar."
            return 1
        fi

        local apkeditor_dir="$abs_work_dir/apkeditor"
        local apkeditor_dex_dir=""
        if [ "$unpack_mode" != "apkeditor:xml_res_only" ] && [ "$assembled" -gt 0 ]; then
            local found_dex
            found_dex=$(find "$apkeditor_dir" -maxdepth 4 -type f -name 'classes*.dex' -print -quit 2>/dev/null)
            if [ -n "$found_dex" ]; then
                apkeditor_dex_dir=$(dirname "$found_dex")
                rm -f "$apkeditor_dex_dir"/classes*.dex
                if ls "$abs_work_dir/output"/classes*.dex >/dev/null 2>&1; then
                    cp "$abs_work_dir/output"/classes*.dex "$apkeditor_dex_dir/"
                fi
            fi
        fi

        local xmx_flag
        xmx_flag=$(get_java_xmx)
        log_info "Building APK resources & container with APKEditor (JVM $xmx_flag)..."
        if ! run_apkeditor b -f -i "$apkeditor_dir" -o "$abs_work_dir/output/$file_name"; then
            log_error "APKEditor failed to build $file_name."
            return 1
        fi

        if ! (
            cd "$abs_work_dir/output" || exit 1
            if [ -z "$apkeditor_dex_dir" ] && ls classes*.dex >/dev/null 2>&1; then
                if ! zip -0 "$file_name" classes*.dex >/dev/null; then
                    log_error "Failed to inject classes*.dex into $file_name."
                    exit 1
                fi
            fi
            finalize_apk "$file_name" "$do_align" "$do_sign" || exit 1
        ); then
            log_error "Repack failed for $file_name."
            return 1
        fi
    else
        cp "$full_file_path" "$abs_work_dir/output/"

        if ! (
            cd "$abs_work_dir/output" || exit 1
            if ! zip -0 "$file_name" classes*.dex >/dev/null; then
                log_error "Failed to update classes*.dex in $file_name."
                exit 1
            fi
            if [ "$file_type" = "apk" ]; then
                finalize_apk "$file_name" "$do_align" "$do_sign" || exit 1
            fi
        ); then
            log_error "Repack failed for $file_name."
            return 1
        fi
    fi

    log_success "Repack complete: $work_dir/output/$file_name"
}

repack_files() {
    local -a targets=()
    local -a file_types=()

    # Find directories that contain smali folders AND have a matching source file (.jar, .apk, or .dex)
    for dir in "$WORK_DIR"/*/; do
        [ -d "$dir" ] || continue
        local base_name
        base_name=$(basename "$dir")

        local has_smali=false
        for s in "$dir"/smali_classes* "$dir"/smali_*; do
            [ -d "$s" ] && has_smali=true && break
        done
        if [ "$has_smali" = false ] && [ ! -d "$dir/apkeditor" ]; then
            continue
        fi

        if [ -f "$WORK_DIR/$base_name.apk" ]; then
            targets+=("$base_name.apk")
            file_types+=("apk")
        elif [ -f "$WORK_DIR/$base_name.jar" ]; then
            targets+=("$base_name.jar")
            file_types+=("jar")
        elif [ -f "$WORK_DIR/$base_name.dex" ]; then
            targets+=("$base_name.dex")
            file_types+=("dex")
        fi
    done

    local total=${#targets[@]}
    if [ "$total" -eq 0 ]; then
        log_warn "No unpacked smali workspaces matching original .jar/.apk/.dex files found in '$WORK_DIR'."
        return 0
    fi

    echo ""
    echo -e "${CYAN}Available folders ready to repack in '$WORK_DIR':${NC}"
    for i in "${!targets[@]}"; do
        printf "  [%2d] %-30s (Source: %s)\n" "$((i + 1))" "${targets[$i]%.*}" "${targets[$i]}"
    done
    echo ""
    read -rp "Select component(s) to repack (e.g. 1 2, 1-3, 'all', or 'c' to cancel): " choice

    [[ "$choice" =~ ^[Cc]$ ]] && return 0

    local selected_indices
    selected_indices=$(parse_selection "$total" "$choice")
    if [ -z "$selected_indices" ]; then
        log_warn "No valid items selected."
        return 0
    fi

    local has_apk=false
    for idx in $selected_indices; do
        if [ "${file_types[$((idx - 1))]}" = "apk" ]; then
            has_apk=true
            break
        fi
    done

    local do_align="true"
    local do_sign="true"
    if [ "$has_apk" = true ]; then
        echo ""
        read -rp "Align repacked APK(s) with zipalign? [Y/n]: " align_choice
        case "$align_choice" in
            [Nn]|[Nn][Oo]) do_align="false" ;;
            *) do_align="true" ;;
        esac

        read -rp "Sign repacked APK(s) with apksigner? [Y/n]: " sign_choice
        case "$sign_choice" in
            [Nn]|[Nn][Oo]) do_sign="false" ;;
            *) do_sign="true" ;;
        esac
    fi

    local had_error=0
    for idx in $selected_indices; do
        local file_name="${targets[$((idx - 1))]}"
        local f_type="${file_types[$((idx - 1))]}"
        local base_name="${file_name%.*}"
        if ! repack_component "$WORK_DIR" "$file_name" "$base_name" "$f_type" "$do_align" "$do_sign"; then
            had_error=1
        fi
    done

    if [ "$had_error" -eq 0 ]; then
        log_success "Completed repacking selected components."
    else
        log_warn "Completed with errors on one or more components."
        return 1
    fi
}

zip_and_upload() {
    local -a found_files=()

    for out_file in "$WORK_DIR"/*/output/*.jar "$WORK_DIR"/*/output/*.apk "$WORK_DIR"/*/output/*.dex; do
        [ -f "$out_file" ] && found_files+=("$out_file")
    done

    local total=${#found_files[@]}
    if [ "$total" -eq 0 ]; then
        log_error "No recompiled files found in '$WORK_DIR/*/output/'. Run Repack first."
        return 1
    fi

    echo ""
    echo -e "${CYAN}Available recompiled files to package & upload:${NC}"
    for i in "${!found_files[@]}"; do
        printf "  [%2d] %s\n" "$((i + 1))" "$(basename "${found_files[$i]}") (${found_files[$i]})"
    done
    echo ""
    read -rp "Select file(s) to include (e.g. 1 3, 1-2, 'all', or 'c' to cancel): " choice

    [[ "$choice" =~ ^[Cc]$ ]] && return 0

    local selected_indices
    selected_indices=$(parse_selection "$total" "$choice")
    if [ -z "$selected_indices" ]; then
        log_warn "No files selected for upload."
        return 0
    fi

    local -a upload_targets=()
    for idx in $selected_indices; do
        upload_targets+=("${found_files[$((idx - 1))]}")
    done

    local timestamp
    timestamp=$(date +"%Y%m%d_%H%M%S")
    local zip_name="recompiled_build_${timestamp}.zip"
    local zip_path="$WORK_DIR/$zip_name"

    log_info "Creating archive with ${#upload_targets[@]} file(s)..."
    zip -j "$zip_path" "${upload_targets[@]}" >/dev/null
    log_success "Archive created at: $zip_path"

    log_info "Getting best Gofile server..."
    local server
    server=$(curl -sSL "https://api.gofile.io/servers" 2>/dev/null | jq -r '.data.servers[0].name' 2>/dev/null || echo "")

    local upload_url
    if [ -n "$server" ] && [ "$server" != "null" ]; then
        upload_url="https://${server}.gofile.io/uploadFile"
    else
        upload_url="https://upload.gofile.io/uploadfile"
    fi

    log_info "Uploading to Gofile ($upload_url)..."
    local response
    response=$(curl --progress-bar -F "file=@$zip_path" "$upload_url")
    echo ""

    local download_link
    download_link=$(echo "$response" | jq -r '.data.downloadPage' 2>/dev/null || echo "")

    if [ -n "$download_link" ] && [ "$download_link" != "null" ]; then
        echo -e "${GREEN}========================================${NC}"
        echo -e "${GREEN}[SUCCESS] Download Link:${NC} $download_link"
        echo -e "${GREEN}========================================${NC}"
    else
        log_error "Upload failed or unable to parse response."
        if [ -n "$response" ]; then
            echo "Raw Response: $response"
        fi
    fi

    if [ -f "$zip_path" ]; then
        rm -f "$zip_path"
        log_info "Cleaned up temporary local archive: $zip_name"
    fi
}

get_next_smali_index() {
    local target_dir="$1"
    local max_num=0
    local found_any=false

    for dir in "$target_dir"/smali_classes*; do
        [ -d "$dir" ] || continue
        found_any=true
        local base
        base=$(basename "$dir")
        local num="${base#smali_classes}"
        if [ -z "$num" ]; then
            if [ "$max_num" -lt 1 ]; then
                max_num=1
            fi
        elif [[ "$num" =~ ^[0-9]+$ ]]; then
            if [ "$num" -gt "$max_num" ]; then
                max_num="$num"
            fi
        fi
    done

    if [ "$found_any" = false ]; then
        echo "1"
    elif [ "$max_num" -eq 0 ]; then
        echo "1"
    else
        echo "$((max_num + 1))"
    fi
}

get_last_smali_index() {
    local target_dir="$1"
    local max_num=0

    for dir in "$target_dir"/smali_classes*; do
        [ -d "$dir" ] || continue
        local base
        base=$(basename "$dir")
        local num="${base#smali_classes}"
        if [ -z "$num" ]; then
            if [ "$max_num" -lt 1 ]; then
                max_num=1
            fi
        elif [[ "$num" =~ ^[0-9]+$ ]]; then
            if [ "$num" -gt "$max_num" ]; then
                max_num="$num"
            fi
        fi
    done

    echo "$max_num"
}

SCRIPT_GH_TOKEN=""

get_github_token() {
    if [ -n "$GITHUB_TOKEN" ]; then
        echo "$GITHUB_TOKEN"
        return 0
    fi
    if [ -n "$GH_TOKEN" ]; then
        echo "$GH_TOKEN"
        return 0
    fi
    if [ -n "$SCRIPT_GH_TOKEN" ]; then
        echo "$SCRIPT_GH_TOKEN"
        return 0
    fi
    if command -v gh >/dev/null 2>&1; then
        local gh_cli_token
        gh_cli_token=$(gh auth token 2>/dev/null || true)
        if [ -n "$gh_cli_token" ]; then
            echo "$gh_cli_token"
            return 0
        fi
    fi
    if [ -f "$HOME/.config/github_token" ]; then
        local t
        t=$(cat "$HOME/.config/github_token" 2>/dev/null | tr -d '\r\n[:space:]')
        if [ -n "$t" ]; then
            echo "$t"
            return 0
        fi
    elif [ -f "$HOME/.github_token" ]; then
        local t
        t=$(cat "$HOME/.github_token" 2>/dev/null | tr -d '\r\n[:space:]')
        if [ -n "$t" ]; then
            echo "$t"
            return 0
        fi
    fi
    return 1
}

resolve_github_release_dex_url() {
    local api_url="$1"
    local fallback_url="$2"
    local gh_token="$3"

    local -a auth_hdr=()
    if [ -n "$gh_token" ]; then
        auth_hdr=(-H "Authorization: Bearer $gh_token")
    fi

    local release_json
    release_json=$(curl -sSL -H "User-Agent: bash-URT" "${auth_hdr[@]}" "$api_url" 2>/dev/null || true)

    if [ -z "$release_json" ]; then
        log_warn "Failed to fetch release info from GitHub API. Falling back to direct URL." >&2
        echo "$fallback_url"
        return 0
    fi

    local -a asset_names=()
    local -a asset_urls=()
    local -a asset_api_urls=()

    if command -v jq >/dev/null 2>&1; then
        while IFS='|' read -r aname aurl aapi; do
            [ -n "$aname" ] && [ -n "$aurl" ] || continue
            asset_names+=("$aname")
            asset_urls+=("$aurl")
            asset_api_urls+=("$aapi")
        done < <(echo "$release_json" | jq -r '.assets[]? | select(.name | test("\\.dex$"; "i")) | "\(.name)|\(.browser_download_url)|\(.url)"' 2>/dev/null || true)
    fi

    if [ ${#asset_names[@]} -eq 0 ]; then
        while read -r aurl; do
            [ -n "$aurl" ] || continue
            local aname
            aname=$(basename "$aurl")
            asset_names+=("$aname")
            asset_urls+=("$aurl")
            asset_api_urls+=("$aurl")
        done < <(echo "$release_json" | grep -o 'https://github\.com/[^"]*\.dex' || true)
    fi

    local total_assets=${#asset_names[@]}
    if [ "$total_assets" -eq 0 ]; then
        log_warn "No .dex asset found in GitHub release metadata. Falling back to direct URL." >&2
        echo "$fallback_url"
        return 0
    elif [ "$total_assets" -eq 1 ]; then
        log_info "Found DEX asset in release: ${asset_names[0]}" >&2
        if [ -n "$gh_token" ] && [ -n "${asset_api_urls[0]}" ] && [[ "${asset_api_urls[0]}" =~ api\.github\.com ]]; then
            echo "${asset_api_urls[0]}"
        else
            echo "${asset_urls[0]}"
        fi
        return 0
    else
        echo "" >&2
        echo -e "${CYAN}Multiple .dex assets found in GitHub release:${NC}" >&2
        for i in "${!asset_names[@]}"; do
            printf "  [%2d] %s\n" "$((i + 1))" "${asset_names[$i]}" >&2
        done
        echo "" >&2
        local asset_choice=""
        if [ -e /dev/tty ]; then
            read -rp "Select DEX asset to download [1-$total_assets]: " asset_choice </dev/tty
        else
            read -rp "Select DEX asset to download [1-$total_assets]: " asset_choice
        fi
        local sel_idx=0
        if [[ "$asset_choice" =~ ^[0-9]+$ ]] && (( asset_choice >= 1 && asset_choice <= total_assets )); then
            sel_idx=$((asset_choice - 1))
        else
            log_warn "Invalid selection. Defaulting to first asset." >&2
            sel_idx=0
        fi

        if [ -n "$gh_token" ] && [ -n "${asset_api_urls[$sel_idx]}" ] && [[ "${asset_api_urls[$sel_idx]}" =~ api\.github\.com ]]; then
            echo "${asset_api_urls[$sel_idx]}"
        else
            echo "${asset_urls[$sel_idx]}"
        fi
        return 0
    fi
}

download_and_unpack_dex() {
    if ! command -v baksmali >/dev/null 2>&1; then
        log_error "baksmali is not installed or not in PATH. Please run option 1 (Install Dependencies) first."
        return 1
    fi

    # Find candidate workspace directories
    local -a workspaces=()
    for dir in "$WORK_DIR"/*/; do
        [ -d "$dir" ] || continue
        workspaces+=("$(basename "$dir")")
    done

    local target_dir=""
    local total=${#workspaces[@]}

    if [ "$total" -gt 0 ]; then
        echo ""
        echo -e "${CYAN}Available workspace folders in '$WORK_DIR':${NC}"
        for i in "${!workspaces[@]}"; do
            printf "  [%2d] %s\n" "$((i + 1))" "${workspaces[$i]}"
        done
        echo "  [ m] Enter custom directory path manually"
        echo ""
        read -rp "Select target workspace folder [1-$total, 'm', or 'c' to cancel]: " ws_choice

        [[ "$ws_choice" =~ ^[Cc]$ ]] && return 0

        if [[ "$ws_choice" =~ ^[Mm]$ ]]; then
            read -rp "Enter target workspace directory path: " custom_dir
            if [ -z "$custom_dir" ] || [ ! -d "$custom_dir" ]; then
                log_error "Directory '$custom_dir' does not exist."
                return 1
            fi
            target_dir="$custom_dir"
        elif [[ "$ws_choice" =~ ^[0-9]+$ ]] && (( ws_choice >= 1 && ws_choice <= total )); then
            target_dir="$WORK_DIR/${workspaces[$((ws_choice - 1))]}"
        else
            log_warn "Invalid selection."
            return 1
        fi
    else
        read -rp "Enter target workspace directory path (or 'c' to cancel): " custom_dir
        [[ "$custom_dir" =~ ^[Cc]$ ]] && return 0
        if [ -z "$custom_dir" ] || [ ! -d "$custom_dir" ]; then
            log_error "Directory '$custom_dir' does not exist."
            return 1
        fi
        target_dir="$custom_dir"
    fi

    # Prompt for URL
    echo ""
    read -rp "Enter direct DEX URL or GitHub release URL (or 'c' to cancel): " url_input
    [[ "$url_input" =~ ^[Cc]$ ]] && return 0

    # Trim input
    url_input="$(echo "$url_input" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"

    if [ -z "$url_input" ]; then
        log_error "URL cannot be empty."
        return 1
    fi

    local gh_token
    gh_token=$(get_github_token || true)
    if [ -n "$gh_token" ] && [[ "$url_input" =~ (github\.com|githubusercontent\.com) ]]; then
        log_info "Using GitHub authentication token."
    fi

    # Convert GitHub blob URL to raw URL (e.g. github.com/owner/repo/blob/main/path/file.dex)
    if [[ "$url_input" =~ ^https?://github\.com/([^/]+)/([^/]+)/blob/([^/]+)/(.+)$ ]]; then
        local gh_owner="${BASH_REMATCH[1]}"
        local gh_repo="${BASH_REMATCH[2]}"
        local gh_branch="${BASH_REMATCH[3]}"
        local gh_filepath="${BASH_REMATCH[4]}"
        url_input="https://raw.githubusercontent.com/${gh_owner}/${gh_repo}/${gh_branch}/${gh_filepath}"
    fi

    local download_url="$url_input"

    # Check if URL is a GitHub release page/repo (and not already a direct asset download link)
    if [[ "$url_input" =~ ^https?://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/(.+)$ ]]; then
        local gh_owner="${BASH_REMATCH[1]}"
        local gh_repo="${BASH_REMATCH[2]}"
        local gh_tag="${BASH_REMATCH[3]}"
        local gh_asset="${BASH_REMATCH[4]}"
        if [ -n "$gh_token" ]; then
            local api_url="https://api.github.com/repos/${gh_owner}/${gh_repo}/releases/tags/${gh_tag}"
            download_url=$(resolve_github_release_dex_url "$api_url" "$url_input" "$gh_token")
        else
            download_url="$url_input"
        fi
    elif [[ "$url_input" =~ ^https?://github\.com/([^/]+)/([^/]+)/releases/tag/([^/?#]+) ]]; then
        local gh_owner="${BASH_REMATCH[1]}"
        local gh_repo="${BASH_REMATCH[2]}"
        local gh_tag="${BASH_REMATCH[3]}"
        local api_url="https://api.github.com/repos/${gh_owner}/${gh_repo}/releases/tags/${gh_tag}"
        log_info "Querying GitHub API for release tag '$gh_tag' ($gh_owner/$gh_repo)..."
        download_url=$(resolve_github_release_dex_url "$api_url" "$url_input" "$gh_token")
    elif [[ "$url_input" =~ ^https?://github\.com/([^/]+)/([^/]+)/releases(/latest)?/?$ ]] || [[ "$url_input" =~ ^https?://github\.com/([^/]+)/([^/]+)/?$ ]]; then
        local gh_owner="${BASH_REMATCH[1]}"
        local gh_repo="${BASH_REMATCH[2]}"
        local api_url="https://api.github.com/repos/${gh_owner}/${gh_repo}/releases/latest"
        log_info "Querying GitHub API for latest release ($gh_owner/$gh_repo)..."
        download_url=$(resolve_github_release_dex_url "$api_url" "$url_input" "$gh_token")
    fi

    if [ -z "$download_url" ]; then
        log_error "Could not resolve download URL."
        return 1
    fi

    local tmp_dex
    tmp_dex=$(mktemp 2>/dev/null || echo "$WORK_DIR/.tmp_download_$$.dex")

    download_dex_file() {
        local target_url="$1"
        local token="$2"
        local out_target="$3"

        local -a curl_cmd=(curl -fL --progress-bar -H "User-Agent: bash-URT")
        if [ -n "$token" ]; then
            if [[ "$target_url" =~ api\.github\.com/.*/releases/assets/ ]]; then
                curl_cmd+=(-H "Authorization: Bearer $token" -H "Accept: application/octet-stream")
            elif [[ "$target_url" =~ raw\.githubusercontent\.com ]] || [[ "$target_url" =~ github\.com ]]; then
                curl_cmd+=(-H "Authorization: token $token")
            fi
        fi

        "${curl_cmd[@]}" -o "$out_target" "$target_url"
    }

    log_info "Downloading DEX from: $download_url"
    local dl_ok=false
    if download_dex_file "$download_url" "$gh_token" "$tmp_dex" && [ -s "$tmp_dex" ]; then
        dl_ok=true
    fi

    # If download failed and it's a GitHub URL without token, prompt for token and retry
    if [ "$dl_ok" = false ] && [[ "$url_input" =~ (github\.com|githubusercontent\.com) ]]; then
        log_warn "Download failed or repository may be private."
        echo ""
        local input_token=""
        if [ -e /dev/tty ]; then
            read -rp "Enter GitHub Personal Access Token (PAT) [or 'c' to cancel]: " input_token </dev/tty
        else
            read -rp "Enter GitHub Personal Access Token (PAT) [or 'c' to cancel]: " input_token
        fi
        [[ "$input_token" =~ ^[Cc]$ ]] && { rm -f "$tmp_dex"; return 1; }

        input_token="$(echo "$input_token" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
        if [ -n "$input_token" ]; then
            gh_token="$input_token"
            SCRIPT_GH_TOKEN="$input_token"
            log_info "Retrying download with provided GitHub token..."

            # Re-resolve release URL if applicable
            if [[ "$url_input" =~ ^https?://github\.com/([^/]+)/([^/]+)/releases/download/([^/]+)/ ]]; then
                local gh_owner="${BASH_REMATCH[1]}"
                local gh_repo="${BASH_REMATCH[2]}"
                local gh_tag="${BASH_REMATCH[3]}"
                local api_url="https://api.github.com/repos/${gh_owner}/${gh_repo}/releases/tags/${gh_tag}"
                download_url=$(resolve_github_release_dex_url "$api_url" "$url_input" "$gh_token")
            elif [[ "$url_input" =~ ^https?://github\.com/([^/]+)/([^/]+)/releases/tag/([^/?#]+) ]]; then
                local gh_owner="${BASH_REMATCH[1]}"
                local gh_repo="${BASH_REMATCH[2]}"
                local gh_tag="${BASH_REMATCH[3]}"
                local api_url="https://api.github.com/repos/${gh_owner}/${gh_repo}/releases/tags/${gh_tag}"
                download_url=$(resolve_github_release_dex_url "$api_url" "$url_input" "$gh_token")
            elif [[ "$url_input" =~ releases ]]; then
                if [[ "$url_input" =~ github\.com/([^/]+)/([^/]+) ]]; then
                    local gh_owner="${BASH_REMATCH[1]}"
                    local gh_repo="${BASH_REMATCH[2]}"
                    local api_url="https://api.github.com/repos/${gh_owner}/${gh_repo}/releases/latest"
                    download_url=$(resolve_github_release_dex_url "$api_url" "$url_input" "$gh_token")
                fi
            fi

            if download_dex_file "$download_url" "$gh_token" "$tmp_dex" && [ -s "$tmp_dex" ]; then
                dl_ok=true
            fi
        fi
    fi

    if [ "$dl_ok" = false ] || [ ! -s "$tmp_dex" ]; then
        log_error "Failed to download DEX from '$download_url'."
        rm -f "$tmp_dex"
        return 1
    fi

    # Check existing smali structure to offer choice: new smali_classes vs merge into last smali_classes
    local last_idx
    last_idx=$(get_last_smali_index "$target_dir")
    local next_idx
    next_idx=$(get_next_smali_index "$target_dir")

    local unpack_mode="new"
    if [ "$last_idx" -gt 0 ]; then
        local last_folder="smali_classes"
        [ "$last_idx" -gt 1 ] && last_folder="smali_classes${last_idx}"
        local new_folder="smali_classes${next_idx}"

        echo ""
        echo -e "${CYAN}Choose unpack destination in '$(basename "$target_dir")':${NC}"
        echo "  [1] Unpack as new smali folder ($new_folder) [Default]"
        echo "  [2] Merge into last existing smali folder ($last_folder)"
        echo ""
        local dest_choice=""
        if [ -e /dev/tty ]; then
            read -rp "Select option [1-2, default 1, or 'c' to cancel]: " dest_choice </dev/tty
        else
            read -rp "Select option [1-2, default 1, or 'c' to cancel]: " dest_choice
        fi
        [[ "$dest_choice" =~ ^[Cc]$ ]] && { rm -f "$tmp_dex"; return 0; }

        if [ "$dest_choice" = "2" ]; then
            unpack_mode="merge"
        else
            unpack_mode="new"
        fi
    fi

    if [ "$unpack_mode" = "merge" ]; then
        local target_folder="smali_classes"
        local target_dex="classes.dex"
        if [ "$last_idx" -gt 1 ]; then
            target_folder="smali_classes${last_idx}"
            target_dex="classes${last_idx}.dex"
        fi

        local dest_smali_dir="$target_dir/$target_folder"

        log_info "Target destination: Merge into $target_folder in $(basename "$target_dir")"
        log_info "Disassembling downloaded DEX into temporary folder (API target: $API_LEVEL)..."

        local tmp_disasm_dir
        tmp_disasm_dir=$(mktemp -d 2>/dev/null || echo "$WORK_DIR/.tmp_disasm_$$")
        rm -rf "$tmp_disasm_dir" && mkdir -p "$tmp_disasm_dir"

        if ! baksmali d --api "$API_LEVEL" "$tmp_dex" -o "$tmp_disasm_dir"; then
            log_error "baksmali failed to disassemble downloaded DEX."
            rm -rf "$tmp_disasm_dir" "$tmp_dex"
            return 1
        fi

        log_info "Moving unpacked smali files into $target_folder..."
        mkdir -p "$dest_smali_dir"
        (cd "$tmp_disasm_dir" && cp -rf . "$dest_smali_dir"/ ) 2>/dev/null || cp -rf "$tmp_disasm_dir"/* "$dest_smali_dir"/ 2>/dev/null || true
        rm -rf "$tmp_disasm_dir" "$tmp_dex"

        log_success "Successfully moved / merged downloaded DEX into $target_folder in $(basename "$target_dir")"
        return 0
    fi

    # Unpack as new smali folder
    local folder_name
    local dex_name
    if [ "$next_idx" -le 1 ]; then
        folder_name="smali_classes"
        dex_name="classes.dex"
    else
        folder_name="smali_classes${next_idx}"
        dex_name="classes${next_idx}.dex"
    fi

    local dest_smali_dir="$target_dir/$folder_name"
    local hashes_dir="$target_dir/hashes"
    local input_dir="$target_dir/input"

    log_info "Target destination: $folder_name ($dex_name) in $(basename "$target_dir")"
    log_info "Disassembling DEX into $folder_name (API target: $API_LEVEL)..."

    rm -rf "$dest_smali_dir"
    if ! baksmali d --api "$API_LEVEL" "$tmp_dex" -o "$dest_smali_dir"; then
        log_error "baksmali failed to disassemble downloaded DEX."
        rm -f "$tmp_dex"
        return 1
    fi

    # Save to input/ and snapshot hashes for selective repack support
    mkdir -p "$input_dir" "$hashes_dir"
    cp "$tmp_dex" "$input_dir/$dex_name"
    rm -f "$tmp_dex"

    local dex_hash
    dex_hash=$(calc_sha256 "$input_dir/$dex_name")
    local hash_file="$hashes_dir/dex_hashes.sha256"
    if [ -f "$hash_file" ]; then
        grep -v "^${dex_name}:" "$hash_file" > "${hash_file}.tmp" 2>/dev/null || true
        mv "${hash_file}.tmp" "$hash_file"
    fi
    echo "${dex_name}:${dex_hash}" >> "$hash_file"

    save_smali_snapshot "$dest_smali_dir" "$hashes_dir/snapshot_${folder_name}.sha256"

    log_success "Successfully unpacked DEX as $folder_name in $(basename "$target_dir")"
    log_info "Cached DEX saved to: $input_dir/$dex_name"
}

delete_decompiled_folders() {
    local -a decompiled_dirs=()

    for dir in "$WORK_DIR"/*/; do
        [ -d "$dir" ] || continue
        local is_decompiled=false
        for s in "$dir"/smali_classes* "$dir"/smali_*; do
            if [ -d "$s" ]; then
                is_decompiled=true
                break
            fi
        done

        if [ "$is_decompiled" = false ]; then
            if [ -d "$dir/hashes" ] || [ -d "$dir/input" ]; then
                is_decompiled=true
            fi
        fi

        if [ "$is_decompiled" = true ]; then
            decompiled_dirs+=("$(basename "$dir")")
        fi
    done

    local total=${#decompiled_dirs[@]}
    if [ "$total" -eq 0 ]; then
        log_warn "No decompiled folders found in '$WORK_DIR'."
        return 0
    fi

    echo ""
    echo -e "${CYAN}Available decompiled folders in '$WORK_DIR':${NC}"
    for i in "${!decompiled_dirs[@]}"; do
        printf "  [%2d] %s\n" "$((i + 1))" "${decompiled_dirs[$i]}"
    done
    echo ""
    read -rp "Select folder(s) to delete (e.g. 1 3, 1-4, 'all', or 'c' to cancel): " choice

    [[ "$choice" =~ ^[Cc]$ ]] && return 0

    local selected_indices
    selected_indices=$(parse_selection "$total" "$choice")
    if [ -z "$selected_indices" ]; then
        log_warn "No folders selected for deletion."
        return 0
    fi

    for idx in $selected_indices; do
        local folder="${decompiled_dirs[$((idx - 1))]}"
        local target_path="$WORK_DIR/$folder"
        if [ -n "$folder" ] && [ "$folder" != "." ] && [ "$folder" != ".." ] && [ -d "$target_path" ]; then
            log_info "Deleting decompiled folder: $folder..."
            rm -rf "$target_path"
            log_success "Deleted $folder."
        fi
    done

    log_success "Completed deleting selected decompiled folder(s)."
}

change_working_directory() {
    read -rp "Enter directory path [current: $WORK_DIR]: " new_dir
    new_dir="$(echo "$new_dir" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
    new_dir="${new_dir:-.}"
    if [ -d "$new_dir" ]; then
        WORK_DIR="$new_dir"
        log_success "Working directory set to: $(readlink -f "$WORK_DIR" 2>/dev/null || echo "$WORK_DIR")"
    else
        log_error "Directory '$new_dir' does not exist."
    fi
}

set_api_level() {
    read -rp "Enter target API level [current: $API_LEVEL]: " new_api
    new_api="$(echo "$new_api" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
    if [[ "$new_api" =~ ^[0-9]+$ ]]; then
        API_LEVEL="$new_api"
        log_success "API level updated to $API_LEVEL"
    else
        log_error "Invalid input. API level must be numeric."
    fi
}

while true; do
    echo ""
    echo "======================================"
    echo " Android Smali Workflow Tool"
    echo " [Folder: $WORK_DIR | API: $API_LEVEL]"
    echo "======================================"
    echo "1. Install Dependencies"
    echo "2. Unpack (.jar / .apk / .dex)"
    echo "3. Repack (Workspace folders)"
    echo "4. Download DEX & Unpack as smali_classes"
    echo "5. Delete Decompiled Folder(s)"
    echo "6. Change Working Directory"
    echo "7. Zip Recompiled Files & Upload to Gofile"
    echo "8. Set API default"
    echo "0. Exit"
    echo "--------------------------------------"
    read -rp "Select an option [0-8]: " choice || { echo ""; exit 0; }
    choice="${choice%$'\r'}"

    case "$choice" in
        1) install_dependencies ;;
        2) unpack_files ;;
        3) repack_files ;;
        4) download_and_unpack_dex ;;
        5) delete_decompiled_folders ;;
        6) change_working_directory ;;
        7) zip_and_upload ;;
        8) set_api_level ;;
        0) log_info "Exiting."; exit 0 ;;
        *) log_warn "Invalid selection. Please enter 0-8." ;;
    esac
done
