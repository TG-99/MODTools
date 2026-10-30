#!/usr/bin/env bash
set -euo pipefail

# ================= Configuration =================
WORK_DIR="."
CURRENT_ZIP=""
CURRENT_ROM_DIR=""

GROUP_NAME="qti_dynamic_partitions"
# =================================================

# Helper to expand selections like "1 3 5", "1, 3, 5", "1-4", or "all"
parse_selection() {
    local total="$1"
    local raw_input="$2"
    local -a resolved=()

    raw_input="$(echo "$raw_input" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"

    if [[ "$raw_input" =~ ^[Aa][Ll][Ll]$ ]]; then
        for ((i=1; i<=total; i++)); do
            resolved+=("$i")
        done
        echo "${resolved[@]}"
        return 0
    fi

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

    if [ ${#resolved[@]} -gt 0 ]; then
        echo "${resolved[@]}" | tr ' ' '\n' | sort -n -u | tr '\n' ' '
    fi
}

select_workspace() {
    echo "============================================"
    echo "  [9] Select / Change Workspace Directory"
    echo "============================================"

    local -a workspaces=()
    for dir in ./*/; do
        [ -d "$dir" ] || continue
        local base
        base="$(basename "$dir")"
        if [[ "$base" == ".git" ]]; then
            continue
        fi
        workspaces+=("$base")
    done

    local total=${#workspaces[@]}
    local new_dir=""

    if [ "$total" -gt 0 ]; then
        echo "Available folders:"
        for i in "${!workspaces[@]}"; do
            printf "  [%2d] %s\n" "$((i + 1))" "${workspaces[$i]}"
        done
        echo "  [ m] Enter custom directory path manually"
        echo ""
        read -rp "Select workspace folder [1-$total, 'm', or 'c' to cancel] (current: $WORK_DIR): " ws_choice

        if [[ "$ws_choice" =~ ^[Cc]$ ]]; then
            return 0
        fi

        if [[ "$ws_choice" =~ ^[Mm]$ ]]; then
            read -rp "Enter workspace directory path [current: $WORK_DIR]: " custom_dir
            custom_dir="$(echo "$custom_dir" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
            if [ -z "$custom_dir" ]; then
                return 0
            fi
            new_dir="$custom_dir"
        elif [[ "$ws_choice" =~ ^[0-9]+$ ]] && (( ws_choice >= 1 && ws_choice <= total )); then
            new_dir="./${workspaces[$((ws_choice - 1))]}"
        elif [ -n "$ws_choice" ]; then
            new_dir="$(echo "$ws_choice" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
        else
            return 0
        fi
    else
        read -rp "Enter workspace directory path [current: $WORK_DIR, or 'c' to cancel]: " custom_dir
        if [[ "$custom_dir" =~ ^[Cc]$ ]]; then
            return 0
        fi
        custom_dir="$(echo "$custom_dir" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
        if [ -z "$custom_dir" ]; then
            return 0
        fi
        new_dir="$custom_dir"
    fi

    if [ ! -d "$new_dir" ]; then
        read -rp "Directory '$new_dir' does not exist. Create it? [Y/n]: " create_confirm
        if [[ "$create_confirm" =~ ^[Nn]$ ]]; then
            echo "[!] Workspace change cancelled."
            read -rp "Press Enter to return to the menu..."
            return 0
        fi
        mkdir -p "$new_dir"
    fi

    WORK_DIR="$new_dir"
    CURRENT_ZIP=""
    CURRENT_ROM_DIR=""
    echo "[✓] Workspace set to: $(readlink -f "$WORK_DIR" 2>/dev/null || echo "$WORK_DIR")"
    read -rp "Press Enter to return to the menu..."
}

resolve_rom_dir() {
    local required_subdir="$1" # e.g. "RawFiles" or "Payload"

    local -a candidates=()
    shopt -s nullglob
    for d in "$WORK_DIR"/*/; do
        if [ -d "${d}${required_subdir}" ]; then
            candidates+=("${d%/}")
        fi
    done
    shopt -u nullglob

    local count=${#candidates[@]}
    if [ "$count" -eq 0 ]; then
        return 1
    else
        echo "Available ROM folders in '$WORK_DIR':"
        for i in "${!candidates[@]}"; do
            printf "  [%2d] %s\n" "$((i + 1))" "$(basename "${candidates[$i]}")"
        done
        read -rp "Select ROM folder [1-$count, or 'c' to cancel]: " idx
        if [[ "$idx" =~ ^[Cc]$ ]]; then
            return 1
        elif [[ "$idx" =~ ^[0-9]+$ ]] && (( idx >= 1 && idx <= count )); then
            CURRENT_ROM_DIR="${candidates[$((idx - 1))]}"
            return 0
        else
            echo "[!] Invalid selection."
            return 1
        fi
    fi
}

is_valid_lpmake() {
    local bin_path
    bin_path="$(command -v lpmake 2>/dev/null || true)"
    if [ -z "$bin_path" ] || [ ! -f "$bin_path" ]; then
        return 1
    fi
    if grep -q "^404:" "$bin_path" 2>/dev/null; then
        sudo rm -f "$bin_path" 2>/dev/null || rm -f "$bin_path" 2>/dev/null || true
        return 1
    fi
    if lpmake --help &>/dev/null || [ $? -eq 1 ]; then
        if file "$bin_path" 2>/dev/null | grep -qi "text"; then
            sudo rm -f "$bin_path" 2>/dev/null || rm -f "$bin_path" 2>/dev/null || true
            return 1
        fi
        return 0
    fi
    return 1
}

install_dependencies() {
    echo "============================================"
    echo "  [1] Installing Required Tools & Binaries"
    echo "============================================"
    
    # 1. Base packages
    echo "[+] Updating apt repositories and installing base packages..."
    sudo apt update
    sudo apt install -y aria2 unzip zip curl tar git android-sdk-libsparse-utils python3 python3-pip

    # 2. payload-dumper-go
    echo "[+] Checking/Installing payload-dumper-go..."
    if ! command -v payload-dumper-go &>/dev/null; then
        DOWNLOAD_URL=$(curl -s https://api.github.com/repos/ssut/payload-dumper-go/releases/latest \
            | grep "browser_download_url.*linux_amd64.tar.gz" \
            | cut -d '"' -f 4 || true)

        if [ -n "$DOWNLOAD_URL" ]; then
            curl -L -o /tmp/payload-dumper-go.tar.gz "$DOWNLOAD_URL"
            tar -zxvf /tmp/payload-dumper-go.tar.gz -C /tmp payload-dumper-go
            sudo mv /tmp/payload-dumper-go /usr/local/bin/
            sudo chmod +x /usr/local/bin/payload-dumper-go
            rm -f /tmp/payload-dumper-go.tar.gz
            echo "[✓] payload-dumper-go installed to /usr/local/bin/"
        else
            echo "[!] Failed to fetch payload-dumper-go binary. Using pip fallback..."
            pip install --break-system-packages payload_dumper || pip install payload_dumper
        fi
    else
        echo "[✓] payload-dumper-go is already installed."
    fi

    # 3. lpmake check (with built-in Python fallback)
    echo "[+] Checking/Installing lpmake..."
    if ! is_valid_lpmake; then
        sudo apt install -y lpmake 2>/dev/null || true
    fi
    if is_valid_lpmake; then
        echo "[✓] lpmake is installed at $(command -v lpmake)"
    else
        echo "[✓] Built-in Python LP Super packer/unpacker is ready (no external lpmake binary required)."
    fi

    read -rp "Press Enter to return to the menu..."
}

download_ota() {
    echo "============================================"
    echo "  [2] Download OnePlus OTA"
    echo "============================================"
    read -rp "Enter OTA Download URL: " OTA_URL
    if [ -z "$OTA_URL" ]; then
        echo "[!] URL cannot be empty."
        return
    fi

    local url_clean="${OTA_URL%%\?*}"
    url_clean="${url_clean%%#*}"
    local default_name
    default_name="$(basename "$url_clean")"

    read -rp "Enter ROM filename [press Enter to keep '${default_name:-original name}']: " custom_name
    custom_name="$(echo "$custom_name" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"

    mkdir -p "$WORK_DIR"

    echo "[+] Downloading via aria2c to $WORK_DIR..."
    if [ -n "$custom_name" ]; then
        if [[ ! "$custom_name" =~ \.[Zz][Ii][Pp]$ ]]; then
            custom_name="${custom_name}.zip"
        fi
        aria2c -x 16 -s 16 -d "$WORK_DIR" -o "$custom_name" "$OTA_URL"
        CURRENT_ZIP="$WORK_DIR/$custom_name"
    elif [[ "$default_name" =~ \.[Zz][Ii][Pp]$ ]]; then
        aria2c -x 16 -s 16 -d "$WORK_DIR" -o "$default_name" "$OTA_URL"
        CURRENT_ZIP="$WORK_DIR/$default_name"
    else
        aria2c -x 16 -s 16 -d "$WORK_DIR" "$OTA_URL"
        CURRENT_ZIP="$(ls -t "$WORK_DIR"/*.zip 2>/dev/null | head -n1 || true)"
    fi

    echo "[✓] Download complete: ${CURRENT_ZIP:-$WORK_DIR}"
    read -rp "Press Enter to return to the menu..."
}

unpack_rom_zip() {
    echo "============================================"
    echo "  [3] Unpack ROM ZIP"
    echo "============================================"

    local -a selected_zips=()
    local -a zips=()

    shopt -s nullglob
    for z in "$WORK_DIR"/*; do
        if [ -f "$z" ] && [[ "$z" =~ \.[Zz][Ii][Pp]$ ]]; then
            zips+=("$z")
        fi
    done
    shopt -u nullglob

    local count=${#zips[@]}
    if [ "$count" -gt 0 ]; then
        echo "Available ROM ZIPs in '$WORK_DIR':"
        for i in "${!zips[@]}"; do
            printf "  [%2d] %s\n" "$((i + 1))" "$(basename "${zips[$i]}")"
        done
        echo "  [ m] Enter path to local ROM ZIP manually"
        echo ""
        read -rp "Select ROM ZIP(s) to unpack [1-$count, 'all', 'm', or 'c' to cancel]: " z_choice

        if [[ "$z_choice" =~ ^[Cc]$ ]]; then
            return 0
        elif [[ "$z_choice" =~ ^[Mm]$ ]]; then
            read -rp "Enter path to local ROM ZIP: " local_zip
            if [ -n "$local_zip" ] && [ -f "$local_zip" ]; then
                selected_zips+=("$local_zip")
            else
                echo "[!] File not found. Returning."
                return 0
            fi
        else
            local selected_indices
            selected_indices="$(parse_selection "$count" "$z_choice")"
            if [ -n "$selected_indices" ]; then
                for idx in $selected_indices; do
                    selected_zips+=("${zips[$((idx - 1))]}")
                done
            else
                echo "[!] Invalid selection."
                read -rp "Press Enter to return to the menu..."
                return 0
            fi
        fi
    else
        echo "[!] No ROM .zip found in $WORK_DIR."
        read -rp "Enter path to local ROM ZIP (or press Enter to cancel): " local_zip
        if [ -n "$local_zip" ] && [ -f "$local_zip" ]; then
            selected_zips+=("$local_zip")
        else
            echo "[!] File not found. Returning."
            return 0
        fi
    fi

    for selected_zip in "${selected_zips[@]}"; do
        local rom_filename
        rom_filename="$(basename "$selected_zip")"
        local rom_name="${rom_filename%.[Zz][Ii][Pp]}"

        CURRENT_ROM_DIR="$WORK_DIR/$rom_name"
        local raw_dir="$CURRENT_ROM_DIR/RawFiles"
        mkdir -p "$raw_dir"

        echo "[+] Extracting '$rom_filename' to '$raw_dir'..."
        unzip -o "$selected_zip" -d "$raw_dir"
        echo "[✓] Extraction finished. RawFiles are ready in: $raw_dir"
    done

    read -rp "Press Enter to return to the menu..."
}

unpack_payload() {
    echo "============================================"
    echo "  [4] Unpack payload.bin Images"
    echo "============================================"

    if ! command -v payload-dumper-go &>/dev/null; then
        echo "[!] Error: payload-dumper-go not found in PATH. Please run Option 1 first."
        read -rp "Press Enter to return..."
        return
    fi

    if ! resolve_rom_dir "RawFiles"; then
        echo "[!] No 'RawFiles' folder found in $WORK_DIR. Please run Option 3 first."
        read -rp "Press Enter to return..."
        return
    fi

    local raw_dir="$CURRENT_ROM_DIR/RawFiles"
    local payload_dir="$CURRENT_ROM_DIR/Payload"
    local payload_file="$raw_dir/payload.bin"

    if [ ! -f "$payload_file" ]; then
        payload_file="$(find "$raw_dir" -name "payload.bin" -type f 2>/dev/null | head -n1 || true)"
    fi

    if [ -z "$payload_file" ] || [ ! -f "$payload_file" ]; then
        echo "[!] payload.bin not found in '$raw_dir'. Please run Option 3 first."
        read -rp "Press Enter to return..."
        return
    fi

    mkdir -p "$payload_dir"

    echo "Target ROM Folder: $CURRENT_ROM_DIR"
    echo "[*] Reading partition list from payload.bin..."

    local -a part_names=()
    local -a part_labels=()

    local raw_list
    raw_list="$(payload-dumper-go -l "$payload_file" 2>/dev/null | sed -n '/Found partitions:/,$p' | tail -n +2 || true)"

    if [ -n "$raw_list" ]; then
        while IFS= read -r entry; do
            entry="$(echo "$entry" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
            if [ -z "$entry" ]; then
                continue
            fi
            local pname
            pname="$(echo "$entry" | awk '{print $1}')"
            if [[ "$pname" =~ ^[a-zA-Z0-9_-]+$ ]]; then
                part_names+=("$pname")
                part_labels+=("$entry")
            fi
        done < <(echo "$raw_list" | tr ',' '\n')
    fi

    local total=${#part_names[@]}
    if [ "$total" -gt 0 ]; then
        echo ""
        echo "Available partitions in payload.bin:"
        for i in "${!part_labels[@]}"; do
            printf "  [%2d] %s\n" "$((i + 1))" "${part_labels[$i]}"
        done
        echo ""
        read -rp "Select partition(s) to extract (e.g. 1 3, 1-4, 'all', or 'c' to cancel): " choice

        if [[ "$choice" =~ ^[Cc]$ ]]; then
            return 0
        fi

        if [ -z "$choice" ] || [[ "$choice" =~ ^[Aa][Ll][Ll]$ ]]; then
            echo "[+] Dumping ALL partitions..."
            payload-dumper-go -o "$payload_dir" "$payload_file"
        else
            local selected_indices
            selected_indices="$(parse_selection "$total" "$choice")"
            if [ -n "$selected_indices" ]; then
                local -a chosen_parts=()
                for idx in $selected_indices; do
                    chosen_parts+=("${part_names[$((idx - 1))]}")
                done
                local part_csv
                part_csv="$(IFS=,; echo "${chosen_parts[*]}")"
                echo "[+] Dumping selected partition(s): $part_csv"
                payload-dumper-go -p "$part_csv" -o "$payload_dir" "$payload_file"
            else
                echo "[!] No valid partitions selected."
                read -rp "Press Enter to return to the menu..."
                return 0
            fi
        fi
    else
        echo "[!] Could not parse partition list automatically."
        read -rp "Enter partition names separated by space (or press Enter for ALL): " user_parts
        if [ -z "$user_parts" ]; then
            echo "[+] Dumping ALL partitions..."
            payload-dumper-go -o "$payload_dir" "$payload_file"
        else
            local part_csv
            part_csv="$(echo "$user_parts" | tr ' ' ',')"
            echo "[+] Dumping selected partition(s): $part_csv"
            payload-dumper-go -p "$part_csv" -o "$payload_dir" "$payload_file"
        fi
    fi

    echo "[✓] Partition images extracted to: $payload_dir"
    read -rp "Press Enter to return to the menu..."
}

pack_super_img() {
    echo "============================================"
    echo "  [6] Pack as super.img"
    echo "============================================"

    local -a img_dirs=()
    shopt -s nullglob
    for d in "$WORK_DIR"/*/; do
        for sub in "Payload" "SuperUnpacked" "Super_Unpacked"; do
            if [ -d "${d}${sub}" ]; then
                img_dirs+=("${d}${sub}")
            fi
        done
    done
    if [ -d "$WORK_DIR/Super_Unpacked" ]; then
        img_dirs+=("$WORK_DIR/Super_Unpacked")
    fi
    shopt -u nullglob

    local count=${#img_dirs[@]}
    if [ "$count" -eq 0 ]; then
        echo "[!] No 'Payload' or 'SuperUnpacked' folder found in $WORK_DIR."
        read -rp "Press Enter to return..."
        return
    fi

    echo "Available image folders in '$WORK_DIR':"
    for i in "${!img_dirs[@]}"; do
        printf "  [%2d] %s\n" "$((i + 1))" "${img_dirs[$i]#"$WORK_DIR/"}"
    done
    read -rp "Select source image folder [1-$count, or 'c' to cancel]: " idx
    if [[ "$idx" =~ ^[Cc]$ ]]; then
        return 0
    elif ! [[ "$idx" =~ ^[0-9]+$ ]] || (( idx < 1 || idx > count )); then
        echo "[!] Invalid selection."
        read -rp "Press Enter to return..."
        return 1
    fi

    local payload_dir="${img_dirs[$((idx - 1))]}"
    CURRENT_ROM_DIR="$(dirname "$payload_dir")"
    local raw_dir="$CURRENT_ROM_DIR/RawFiles"
    local out_dir="$WORK_DIR/Output"
    mkdir -p "$out_dir"
    local super_out="$out_dir/super.img"

    shopt -s nullglob
    FOUND_IMGS=("$payload_dir"/*.img)
    shopt -u nullglob

    if [ ${#FOUND_IMGS[@]} -eq 0 ]; then
        echo "[!] No .img files found in '$payload_dir'. Run Option 4 first."
        read -rp "Press Enter to return..."
        return
    fi

    INFO_FILE="$raw_dir/dynamic_partitions_info.txt"
    if [ ! -f "$INFO_FILE" ]; then
        INFO_FILE="$(find "$raw_dir" -name "dynamic_partitions_info.txt" -type f 2>/dev/null | head -n1 || true)"
    fi

    if [ -n "$INFO_FILE" ] && [ -f "$INFO_FILE" ]; then
        PARSED_GROUP=$(grep -E "^super_.*_group_size=" "$INFO_FILE" | head -n1 | sed -E 's/^super_(.*)_group_size=.*/\1/' | tr -d '\r' || true)
        [ -n "$PARSED_GROUP" ] && GROUP_NAME="${PARSED_GROUP}"
    fi

    TOTAL_SIZE=0
    local -a BASE_PARTS=()
    local -a IMG_PATHS=()
    local -a IMG_SIZES=()

    echo "[+] Dynamically assembling partitions found in '$payload_dir':"
    for img in "${FOUND_IMGS[@]}"; do
        part_filename=$(basename "$img")
        part_name="${part_filename%.img}"

        if [[ "$part_name" =~ ^(boot|init_boot|vendor_boot|dtbo|recovery|super|vbmeta|vbmeta_system|vbmeta_vendor)$ ]]; then
            echo "  [-] Skipping non-super image: $part_filename"
            continue
        fi

        local base_part="${part_name%_a}"
        base_part="${base_part%_b}"

        IMG_SIZE=$(stat -c%s "$img")
        if [ "$IMG_SIZE" -eq 0 ]; then
            continue
        fi
        TOTAL_SIZE=$((TOTAL_SIZE + IMG_SIZE))

        echo "  [+] Adding partition: ${base_part}_a (${IMG_SIZE} bytes) + ${base_part}_b (0 bytes)"
        BASE_PARTS+=("$base_part")
        IMG_PATHS+=("$img")
        IMG_SIZES+=("$IMG_SIZE")
    done

    echo "------------------------------------------------------------"
    echo "  Combined Partitions Size: $TOTAL_SIZE bytes"
    echo "------------------------------------------------------------"
    local input_super_size=""
    read -rp "Enter Target Super Size in bytes (e.g. 16886267904 or 16G, or 'c' to cancel): " input_super_size
    input_super_size="$(echo "$input_super_size" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"

    if [[ "$input_super_size" =~ ^[Cc]$ ]] || [ -z "$input_super_size" ]; then
        echo "[!] Cancelled."
        read -rp "Press Enter to return to the menu..."
        return 0
    fi

    local SUPER_SIZE=""
    if [[ "$input_super_size" =~ ^([0-9]+)[Gg][Bb]?$ ]]; then
        SUPER_SIZE=$(( ${BASH_REMATCH[1]} * 1073741824 ))
    elif [[ "$input_super_size" =~ ^([0-9]+)[Mm][Bb]?$ ]]; then
        SUPER_SIZE=$(( ${BASH_REMATCH[1]} * 1048576 ))
    elif [[ "$input_super_size" =~ ^[0-9]+$ ]]; then
        SUPER_SIZE="$input_super_size"
    else
        echo "[!] Error: Invalid Super Size '$input_super_size'."
        read -rp "Press Enter to return..."
        return 1
    fi

    local GROUP_MAX_SIZE=$((SUPER_SIZE - 4194304))
    if [ "$GROUP_MAX_SIZE" -le 0 ]; then
        GROUP_MAX_SIZE="$SUPER_SIZE"
    fi

    local group_base="${GROUP_NAME%_a}"
    group_base="${group_base%_b}"

    echo "  -> Target Super Size : $SUPER_SIZE bytes"
    echo "  -> Dynamic Group A   : ${group_base}_a (Max: $GROUP_MAX_SIZE bytes)"
    echo "  -> Dynamic Group B   : ${group_base}_b (Max: $GROUP_MAX_SIZE bytes)"

    if [ "$TOTAL_SIZE" -gt "$GROUP_MAX_SIZE" ]; then
        echo "[!] Error: Combined image size ($TOTAL_SIZE bytes) exceeds max group size ($GROUP_MAX_SIZE bytes)!"
        read -rp "Press Enter to return..."
        return
    fi

    local -a PART_ARGS=()
    local -a PY_PART_ARGS=()
    for i in "${!BASE_PARTS[@]}"; do
        local bpart="${BASE_PARTS[$i]}"
        local ipath="${IMG_PATHS[$i]}"
        local isize="${IMG_SIZES[$i]}"
        PART_ARGS+=(
            --partition "${bpart}_a:readonly:${isize}:${group_base}_a"
            --image "${bpart}_a=$ipath"
        )
        PY_PART_ARGS+=("${bpart}=$ipath")
    done
    for i in "${!BASE_PARTS[@]}"; do
        local bpart="${BASE_PARTS[$i]}"
        PART_ARGS+=(
            --partition "${bpart}_b:readonly:0:${group_base}_b"
        )
    done

    LPMAKE_ARGS=(
        --metadata-size 65536
        --super-name super
        --metadata-slots 3
        --virtual-ab
        --device super:"$SUPER_SIZE"
        --group "${group_base}_a":"$GROUP_MAX_SIZE"
        --group "${group_base}_b":"$GROUP_MAX_SIZE"
        --sparse
        --output "$super_out"
        "${PART_ARGS[@]}"
    )

    if is_valid_lpmake; then
        echo "[+] Running lpmake to compile sparse super.img..."
        lpmake "${LPMAKE_ARGS[@]}"
    else
        echo "[+] Packing sparse super.img using built-in LP packer..."
        lp_super_helper pack "$super_out" "$SUPER_SIZE" "$group_base" "${PY_PART_ARGS[@]}"
    fi

    if [ -s "$super_out" ]; then
        echo "[✓] super.img generated successfully at: $super_out"
        read -rp "Do you want to delete the source images folder '$payload_dir'? [y/N]: " del_choice
        if [[ "$del_choice" =~ ^[Yy]$ ]]; then
            rm -rf "$payload_dir"
            echo "[✓] Deleted '$payload_dir'."
        else
            echo "[*] Kept '$payload_dir'."
        fi
    else
        echo "[!] Error: Failed to generate '$super_out'."
    fi
    read -rp "Press Enter to return to the menu..."
}

SELECTED_SUPER_IMG=""

select_super_img() {
    SELECTED_SUPER_IMG=""
    local -a super_files=()

    while IFS= read -r -d '' f; do
        super_files+=("$f")
    done < <(find "$WORK_DIR" -maxdepth 3 -type f -iname "*super*.img" -print0 2>/dev/null || true)

    local count=${#super_files[@]}
    if [ "$count" -gt 0 ]; then
        echo "Available super.img files in '$WORK_DIR':"
        for i in "${!super_files[@]}"; do
            printf "  [%2d] %s\n" "$((i + 1))" "${super_files[$i]}"
        done
        echo "  [ m] Enter path to super.img manually"
        echo ""
        read -rp "Select super.img [1-$count, 'm', or 'c' to cancel]: " s_choice

        if [[ "$s_choice" =~ ^[Cc]$ ]]; then
            return 1
        elif [[ "$s_choice" =~ ^[Mm]$ ]]; then
            read -rp "Enter path to super.img: " custom_super
            if [ -n "$custom_super" ] && [ -f "$custom_super" ]; then
                SELECTED_SUPER_IMG="$custom_super"
                return 0
            else
                echo "[!] File not found."
                return 1
            fi
        elif [[ "$s_choice" =~ ^[0-9]+$ ]] && (( s_choice >= 1 && s_choice <= count )); then
            SELECTED_SUPER_IMG="${super_files[$((s_choice - 1))]}"
            return 0
        else
            echo "[!] Invalid selection."
            return 1
        fi
    else
        echo "[!] No *super*.img found in $WORK_DIR."
        read -rp "Enter path to super.img (or press Enter to cancel): " custom_super
        if [ -n "$custom_super" ] && [ -f "$custom_super" ]; then
            SELECTED_SUPER_IMG="$custom_super"
            return 0
        else
            echo "[!] File not found."
            return 1
        fi
    fi
}

lp_super_helper() {
    python3 - "$@" << 'PYEOF'
import bisect
import hashlib
import os
import struct
import sys

SPARSE_HEADER_MAGIC = 0xED26FF3A
CHUNK_TYPE_RAW = 0xCAC1
CHUNK_TYPE_FILL = 0xCAC2
CHUNK_TYPE_DONT_CARE = 0xCAC3
CHUNK_TYPE_CRC32 = 0xCAC4

LP_METADATA_GEOMETRY_MAGIC = 0x616C4467
LP_METADATA_HEADER_MAGIC = 0x414C5030
LP_PARTITION_RESERVED_BYTES = 4096
LP_METADATA_GEOMETRY_SIZE = 4096
LP_SECTOR_SIZE = 512
LP_TARGET_TYPE_LINEAR = 0


class SuperImageReader:
    def __init__(self, path):
        self.path = path
        self.file_size = os.path.getsize(path)
        self.fp = open(path, "rb")
        self.is_sparse = False
        self.blk_sz = 4096
        self.total_blks = 0
        self.total_chunks = 0
        self.virtual_size = self.file_size
        self.chunk_starts = []
        self.chunks = []
        self._init_format()

    def _init_format(self):
        hdr = self.fp.read(28)
        if len(hdr) < 28:
            return
        magic, major, minor, file_hdr_sz, chunk_hdr_sz, blk_sz, total_blks, total_chunks, _ = struct.unpack("<I4H4I", hdr)
        if magic != SPARSE_HEADER_MAGIC:
            return
        self.is_sparse = True
        self.blk_sz = blk_sz
        self.total_blks = total_blks
        self.total_chunks = total_chunks
        self.virtual_size = total_blks * blk_sz

        self.fp.seek(file_hdr_sz)
        virt_offset = 0
        for _ in range(total_chunks):
            chdr = self.fp.read(chunk_hdr_sz)
            if len(chdr) < 12:
                break
            chunk_type, _, chunk_sz, total_sz = struct.unpack("<2H2I", chdr[:12])
            data_sz = total_sz - chunk_hdr_sz
            data_pos = self.fp.tell()
            v_len = chunk_sz * blk_sz

            if chunk_type == CHUNK_TYPE_RAW:
                self.chunk_starts.append(virt_offset)
                self.chunks.append((virt_offset, virt_offset + v_len, CHUNK_TYPE_RAW, data_pos, None))
                virt_offset += v_len
            elif chunk_type == CHUNK_TYPE_FILL:
                fill_val = self.fp.read(4) if data_sz >= 4 else b"\x00\x00\x00\x00"
                self.chunk_starts.append(virt_offset)
                self.chunks.append((virt_offset, virt_offset + v_len, CHUNK_TYPE_FILL, 0, fill_val))
                virt_offset += v_len
            elif chunk_type == CHUNK_TYPE_DONT_CARE:
                self.chunk_starts.append(virt_offset)
                self.chunks.append((virt_offset, virt_offset + v_len, CHUNK_TYPE_DONT_CARE, 0, None))
                virt_offset += v_len
            elif chunk_type == CHUNK_TYPE_CRC32:
                pass
            self.fp.seek(data_pos + data_sz)

    def read_at(self, offset, size):
        if not self.is_sparse:
            self.fp.seek(offset)
            return self.fp.read(size)

        out = bytearray()
        rem = size
        cur = offset
        while rem > 0:
            idx = bisect.bisect_right(self.chunk_starts, cur) - 1
            if idx < 0 or idx >= len(self.chunks):
                out.extend(b"\x00" * rem)
                break
            v_start, v_end, c_type, d_pos, fill_val = self.chunks[idx]
            if cur >= v_end:
                out.extend(b"\x00" * rem)
                break
            take = min(rem, v_end - cur)
            rel = cur - v_start
            if c_type == CHUNK_TYPE_RAW:
                self.fp.seek(d_pos + rel)
                out.extend(self.fp.read(take))
            elif c_type == CHUNK_TYPE_FILL:
                pattern = fill_val * ((take // 4) + 2)
                start_mod = rel % 4
                out.extend(pattern[start_mod:start_mod + take])
            else:
                out.extend(b"\x00" * take)
            cur += take
            rem -= take
        return bytes(out)

    def parse_lp_metadata(self):
        # Try offset LP_PARTITION_RESERVED_BYTES (4096) first, then 0
        for base_off in (LP_PARTITION_RESERVED_BYTES, 0):
            geom_raw = self.read_at(base_off, 52)
            if len(geom_raw) < 52:
                continue
            g_magic, g_size, g_csum, meta_max_size, slot_count, block_size = struct.unpack("<II32sIII", geom_raw)
            if g_magic == LP_METADATA_GEOMETRY_MAGIC:
                break
        else:
            raise ValueError("Valid Android LP Metadata Geometry not found in image.")

        hdr_base = base_off + LP_METADATA_GEOMETRY_SIZE * 2
        hdr_raw = self.read_at(hdr_base, 256)
        h_magic, major, minor, h_size, h_csum, t_size, t_csum = struct.unpack("<IHH I 32s I 32s", hdr_raw[:80])
        if h_magic != LP_METADATA_HEADER_MAGIC:
            raise ValueError("Valid Android LP Metadata Header not found in image.")

        part_desc = struct.unpack("<III", hdr_raw[80:92])
        ext_desc = struct.unpack("<III", hdr_raw[92:104])
        grp_desc = struct.unpack("<III", hdr_raw[104:116])
        bdev_desc = struct.unpack("<III", hdr_raw[116:128])

        tables_base = hdr_base + h_size
        tables_raw = self.read_at(tables_base, t_size)

        def read_table(desc):
            off, count, entry_sz = desc
            items = []
            for i in range(count):
                pos = off + i * entry_sz
                items.append(tables_raw[pos:pos + entry_sz])
            return items

        groups = []
        for raw in read_table(grp_desc):
            name, flags, max_size = struct.unpack("<36sIQ", raw[:48])
            groups.append({
                "name": name.split(b"\x00", 1)[0].decode("utf-8", errors="replace"),
                "flags": flags,
                "maximum_size": max_size,
            })

        extents = []
        for raw in read_table(ext_desc):
            num_sec, t_type, t_data, t_src = struct.unpack("<QIQI", raw[:24])
            extents.append({
                "num_sectors": num_sec,
                "target_type": t_type,
                "target_data": t_data,
                "target_source": t_src,
            })

        partitions = []
        for raw in read_table(part_desc):
            name, attrs, first_ext, num_ext, grp_idx = struct.unpack("<36sIIII", raw[:52])
            p_name = name.split(b"\x00", 1)[0].decode("utf-8", errors="replace")
            p_exts = extents[first_ext:first_ext + num_ext]
            total_sectors = sum(e["num_sectors"] for e in p_exts)
            partitions.append({
                "name": p_name,
                "attributes": attrs,
                "first_extent_index": first_ext,
                "num_extents": num_ext,
                "group_index": grp_idx,
                "group_name": groups[grp_idx]["name"] if grp_idx < len(groups) else "unknown",
                "size_bytes": total_sectors * LP_SECTOR_SIZE,
                "extents": p_exts,
            })

        block_devices = []
        for raw in read_table(bdev_desc):
            first_sec, align, align_off, sz, pname, flags = struct.unpack("<QIIQ36sI", raw[:64])
            block_devices.append({
                "first_logical_sector": first_sec,
                "alignment": align,
                "alignment_offset": align_off,
                "size": sz,
                "partition_name": pname.split(b"\x00", 1)[0].decode("utf-8", errors="replace"),
                "flags": flags,
            })

        return {
            "geometry": {
                "metadata_max_size": meta_max_size,
                "metadata_slot_count": slot_count,
                "logical_block_size": block_size,
            },
            "header": {
                "major_version": major,
                "minor_version": minor,
                "header_size": h_size,
                "tables_size": t_size,
            },
            "block_devices": block_devices,
            "groups": groups,
            "partitions": partitions,
        }


def fmt_bytes(b):
    if b >= 1024 ** 3:
        return f"{b} bytes ({b / (1024 ** 3):.2f} GiB)"
    elif b >= 1024 ** 2:
        return f"{b} bytes ({b / (1024 ** 2):.2f} MiB)"
    elif b >= 1024:
        return f"{b} bytes ({b / 1024:.2f} KiB)"
    return f"{b} bytes"


def pack_sparse_super(out_path, super_size, group_base, part_specs):
    blk_sz = 4096
    alignment = 1048576
    first_logical_offset = 1048576
    max_raw_chunk = 64 * 1024 * 1024
    group_max_size = super_size - 4194304 if super_size > 4194304 else super_size

    readers = []
    part_entries = []
    ext_entries = []

    cur_offset = first_logical_offset
    for spec in part_specs:
        if "=" not in spec:
            continue
        base_name, p_path = spec.split("=", 1)
        if base_name.endswith("_a") or base_name.endswith("_b"):
            base_name = base_name[:-2]
        r = SuperImageReader(p_path)
        orig_sz = r.virtual_size
        aligned_sz = ((orig_sz + blk_sz - 1) // blk_sz) * blk_sz
        start_off = cur_offset
        cur_offset += aligned_sz
        readers.append((base_name, r, start_off, orig_sz, aligned_sz))

    total_alloc = cur_offset - first_logical_offset
    if total_alloc > group_max_size or cur_offset > super_size:
        raise ValueError(f"Partitions require {total_alloc} bytes, exceeding max group size {group_max_size} bytes")

    # Slot A partitions (in group 1: <group_base>_a)
    for i, (base_name, _, start_off, _, aligned_sz) in enumerate(readers):
        p_name_a = f"{base_name}_a"
        num_ext = 1 if aligned_sz > 0 else 0
        part_entries.append(struct.pack(
            "<36sIIII",
            p_name_a.encode("utf-8")[:36].ljust(36, b"\x00"),
            1,
            len(ext_entries) if num_ext else 0,
            num_ext,
            1
        ))
        if num_ext:
            ext_entries.append(struct.pack(
                "<QIQI",
                aligned_sz // LP_SECTOR_SIZE,
                LP_TARGET_TYPE_LINEAR,
                start_off // LP_SECTOR_SIZE,
                0
            ))

    # Slot B partitions (in group 2: <group_base>_b, 0 bytes)
    for base_name, _, _, _, _ in readers:
        p_name_b = f"{base_name}_b"
        part_entries.append(struct.pack(
            "<36sIIII",
            p_name_b.encode("utf-8")[:36].ljust(36, b"\x00"),
            1,
            0,
            0,
            2
        ))

    grp_a_name = f"{group_base}_a"
    grp_b_name = f"{group_base}_b"
    grp_entries = [
        struct.pack("<36sIQ", b"default".ljust(36, b"\x00"), 0, 0),
        struct.pack("<36sIQ", grp_a_name.encode("utf-8")[:36].ljust(36, b"\x00"), 0, group_max_size),
        struct.pack("<36sIQ", grp_b_name.encode("utf-8")[:36].ljust(36, b"\x00"), 0, group_max_size),
    ]
    bdev_entries = [
        struct.pack(
            "<QIIQ36sI",
            first_logical_offset // LP_SECTOR_SIZE,
            alignment,
            0,
            super_size,
            b"super".ljust(36, b"\x00"),
            0
        )
    ]

    part_blob = b"".join(part_entries)
    ext_blob = b"".join(ext_entries)
    grp_blob = b"".join(grp_entries)
    bdev_blob = b"".join(bdev_entries)
    tables_blob = part_blob + ext_blob + grp_blob + bdev_blob
    tables_csum = hashlib.sha256(tables_blob).digest()

    p_off = 0
    e_off = len(part_blob)
    g_off = e_off + len(ext_blob)
    b_off = g_off + len(grp_blob)

    desc_blob = struct.pack(
        "<IIIIIIIIIIII",
        p_off, len(part_entries), 52,
        e_off, len(ext_entries), 24,
        g_off, len(grp_entries), 48,
        b_off, len(bdev_entries), 64,
    )
    v10_2_ext = struct.pack("<I124s", 1, b"\x00" * 124)
    hdr_zero = struct.pack(
        "<IHHI32sI32s",
        LP_METADATA_HEADER_MAGIC, 10, 2, 256, b"\x00" * 32, len(tables_blob), tables_csum
    ) + desc_blob + v10_2_ext
    hdr_csum = hashlib.sha256(hdr_zero).digest()
    hdr_blob = struct.pack(
        "<IHHI32sI32s",
        LP_METADATA_HEADER_MAGIC, 10, 2, 256, hdr_csum, len(tables_blob), tables_csum
    ) + desc_blob + v10_2_ext

    slot_blob = (hdr_blob + tables_blob).ljust(65536, b"\x00")

    geom_zero = struct.pack("<II32sIII", LP_METADATA_GEOMETRY_MAGIC, 52, b"\x00" * 32, 65536, 3, blk_sz)
    geom_csum = hashlib.sha256(geom_zero).digest()
    geom_blob = struct.pack("<II32sIII", LP_METADATA_GEOMETRY_MAGIC, 52, geom_csum, 65536, 3, blk_sz).ljust(4096, b"\x00")

    meta_region = bytearray(first_logical_offset)
    meta_region[4096:8192] = geom_blob
    meta_region[8192:12288] = geom_blob
    for s in range(6):
        s_start = 12288 + s * 65536
        meta_region[s_start:s_start + 65536] = slot_blob

    # Count sparse chunks
    total_chunks = 1  # meta_region RAW chunk
    cur_virt = first_logical_offset
    for _, _, start_off, _, aligned_sz in readers:
        if start_off > cur_virt:
            total_chunks += 1
            cur_virt = start_off
        rem = aligned_sz
        while rem > 0:
            step = min(rem, max_raw_chunk)
            total_chunks += 1
            rem -= step
        cur_virt = start_off + aligned_sz
    if super_size > cur_virt:
        total_chunks += 1

    total_blks = super_size // blk_sz
    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    with open(out_path, "wb") as out_f:
        out_f.write(struct.pack("<I4H4I", SPARSE_HEADER_MAGIC, 1, 0, 28, 12, blk_sz, total_blks, total_chunks, 0))

        # Write metadata region chunk
        meta_blks = len(meta_region) // blk_sz
        out_f.write(struct.pack("<2H2I", CHUNK_TYPE_RAW, 0, meta_blks, 12 + len(meta_region)))
        out_f.write(meta_region)

        cur_virt = first_logical_offset
        buf_sz = 4 * 1024 * 1024
        for p_name, r, start_off, orig_sz, aligned_sz in readers:
            if start_off > cur_virt:
                gap_blks = (start_off - cur_virt) // blk_sz
                out_f.write(struct.pack("<2H2I", CHUNK_TYPE_DONT_CARE, 0, gap_blks, 12))
                cur_virt = start_off

            print(f"  [>] Writing {p_name} ({fmt_bytes(orig_sz)})...")
            rem = aligned_sz
            pos = 0
            while rem > 0:
                chunk_bytes = min(rem, max_raw_chunk)
                chunk_blks = chunk_bytes // blk_sz
                out_f.write(struct.pack("<2H2I", CHUNK_TYPE_RAW, 0, chunk_blks, 12 + chunk_bytes))

                sub_rem = chunk_bytes
                while sub_rem > 0:
                    step = min(sub_rem, buf_sz)
                    if pos < orig_sz:
                        avail = min(step, orig_sz - pos)
                        data = r.read_at(pos, avail)
                        if len(data) < step:
                            data += b"\x00" * (step - len(data))
                    else:
                        data = b"\x00" * step
                    out_f.write(data)
                    pos += step
                    sub_rem -= step

                rem -= chunk_bytes
            cur_virt = start_off + aligned_sz

        if super_size > cur_virt:
            tail_blks = (super_size - cur_virt) // blk_sz
            out_f.write(struct.pack("<2H2I", CHUNK_TYPE_DONT_CARE, 0, tail_blks, 12))


def main():
    mode = sys.argv[1]
    img_path = sys.argv[2]

    if mode == "pack":
        super_size = int(sys.argv[3])
        group_name = sys.argv[4]
        part_specs = sys.argv[5:]
        pack_sparse_super(img_path, super_size, group_name, part_specs)
        return

    reader = SuperImageReader(img_path)
    meta = reader.parse_lp_metadata()

    if mode == "info":
        print("------------------------------------------------------------")
        print(f"  File Path          : {img_path}")
        print(f"  Image Format       : {'Android Sparse Image' if reader.is_sparse else 'Raw Image'}")
        print(f"  File Size on Disk  : {fmt_bytes(reader.file_size)}")
        print(f"  Logical Image Size : {fmt_bytes(reader.virtual_size)}")
        print("------------------------------------------------------------")
        g = meta["geometry"]
        h = meta["header"]
        print(f"  LP Metadata Version: {h['major_version']}.{h['minor_version']}")
        print(f"  Metadata Max Size  : {g['metadata_max_size']} bytes")
        print(f"  Metadata Slots     : {g['metadata_slot_count']}")
        print(f"  Logical Block Size : {g['logical_block_size']} bytes")
        print("------------------------------------------------------------")
        print("  [Block Devices]")
        for bd in meta["block_devices"]:
            print(f"    - Name             : {bd['partition_name']}")
            print(f"      Super Size       : {fmt_bytes(bd['size'])}")
            print(f"      Alignment        : {bd['alignment']} bytes (offset: {bd['alignment_offset']})")
            print(f"      First Sector     : {bd['first_logical_sector']} ({bd['first_logical_sector'] * 512} bytes)")
        print("------------------------------------------------------------")
        print("  [Dynamic Partition Groups]")
        for grp in meta["groups"]:
            flag_str = "SLOT_SUFFIXED" if (grp["flags"] & 1) else "NONE"
            print(f"    - Group Name       : {grp['name']}")
            print(f"      Maximum Size     : {fmt_bytes(grp['maximum_size'])}")
            print(f"      Flags            : {grp['flags']} ({flag_str})")
        print("------------------------------------------------------------")
        print("  [Logical Partitions]")
        total_used = 0
        for p in meta["partitions"]:
            total_used += p["size_bytes"]
            attr_str = "readonly" if (p["attributes"] & 1) else "read-write"
            print(f"    - {p['name']:<22} | Size: {fmt_bytes(p['size_bytes']):<28} | Group: {p['group_name']} ({attr_str})")
        print("------------------------------------------------------------")
        super_total = meta["block_devices"][0]["size"] if meta["block_devices"] else reader.virtual_size
        free_space = max(0, super_total - total_used)
        print(f"  Total Allocated    : {fmt_bytes(total_used)}")
        print(f"  Remaining Free     : {fmt_bytes(free_space)}")
        print("------------------------------------------------------------")

    elif mode == "list":
        for p in meta["partitions"]:
            if p["size_bytes"] > 0:
                mb = p["size_bytes"] / (1024 * 1024)
                print(f"{p['name']}|{p['name']} ({mb:.2f} MiB) [group: {p['group_name']}]")

    elif mode == "extract":
        out_dir = sys.argv[3]
        selected = set(sys.argv[4].split(",")) if len(sys.argv) > 4 and sys.argv[4] else None
        os.makedirs(out_dir, exist_ok=True)
        buf_size = 4 * 1024 * 1024
        for p in meta["partitions"]:
            if p["size_bytes"] == 0:
                continue
            if selected and p["name"] not in selected:
                continue
            out_path = os.path.join(out_dir, f"{p['name']}.img")
            print(f"[+] Extracting {p['name']}.img ({fmt_bytes(p['size_bytes'])})...")
            with open(out_path, "wb") as out_f:
                for ext in p["extents"]:
                    byte_len = ext["num_sectors"] * LP_SECTOR_SIZE
                    if ext["target_type"] == LP_TARGET_TYPE_LINEAR:
                        start_off = ext["target_data"] * LP_SECTOR_SIZE
                        rem = byte_len
                        cur = start_off
                        while rem > 0:
                            step = min(rem, buf_size)
                            out_f.write(reader.read_at(cur, step))
                            cur += step
                            rem -= step
                    else:
                        rem = byte_len
                        zeros = b"\x00" * min(rem, buf_size)
                        while rem > 0:
                            step = min(rem, buf_size)
                            out_f.write(zeros[:step])
                            rem -= step


if __name__ == "__main__":
    main()
PYEOF
}

view_super_properties() {
    echo "============================================"
    echo "  [7] View super.img Properties & Metadata"
    echo "============================================"

    if ! select_super_img; then
        read -rp "Press Enter to return to the menu..."
        return
    fi

    echo ""
    lp_super_helper info "$SELECTED_SUPER_IMG"
    echo ""
    read -rp "Press Enter to return to the menu..."
}

unpack_super_img() {
    echo "============================================"
    echo "  [6] Unpack super.img"
    echo "============================================"

    if ! select_super_img; then
        read -rp "Press Enter to return to the menu..."
        return
    fi

    local super_dir
    super_dir="$(dirname "$SELECTED_SUPER_IMG")"
    local unpack_dir="$super_dir/Super_Unpacked"

    echo "[*] Reading partition table from '$SELECTED_SUPER_IMG'..."
    local -a part_names=()
    local -a part_labels=()

    while IFS='|' read -r pname plabel; do
        if [ -n "$pname" ]; then
            part_names+=("$pname")
            part_labels+=("$plabel")
        fi
    done < <(lp_super_helper list "$SELECTED_SUPER_IMG")

    local total=${#part_names[@]}
    if [ "$total" -eq 0 ]; then
        echo "[!] No non-empty partitions found in '$SELECTED_SUPER_IMG'."
        read -rp "Press Enter to return to the menu..."
        return
    fi

    echo ""
    echo "Available partitions in $(basename "$SELECTED_SUPER_IMG"):"
    for i in "${!part_labels[@]}"; do
        printf "  [%2d] %s\n" "$((i + 1))" "${part_labels[$i]}"
    done
    echo ""
    read -rp "Select partition(s) to unpack (e.g. 1 3, 1-4, 'all', or 'c' to cancel): " choice

    if [[ "$choice" =~ ^[Cc]$ ]]; then
        return 0
    fi

    local part_csv=""
    if [ -n "$choice" ] && [[ ! "$choice" =~ ^[Aa][Ll][Ll]$ ]]; then
        local selected_indices
        selected_indices="$(parse_selection "$total" "$choice")"
        if [ -z "$selected_indices" ]; then
            echo "[!] No valid partitions selected."
            read -rp "Press Enter to return to the menu..."
            return 0
        fi
        local -a chosen_parts=()
        for idx in $selected_indices; do
            chosen_parts+=("${part_names[$((idx - 1))]}")
        done
        part_csv="$(IFS=,; echo "${chosen_parts[*]}")"
    fi

    mkdir -p "$unpack_dir"
    lp_super_helper extract "$SELECTED_SUPER_IMG" "$unpack_dir" "$part_csv"

    echo "[✓] Partition images unpacked to: $unpack_dir"
    read -rp "Press Enter to return to the menu..."
}

clone_super_flasher_template() {
    echo "============================================"
    echo "  [1] Clone Super Flasher Template"
    echo "============================================"

    if ! command -v git &>/dev/null; then
        echo "[!] git is not installed. Installing git..."
        sudo apt update && sudo apt install -y git
    fi

    read -rp "Enter Super Flasher Template GitHub URL (or 'c' to cancel): " repo_url
    repo_url="$(echo "$repo_url" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"

    if [[ "$repo_url" =~ ^[Cc]$ ]] || [ -z "$repo_url" ]; then
        return 0
    fi

    # Strip /tree/<branch> if a web branch URL was pasted
    local url_branch=""
    if [[ "$repo_url" =~ ^(https?://github\.com/[^/]+/[^/]+)/tree/([^/]+)$ ]]; then
        repo_url="${BASH_REMATCH[1]}"
        url_branch="${BASH_REMATCH[2]}"
    fi

    local clone_url="$repo_url"
    echo "[*] Fetching available branches from repository..."
    local ls_out=""
    if ! ls_out="$(git ls-remote --heads "$clone_url" 2>/dev/null)"; then
        echo "[!] Could not access repository (may be private)."
        read -rp "Enter GitHub Personal Access Token (PAT) [or 'c' to cancel]: " gh_pat
        gh_pat="$(echo "$gh_pat" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
        if [[ "$gh_pat" =~ ^[Cc]$ ]] || [ -z "$gh_pat" ]; then
            return 1
        fi
        clone_url="${repo_url/https:\/\/github.com\//https:\/\/${gh_pat}@github.com\/}"
        ls_out="$(git ls-remote --heads "$clone_url" 2>/dev/null || true)"
    fi

    local -a branches=()
    if [ -n "$ls_out" ]; then
        while IFS= read -r line; do
            local bname="${line#*refs/heads/}"
            if [ -n "$bname" ] && [ "$bname" != "$line" ]; then
                branches+=("$bname")
            fi
        done <<< "$ls_out"
    fi

    local selected_branch="$url_branch"
    local b_count=${#branches[@]}
    if [ "$b_count" -gt 0 ]; then
        echo ""
        echo "Available branches:"
        for i in "${!branches[@]}"; do
            printf "  [%2d] %s\n" "$((i + 1))" "${branches[$i]}"
        done
        echo ""
        read -rp "Select branch [1-$b_count, branch name, Enter for default${url_branch:+ ($url_branch)}, or 'c' to cancel]: " b_choice
        b_choice="$(echo "$b_choice" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"

        if [[ "$b_choice" =~ ^[Cc]$ ]]; then
            return 0
        elif [[ "$b_choice" =~ ^[0-9]+$ ]] && (( b_choice >= 1 && b_choice <= b_count )); then
            selected_branch="${branches[$((b_choice - 1))]}"
        elif [ -n "$b_choice" ]; then
            selected_branch="$b_choice"
        fi
    else
        read -rp "Enter branch name [press Enter for default${url_branch:+ ($url_branch)}, or 'c' to cancel]: " b_choice
        b_choice="$(echo "$b_choice" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
        if [[ "$b_choice" =~ ^[Cc]$ ]]; then
            return 0
        elif [ -n "$b_choice" ]; then
            selected_branch="$b_choice"
        fi
    fi

    local target_dir="$WORK_DIR/Super Flasher Template"
    if [ -d "$target_dir" ]; then
        read -rp "Directory '$target_dir' already exists. Overwrite it? [y/N]: " ow_choice
        if [[ "$ow_choice" =~ ^[Yy]$ ]]; then
            rm -rf "$target_dir"
        else
            echo "[!] Clone cancelled."
            read -rp "Press Enter to return..."
            return 0
        fi
    fi

    mkdir -p "$WORK_DIR"
    local -a branch_args=()
    if [ -n "$selected_branch" ]; then
        branch_args=(-b "$selected_branch")
        echo "[+] Cloning branch '$selected_branch' into '$target_dir'..."
    else
        echo "[+] Cloning default branch into '$target_dir'..."
    fi

    git clone "${branch_args[@]}" "$clone_url" "$target_dir"

    mkdir -p "$target_dir/OOS_FILES_HERE" "$target_dir/SuperUnpacked"
    echo "[✓] Super Flasher Template cloned to: $target_dir"
    read -rp "Press Enter to return..."
}

move_to_super_flasher_template() {
    echo "============================================"
    echo "  [2] Move Payload Images to Template"
    echo "============================================"

    if ! resolve_rom_dir "Payload"; then
        echo "[!] No 'Payload' folder found in $WORK_DIR. Please run Option 4 first."
        read -rp "Press Enter to return..."
        return
    fi

    local payload_dir="$CURRENT_ROM_DIR/Payload"
    local tpl_dir="$WORK_DIR/Super Flasher Template"

    if [ ! -d "$tpl_dir" ]; then
        local -a tpl_candidates=()
        shopt -s nullglob
        for d in "$WORK_DIR"/*/; do
            if [ -d "${d}OOS_FILES_HERE" ] || [ -d "${d}SuperUnpacked" ]; then
                tpl_candidates+=("${d%/}")
            fi
        done
        shopt -u nullglob

        if [ ${#tpl_candidates[@]} -eq 1 ]; then
            tpl_dir="${tpl_candidates[0]}"
        elif [ ${#tpl_candidates[@]} -gt 1 ]; then
            echo "Available Template folders in '$WORK_DIR':"
            for i in "${!tpl_candidates[@]}"; do
                printf "  [%2d] %s\n" "$((i + 1))" "$(basename "${tpl_candidates[$i]}")"
            done
            read -rp "Select Template folder [1-${#tpl_candidates[@]}]: " t_idx
            if [[ "$t_idx" =~ ^[0-9]+$ ]] && (( t_idx >= 1 && t_idx <= ${#tpl_candidates[@]} )); then
                tpl_dir="${tpl_candidates[$((t_idx - 1))]}"
            else
                echo "[!] Invalid selection."
                read -rp "Press Enter to return..."
                return
            fi
        fi
    fi

    local oos_dest="$tpl_dir/OOS_FILES_HERE"
    local super_dest="$tpl_dir/SuperUnpacked"
    mkdir -p "$oos_dest" "$super_dest"

    local -a oos_imgs=(
        abl.img aop.img aop_config.img bluetooth.img boot.img cpucp.img cpucp_dtb.img
        dcp.img devcfg.img dsp.img dtbo.img engineering_cdt.img featenabler.img
        hyp.img hyp_ac_config.img imagefv.img init_boot.img keymaster.img modem.img
        multiimgoem.img multiimgqti.img oplus_sec.img pdp.img pdp_cdb.img pvmfw.img
        qtvm_dtbo.img qupfw.img recovery.img secretkeeper.img shrm.img soccp.img
        soccp_dcd.img soccp_debug.img splash.img spuservice.img tme_config.img
        tme_fw.img tme_seq_patch.img tz.img tz_ac_config.img tz_qti_config.img
        uefi.img uefisecapp.img vbmeta.img vbmeta_system.img vbmeta_vendor.img
        vendor_boot.img vm-bootsys.img xbl.img xbl_ac_config.img xbl_config.img
        xbl_ramdump.img
    )

    local -a super_imgs=(
        my_bigball_a.img my_carrier_a.img my_company_a.img my_engineering_a.img
        my_heytap_a.img my_manifest_a.img my_preload_a.img my_product_a.img
        my_region_a.img my_stock_a.img odm_a.img product_a.img system_a.img
        system_dlkm_a.img system_dlkm_oki_a.img system_ext_a.img vendor_a.img
        vendor_dlkm_a.img
    )

    local oos_count=0
    local -a missing_oos=()
    echo "[+] Moving firmware/boot images from '$payload_dir' to '$oos_dest'..."
    for img in "${oos_imgs[@]}"; do
        if [ -f "$payload_dir/$img" ]; then
            mv -f "$payload_dir/$img" "$oos_dest/$img"
            echo "  [->] Moved $img -> OOS_FILES_HERE/$img"
            oos_count=$((oos_count + 1))
        else
            echo "  [!] WARNING: Missing firmware/boot image: $img"
            missing_oos+=("$img")
        fi
    done

    local super_count=0
    local -a missing_super=()
    echo "[+] Moving super partition images from '$payload_dir' to '$super_dest'..."
    for s_img in "${super_imgs[@]}"; do
        local plain_img="${s_img%_a.img}.img"
        if [ -f "$payload_dir/$s_img" ]; then
            mv -f "$payload_dir/$s_img" "$super_dest/$s_img"
            echo "  [->] Moved $s_img -> SuperUnpacked/$s_img"
            super_count=$((super_count + 1))
        elif [ -f "$payload_dir/$plain_img" ]; then
            mv -f "$payload_dir/$plain_img" "$super_dest/$s_img"
            echo "  [->] Moved $plain_img -> SuperUnpacked/$s_img"
            super_count=$((super_count + 1))
        else
            echo "  [!] WARNING: Missing super partition image: $s_img"
            missing_super+=("$s_img")
        fi
    done

    echo "------------------------------------------------------------"
    echo "[✓] Moved $oos_count / ${#oos_imgs[@]} firmware/boot image(s) to: $oos_dest"
    if [ ${#missing_oos[@]} -gt 0 ]; then
        echo "[!] WARNING: ${#missing_oos[@]} firmware/boot image(s) missing:"
        echo "    ${missing_oos[*]}"
    fi
    echo "[✓] Moved $super_count / ${#super_imgs[@]} super partition image(s) to: $super_dest"
    if [ ${#missing_super[@]} -gt 0 ]; then
        echo "[!] WARNING: ${#missing_super[@]} super partition image(s) missing:"
        echo "    ${missing_super[*]}"
    fi
    echo "------------------------------------------------------------"
    read -rp "Press Enter to return..."
}

repack_super_flasher_super() {
    echo "============================================"
    echo "  [3] Repack Images into super.img"
    echo "============================================"

    local tpl_dir="$WORK_DIR/Super Flasher Template"
    if [ ! -d "$tpl_dir/SuperUnpacked" ]; then
        local -a tpl_candidates=()
        shopt -s nullglob
        for d in "$WORK_DIR"/*/; do
            if [ -d "${d}SuperUnpacked" ]; then
                tpl_candidates+=("${d%/}")
            fi
        done
        shopt -u nullglob

        if [ ${#tpl_candidates[@]} -eq 1 ]; then
            tpl_dir="${tpl_candidates[0]}"
        elif [ ${#tpl_candidates[@]} -gt 1 ]; then
            echo "Available Template folders in '$WORK_DIR':"
            for i in "${!tpl_candidates[@]}"; do
                printf "  [%2d] %s\n" "$((i + 1))" "$(basename "${tpl_candidates[$i]}")"
            done
            read -rp "Select Template folder [1-${#tpl_candidates[@]}]: " t_idx
            if [[ "$t_idx" =~ ^[0-9]+$ ]] && (( t_idx >= 1 && t_idx <= ${#tpl_candidates[@]} )); then
                tpl_dir="${tpl_candidates[$((t_idx - 1))]}"
            else
                echo "[!] Invalid selection."
                read -rp "Press Enter to return..."
                return
            fi
        else
            echo "[!] 'SuperUnpacked' folder not found in '$tpl_dir'. Run Option 2 first."
            read -rp "Press Enter to return..."
            return
        fi
    fi

    local super_unpacked_dir="$tpl_dir/SuperUnpacked"
    local super_out="$tpl_dir/super.img"

    shopt -s nullglob
    local -a found_imgs=("$super_unpacked_dir"/*.img)
    shopt -u nullglob

    if [ ${#found_imgs[@]} -eq 0 ]; then
        echo "[!] No .img files found in '$super_unpacked_dir'."
        read -rp "Press Enter to return..."
        return
    fi

    local total_size=0
    local -a base_parts=()
    local -a img_paths=()
    local -a img_sizes=()

    echo "[+] Dynamically assembling partitions found in '$super_unpacked_dir':"
    for img in "${found_imgs[@]}"; do
        local part_filename
        part_filename="$(basename "$img")"
        local part_name="${part_filename%.img}"

        if [[ "$part_name" =~ ^(boot|init_boot|vendor_boot|dtbo|recovery|super|vbmeta|vbmeta_system|vbmeta_vendor)$ ]]; then
            echo "  [-] Skipping non-super image: $part_filename"
            continue
        fi

        local base_part="${part_name%_a}"
        base_part="${base_part%_b}"

        local img_size
        img_size="$(stat -c%s "$img")"
        if [ "$img_size" -eq 0 ]; then
            continue
        fi
        total_size=$((total_size + img_size))

        echo "  [+] Adding partition: ${base_part}_a (${img_size} bytes) + ${base_part}_b (0 bytes)"
        base_parts+=("$base_part")
        img_paths+=("$img")
        img_sizes+=("$img_size")
    done

    echo "------------------------------------------------------------"
    echo "  Combined Partitions Size: $total_size bytes"
    echo "------------------------------------------------------------"
    local input_super_size=""
    read -rp "Enter Target Super Size in bytes (e.g. 16886267904 or 16G, or 'c' to cancel): " input_super_size
    input_super_size="$(echo "$input_super_size" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"

    if [[ "$input_super_size" =~ ^[Cc]$ ]] || [ -z "$input_super_size" ]; then
        echo "[!] Cancelled."
        read -rp "Press Enter to return..."
        return 0
    fi

    local super_size=""
    if [[ "$input_super_size" =~ ^([0-9]+)[Gg][Bb]?$ ]]; then
        super_size=$(( ${BASH_REMATCH[1]} * 1073741824 ))
    elif [[ "$input_super_size" =~ ^([0-9]+)[Mm][Bb]?$ ]]; then
        super_size=$(( ${BASH_REMATCH[1]} * 1048576 ))
    elif [[ "$input_super_size" =~ ^[0-9]+$ ]]; then
        super_size="$input_super_size"
    else
        echo "[!] Error: Invalid Super Size '$input_super_size'."
        read -rp "Press Enter to return..."
        return 1
    fi

    local group_max_size=$((super_size - 4194304))
    if [ "$group_max_size" -le 0 ]; then
        group_max_size="$super_size"
    fi

    local group_base="${GROUP_NAME%_a}"
    group_base="${group_base%_b}"

    echo "  -> Target Super Size : $super_size bytes"
    echo "  -> Dynamic Group A   : ${group_base}_a (Max: $group_max_size bytes)"
    echo "  -> Dynamic Group B   : ${group_base}_b (Max: $group_max_size bytes)"

    if [ "$total_size" -gt "$group_max_size" ]; then
        echo "[!] Error: Combined image size ($total_size bytes) exceeds max group size ($group_max_size bytes)!"
        read -rp "Press Enter to return..."
        return
    fi

    local -a part_args=()
    local -a py_part_args=()
    for i in "${!base_parts[@]}"; do
        local bpart="${base_parts[$i]}"
        local ipath="${img_paths[$i]}"
        local isize="${img_sizes[$i]}"
        part_args+=(
            --partition "${bpart}_a:readonly:${isize}:${group_base}_a"
            --image "${bpart}_a=$ipath"
        )
        py_part_args+=("${bpart}=$ipath")
    done
    for i in "${!base_parts[@]}"; do
        local bpart="${base_parts[$i]}"
        part_args+=(
            --partition "${bpart}_b:readonly:0:${group_base}_b"
        )
    done

    local -a lpmake_args=(
        --metadata-size 65536
        --super-name super
        --metadata-slots 3
        --virtual-ab
        --device super:"$super_size"
        --group "${group_base}_a":"$group_max_size"
        --group "${group_base}_b":"$group_max_size"
        --sparse
        --output "$super_out"
        "${part_args[@]}"
    )

    if is_valid_lpmake; then
        echo "[+] Running lpmake to compile sparse super.img..."
        lpmake "${lpmake_args[@]}"
    else
        echo "[+] Packing sparse super.img using built-in LP packer..."
        lp_super_helper pack "$super_out" "$super_size" "$group_base" "${py_part_args[@]}"
    fi

    if [ -s "$super_out" ]; then
        echo "[✓] super.img generated successfully at: $super_out"
        read -rp "Do you want to delete the source images folder '$super_unpacked_dir'? [y/N]: " del_choice
        if [[ "$del_choice" =~ ^[Yy]$ ]]; then
            rm -rf "$super_unpacked_dir"
            echo "[✓] Deleted '$super_unpacked_dir'."
        else
            echo "[*] Kept '$super_unpacked_dir'."
        fi
    else
        echo "[!] Error: Failed to generate '$super_out'. Keeping '$super_unpacked_dir'."
    fi

    read -rp "Press Enter to return..."
}

get_custom_odm_img() {
    echo "============================================"
    echo "  [4] Get Custom odm.img"
    echo "============================================"

    local tpl_dir="$WORK_DIR/Super Flasher Template"
    if [ ! -d "$tpl_dir" ]; then
        local -a tpl_candidates=()
        shopt -s nullglob
        for d in "$WORK_DIR"/*/; do
            if [ -d "${d}OOS_FILES_HERE" ] || [ -d "${d}SuperUnpacked" ]; then
                tpl_candidates+=("${d%/}")
            fi
        done
        shopt -u nullglob

        if [ ${#tpl_candidates[@]} -eq 1 ]; then
            tpl_dir="${tpl_candidates[0]}"
        elif [ ${#tpl_candidates[@]} -gt 1 ]; then
            echo "Available Template folders in '$WORK_DIR':"
            for i in "${!tpl_candidates[@]}"; do
                printf "  [%2d] %s\n" "$((i + 1))" "$(basename "${tpl_candidates[$i]}")"
            done
            read -rp "Select Template folder [1-${#tpl_candidates[@]}]: " t_idx
            if [[ "$t_idx" =~ ^[0-9]+$ ]] && (( t_idx >= 1 && t_idx <= ${#tpl_candidates[@]} )); then
                tpl_dir="${tpl_candidates[$((t_idx - 1))]}"
            else
                echo "[!] Invalid selection."
                read -rp "Press Enter to return..."
                return
            fi
        fi
    fi

    local super_dest="$tpl_dir/SuperUnpacked"
    mkdir -p "$super_dest"

    local -a rom_folders=()
    shopt -s nullglob
    for d in "$WORK_DIR"/*/; do
        local d_clean="${d%/}"
        if [ "$d_clean" = "$tpl_dir" ]; then
            continue
        fi
        local base_name
        base_name="$(basename "$d_clean")"
        if [[ "$base_name" == ".git" || "$base_name" == "Output" ]]; then
            continue
        fi
        rom_folders+=("$d_clean")
    done
    shopt -u nullglob

    local count=${#rom_folders[@]}
    if [ "$count" -eq 0 ]; then
        echo "[!] No ROM folders found in '$WORK_DIR'."
        read -rp "Press Enter to return..."
        return 1
    fi

    echo "Available ROM folders in '$WORK_DIR':"
    for i in "${!rom_folders[@]}"; do
        printf "  [%2d] %s\n" "$((i + 1))" "$(basename "${rom_folders[$i]}")"
    done
    echo ""
    read -rp "Select ROM folder [1-$count, or 'c' to cancel]: " r_choice

    if [[ "$r_choice" =~ ^[Cc]$ ]]; then
        return 0
    elif ! [[ "$r_choice" =~ ^[0-9]+$ ]] || (( r_choice < 1 || r_choice > count )); then
        echo "[!] Invalid selection."
        read -rp "Press Enter to return..."
        return 1
    fi

    local chosen_rom_dir="${rom_folders[$((r_choice - 1))]}"
    local selected_odm=""

    for cand in "$chosen_rom_dir/Payload/odm_a.img" "$chosen_rom_dir/Payload/odm.img" "$chosen_rom_dir/Super_Unpacked/odm_a.img" "$chosen_rom_dir/Super_Unpacked/odm.img" "$chosen_rom_dir/odm_a.img" "$chosen_rom_dir/odm.img"; do
        if [ -f "$cand" ]; then
            selected_odm="$cand"
            break
        fi
    done

    if [ -z "$selected_odm" ]; then
        echo "[!] WARNING: odm.img / odm_a.img not found in '$chosen_rom_dir/Payload'."
        read -rp "Press Enter to return..."
        return 1
    fi

    echo "[+] Moving '$selected_odm' -> '$super_dest/odm_a.img'..."
    mv -f "$selected_odm" "$super_dest/odm_a.img"
    echo "[✓] Custom odm_a.img placed in: $super_dest/odm_a.img"
    read -rp "Press Enter to return..."
}

zip_super_flasher_template() {
    echo "============================================"
    echo "  [5] Zip Super Flasher Template"
    echo "============================================"

    if ! command -v zip &>/dev/null; then
        echo "[!] 'zip' is not installed. Installing zip..."
        sudo apt update && sudo apt install -y zip
    fi

    local tpl_dir="$WORK_DIR/Super Flasher Template"
    if [ ! -d "$tpl_dir" ]; then
        local -a tpl_candidates=()
        shopt -s nullglob
        for d in "$WORK_DIR"/*/; do
            if [ -d "${d}OOS_FILES_HERE" ] || [ -f "${d}super.img" ]; then
                tpl_candidates+=("${d%/}")
            fi
        done
        shopt -u nullglob

        if [ ${#tpl_candidates[@]} -eq 1 ]; then
            tpl_dir="${tpl_candidates[0]}"
        elif [ ${#tpl_candidates[@]} -gt 1 ]; then
            echo "Available Template folders in '$WORK_DIR':"
            for i in "${!tpl_candidates[@]}"; do
                printf "  [%2d] %s\n" "$((i + 1))" "$(basename "${tpl_candidates[$i]}")"
            done
            read -rp "Select Template folder [1-${#tpl_candidates[@]}]: " t_idx
            if [[ "$t_idx" =~ ^[0-9]+$ ]] && (( t_idx >= 1 && t_idx <= ${#tpl_candidates[@]} )); then
                tpl_dir="${tpl_candidates[$((t_idx - 1))]}"
            else
                echo "[!] Invalid selection."
                read -rp "Press Enter to return..."
                return
            fi
        else
            echo "[!] Super Flasher Template folder not found in '$WORK_DIR'."
            read -rp "Press Enter to return..."
            return
        fi
    fi

    local default_zip="Super_Flasher_Template.zip"
    read -rp "Enter desired ZIP filename [press Enter for '$default_zip', or 'c' to cancel]: " custom_zip
    custom_zip="$(echo "$custom_zip" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"

    if [[ "$custom_zip" =~ ^[Cc]$ ]]; then
        return 0
    fi

    local final_zip_name="${custom_zip:-$default_zip}"
    if [[ ! "$final_zip_name" =~ \.[Zz][Ii][Pp]$ ]]; then
        final_zip_name="${final_zip_name}.zip"
    fi

    local work_abs
    work_abs="$(cd "$WORK_DIR" && pwd)"
    local out_zip_path="$work_abs/$final_zip_name"

    echo "[+] Creating ZIP archive: $out_zip_path"
    (
        cd "$tpl_dir"
        zip -r "$out_zip_path" . -x ".git/*" ".git"
    )

    echo "[✓] Super Flasher ZIP created at: $WORK_DIR/$final_zip_name"
    read -rp "Press Enter to return..."
}

super_flasher_patch_menu() {
    while true; do
        clear
        echo "=============================================="
        echo "              Super Flasher Patch             "
        echo "       [Workspace: $WORK_DIR]"
        echo "=============================================="
        echo " 1) Clone Super Flasher Template from GitHub"
        echo " 2) Move Payload Images to Super Flasher Template"
        echo " 3) Repack Images into super.img"
        echo " 4) Get Custom odm.img"
        echo " 5) Zip Super Flasher Template"
        echo " 0) Back to Main Menu"
        echo "=============================================="
        read -rp "Select an option [0-5]: " sf_choice

        case "$sf_choice" in
            1) clone_super_flasher_template ;;
            2) move_to_super_flasher_template ;;
            3) repack_super_flasher_super ;;
            4) get_custom_odm_img ;;
            5) zip_super_flasher_template ;;
            0) return 0 ;;
            *)
                echo "Invalid selection."
                sleep 1
                ;;
        esac
    done
}

standalone_super_menu() {
    while true; do
        clear
        echo "=============================================="
        echo "          Standalone super.img Options        "
        echo "       [Workspace: $WORK_DIR]"
        echo "=============================================="
        echo " 1) Unpack super.img (One / Multiple / All)"
        echo " 2) Pack Extracted Images into super.img"
        echo " 3) View super.img Properties & Metadata"
        echo " 0) Back to Main Menu"
        echo "=============================================="
        read -rp "Select an option [0-3]: " ss_choice

        case "$ss_choice" in
            1) unpack_super_img ;;
            2) pack_super_img ;;
            3) view_super_properties ;;
            0) return 0 ;;
            *)
                echo "Invalid selection."
                sleep 1
                ;;
        esac
    done
}

# ================= Interactive Menu Loop =================
while true; do
    clear
    echo "=============================================="
    echo "       OnePlus / ColorOS Super Pack Tool      "
    echo "       [Workspace: $WORK_DIR]"
    echo "=============================================="
    echo " 1) Install Required Tools & Dependencies"
    echo " 2) Download OTA ROM (.zip)"
    echo " 3) Unpack ROM ZIP (Extract Rom Files)"
    echo " 4) Unpack payload.bin (Manual or All images)"
    echo " 5) Super Flasher Patch"
    echo " 6) Standalone super.img Options"
    echo " 7) Run Entire Pipeline"
    echo " 8) Select / Change Workspace Directory"
    echo " 0) Exit"
    echo "=============================================="
    read -rp "Select an option [0-8]: " choice

    case "$choice" in
        1) install_dependencies ;;
        2) download_ota ;;
        3) unpack_rom_zip ;;
        4) unpack_payload ;;
        5) super_flasher_patch_menu ;;
        6) standalone_super_menu ;;
        7)
            install_dependencies
            download_ota
            unpack_rom_zip
            unpack_payload
            pack_super_img
            ;;
        8) select_workspace ;;
        0)
            echo "Exiting."
            exit 0
            ;;
        *)
            echo "Invalid selection."
            sleep 1
            ;;
    esac
done