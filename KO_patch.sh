#!/bin/bash
# =============================================================================
# KO_patch.sh - Kaorios Android Framework, Services, Settings & SystemUI Patcher
# =============================================================================
# Adapted from the design structure of dsv_patch.sh & URT.sh
#
# References:
#   Kaorios Toolbox (V2.0.3+)
#   - Disable Secure Flag (standalone, SystemProperties):
#     persist.sys.disable_secure_flag (default: true)
#     DevicePolicyCacheImpl / WindowState / WindowStateAnimator / WindowManagerService
#   - OTA Update Availability:
#     Lcom/oplus/settings/feature/deviceinfo/controller/OtaUpdateController; -> getAvailabilityStatus
#   - Status Bar Network Speed Interval:
#     Lcom/oplus/systemui/statusbar/phone/netspeed/OplusNetworkSpeedControllerExImpl; -> updateNetworkSpeed
#   - Google Photos Unlimited (PixelXLSpoof):
#     Landroid/app/ActivityThread; -> handleBindApplication (PixelXLSpoof.init)
#     Landroid/app/ApplicationPackageManager; -> hasSystemFeature (PixelXLSpoof.shouldSpoofFeature)
#     Landroid/os/Build; & Landroid/os/Build$VERSION; -> non-final spoofed fields
#   - Play Integrity Fix (OemPorts10T-PIF):
#     Landroid/app/Instrumentation; -> newApplication (OemPorts10TUtils.onNewApplication)
#     Landroid/security/KeyStore2; -> deleteKey, getKeyEntry (OemPorts10TUtils.onDeleteKey/onGetKeyEntry)
#     Landroid/security/KeyStoreSecurityLevel; -> generateKey (OemPorts10TUtils.genCertificate)
#
#   - Modded Settings Menu (Settings.apk res/):
#     res/xml/top_level_settings_oplus.xml -> BlackTape Tweaks (com.macan.settings.MacanModsMain)
#
# Usage:
#   ./KO_patch.sh [options] [patches]
#
# Directories:
#   --framework, -f <path>   Path to decompiled framework.jar directory
#   --services, -s <path>    Path to decompiled services.jar directory
#   --settings, -st <path>   Path to decompiled Settings (settings.apk) directory
#   --systemui, -ui <path>   Path to decompiled SystemUI (MiuiSystemUI) directory
#   --work-dir, -w <path>    Working directory for auto-detection (default: .)
#
# Patch Selection:
#   --pif, -pf               1. Play Integrity Fix (framework.jar)
#   --gphotos-unlimited, -gp 2. Google Photos Unlimited (framework.jar)
#   --secure-flag, -sf       3. Disable Secure Flag (services.jar)
#   --ota-update, -ou        4. OTA Update Availability (settings.apk)
#   --modded-menu, -mm       5. Modded Settings Menu (settings.apk res/)
#   --speed-interval, -si    6. Network Speed Interval (systemui.apk)
#   --dsv                    Run dsv_patch.sh (framework + services)
#   --dsv-lite               Run dsv_patch_lite.sh (framework + services)
#
# Options:
#   --force                  Force re-patch even if already patched
#   --interactive, -i        Force interactive menu mode
#   --help, -h               Show this help message
#
# Requirements:
#   - bash (or any POSIX-compatible shell)
#   - find, awk, sed, grep (standard Unix tools)
# =============================================================================

# Preserve original script directory before CRLF guard re-execs from temp copy
if [[ -z "$_KO_SCRIPT_DIR" ]]; then
    _KO_SCRIPT_DIR="$(cd "$(dirname "$0")" 2>/dev/null && pwd)"
    export _KO_SCRIPT_DIR
fi

# CRLF guard: execute from an LF-clean temp copy if needed, and clean up on exit
if [[ -z "$_PATCH_LF" ]]; then
    _TMPDIR="${TMPDIR:-${TEMP:-${TMP:-/tmp}}}"
    _TMP=$(mktemp "${_TMPDIR}/patch_XXXX.sh" 2>/dev/null || echo "${_TMPDIR}/patch_$$.sh")
    awk '{gsub(/\r/,""); print}' "$0" > "$_TMP" && {
        export _PATCH_LF=1
        bash "$_TMP" "$@"
        _RET=$?
        rm -f "$_TMP"
        exit $_RET
    }
    rm -f "$_TMP"
    exit 1
fi

SCRIPT_DIR="${_KO_SCRIPT_DIR:-$(cd "$(dirname "$0")" 2>/dev/null && pwd)}"

# Color codes
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m'

# Logging helpers
log_info()            { printf "\033[0;36m[INFO]\033[0m             %s\n" "$*" | tr -d '\r'; }
log_ok()              { printf "\033[0;32m[PATCH]\033[0m            %s\n" "$*" | tr -d '\r'; }
log_already_patched() {
    local msg="$*"
    msg="${msg#Already patched in }"
    msg="${msg#Already patched: }"
    printf "\033[0;35m[ALREADY PATCHED]\033[0m %s\n" "$msg" | tr -d '\r';
}
log_already()         { log_already_patched "$@"; }
log_skip()            { printf "\033[1;33m[SKIP]\033[0m             %s\n" "$*" | tr -d '\r'; }
log_warn()            { printf "\033[1;33m[WARN]\033[0m             %s\n" "$*" | tr -d '\r'; }
log_error()           { printf "\033[0;31m[ERROR]\033[0m            %s\n" "$*" | tr -d '\r'; }
log_success()         { printf "\033[0;32m[SUCCESS]\033[0m          %s\n" "$*" | tr -d '\r'; }

# Statistics
PATCHED_COUNT=0
ALREADY_COUNT=0
SKIPPED_COUNT=0

reset_stats() {
    PATCHED_COUNT=0
    ALREADY_COUNT=0
    SKIPPED_COUNT=0
}

# =============================================================================
# Helper: Selection parser (expands "1 2", "1,2", "1-4", or "all")
# =============================================================================
parse_selection() {
    local total="$1" input="$2"
    local -a res=()
    input="$(echo "$input" | tr ',' ' ')"
    if [[ "$input" =~ ^[[:space:]]*[Aa][Ll][Ll][[:space:]]*$ ]]; then
        for ((i=1; i<=total; i++)); do res+=("$i"); done
        echo "${res[*]}"
        return 0
    fi
    for token in $input; do
        if [[ "$token" =~ ^([0-9]+)-([0-9]+)$ ]]; then
            local s="${BASH_REMATCH[1]}" e="${BASH_REMATCH[2]}"
            (( s > e )) && { local t=$s; s=$e; e=$t; }
            for ((i=s; i<=e; i++)); do
                (( i >= 1 && i <= total )) && res+=("$i")
            done
        elif [[ "$token" =~ ^[0-9]+$ ]] && (( token >= 1 && token <= total )); then
            res+=("$token")
        fi
    done
    [ ${#res[@]} -gt 0 ] && printf '%s\n' "${res[@]}" | sort -n -u | tr '\n' ' '
}

# =============================================================================
# Helper: find a smali file by filename (stops at first match for speed)
# =============================================================================
find_smali() {
    local base_dir="$1" filename="$2"
    find "$base_dir" -type f -name "$filename" -print -quit 2>/dev/null || \
        find "$base_dir" -type f -name "$filename" 2>/dev/null | head -n 1
}

# =============================================================================
# Helper: find a smali file by relative path suffix (e.g. android/os/Build.smali)
# =============================================================================
find_smali_path() {
    local base_dir="$1" rel_path="$2"
    find "$base_dir" -type f -path "*/$rel_path" -print -quit 2>/dev/null || \
        find "$base_dir" -type f -path "*/$rel_path" 2>/dev/null | head -n 1
}

# =============================================================================
# Workspace & Directory Auto-Detection
# Alphabetical order: framework -> services -> settings -> systemui
# Supports directory paths containing spaces.
# =============================================================================
find_candidate_dirs() {
    local target_type="$1"
    local sig_file="" name_pat=""

    case "$target_type" in
        framework) name_pat="[Ff]ramework"; sig_file="ActivityThread.smali" ;;
        services)  name_pat="[Ss]ervice";   sig_file="WindowState.smali" ;;
        settings)  name_pat="[Ss]etting";   sig_file="OtaUpdateController.smali"; alt_sig="top_level_settings_oplus.xml" ;;
        systemui)  name_pat="[Ss]ystem[Uu][Ii]"; sig_file="OplusNetworkSpeedControllerExImpl.smali" ;;
    esac

    local base_wd="${WORK_DIR%/}"
    [[ -z "$base_wd" ]] && base_wd="/"

    local -a roots=()
    local root
    while IFS= read -r root; do
        [[ -n "$root" ]] && roots+=("$root")
    done < <(
        find "$base_wd" -mindepth 1 -maxdepth 5 -type d \( \
            -name ".git" -prune -o \
            \( -name "smali" -o -name "smali_classes*" -o -name "classes" -o -name "classes[0-9]*" -o -name "apkeditor" -o -name "res" \) -prune -print \
        \) 2>/dev/null | while IFS= read -r smali_d; do
            dirname "$smali_d"
        done | sort -u
    )

    local dir bname
    for dir in "${roots[@]}"; do
        bname="$(basename "$dir")"
        if [[ "$bname" =~ $name_pat ]]; then
            echo "$dir"
            continue
        fi
        if [[ -n "$sig_file" && -n "$(find_smali "$dir" "$sig_file")" ]]; then
            echo "$dir"
        elif [[ -n "${alt_sig:-}" && -n "$(find_smali "$dir" "$alt_sig")" ]]; then
            echo "$dir"
        fi
    done | sort -u
}

select_directory() {
    local target_type="$1" label="$2"
    local candidates=()

    while IFS= read -r line; do
        [[ -n "$line" ]] && candidates+=("$line")
    done < <(find_candidate_dirs "$target_type")

    local total=${#candidates[@]}

    if [ "$total" -gt 0 ]; then
        {
            echo ""
            echo -e "${CYAN}Available detected $label folder(s) in '$WORK_DIR':${NC}"
            for i in "${!candidates[@]}"; do
                printf "  [%2d] %s\n" "$((i + 1))" "${candidates[$i]}"
            done
            echo "  [ m] Enter custom directory path manually"
            echo "  [ c] Cancel"
            echo ""
        } >&2
        read -rp "Select $label directory [1-$total, 'm', or 'c']: " choice

        [[ "$choice" =~ ^[Cc]$ ]] && return 1

        if [[ "$choice" =~ ^[Mm]$ ]]; then
            read -rp "Enter target $label directory path (or 'c' to cancel): " custom_dir
            custom_dir="$(echo "$custom_dir" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
            custom_dir="${custom_dir#\"}" ; custom_dir="${custom_dir%\"}"
            custom_dir="${custom_dir#\'}" ; custom_dir="${custom_dir%\'}"
            [[ "$custom_dir" =~ ^[Cc]$ ]] && return 1
            if [ -n "$custom_dir" ] && [ -d "$custom_dir" ]; then
                echo "$custom_dir"
                return 0
            else
                log_error "Directory '$custom_dir' does not exist." >&2
                return 1
            fi
        elif [[ "$choice" =~ ^[0-9]+$ ]] && (( choice >= 1 && choice <= total )); then
            echo "${candidates[$((choice - 1))]}"
            return 0
        else
            log_warn "Invalid selection." >&2
            return 1
        fi
    else
        read -rp "Enter target $label directory path (or 'c' to cancel): " custom_dir
        custom_dir="$(echo "$custom_dir" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
        custom_dir="${custom_dir#\"}" ; custom_dir="${custom_dir%\"}"
        custom_dir="${custom_dir#\'}" ; custom_dir="${custom_dir%\'}"
        [[ "$custom_dir" =~ ^[Cc]$ ]] && return 1
        if [ -n "$custom_dir" ] && [ -d "$custom_dir" ]; then
            echo "$custom_dir"
            return 0
        else
            log_error "Directory '$custom_dir' does not exist." >&2
            return 1
        fi
    fi
}

confirm_or_select_dir() {
    local target_type="$1" label="$2" current_dir="$3"
    if [[ -n "$current_dir" ]]; then
        {
            echo ""
            log_info "Current $label directory: $current_dir"
        } >&2
        read -rp "Use this $label directory? [Y/n, or 'c' to cancel]: " reuse_choice
        case "$reuse_choice" in
            [Cc]) return 1 ;;
            ""|[Yy]|[Yy][Ee][Ss])
                echo "$current_dir"
                return 0
                ;;
            [Nn]|[Nn][Oo]) ;;
            *)
                log_warn "Invalid selection." >&2
                return 1
                ;;
        esac
    fi
    select_directory "$target_type" "$label"
}

auto_detect_dirs() {
    local cand=()
    for t in framework services settings systemui; do
        cand=()
        while IFS= read -r line; do
            [[ -n "$line" ]] && cand+=("$line")
        done < <(find_candidate_dirs "$t")
        if [ "${#cand[@]}" -eq 1 ]; then
            case "$t" in
                framework) [[ -z "$FRAMEWORK_DIR" ]] && FRAMEWORK_DIR="${cand[0]}" ;;
                services)  [[ -z "$SERVICES_DIR" ]]  && SERVICES_DIR="${cand[0]}" ;;
                settings)  [[ -z "$SETTINGS_DIR" ]]  && SETTINGS_DIR="${cand[0]}" ;;
                systemui)  [[ -z "$SYSTEMUI_DIR" ]]  && SYSTEMUI_DIR="${cand[0]}" ;;
            esac
        fi
    done
}

# Prompt for required directories in strict alphabetical order:
# Framework (F) -> Services (Se) -> Settings (Set) -> SystemUI (Sy)
prompt_for_targets() {
    local req_fw="$1" req_svc="$2" req_st="$3" req_ui="$4"
    local sel_dir=""

    if [[ "$req_fw" == "true" ]]; then
        sel_dir=$(confirm_or_select_dir "framework" "Framework" "$FRAMEWORK_DIR") || { log_warn "Framework directory selection cancelled. Operation aborted."; return 1; }
        [[ -z "$sel_dir" ]] && return 1
        FRAMEWORK_DIR="$sel_dir"
    fi
    if [[ "$req_svc" == "true" ]]; then
        sel_dir=$(confirm_or_select_dir "services" "Services" "$SERVICES_DIR") || { log_warn "Services directory selection cancelled. Operation aborted."; return 1; }
        [[ -z "$sel_dir" ]] && return 1
        SERVICES_DIR="$sel_dir"
    fi
    if [[ "$req_st" == "true" ]]; then
        sel_dir=$(confirm_or_select_dir "settings" "Settings" "$SETTINGS_DIR") || { log_warn "Settings directory selection cancelled. Operation aborted."; return 1; }
        [[ -z "$sel_dir" ]] && return 1
        SETTINGS_DIR="$sel_dir"
    fi
    if [[ "$req_ui" == "true" ]]; then
        sel_dir=$(confirm_or_select_dir "systemui" "SystemUI" "$SYSTEMUI_DIR") || { log_warn "SystemUI directory selection cancelled. Operation aborted."; return 1; }
        [[ -z "$sel_dir" ]] && return 1
        SYSTEMUI_DIR="$sel_dir"
    fi
    return 0
}

# =============================================================================
# Helper: insert hook code at the beginning of a smali method body
# Ensures register count is at least min_regs and handles force re-patch cleanly.
# =============================================================================
inject_at_method_head() {
    local file="$1"
    local method_pattern="${2//$'\r'/}"
    local hook_code="$3"
    local min_regs="${4:-2}"
    local guard_label="${5:-KaoriosHook}"

    [[ ! -f "$file" ]] && { log_skip "File not found: $file"; ((SKIPPED_COUNT++)); return 1; }

    # Fast existence check
    if ! grep -qF "$method_pattern" "$file" 2>/dev/null; then
        log_skip "Method not found in $(basename "$file"): $method_pattern"
        ((SKIPPED_COUNT++))
        return 1
    fi

    # Check if already patched
    if grep -qF "$guard_label" "$file" 2>/dev/null; then
        local already_in_method
        already_in_method=$(awk -v m="$method_pattern" -v g="$guard_label" '
            /^[ \t]*\.method / { in_m = (index($0, m) > 0) }
            /^[ \t]*\.end method/ { in_m = 0 }
            in_m && index($0, g) > 0 { print "yes"; exit }
        ' "$file")

        if [[ "$already_in_method" == "yes" ]]; then
            if [[ "$FORCE_PATCH" -ne 1 ]]; then
                log_already_patched "$(basename "$file") -> $method_pattern"
                ((ALREADY_COUNT++))
                return 0
            fi
            log_info "Force re-patching $(basename "$file") -> $method_pattern..."
            # Cleanly strip previous hook injection
            awk -v m="$method_pattern" -v g="$guard_label" '
                BEGIN { in_m = 0; skip = 0 }
                {
                    gsub(/\r/, "")
                    if (/^[ \t]*\.method /) { in_m = (index($0, m) > 0); skip = 0; print; next }
                    if (/^[ \t]*\.end method/) { in_m = 0; skip = 0; print; next }
                    if (in_m) {
                        if (!skip && (index($0, "KaoriosHook") > 0 || index($0, "PixelXLSpoof") > 0 || index($0, "persist.sys.disable_secure_flag") > 0 || index($0, ":" g) > 0)) {
                            skip = 1
                            next
                        }
                        if (skip == 1) {
                            if ($0 ~ ("^[ \t]*:" g "[ \t]*$")) skip = 2
                            next
                        }
                        if (skip == 2) {
                            if ($0 ~ /^[ \t]*$/) next
                            skip = 0
                        }
                    }
                    print
                }
            ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
        fi
    fi

    # Inject hook right after .registers / .locals and ensure register count >= min_regs
    awk -v m="$method_pattern" -v hook="$hook_code" -v min_reg="$min_regs" '
        BEGIN { in_m = 0; injected = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method /) { in_m = (index($0, m) > 0); injected = 0; print; next }
            if (/^[ \t]*\.end method/) {
                if (in_m && !injected) print "    .registers " min_reg "\n\n" hook "\n"
                in_m = 0; print; next
            }
            if (in_m && injected == 2) {
                if ($0 ~ /^[ \t]*$/) next
                injected = 1
            }
            if (in_m && !injected && /^[ \t]*\.(registers|locals)[ \t]+[0-9]+/) {
                reg_type = ($0 ~ /^[ \t]*\.registers/) ? ".registers" : ".locals"
                match($0, /[0-9]+/)
                cur = substr($0, RSTART, RLENGTH) + 0
                if (cur < min_reg) cur = min_reg
                print "    " reg_type " " cur "\n\n" hook "\n"
                injected = 2
                next
            }
            print
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Patched method '$method_pattern' in $(basename "$file")"
    ((PATCHED_COUNT++))
    return 0
}

# =============================================================================
# Helper: patch notAllowCaptureDisplay check in WindowManagerService
# =============================================================================
patch_wms_capture_display() {
    local file="$1"
    [[ ! -f "$file" ]] && { log_skip "File not found: $file"; ((SKIPPED_COUNT++)); return 1; }

    if ! grep -qF "notAllowCaptureDisplay" "$file" 2>/dev/null; then
        log_skip "notAllowCaptureDisplay invocation not found in $(basename "$file") (ROM variant may not have it)."
        ((SKIPPED_COUNT++))
        return 0
    fi

    if grep -qE "cond_kaorios_sec_wms|cond_prop_sec_wms" "$file" 2>/dev/null; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "WindowManagerService.smali -> captureDisplay"
            ((ALREADY_COUNT++))
            return 0
        fi
        log_info "Force re-patching WindowManagerService.smali -> captureDisplay..."
        awk '
            BEGIN { skip = 0 }
            {
                gsub(/\r/, "")
                if (!skip && (index($0, "Landroid/security/kaorios/KaoriosHook;->isSecureFlag()Z") > 0 || (index($0, "if-eqz") > 0 && index($0, ":cond_prop_sec_wms") > 0))) { skip = 1; next }
                if (skip == 1) {
                    if ($0 ~ /^[ \t]*:(cond_kaorios_sec_wms|cond_prop_sec_wms)[ \t]*$/) skip = 2
                    next
                }
                if (skip == 2) {
                    if ($0 ~ /^[ \t]*$/) next
                    skip = 0
                }
                print
            }
        ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
    fi

    awk '
        BEGIN { in_method = 0; scratch_reg = "v1" }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method /) in_method = 1
            if (/^[ \t]*\.end method/) in_method = 0

            if (in_method && /^[ \t]*\.locals[ \t]+[0-9]+/) {
                match($0, /[0-9]+/)
                loc_num = substr($0, RSTART, RLENGTH) + 0
                scratch_reg = "v" loc_num
                sub(/[0-9]+/, loc_num + 1)
                print; next
            }
            if (in_method && /^[ \t]*\.registers[ \t]+[0-9]+/) {
                match($0, /[0-9]+/)
                reg_num = substr($0, RSTART, RLENGTH) + 0
                scratch_reg = "v" (reg_num > 1 ? 1 : 0)
                print; next
            }
            print
            if (index($0, "->notAllowCaptureDisplay(") > 0) {
                getline next_l; gsub(/\r/, "", next_l); print next_l
                if (next_l ~ /^[ \t]*move-result[ \t]+v[0-9]+/) {
                    match(next_l, /v[0-9]+/)
                    res_reg = substr(next_l, RSTART, RLENGTH)
                    use_reg = (scratch_reg == res_reg) ? ((res_reg == "v0") ? "v1" : "v0") : scratch_reg
                    print "\n    if-eqz " res_reg ", :cond_prop_sec_wms\n\n    const-string " use_reg ", \"persist.sys.disable_secure_flag\"\n\n    invoke-static {" use_reg ", " res_reg "}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z\n\n    move-result " use_reg "\n\n    if-eqz " use_reg ", :cond_prop_sec_wms\n\n    const/4 " res_reg ", 0x0\n\n    :cond_prop_sec_wms"
                }
            }
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Patched notAllowCaptureDisplay in $(basename "$file")"
    ((PATCHED_COUNT++))
    return 0
}

# =============================================================================
# PATCH 2: Disable Secure Flag (services.jar)
# Uses persist.sys.disable_secure_flag (default: true) via SystemProperties
# =============================================================================
apply_disable_secure_flag_patch() {
    local svc_dir="$1"
    log_info "--- Applying Patch 2: Disable Secure Flag (services.jar) ---"

    # 1. DevicePolicyCacheImpl.smali
    local f_dpc
    f_dpc=$(find_smali "$svc_dir" "DevicePolicyCacheImpl.smali")
    if [[ -n "$f_dpc" ]]; then
        log_info "Processing DevicePolicyCacheImpl.smali..."
        local hook_dpc="    const-string v0, \"persist.sys.disable_secure_flag\"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_prop_sec_dpc

    const/4 v0, 0x1

    return v0

    :cond_prop_sec_dpc"
        inject_at_method_head "$f_dpc" "isScreenCaptureAllowed(" "$hook_dpc" 4 "cond_prop_sec_dpc"
    else
        log_skip "DevicePolicyCacheImpl.smali not found in services."
        ((SKIPPED_COUNT++))
    fi

    # 2. WindowState.smali / WindowStateAnimator.smali
    local ws_targets=()
    local f_ws f_wsa
    f_ws=$(find_smali "$svc_dir" "WindowState.smali")
    [[ -n "$f_ws" ]] && ws_targets+=("$f_ws")
    f_wsa=$(find_smali "$svc_dir" "WindowStateAnimator.smali")
    [[ -n "$f_wsa" ]] && ws_targets+=("$f_wsa")

    if [[ ${#ws_targets[@]} -gt 0 ]]; then
        local hook_is_sec="    const-string v0, \"persist.sys.disable_secure_flag\"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_prop_sec_isl

    const/4 v0, 0x0

    return v0

    :cond_prop_sec_isl"

        local hook_set_sec="    const-string v0, \"persist.sys.disable_secure_flag\"

    const/4 v1, 0x1

    invoke-static {v0, v1}, Landroid/os/SystemProperties;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_prop_sec_ssl

    return-void

    :cond_prop_sec_ssl"

        for file in "${ws_targets[@]}"; do
            log_info "Processing $(basename "$file")..."
            inject_at_method_head "$file" "isSecureLocked(" "$hook_is_sec" 4 "cond_prop_sec_isl"
            inject_at_method_head "$file" "setSecureLocked(" "$hook_set_sec" 4 "cond_prop_sec_ssl"
        done
    else
        log_skip "Neither WindowState.smali nor WindowStateAnimator.smali found in services."
        ((SKIPPED_COUNT++))
    fi

    # 3. WindowManagerService.smali
    local f_wms
    f_wms=$(find_smali "$svc_dir" "WindowManagerService.smali")
    if [[ -n "$f_wms" ]]; then
        log_info "Processing WindowManagerService.smali..."
        patch_wms_capture_display "$f_wms"
    else
        log_skip "WindowManagerService.smali not found in services."
        ((SKIPPED_COUNT++))
    fi
}

# =============================================================================
# PATCH 3: OTA Update Availability (Settings.apk)
# In Lcom/oplus/settings/feature/deviceinfo/controller/OtaUpdateController;
# replaces getAvailabilityStatus()I with:
#     .registers 1
#     const/4 p0, 0x1
#     return p0
# =============================================================================
apply_ota_update_patch() {
    local settings_dir="$1"
    log_info "--- Applying Patch 3: OTA Update Availability (Settings.apk) ---"

    local f_ota
    f_ota=$(find_smali "$settings_dir" "OtaUpdateController.smali")
    if [[ -z "$f_ota" ]]; then
        log_skip "OtaUpdateController.smali not found in Settings."
        ((SKIPPED_COUNT++))
        return 1
    fi

    log_info "Processing OtaUpdateController.smali..."

    if ! grep -qF "getAvailabilityStatus()I" "$f_ota" 2>/dev/null; then
        log_skip "Method getAvailabilityStatus()I not found in $(basename "$f_ota")."
        ((SKIPPED_COUNT++))
        return 1
    fi

    # Check if already patched
    local is_already
    is_already=$(awk '
        BEGIN { in_m = 0; has_const = 0; has_ret = 0 }
        /^[ \t]*\.method / { in_m = (index($0, "getAvailabilityStatus()I") > 0) }
        /^[ \t]*\.end method/ { if (in_m) exit; in_m = 0 }
        in_m && /const\/4[ \t]+p0,[ \t]+0x1/ { has_const = 1 }
        in_m && /return[ \t]+p0/ { has_ret = 1 }
        END { if (has_const && has_ret) print "yes" }
    ' "$f_ota")

    if [[ "$is_already" == "yes" ]]; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "$(basename "$f_ota") -> getAvailabilityStatus()I"
            ((ALREADY_COUNT++))
            return 0
        fi
        log_info "Force re-patching $(basename "$f_ota") -> getAvailabilityStatus()I..."
    fi

    awk '
        BEGIN { in_m = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, "getAvailabilityStatus()I") > 0) {
                in_m = 1
                print $0
                print "    .registers 1\n\n    const/4 p0, 0x1\n\n    return p0"
                next
            }
            if (in_m) {
                if (/^[ \t]*\.end method/) { in_m = 0; print }
                next
            }
            print
        }
    ' "$f_ota" > "${f_ota}.tmp" && mv "${f_ota}.tmp" "$f_ota"

    log_ok "Patched getAvailabilityStatus in $(basename "$f_ota")"
    ((PATCHED_COUNT++))
    return 0
}

# =============================================================================
# PATCH: Modded Settings Menu (Settings.apk res/)
# Adds BlackTape Tweaks (com.macan.settings.MacanModsMain) entry to
# res/xml/top_level_settings_oplus.xml
# =============================================================================
apply_modded_settings_menu_patch() {
    local settings_dir="$1"
    log_info "--- Applying Patch: Modded Settings Menu (Settings.apk res/) ---"

    local f_top
    f_top=$(find "$settings_dir" -type f -path "*/res/xml/top_level_settings_oplus.xml" -print -quit 2>/dev/null)
    if [[ -z "$f_top" ]]; then
        log_skip "res/xml/top_level_settings_oplus.xml not found in Settings (unpack Settings.apk with APKEditor -t xml first)."
        ((SKIPPED_COUNT++))
        return 1
    fi

    log_info "Processing $(basename "$f_top")..."

    if grep -qF "com.macan.settings.MacanModsMain" "$f_top" 2>/dev/null; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "$(basename "$f_top") -> BlackTape Tweaks menu"
            ((ALREADY_COUNT++))
            return 0
        fi
        log_info "Force re-patching $(basename "$f_top") -> BlackTape Tweaks menu..."
        awk '
            BEGIN { buf = ""; in_cat = 0 }
            {
                gsub(/\r/, "")
                if (/<com\.oplus\.settings\.widget\.preference\.SettingsPreferenceCategory([[:space:]>]|$)/) {
                    in_cat = 1
                    buf = $0 "\n"
                    next
                }
                if (in_cat) {
                    buf = buf $0 "\n"
                    if (/<\/com\.oplus\.settings\.widget\.preference\.SettingsPreferenceCategory>/) {
                        if (index(buf, "com.macan.settings.MacanModsMain") == 0) {
                            printf "%s", buf
                        }
                        in_cat = 0
                        buf = ""
                    }
                    next
                }
                print
            }
            END { if (in_cat && buf != "") printf "%s", buf }
        ' "$f_top" > "${f_top}.tmp" && mv "${f_top}.tmp" "$f_top"
    fi

    local menu_block
    menu_block='  <com.oplus.settings.widget.preference.SettingsPreferenceCategory android:key="">
    <com.oplus.settings.widget.preference.SettingsSimpleJumpPreference android:icon="@drawable/settings_system_breeno_ic"
                          android:title="BlackTape Tweaks"
                          android:fragment="com.macan.settings.MacanModsMain" />
  </com.oplus.settings.widget.preference.SettingsPreferenceCategory>'

    local inserted="no"
    if grep -qF "<com.oplus.settings.widget.preference.SettingsPreferenceFooter" "$f_top" 2>/dev/null; then
        if MENU_BLK="$menu_block" awk '
            BEGIN { done = 0 }
            {
                gsub(/\r/, "")
                if (!done && /<com\.oplus\.settings\.widget\.preference\.SettingsPreferenceFooter([[:space:]>\/]|$)/) {
                    print ENVIRON["MENU_BLK"]
                    done = 1
                }
                print
            }
            END { if (!done) exit 2 }
        ' "$f_top" > "${f_top}.tmp" && mv "${f_top}.tmp" "$f_top"; then
            inserted="yes"
        else
            rm -f "${f_top}.tmp"
        fi
    elif grep -qE "</(androidx\.preference\.)?PreferenceScreen>" "$f_top" 2>/dev/null; then
        if MENU_BLK="$menu_block" awk '
            BEGIN { done = 0 }
            {
                gsub(/\r/, "")
                if (!done && /<\/(androidx\.preference\.)?PreferenceScreen>/) {
                    print ENVIRON["MENU_BLK"]
                    done = 1
                }
                print
            }
            END { if (!done) exit 2 }
        ' "$f_top" > "${f_top}.tmp" && mv "${f_top}.tmp" "$f_top"; then
            inserted="yes"
        else
            rm -f "${f_top}.tmp"
        fi
    fi

    if [[ "$inserted" != "yes" ]] || ! grep -qF "com.macan.settings.MacanModsMain" "$f_top" 2>/dev/null; then
        log_skip "Could not find insertion anchor in $(basename "$f_top")."
        ((SKIPPED_COUNT++))
        return 1
    fi

    log_ok "Patched Modded Settings Menu in $(basename "$f_top")"
    ((PATCHED_COUNT++))
    return 0
}

# =============================================================================
# PATCH 4: Network Speed Interval (SystemUI)
# Modifies postUpdateNetworkSpeedDelay interval from static 4000ms (0xfa0)
# to dynamic: reads "status_bar_network_speed_interval" (1000ms / 0x3e8 if set).
# =============================================================================
apply_speed_interval_patch() {
    local sysui_dir="$1"
    log_info "--- Applying Patch 4: Network Speed Interval (SystemUI) ---"

    local f_nsc
    f_nsc=$(find_smali "$sysui_dir" "OplusNetworkSpeedControllerExImpl.smali")
    if [[ -z "$f_nsc" ]]; then
        log_skip "OplusNetworkSpeedControllerExImpl.smali not found in SystemUI."
        ((SKIPPED_COUNT++))
        return 1
    fi

    log_info "Processing OplusNetworkSpeedControllerExImpl.smali..."

    if grep -qF "status_bar_network_speed_interval" "$f_nsc" 2>/dev/null; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "$(basename "$f_nsc") -> postUpdateNetworkSpeedDelay (network speed interval)"
            ((ALREADY_COUNT++))
            return 0
        fi
        log_info "Force re-patching $(basename "$f_nsc") -> postUpdateNetworkSpeedDelay..."
        awk '
            BEGIN { skip = 0; reg = "v0" }
            {
                gsub(/\r/, "")
                if (index($0, "status_bar_network_speed_interval") > 0) { skip = 1; next }
                if (skip) {
                    if ($0 ~ /const-wide(\/16)?[ \t]+v[0-9]+,[ \t]+0xfa0/) {
                        match($0, /v[0-9]+/)
                        reg = substr($0, RSTART, RLENGTH)
                    }
                    if (index($0, ":goto_speed_delay") > 0) {
                        skip = 0
                        print "    const-wide/16 " reg ", 0xfa0"
                    }
                    next
                }
                print
            }
        ' "$f_nsc" > "${f_nsc}.tmp" && mv "${f_nsc}.tmp" "$f_nsc"
    fi

    awk '
        BEGIN { pending = 0; pending_reg = ""; pending_mid = "" }
        {
            gsub(/\r/, "")
            if (/^[ \t]*const-wide(\/16)?[ \t]+v[0-9]+,[ \t]+0xfa0/) {
                match($0, /v[0-9]+/)
                pending_reg = substr($0, RSTART, RLENGTH)
                pending = 1
                pending_mid = ""
                next
            }
            if (pending) {
                if (index($0, "->postUpdateNetworkSpeedDelay(J)V") > 0) {
                    print "    const-string/jumbo " pending_reg ", \"status_bar_network_speed_interval\"\n\n    invoke-static {" pending_reg "}, Landroid/preference/SettingsHelper;->getIntofSettings(Ljava/lang/String;)I\n\n    move-result " pending_reg "\n\n    if-eqz " pending_reg ", :cond_speed_delay\n\n    const-wide/16 " pending_reg ", 0x3e8\n\n    goto :goto_speed_delay\n\n    :cond_speed_delay\n    const-wide/16 " pending_reg ", 0xfa0"
                    if (pending_mid != "") print "\n" pending_mid
                    print "    :goto_speed_delay"
                    print
                    pending = 0; pending_mid = ""
                    next
                } else if (/^[ \t]*\.line/ || /^[ \t]*$/) {
                    if (/^[ \t]*\.line/) pending_mid = $0
                    next
                } else {
                    print "    const-wide/16 " pending_reg ", 0xfa0"
                    if (pending_mid != "") print pending_mid
                    pending = 0; pending_mid = ""
                }
            }
            print
        }
    ' "$f_nsc" > "${f_nsc}.tmp" && mv "${f_nsc}.tmp" "$f_nsc"

    log_ok "Patched network speed interval in $(basename "$f_nsc")"
    ((PATCHED_COUNT++))
    return 0
}

# =============================================================================
# Helper: remove 'final' modifier from specific static fields in a smali file
# =============================================================================
remove_final_from_fields() {
    local file="$1"
    local field_specs="$2"
    local label="${3:-$(basename "$file")}"

    [[ ! -f "$file" ]] && { log_skip "File not found: $file"; ((SKIPPED_COUNT++)); return 1; }

    local status
    status=$(awk -v specs="$field_specs" '
        BEGIN {
            n = split(specs, arr, /[ \t]+/)
            for (i = 1; i <= n; i++) {
                if (arr[i] != "") targets[arr[i]] = 1
            }
            matched = 0; has_final = 0
        }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.field[ \t]+/) {
                line = $0
                sub(/[ \t]*=.*$/, "", line)
                sub(/[ \t]+$/, "", line)
                nf = split(line, parts, /[ \t]+/)
                fname = parts[nf]
                if (fname in targets) {
                    matched++
                    if (line ~ /[ \t]+final[ \t]+/) has_final++
                }
            }
        }
        END {
            if (matched == 0) print "not_found"
            else if (has_final > 0) print "needs_patch:" has_final
            else print "already_patched:" matched
        }
    ' "$file")

    if [[ "$status" == "not_found" || -z "$status" ]]; then
        log_skip "No target fields found in $label."
        ((SKIPPED_COUNT++))
        return 1
    fi

    if [[ "$status" == already_patched:* ]]; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "$label -> non-final Build fields"
            ((ALREADY_COUNT++))
            return 0
        fi
        log_info "Force re-patching $label (target fields already non-final)..."
        log_ok "Verified non-final Build fields in $label"
        ((PATCHED_COUNT++))
        return 0
    fi

    local final_cnt="${status#needs_patch:}"
    awk -v specs="$field_specs" '
        BEGIN {
            n = split(specs, arr, /[ \t]+/)
            for (i = 1; i <= n; i++) {
                if (arr[i] != "") targets[arr[i]] = 1
            }
        }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.field[ \t]+/) {
                line = $0
                sub(/[ \t]*=.*$/, "", line)
                sub(/[ \t]+$/, "", line)
                nf = split(line, parts, /[ \t]+/)
                fname = parts[nf]
                if ((fname in targets) && $0 ~ /[ \t]+final[ \t]+/) {
                    sub(/[ \t]+final[ \t]+/, " ")
                }
            }
            print
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Removed 'final' from $final_cnt field(s) in $label"
    ((PATCHED_COUNT++))
    return 0
}

# =============================================================================
# Helper: patch ActivityThread.handleBindApplication to init PixelXLSpoof
# =============================================================================
patch_activity_thread_gphotos() {
    local file="$1"
    [[ ! -f "$file" ]] && { log_skip "ActivityThread.smali not found in framework."; ((SKIPPED_COUNT++)); return 1; }

    local status
    status=$(awk '
        BEGIN { in_m = 0; found_m = 0; found_setargv = 0; has_spoof = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, "handleBindApplication(Landroid/app/ActivityThread$AppBindData;)V") > 0) {
                in_m = 1; found_m = 1; next
            }
            if (/^[ \t]*\.end method/) {
                if (in_m) exit
                in_m = 0; next
            }
            if (in_m) {
                if (index($0, "Landroid/os/Process;->setArgV0(Ljava/lang/String;)V") > 0) found_setargv = 1
                if (index($0, "Lcom/unlimitedphotos/PixelXLSpoof;->init(Ljava/lang/String;)V") > 0) has_spoof = 1
            }
        }
        END {
            if (!found_m) print "no_method"
            else if (has_spoof) print "already_patched"
            else if (!found_setargv) print "no_setargv"
            else print "needs_patch"
        }
    ' "$file")

    case "$status" in
        no_method)
            log_skip "handleBindApplication(AppBindData) not found in $(basename "$file")."
            ((SKIPPED_COUNT++))
            return 1
            ;;
        no_setargv)
            log_skip "Process;->setArgV0 not found in handleBindApplication."
            ((SKIPPED_COUNT++))
            return 1
            ;;
        already_patched)
            if [[ "$FORCE_PATCH" -ne 1 ]]; then
                log_already_patched "$(basename "$file") -> handleBindApplication (PixelXLSpoof::init)"
                ((ALREADY_COUNT++))
                return 0
            fi
            log_info "Force re-patching $(basename "$file") -> handleBindApplication..."
            awk '
                BEGIN { in_m = 0; prev_blank = 0 }
                {
                    gsub(/\r/, "")
                    if (/^[ \t]*\.method / && index($0, "handleBindApplication(Landroid/app/ActivityThread$AppBindData;)V") > 0) {
                        in_m = 1; prev_blank = 0; print; next
                    }
                    if (/^[ \t]*\.end method/) {
                        if (in_m && prev_blank) { print ""; prev_blank = 0 }
                        in_m = 0; print; next
                    }
                    if (in_m) {
                        if (index($0, "Lcom/unlimitedphotos/PixelXLSpoof;->init(Ljava/lang/String;)V") > 0) {
                            prev_blank = 0
                            next
                        }
                        if (prev_blank) { print ""; prev_blank = 0 }
                        if (/^[ \t]*$/) { prev_blank = 1; next }
                    }
                    print
                }
            ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
            ;;
    esac

    awk '
        BEGIN { in_m = 0; injected = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, "handleBindApplication(Landroid/app/ActivityThread$AppBindData;)V") > 0) {
                in_m = 1; injected = 0; print; next
            }
            if (/^[ \t]*\.end method/) { in_m = 0; print; next }
            print
            if (in_m && !injected && index($0, "Landroid/os/Process;->setArgV0(Ljava/lang/String;)V") > 0) {
                if (match($0, /\{[vp][0-9]+\}/)) {
                    reg = substr($0, RSTART + 1, RLENGTH - 2)
                    print ""
                    print "    invoke-static {" reg "}, Lcom/unlimitedphotos/PixelXLSpoof;->init(Ljava/lang/String;)V"
                    injected = 1
                }
            }
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Patched handleBindApplication in $(basename "$file")"
    ((PATCHED_COUNT++))
    return 0
}

# =============================================================================
# PATCH 1: Google Photos Unlimited (framework.jar)
# 1. ActivityThread.smali -> handleBindApplication: PixelXLSpoof.init(processName)
# 2. ApplicationPackageManager.smali -> hasSystemFeature(String, int): shouldSpoofFeature
# 3. Build$VERSION.smali -> remove 'final' from spoofed version fields
# 4. Build.smali -> remove 'final' from spoofed device fields
# =============================================================================
apply_gphotos_unlimited_patch() {
    local fw_dir="$1"
    log_info "--- Applying Patch 1: Google Photos Unlimited (framework.jar) ---"

    # 1. ActivityThread.smali
    local f_at
    f_at=$(find_smali_path "$fw_dir" "android/app/ActivityThread.smali")
    if [[ -n "$f_at" ]]; then
        log_info "Processing ActivityThread.smali..."
        patch_activity_thread_gphotos "$f_at"
    else
        log_skip "ActivityThread.smali not found in framework."
        ((SKIPPED_COUNT++))
    fi

    # 2. ApplicationPackageManager.smali
    local f_apm
    f_apm=$(find_smali_path "$fw_dir" "android/app/ApplicationPackageManager.smali")
    if [[ -n "$f_apm" ]]; then
        log_info "Processing ApplicationPackageManager.smali..."
        local hook_apm="    invoke-static {p1}, Lcom/unlimitedphotos/PixelXLSpoof;->shouldSpoofFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_spoof_skip

    const/4 v0, 0x1

    return v0

    :cond_spoof_skip"
        inject_at_method_head "$f_apm" "hasSystemFeature(Ljava/lang/String;I)Z" "$hook_apm" 4 "cond_spoof_skip"
    else
        log_skip "ApplicationPackageManager.smali not found in framework."
        ((SKIPPED_COUNT++))
    fi

    # 3. Build$VERSION.smali
    local f_bv
    f_bv=$(find_smali_path "$fw_dir" "android/os/Build\$VERSION.smali")
    if [[ -n "$f_bv" ]]; then
        log_info "Processing Build\$VERSION.smali..."
        remove_final_from_fields "$f_bv" \
            "DEVICE_INITIAL_SDK_INT:I INCREMENTAL:Ljava/lang/String; RELEASE:Ljava/lang/String; SDK:Ljava/lang/String; SECURITY_PATCH:Ljava/lang/String;" \
            "Build\$VERSION.smali"
    else
        log_skip "Build\$VERSION.smali not found in framework."
        ((SKIPPED_COUNT++))
    fi

    # 4. Build.smali
    local f_b
    f_b=$(find_smali_path "$fw_dir" "android/os/Build.smali")
    if [[ -n "$f_b" ]]; then
        log_info "Processing Build.smali..."
        remove_final_from_fields "$f_b" \
            "BOARD:Ljava/lang/String; BRAND:Ljava/lang/String; DEVICE:Ljava/lang/String; DISPLAY:Ljava/lang/String; FINGERPRINT:Ljava/lang/String; HARDWARE:Ljava/lang/String; ID:Ljava/lang/String; MANUFACTURER:Ljava/lang/String; MODEL:Ljava/lang/String; PRODUCT:Ljava/lang/String; TAGS:Ljava/lang/String; TYPE:Ljava/lang/String;" \
            "Build.smali"
    else
        log_skip "Build.smali not found in framework."
        ((SKIPPED_COUNT++))
    fi
}

# =============================================================================
# Helpers: Play Integrity Fix (OemPorts10T-PIF) for framework.jar
# =============================================================================
patch_instrumentation_pif() {
    local file="$1"
    local method_sig="$2"
    local label="$3"
    [[ ! -f "$file" ]] && { log_skip "Instrumentation.smali not found in framework."; ((SKIPPED_COUNT++)); return 1; }

    local pre_status
    pre_status=$(awk -v m="$method_sig" '
        BEGIN { in_m = 0; found_m = 0; has_hook = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; found_m = 1; next }
            if (/^[ \t]*\.end method/) { if (in_m) exit; in_m = 0; next }
            if (in_m && index($0, "Lcom/android/internal/util/danda/OemPorts10TUtils;->onNewApplication(Landroid/content/Context;)V") > 0) has_hook = 1
        }
        END {
            if (!found_m) print "no_method"
            else if (has_hook) print "already_patched"
            else print "needs_patch"
        }
    ' "$file")

    if [[ "$pre_status" == "no_method" ]]; then
        log_skip "Method '$label' not found in $(basename "$file")."
        ((SKIPPED_COUNT++))
        return 1
    fi

    if [[ "$pre_status" == "already_patched" ]]; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "$(basename "$file") -> $label"
            ((ALREADY_COUNT++))
            return 0
        fi
        log_info "Force re-patching $(basename "$file") -> $label..."
        awk -v m="$method_sig" '
            BEGIN { in_m = 0; skip_blank = 0 }
            {
                gsub(/\r/, "")
                if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; skip_blank = 0; print; next }
                if (/^[ \t]*\.end method/) { in_m = 0; skip_blank = 0; print; next }
                if (in_m) {
                    if (index($0, "Lcom/android/internal/util/danda/OemPorts10TUtils;->onNewApplication(Landroid/content/Context;)V") > 0) {
                        skip_blank = 1
                        next
                    }
                    if (skip_blank) {
                        skip_blank = 0
                        if (/^[ \t]*$/) next
                    }
                }
                print
            }
        ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
    fi

    local scan_info
    scan_info=$(awk -v m="$method_sig" '
        BEGIN { in_m = 0; ctx_reg = ""; has_ret = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; next }
            if (/^[ \t]*\.end method/) { if (in_m) exit; in_m = 0; next }
            if (in_m) {
                if (index($0, "Landroid/app/Application;->attach(Landroid/content/Context;)V") > 0 && ctx_reg == "") {
                    if (match($0, /\{[^}]+\}/)) {
                        args = substr($0, RSTART + 1, RLENGTH - 2)
                        n = split(args, arr, ",")
                        r = arr[n]
                        gsub(/^[ \t]+|[ \t]+$/, "", r)
                        ctx_reg = r
                    }
                }
                if (/^[ \t]*return-object[ \t]+/) has_ret = 1
            }
        }
        END {
            if (ctx_reg == "") print "no_attach"
            else if (!has_ret) print "no_ret"
            else print "ok:" ctx_reg
        }
    ' "$file")

    case "$scan_info" in
        no_attach)
            log_skip "Application;->attach(Context) not found in $(basename "$file") -> $label."
            ((SKIPPED_COUNT++))
            return 1
            ;;
        no_ret)
            log_skip "return-object not found in $(basename "$file") -> $label."
            ((SKIPPED_COUNT++))
            return 1
            ;;
    esac

    local ctx_reg="${scan_info#ok:}"
    awk -v m="$method_sig" -v ctx="$ctx_reg" '
        BEGIN { in_m = 0; injected = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; injected = 0; print; next }
            if (/^[ \t]*\.end method/) { in_m = 0; print; next }
            if (in_m && !injected && /^[ \t]*return-object[ \t]+/) {
                print "    invoke-static {" ctx "}, Lcom/android/internal/util/danda/OemPorts10TUtils;->onNewApplication(Landroid/content/Context;)V"
                print ""
                injected = 1
            }
            print
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Patched $label in $(basename "$file")"
    ((PATCHED_COUNT++))
    return 0
}

patch_keystore2_delete_pif() {
    local file="$1"
    local method_sig="deleteKey(Landroid/system/keystore2/KeyDescriptor;)"
    [[ ! -f "$file" ]] && { log_skip "KeyStore2.smali not found in framework."; ((SKIPPED_COUNT++)); return 1; }

    local pre_status
    pre_status=$(awk -v m="$method_sig" '
        BEGIN { in_m = 0; found_m = 0; has_hook = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; found_m = 1; next }
            if (/^[ \t]*\.end method/) { if (in_m) exit; in_m = 0; next }
            if (in_m && index($0, "Lcom/android/internal/util/danda/OemPorts10TUtils;->onDeleteKey(Landroid/system/keystore2/KeyDescriptor;)V") > 0) has_hook = 1
        }
        END {
            if (!found_m) print "no_method"
            else if (has_hook) print "already_patched"
            else print "needs_patch"
        }
    ' "$file")

    if [[ "$pre_status" == "no_method" ]]; then
        log_skip "deleteKey(KeyDescriptor) not found in $(basename "$file")."
        ((SKIPPED_COUNT++))
        return 1
    fi

    if [[ "$pre_status" == "already_patched" ]]; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "$(basename "$file") -> deleteKey("
            ((ALREADY_COUNT++))
            return 0
        fi
        log_info "Force re-patching $(basename "$file") -> deleteKey(..."
        awk -v m="$method_sig" '
            BEGIN { in_m = 0; skip_blank = 0 }
            {
                gsub(/\r/, "")
                if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; skip_blank = 0; print; next }
                if (/^[ \t]*\.end method/) { in_m = 0; skip_blank = 0; print; next }
                if (in_m) {
                    if (index($0, "Lcom/android/internal/util/danda/OemPorts10TUtils;->onDeleteKey(Landroid/system/keystore2/KeyDescriptor;)V") > 0) {
                        skip_blank = 1
                        next
                    }
                    if (skip_blank) {
                        skip_blank = 0
                        if (/^[ \t]*$/) next
                    }
                }
                print
            }
        ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
    fi

    local scan_info
    scan_info=$(awk -v m="$method_sig" '
        BEGIN { in_m = 0; desc_reg = ""; has_target = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; next }
            if (/^[ \t]*\.end method/) { if (in_m) exit; in_m = 0; next }
            if (in_m) {
                if (/^[ \t]*\.(local|param)[ \t]+/ && index($0, ", \"descriptor\"") > 0 && desc_reg == "") {
                    r = $2; sub(/,$/, "", r)
                    desc_reg = r
                }
                if (/new-instance .*, Landroid\/security\/KeyStore2\$\$ExternalSyntheticLambda/) has_target = 1
            }
        }
        END {
            if (!has_target) print "no_target"
            else {
                if (desc_reg == "") desc_reg = "p1"
                print "ok:" desc_reg
            }
        }
    ' "$file")

    if [[ "$scan_info" == "no_target" || -z "$scan_info" ]]; then
        log_skip "ExternalSyntheticLambda not found in $(basename "$file") -> deleteKey(."
        ((SKIPPED_COUNT++))
        return 1
    fi

    local desc_reg="${scan_info#ok:}"
    awk -v m="$method_sig" -v desc="$desc_reg" '
        BEGIN { in_m = 0; injected = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; injected = 0; print; next }
            if (/^[ \t]*\.end method/) { in_m = 0; print; next }
            if (in_m && !injected && /new-instance .*, Landroid\/security\/KeyStore2\$\$ExternalSyntheticLambda/) {
                print "    invoke-static {" desc "}, Lcom/android/internal/util/danda/OemPorts10TUtils;->onDeleteKey(Landroid/system/keystore2/KeyDescriptor;)V"
                print ""
                injected = 1
            }
            print
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Patched deleteKey( in $(basename "$file")"
    ((PATCHED_COUNT++))
    return 0
}

patch_keystore2_get_key_entry_pif() {
    local file="$1"
    local method_sig="getKeyEntry(Landroid/system/keystore2/KeyDescriptor;)"
    [[ ! -f "$file" ]] && { log_skip "KeyStore2.smali not found in framework."; ((SKIPPED_COUNT++)); return 1; }

    local pre_status
    pre_status=$(awk -v m="$method_sig" '
        BEGIN { in_m = 0; found_m = 0; has_hook = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; found_m = 1; next }
            if (/^[ \t]*\.end method/) { if (in_m) exit; in_m = 0; next }
            if (in_m && index($0, "Lcom/android/internal/util/danda/OemPorts10TUtils;->onGetKeyEntry(") > 0) has_hook = 1
        }
        END {
            if (!found_m) print "no_method"
            else if (has_hook) print "already_patched"
            else print "needs_patch"
        }
    ' "$file")

    if [[ "$pre_status" == "no_method" ]]; then
        log_skip "getKeyEntry(KeyDescriptor) not found in $(basename "$file")."
        ((SKIPPED_COUNT++))
        return 1
    fi

    if [[ "$pre_status" == "already_patched" ]]; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "$(basename "$file") -> getKeyEntry("
            ((ALREADY_COUNT++))
            return 0
        fi
        log_info "Force re-patching $(basename "$file") -> getKeyEntry(..."
        awk -v m="$method_sig" '
            BEGIN { in_m = 0; skip = 0 }
            {
                gsub(/\r/, "")
                if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; skip = 0; print; next }
                if (/^[ \t]*\.end method/) { in_m = 0; skip = 0; print; next }
                if (in_m) {
                    if (!skip && index($0, "Lcom/android/internal/util/danda/OemPorts10TUtils;->onGetKeyEntry(") > 0) {
                        skip = 1
                        next
                    }
                    if (skip == 1) {
                        if (/^[ \t]*:cond_skip_spoofing[ \t]*$/) skip = 2
                        next
                    }
                    if (skip == 2) {
                        if (/^[ \t]*$/) next
                        skip = 0
                    }
                }
                print
            }
        ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
    fi

    local scan_info
    scan_info=$(awk -v m="$method_sig" '
        BEGIN { in_m = 0; desc_reg = ""; lam_reg = ""; has_target = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; next }
            if (/^[ \t]*\.end method/) { if (in_m) exit; in_m = 0; next }
            if (in_m) {
                if (/^[ \t]*\.(local|param)[ \t]+/ && index($0, ", \"descriptor\"") > 0 && desc_reg == "") {
                    r = $2; sub(/,$/, "", r)
                    desc_reg = r
                }
                if (/^[ \t]*\.local[ \t]+/ && /Landroid\/security\/KeyStore2\$\$ExternalSyntheticLambda[0-9]*;/ && lam_reg == "") {
                    r = $2; sub(/,$/, "", r)
                    lam_reg = r
                }
                if (/new-instance .*, Landroid\/security\/KeyStore2\$\$ExternalSyntheticLambda/ && lam_reg == "") {
                    r = $2; sub(/,$/, "", r)
                    lam_reg = r
                }
                if (/invoke-(virtual|direct) .*, Landroid\/security\/KeyStore2;->handleRemoteExceptionWithRetry/) {
                    has_target = 1
                    if (lam_reg == "" && match($0, /\{[^}]+\}/)) {
                        args = substr($0, RSTART + 1, RLENGTH - 2)
                        n = split(args, arr, ",")
                        if (n >= 2) {
                            r = arr[2]; gsub(/^[ \t]+|[ \t]+$/, "", r)
                            lam_reg = r
                        }
                    }
                }
            }
        }
        END {
            if (!has_target) print "no_target"
            else if (lam_reg == "") print "no_lam"
            else {
                if (desc_reg == "") desc_reg = "p1"
                print "ok:" lam_reg ":" desc_reg
            }
        }
    ' "$file")

    case "$scan_info" in
        no_target)
            log_skip "handleRemoteExceptionWithRetry not found in $(basename "$file") -> getKeyEntry(."
            ((SKIPPED_COUNT++))
            return 1
            ;;
        no_lam)
            log_skip "ExternalSyntheticLambda register not found in $(basename "$file") -> getKeyEntry(."
            ((SKIPPED_COUNT++))
            return 1
            ;;
    esac

    local payload_regs="${scan_info#ok:}"
    local lam_reg="${payload_regs%%:*}"
    local desc_reg="${payload_regs#*:}"

    awk -v m="$method_sig" -v lam="$lam_reg" -v desc="$desc_reg" '
        BEGIN { in_m = 0; injected = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; injected = 0; print; next }
            if (/^[ \t]*\.end method/) { in_m = 0; print; next }
            if (in_m && !injected && /invoke-(virtual|direct) .*, Landroid\/security\/KeyStore2;->handleRemoteExceptionWithRetry/) {
                print "    invoke-static {p0, " lam ", " desc "}, Lcom/android/internal/util/danda/OemPorts10TUtils;->onGetKeyEntry(Ljava/lang/Object;Ljava/lang/Object;Landroid/system/keystore2/KeyDescriptor;)Landroid/system/keystore2/KeyEntryResponse;"
                print ""
                print "    move-result-object " desc
                print ""
                print "    if-eqz " desc ", :cond_skip_spoofing"
                print ""
                print "    return-object " desc
                print ""
                print "    :cond_skip_spoofing"
                print ""
                injected = 1
            }
            print
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Patched getKeyEntry( in $(basename "$file")"
    ((PATCHED_COUNT++))
    return 0
}

patch_keystore_security_level_gen_key_pif() {
    local file="$1"
    local method_sig="generateKey(Landroid/system/keystore2/KeyDescriptor;"
    [[ ! -f "$file" ]] && { log_skip "KeyStoreSecurityLevel.smali not found in framework."; ((SKIPPED_COUNT++)); return 1; }

    local pre_status
    pre_status=$(awk -v m="$method_sig" '
        BEGIN { in_m = 0; found_m = 0; has_hook = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; found_m = 1; next }
            if (/^[ \t]*\.end method/) { if (in_m) exit; in_m = 0; next }
            if (in_m && index($0, "Lcom/android/internal/util/danda/OemPorts10TUtils;->genCertificate(") > 0) has_hook = 1
        }
        END {
            if (!found_m) print "no_method"
            else if (has_hook) print "already_patched"
            else print "needs_patch"
        }
    ' "$file")

    if [[ "$pre_status" == "no_method" ]]; then
        log_skip "generateKey(KeyDescriptor) not found in $(basename "$file")."
        ((SKIPPED_COUNT++))
        return 1
    fi

    if [[ "$pre_status" == "already_patched" ]]; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "$(basename "$file") -> generateKey("
            ((ALREADY_COUNT++))
            return 0
        fi
        log_info "Force re-patching $(basename "$file") -> generateKey(..."
        awk -v m="$method_sig" '
            BEGIN { in_m = 0; skip = 0 }
            {
                gsub(/\r/, "")
                if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; skip = 0; print; next }
                if (/^[ \t]*\.end method/) { in_m = 0; skip = 0; print; next }
                if (in_m) {
                    if (!skip && index($0, "Lcom/android/internal/util/danda/OemPorts10TUtils;->genCertificate(") > 0) {
                        skip = 1
                        next
                    }
                    if (skip == 1) {
                        if (/^[ \t]*:cond_skip_spoofing[ \t]*$/) skip = 2
                        next
                    }
                    if (skip == 2) {
                        if (/^[ \t]*$/) next
                        skip = 0
                    }
                }
                print
            }
        ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
    fi

    local scan_info
    scan_info=$(awk -v m="$method_sig" '
        BEGIN { in_m = 0; desc_l = ""; desc_p = ""; args_l = ""; args_p = ""; lam_reg = ""; ret_reg = ""; has_target = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; next }
            if (/^[ \t]*\.end method/) { if (in_m) exit; in_m = 0; next }
            if (in_m) {
                if (/^[ \t]*\.local[ \t]+/ && index($0, ", \"descriptor\"") > 0 && desc_l == "") {
                    r = $2; sub(/,$/, "", r); desc_l = r
                }
                if (/^[ \t]*\.param[ \t]+/ && index($0, ", \"descriptor\"") > 0 && desc_p == "") {
                    r = $2; sub(/,$/, "", r); desc_p = r
                }
                if (/^[ \t]*\.local[ \t]+/ && index($0, ", \"args\"") > 0) {
                    r = $2; sub(/,$/, "", r); args_l = r
                }
                if (/^[ \t]*\.param[ \t]+/ && index($0, ", \"args\"") > 0 && args_p == "") {
                    r = $2; sub(/,$/, "", r); args_p = r
                }
                if (/^[ \t]*\.local[ \t]+/ && /Landroid\/security\/KeyStoreSecurityLevel\$\$ExternalSyntheticLambda[0-9]*;/ && lam_reg == "") {
                    r = $2; sub(/,$/, "", r); lam_reg = r
                }
                if (/new-instance .*, Landroid\/security\/KeyStoreSecurityLevel\$\$ExternalSyntheticLambda/ && lam_reg == "") {
                    r = $2; sub(/,$/, "", r); lam_reg = r
                }
                if (/invoke-direct .*, Landroid\/security\/KeyStoreSecurityLevel;->(handleExceptions|retryBusyException)/) {
                    has_target = 1
                    if (lam_reg == "" && match($0, /\{[^}]+\}/)) {
                        args = substr($0, RSTART + 1, RLENGTH - 2)
                        n = split(args, arr, ",")
                        if (n >= 2) {
                            r = arr[2]; gsub(/^[ \t]+|[ \t]+$/, "", r)
                            lam_reg = r
                        }
                    }
                }
                if (/^[ \t]*return-object[ \t]+/ && ret_reg == "") {
                    ret_reg = $2
                }
            }
        }
        END {
            if (!has_target) print "no_target"
            else if (lam_reg == "") print "no_lam"
            else if (ret_reg == "") print "no_ret"
            else {
                desc = (desc_l != "" ? desc_l : (desc_p != "" ? desc_p : "p1"))
                args_r = (args_l != "" ? args_l : (args_p != "" ? args_p : "p3"))
                print "ok:" lam_reg ":" desc ":" args_r ":" ret_reg
            }
        }
    ' "$file")

    case "$scan_info" in
        no_target)
            log_skip "handleExceptions/retryBusyException not found in $(basename "$file") -> generateKey(."
            ((SKIPPED_COUNT++))
            return 1
            ;;
        no_lam)
            log_skip "ExternalSyntheticLambda register not found in $(basename "$file") -> generateKey(."
            ((SKIPPED_COUNT++))
            return 1
            ;;
        no_ret)
            log_skip "return-object not found in $(basename "$file") -> generateKey(."
            ((SKIPPED_COUNT++))
            return 1
            ;;
    esac

    local payload="${scan_info#ok:}"
    local lam_reg="${payload%%:*}"; payload="${payload#*:}"
    local desc_reg="${payload%%:*}"; payload="${payload#*:}"
    local args_reg="${payload%%:*}"
    local ret_reg="${payload#*:}"

    awk -v m="$method_sig" -v lam="$lam_reg" -v desc="$desc_reg" -v args_r="$args_reg" -v ret="$ret_reg" '
        BEGIN { in_m = 0; injected = 0 }
        {
            gsub(/\r/, "")
            if (/^[ \t]*\.method / && index($0, m) > 0) { in_m = 1; injected = 0; print; next }
            if (/^[ \t]*\.end method/) { in_m = 0; print; next }
            if (in_m && !injected && /invoke-direct .*, Landroid\/security\/KeyStoreSecurityLevel;->(handleExceptions|retryBusyException)/) {
                print "    invoke-static {p0, " lam ", " desc ", " args_r "}, Lcom/android/internal/util/danda/OemPorts10TUtils;->genCertificate(Ljava/lang/Object;Ljava/lang/Object;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;)Landroid/system/keystore2/KeyMetadata;"
                print ""
                print "    move-result-object " ret
                print ""
                print "    if-eqz " ret ", :cond_skip_spoofing"
                print ""
                print "    return-object " ret
                print ""
                print "    :cond_skip_spoofing"
                print ""
                injected = 1
            }
            print
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Patched generateKey( in $(basename "$file")"
    ((PATCHED_COUNT++))
    return 0
}

# =============================================================================
# PATCH: Play Integrity Fix (OemPorts10T-PIF) (framework.jar)
# 1. Instrumentation.smali -> newApplication(ClassLoader/Class, Context)
# 2. KeyStore2.smali -> deleteKey(KeyDescriptor), getKeyEntry(KeyDescriptor)
# 3. KeyStoreSecurityLevel.smali -> generateKey(KeyDescriptor, ...)
# =============================================================================
apply_pif_patch() {
    local fw_dir="$1"
    log_info "--- Applying Patch: Play Integrity Fix (OemPorts10T-PIF) (framework.jar) ---"

    # 1. Instrumentation.smali
    local f_inst
    f_inst=$(find_smali_path "$fw_dir" "android/app/Instrumentation.smali")
    if [[ -n "$f_inst" ]]; then
        log_info "Processing Instrumentation.smali..."
        patch_instrumentation_pif "$f_inst" \
            "newApplication(Ljava/lang/ClassLoader;Ljava/lang/String;Landroid/content/Context;)Landroid/app/Application;" \
            "newApplication(ClassLoader, String, Context)"
        patch_instrumentation_pif "$f_inst" \
            "newApplication(Ljava/lang/Class;Landroid/content/Context;)Landroid/app/Application;" \
            "newApplication(Class, Context)"
    else
        log_skip "Instrumentation.smali not found in framework."
        ((SKIPPED_COUNT++))
    fi

    # 2. KeyStore2.smali
    local f_ks2
    f_ks2=$(find_smali_path "$fw_dir" "android/security/KeyStore2.smali")
    if [[ -n "$f_ks2" ]]; then
        log_info "Processing KeyStore2.smali..."
        patch_keystore2_delete_pif "$f_ks2"
        patch_keystore2_get_key_entry_pif "$f_ks2"
    else
        log_skip "KeyStore2.smali not found in framework."
        ((SKIPPED_COUNT++))
    fi

    # 3. KeyStoreSecurityLevel.smali
    local f_ksl
    f_ksl=$(find_smali_path "$fw_dir" "android/security/KeyStoreSecurityLevel.smali")
    if [[ -n "$f_ksl" ]]; then
        log_info "Processing KeyStoreSecurityLevel.smali..."
        patch_keystore_security_level_gen_key_pif "$f_ksl"
    else
        log_skip "KeyStoreSecurityLevel.smali not found in framework."
        ((SKIPPED_COUNT++))
    fi
}

# =============================================================================
# Run Selected Patches & Print Execution Summary
# Alphabetical order: Framework (F) -> Services (Se) -> Settings (Set) -> SystemUI (Sy)
# =============================================================================
execute_patches() {
    local do_sec="$1" do_ota="$2" do_speed="$3" do_gphotos="${4:-false}" do_pif="${5:-false}" do_mod_menu="${6:-false}"

    reset_stats

    echo ""
    echo "============================================================"
    echo "  Kaorios Android Patcher"
    echo "============================================================"
    [[ -n "$FRAMEWORK_DIR" ]] && log_info "Framework Directory : $FRAMEWORK_DIR"
    [[ -n "$SERVICES_DIR" ]]  && log_info "Services Directory  : $SERVICES_DIR"
    [[ -n "$SETTINGS_DIR" ]]  && log_info "Settings Directory  : $SETTINGS_DIR"
    [[ -n "$SYSTEMUI_DIR" ]]  && log_info "SystemUI Directory  : $SYSTEMUI_DIR"
    log_info "Force Re-patch      : $([ "$FORCE_PATCH" -eq 1 ] && echo "YES" || echo "NO")"
    echo ""
    echo "Selected Patches to Run:"
    [[ "$do_pif" == "true" ]]      && echo "  [x] 1. Play Integrity Fix (framework.jar)"
    [[ "$do_gphotos" == "true" ]]  && echo "  [x] 2. Google Photos Unlimited (framework.jar)"
    [[ "$do_sec" == "true" ]]      && echo "  [x] 3. Disable Secure Flag (services.jar)"
    [[ "$do_ota" == "true" ]]      && echo "  [x] 4. OTA Update Availability (settings.apk)"
    [[ "$do_mod_menu" == "true" ]] && echo "  [x] 5. Modded Settings Menu (settings.apk res/)"
    [[ "$do_speed" == "true" ]]    && echo "  [x] 6. Network Speed Interval (systemui.apk)"
    echo "============================================================"
    echo ""

    [[ "$do_pif" == "true" ]]      && apply_pif_patch "$FRAMEWORK_DIR"
    [[ "$do_gphotos" == "true" ]]  && apply_gphotos_unlimited_patch "$FRAMEWORK_DIR"
    [[ "$do_sec" == "true" ]]      && apply_disable_secure_flag_patch "$SERVICES_DIR"
    [[ "$do_ota" == "true" ]]      && apply_ota_update_patch "$SETTINGS_DIR"
    [[ "$do_mod_menu" == "true" ]] && apply_modded_settings_menu_patch "$SETTINGS_DIR"
    [[ "$do_speed" == "true" ]]    && apply_speed_interval_patch "$SYSTEMUI_DIR"

    echo ""
    echo "============================================================"
    echo "  Patch Execution Summary"
    echo "============================================================"
    printf "  \033[0;32m%-22s\033[0m : %d\n" "Successfully Patched" "$PATCHED_COUNT"
    printf "  \033[0;35m%-22s\033[0m : %d\n" "Already Patched"      "$ALREADY_COUNT"
    printf "  \033[1;33m%-22s\033[0m : %d\n" "Skipped / Missing"    "$SKIPPED_COUNT"
    echo "============================================================"
    echo ""
}

show_help() {
    cat << 'EOF'
=============================================================================
KO_patch.sh - Kaorios Android Framework, Services, Settings & SystemUI Patcher
=============================================================================
Adapted from the design structure of dsv_patch.sh & URT.sh

References:
  Kaorios Toolbox (V2.0.3+)
  - Disable Secure Flag (standalone, SystemProperties):
    persist.sys.disable_secure_flag (default: true)
    DevicePolicyCacheImpl / WindowState / WindowStateAnimator / WindowManagerService
  - OTA Update Availability:
    Lcom/oplus/settings/feature/deviceinfo/controller/OtaUpdateController; -> getAvailabilityStatus
  - Status Bar Network Speed Interval:
    Lcom/oplus/systemui/statusbar/phone/netspeed/OplusNetworkSpeedControllerExImpl; -> updateNetworkSpeed
  - Google Photos Unlimited (PixelXLSpoof):
    Landroid/app/ActivityThread; -> handleBindApplication (PixelXLSpoof.init)
    Landroid/app/ApplicationPackageManager; -> hasSystemFeature (PixelXLSpoof.shouldSpoofFeature)
    Landroid/os/Build; & Landroid/os/Build$VERSION; -> non-final spoofed fields
  - Play Integrity Fix (OemPorts10T-PIF):
    Landroid/app/Instrumentation; -> newApplication (OemPorts10TUtils.onNewApplication)
    Landroid/security/KeyStore2; -> deleteKey, getKeyEntry (OemPorts10TUtils.onDeleteKey/onGetKeyEntry)
    Landroid/security/KeyStoreSecurityLevel; -> generateKey (OemPorts10TUtils.genCertificate)

Usage:
  ./KO_patch.sh [options] [patches]

Directories:
  --framework, -f <path>   Path to decompiled framework.jar directory
  --services, -s <path>    Path to decompiled services.jar directory
  --settings, -st <path>   Path to decompiled Settings (settings.apk) directory
  --systemui, -ui <path>   Path to decompiled SystemUI (MiuiSystemUI) directory
  --work-dir, -w <path>    Working directory for auto-detection (default: .)

Patch Selection:
  --pif, -pf               1. Play Integrity Fix (framework.jar)
  --gphotos-unlimited, -gp 2. Google Photos Unlimited (framework.jar)
  --secure-flag, -sf       3. Disable Secure Flag (services.jar)
  --ota-update, -ou        4. OTA Update Availability (settings.apk)
  --modded-menu, -mm       5. Modded Settings Menu (settings.apk res/)
  --speed-interval, -si    6. Network Speed Interval (systemui.apk)
  --dsv                    Run dsv_patch.sh (framework + services)
  --dsv-lite               Run dsv_patch_lite.sh (framework + services)

Options:
  --force                  Force re-patch even if already patched
  --interactive, -i        Force interactive menu mode
  --help, -h               Show this help message
=============================================================================
EOF
}

validate_cli_dir() {
    local dir="$1" name="$2" flag="$3"
    if [[ -z "$dir" ]]; then
        log_error "$name directory path is required ($flag <path>)."
        exit 1
    fi
    if [[ ! -d "$dir" ]]; then
        log_error "$name directory not found: $dir"
        exit 1
    fi
}

run_dsv_patcher() {
    local script_name="$1"
    local script_path="${SCRIPT_DIR}/${script_name}"
    if [[ ! -f "$script_path" ]]; then
        log_error "$script_name not found in $SCRIPT_DIR"
        return 1
    fi

    local -a args=(--framework "$FRAMEWORK_DIR" --services "$SERVICES_DIR")
    [[ "$FORCE_PATCH" -eq 1 ]] && args+=(--force)

    log_info "Launching $script_name..."
    (
        unset _PATCH_LF
        bash "$script_path" "${args[@]}"
    )
}

CHOSEN_DSV_SCRIPT=""

choose_dsv_script() {
    CHOSEN_DSV_SCRIPT=""
    local has_reg=false has_lite=false
    [[ -f "${SCRIPT_DIR}/dsv_patch.sh" ]] && has_reg=true
    [[ -f "${SCRIPT_DIR}/dsv_patch_lite.sh" ]] && has_lite=true

    if [[ "$has_reg" == "false" && "$has_lite" == "false" ]]; then
        log_error "Neither dsv_patch.sh nor dsv_patch_lite.sh was found in: $SCRIPT_DIR"
        return 1
    fi

    local reg_status="" lite_status=""
    [[ "$has_reg" == "false" ]]  && reg_status=" ${RED}[NOT FOUND]${NC}"
    [[ "$has_lite" == "false" ]] && lite_status=" ${RED}[NOT FOUND]${NC}"

    echo ""
    echo "Select DSV Patch version:"
    echo -e "  [1] Regular (dsv_patch.sh)${reg_status}"
    echo -e "  [2] Lite (dsv_patch_lite.sh)${lite_status}"
    echo "  [c] Cancel"
    echo ""
    read -rp "Select version [1-2, or 'c' to cancel]: " dsv_choice || return 1
    dsv_choice="${dsv_choice%$'\r'}"

    local target_script=""
    case "$dsv_choice" in
        1|[Rr]|[Rr]egular) target_script="dsv_patch.sh" ;;
        2|[Ll]|[Ll]ite)    target_script="dsv_patch_lite.sh" ;;
        [Cc])
            log_info "Cancelled."
            return 1
            ;;
        *)
            log_warn "Invalid selection. Please choose 1, 2, or 'c'."
            return 1
            ;;
    esac

    if [[ ! -f "${SCRIPT_DIR}/${target_script}" ]]; then
        log_error "$target_script not found in: $SCRIPT_DIR"
        return 1
    fi

    CHOSEN_DSV_SCRIPT="$target_script"
    return 0
}

select_and_run_dsv_patcher() {
    choose_dsv_script || return 1
    prompt_for_targets true true false false && run_dsv_patcher "$CHOSEN_DSV_SCRIPT"
}

# =============================================================================
# CLI Argument parsing
# =============================================================================
FRAMEWORK_DIR=""
SERVICES_DIR=""
SETTINGS_DIR=""
SYSTEMUI_DIR=""
WORK_DIR="."
DO_SECURE_FLAG=false
DO_OTA_UPDATE=false
DO_MODDED_MENU=false
DO_SPEED_INTERVAL=false
DO_GPHOTOS=false
DO_PIF=false
DO_DSV=false
DO_DSV_LITE=false
FORCE_PATCH=0
CLI_MODE=false
FORCE_INTERACTIVE=false

while [[ $# -gt 0 ]]; do
    case "$1" in
        --framework|-f)              FRAMEWORK_DIR="$2";       CLI_MODE=true; shift 2 ;;
        --services|-s)               SERVICES_DIR="$2";        CLI_MODE=true; shift 2 ;;
        --settings|-st)              SETTINGS_DIR="$2";        CLI_MODE=true; shift 2 ;;
        --systemui|-ui)              SYSTEMUI_DIR="$2";        CLI_MODE=true; shift 2 ;;
        --work-dir|-w)               WORK_DIR="$2";            shift 2 ;;
        --secure-flag|-sf)           DO_SECURE_FLAG=true;      CLI_MODE=true; shift 1 ;;
        --ota-update|-ou)            DO_OTA_UPDATE=true;       CLI_MODE=true; shift 1 ;;
        --modded-menu|-mm)           DO_MODDED_MENU=true;      CLI_MODE=true; shift 1 ;;
        --speed-interval|-si)        DO_SPEED_INTERVAL=true;   CLI_MODE=true; shift 1 ;;
        --gphotos-unlimited|--gphotos|-gp) DO_GPHOTOS=true;    CLI_MODE=true; shift 1 ;;
        --pif|-pf)                   DO_PIF=true;              CLI_MODE=true; shift 1 ;;
        --dsv)                       DO_DSV=true;              CLI_MODE=true; shift 1 ;;
        --dsv-lite)                  DO_DSV_LITE=true;         CLI_MODE=true; shift 1 ;;
        --force)              FORCE_PATCH=1; shift 1 ;;
        --interactive|-i)     FORCE_INTERACTIVE=true; shift 1 ;;
        --help|-h)            show_help; exit 0 ;;
        *)                    log_error "Unknown argument: $1"; exit 1 ;;
    esac
done

# If CLI mode with flags, validate and run non-interactively
if [[ "$CLI_MODE" == "true" && "$FORCE_INTERACTIVE" == "false" ]]; then
    if [[ "$DO_SECURE_FLAG" == "false" && "$DO_OTA_UPDATE" == "false" && "$DO_MODDED_MENU" == "false" && "$DO_SPEED_INTERVAL" == "false" && "$DO_GPHOTOS" == "false" && "$DO_PIF" == "false" && "$DO_DSV" == "false" && "$DO_DSV_LITE" == "false" ]]; then
        [[ -n "$FRAMEWORK_DIR" ]] && { DO_GPHOTOS=true; DO_PIF=true; }
        [[ -n "$SERVICES_DIR" ]]  && DO_SECURE_FLAG=true
        [[ -n "$SETTINGS_DIR" ]]  && { DO_OTA_UPDATE=true; DO_MODDED_MENU=true; }
        [[ -n "$SYSTEMUI_DIR" ]]  && DO_SPEED_INTERVAL=true
    fi

    # Validation in alphabetical order: Framework -> Services -> Settings -> SystemUI
    [[ "$DO_GPHOTOS" == "true" || "$DO_PIF" == "true" || "$DO_DSV" == "true" || "$DO_DSV_LITE" == "true" ]] && validate_cli_dir "$FRAMEWORK_DIR" "Framework" "--framework"
    [[ "$DO_SECURE_FLAG" == "true" || "$DO_DSV" == "true" || "$DO_DSV_LITE" == "true" ]] && validate_cli_dir "$SERVICES_DIR"  "Services"  "--services"
    [[ "$DO_OTA_UPDATE" == "true" || "$DO_MODDED_MENU" == "true" ]] && validate_cli_dir "$SETTINGS_DIR"  "Settings"  "--settings"
    [[ "$DO_SPEED_INTERVAL" == "true" ]] && validate_cli_dir "$SYSTEMUI_DIR"  "SystemUI"  "--systemui"

    if [[ "$DO_SECURE_FLAG" == "true" || "$DO_OTA_UPDATE" == "true" || "$DO_MODDED_MENU" == "true" || "$DO_SPEED_INTERVAL" == "true" || "$DO_GPHOTOS" == "true" || "$DO_PIF" == "true" ]]; then
        execute_patches "$DO_SECURE_FLAG" "$DO_OTA_UPDATE" "$DO_SPEED_INTERVAL" "$DO_GPHOTOS" "$DO_PIF" "$DO_MODDED_MENU"
    fi
    [[ "$DO_DSV" == "true" ]]      && { run_dsv_patcher "dsv_patch.sh" || exit 1; }
    [[ "$DO_DSV_LITE" == "true" ]] && { run_dsv_patcher "dsv_patch_lite.sh" || exit 1; }
    exit 0
fi

# =============================================================================
# Interactive Menu Loop
# =============================================================================
auto_detect_dirs

while true; do
    echo ""
    echo "============================================================"
    echo "  Kaorios Android Patcher"
    echo "  [Work Dir: $WORK_DIR | Force Mode: $([ "$FORCE_PATCH" -eq 1 ] && echo -e "${RED}ON${NC}" || echo "OFF")]"
    echo "============================================================"
    echo "1. Play Integrity Fix (framework.jar)"
    echo "2. DSV Patch (dsv_patch.sh / dsv_patch_lite.sh - framework + services)"
    echo "3. Google Photos Unlimited (framework.jar)"
    echo "4. Disable Secure Flag (services.jar)"
    echo "5. OTA Update Availability (settings.apk)"
    echo "6. Modded Settings Menu (settings.apk res/)"
    echo "7. Network Speed Interval (systemui.apk)"
    echo "8. Custom Patch Selection (e.g. 1 3, 1-7, all)"
    echo "9. Toggle Force Re-patch (Current: $([ "$FORCE_PATCH" -eq 1 ] && echo "ON" || echo "OFF"))"
    echo "10. Change Working Directory"
    echo "0. Exit"
    echo "------------------------------------------------------------"
    read -rp "Select an option [0-10]: " main_choice || { echo ""; exit 0; }
    main_choice="${main_choice%$'\r'}"

    case "$main_choice" in
        1)
            prompt_for_targets true false false false && execute_patches false false false false true false
            ;;
        2)
            select_and_run_dsv_patcher
            ;;
        3)
            prompt_for_targets true false false false && execute_patches false false false true false false
            ;;
        4)
            prompt_for_targets false true false false && execute_patches true false false false false false
            ;;
        5)
            prompt_for_targets false false true false && execute_patches false true false false false false
            ;;
        6)
            prompt_for_targets false false true false && execute_patches false false false false false true
            ;;
        7)
            prompt_for_targets false false false true && execute_patches false false true false false false
            ;;
        8)
            echo ""
            echo "Available Patches:"
            echo "  [1] Play Integrity Fix (framework.jar)"
            echo "  [2] DSV Patch (dsv_patch.sh / dsv_patch_lite.sh - framework + services)"
            echo "  [3] Google Photos Unlimited (framework.jar)"
            echo "  [4] Disable Secure Flag (services.jar)"
            echo "  [5] OTA Update Availability (settings.apk)"
            echo "  [6] Modded Settings Menu (settings.apk res/)"
            echo "  [7] Network Speed Interval (systemui.apk)"
            echo ""
            read -rp "Enter selection (e.g. 1 3, 1-7, all, or 'c' to cancel): " custom_sel || continue
            custom_sel="${custom_sel%$'\r'}"
            [[ "$custom_sel" =~ ^[Cc]$ ]] && continue

            selected_patches=$(parse_selection 7 "$custom_sel")
            run_dsv=false run_sec=false run_ota=false run_mod_menu=false run_speed=false run_gphotos=false run_pif=false
            req_fw=false req_svc=false req_st=false

            for p in $selected_patches; do
                [ "$p" -eq 1 ] && run_pif=true
                [ "$p" -eq 2 ] && run_dsv=true
                [ "$p" -eq 3 ] && run_gphotos=true
                [ "$p" -eq 4 ] && run_sec=true
                [ "$p" -eq 5 ] && run_ota=true
                [ "$p" -eq 6 ] && run_mod_menu=true
                [ "$p" -eq 7 ] && run_speed=true
            done

            if [ "$run_dsv" = false ] && [ "$run_sec" = false ] && [ "$run_ota" = false ] && [ "$run_mod_menu" = false ] && [ "$run_speed" = false ] && [ "$run_gphotos" = false ] && [ "$run_pif" = false ]; then
                log_warn "No valid patches selected."
                continue
            fi

            if [[ "$run_dsv" == "true" ]]; then
                choose_dsv_script || continue
                req_fw=true
                req_svc=true
            fi
            if [[ "$run_gphotos" == "true" || "$run_pif" == "true" ]]; then
                req_fw=true
            fi
            if [[ "$run_sec" == "true" ]]; then
                req_svc=true
            fi
            if [[ "$run_ota" == "true" || "$run_mod_menu" == "true" ]]; then
                req_st=true
            fi

            if prompt_for_targets "$req_fw" "$req_svc" "$req_st" "$run_speed"; then
                [[ "$run_dsv" == "true" ]] && run_dsv_patcher "$CHOSEN_DSV_SCRIPT"
                if [[ "$run_sec" == "true" || "$run_ota" == "true" || "$run_mod_menu" == "true" || "$run_speed" == "true" || "$run_gphotos" == "true" || "$run_pif" == "true" ]]; then
                    execute_patches "$run_sec" "$run_ota" "$run_speed" "$run_gphotos" "$run_pif" "$run_mod_menu"
                fi
            fi
            ;;
        9)
            if [ "$FORCE_PATCH" -eq 1 ]; then
                FORCE_PATCH=0
                log_info "Force re-patch mode DISABLED."
            else
                FORCE_PATCH=1
                log_warn "Force re-patch mode ENABLED."
            fi
            ;;
        10)
            read -rp "Enter new working directory path [current: $WORK_DIR]: " new_wd
            new_wd="$(echo "$new_wd" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
            new_wd="${new_wd:-.}"
            if [ -d "$new_wd" ]; then
                WORK_DIR="$new_wd"
                FRAMEWORK_DIR="" SERVICES_DIR="" SETTINGS_DIR="" SYSTEMUI_DIR=""
                auto_detect_dirs
                log_success "Working directory set to: $WORK_DIR"
            else
                log_error "Directory '$new_wd' does not exist."
            fi
            ;;
        0)
            log_info "Exiting Kaorios Patcher."
            exit 0
            ;;
        *)
            log_warn "Invalid selection. Please choose 0-10."
            ;;
    esac
done
