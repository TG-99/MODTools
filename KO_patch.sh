#!/bin/bash
# =============================================================================
# KO_patch.sh - Kaorios Android Framework, Services, Settings & SystemUI Patcher
# =============================================================================
# Adapted from the design structure of dsv_patch.sh & URT.sh
#
# References:
#   Kaorios Toolbox (V2.0.3+)
#   - Hide Developer / ADB Status:
#     Landroid/provider/Settings$NameValueCache; -> getStringForUser
#   - Disable Secure Flag:
#     https://github.com/hzzmonetvn/Kaorios-Toolbox/blob/main/Toolbox-docs/V2.0.3%2B/Disable_Secure_Flag.md
#   - OTA Update Availability:
#     Lcom/oplus/settings/feature/deviceinfo/controller/OtaUpdateController; -> getAvailabilityStatus
#   - Status Bar Network Speed Interval:
#     Lcom/oplus/systemui/statusbar/phone/netspeed/OplusNetworkSpeedControllerExImpl; -> updateNetworkSpeed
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
#   --all, -a                Apply all patches (Framework + Services + Settings + SystemUI)
#   --hide-dev, -hd          1. Hide Developer / ADB Status (framework.jar)
#   --secure-flag, -sf       2. Disable Secure Flag (services.jar)
#   --ota-update, -ou        3. OTA Update Availability (settings.apk)
#   --speed-interval, -si    4. Network Speed Interval (systemui.apk)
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
# Workspace & Directory Auto-Detection
# Alphabetical order: framework -> services -> settings -> systemui
# Supports directory paths containing spaces.
# =============================================================================
find_candidate_dirs() {
    local target_type="$1"
    local sig_file="" name_pat=""

    case "$target_type" in
        framework) name_pat="[Ff]ramework"; sig_file="Settings\$NameValueCache.smali" ;;
        services)  name_pat="[Ss]ervice";   sig_file="WindowState.smali" ;;
        settings)  name_pat="[Ss]etting";   sig_file="OtaUpdateController.smali" ;;
        systemui)  name_pat="[Ss]ystem[Uu][Ii]"; sig_file="OplusNetworkSpeedControllerExImpl.smali" ;;
    esac

    for dir in "$WORK_DIR"/*/; do
        [ -d "$dir" ] || continue
        local bname
        bname="$(basename "$dir")"
        if [[ "$bname" =~ $name_pat ]]; then
            echo "$dir"
            continue
        fi
        if [ -n "$sig_file" ] && [ -n "$(find_smali "$dir" "$sig_file")" ]; then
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
        echo ""
        echo -e "${CYAN}Available detected $label folder(s) in '$WORK_DIR':${NC}"
        for i in "${!candidates[@]}"; do
            printf "  [%2d] %s\n" "$((i + 1))" "${candidates[$i]}"
        done
        echo "  [ m] Enter custom directory path manually"
        echo "  [ c] Cancel"
        echo ""
        read -rp "Select $label directory [1-$total, 'm', or 'c']: " choice

        [[ "$choice" =~ ^[Cc]$ ]] && return 1

        if [[ "$choice" =~ ^[Mm]$ ]]; then
            read -rp "Enter target $label directory path (or 'c' to cancel): " custom_dir
            custom_dir="$(echo "$custom_dir" | sed -e 's/^[[:space:]]*//' -e 's/[[:space:]]*$//')"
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

    if [[ "$req_fw" == "true" && -z "$FRAMEWORK_DIR" ]]; then
        FRAMEWORK_DIR=$(select_directory "framework" "Framework") || { log_warn "Framework directory selection cancelled. Operation aborted."; return 1; }
        [[ -z "$FRAMEWORK_DIR" ]] && return 1
    fi
    if [[ "$req_svc" == "true" && -z "$SERVICES_DIR" ]]; then
        SERVICES_DIR=$(select_directory "services" "Services") || { log_warn "Services directory selection cancelled. Operation aborted."; return 1; }
        [[ -z "$SERVICES_DIR" ]] && return 1
    fi
    if [[ "$req_st" == "true" && -z "$SETTINGS_DIR" ]]; then
        SETTINGS_DIR=$(select_directory "settings" "Settings") || { log_warn "Settings directory selection cancelled. Operation aborted."; return 1; }
        [[ -z "$SETTINGS_DIR" ]] && return 1
    fi
    if [[ "$req_ui" == "true" && -z "$SYSTEMUI_DIR" ]]; then
        SYSTEMUI_DIR=$(select_directory "systemui" "SystemUI") || { log_warn "SystemUI directory selection cancelled. Operation aborted."; return 1; }
        [[ -z "$SYSTEMUI_DIR" ]] && return 1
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
                        if (!skip && (index($0, "KaoriosHook") > 0 || index($0, ":" g) > 0)) {
                            skip = 1
                            next
                        }
                        if (skip) {
                            if ($0 ~ ("^[ \t]*:" g "[ \t]*$")) skip = 0
                            next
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
            if (in_m && !injected && /^[ \t]*\.(registers|locals)[ \t]+[0-9]+/) {
                reg_type = ($0 ~ /^[ \t]*\.registers/) ? ".registers" : ".locals"
                match($0, /[0-9]+/)
                cur = substr($0, RSTART, RLENGTH) + 0
                if (cur < min_reg) cur = min_reg
                print "    " reg_type " " cur "\n\n" hook "\n"
                injected = 1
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

    if grep -qF "cond_kaorios_sec_wms" "$file" 2>/dev/null; then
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
                if (index($0, "Landroid/security/kaorios/KaoriosHook;->isSecureFlag()Z") > 0) { skip = 1; next }
                if (skip) {
                    if (index($0, ":cond_kaorios_sec_wms") > 0) skip = 0
                    next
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
                    print "\n    invoke-static {}, Landroid/security/kaorios/KaoriosHook;->isSecureFlag()Z\n\n    move-result " use_reg "\n\n    if-eqz " use_reg ", :cond_kaorios_sec_wms\n\n    const/4 " res_reg ", 0x0\n\n    :cond_kaorios_sec_wms\n"
                }
            }
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Patched notAllowCaptureDisplay in $(basename "$file")"
    ((PATCHED_COUNT++))
    return 0
}

# =============================================================================
# PATCH 1: Hide Developer / ADB Status (framework.jar)
# =============================================================================
apply_hide_dev_status_patch() {
    local fw_dir="$1"
    log_info "--- Applying Patch 1: Hide Developer / ADB Status (framework.jar) ---"

    local f_nvc
    f_nvc=$(find_smali "$fw_dir" "Settings\$NameValueCache.smali")
    if [[ -z "$f_nvc" ]]; then
        log_skip "Settings\$NameValueCache.smali not found in framework."
        ((SKIPPED_COUNT++))
        return 1
    fi

    log_info "Processing Settings\$NameValueCache.smali..."
    local hook_code="    if-eqz p2, :kaorios_dev_stock

    invoke-static/range {p1 .. p3}, Landroid/security/kaorios/KaoriosHook;->shouldHideDevStatusFromNameValueCache(Landroid/content/ContentResolver;Ljava/lang/String;I)Z

    move-result v0

    if-eqz v0, :kaorios_dev_stock

    const-string v0, \"0\"

    return-object v0

    :kaorios_dev_stock"

    inject_at_method_head "$f_nvc" "getStringForUser(" "$hook_code" 5 "kaorios_dev_stock"
}

# =============================================================================
# PATCH 2: Disable Secure Flag (services.jar)
# =============================================================================
apply_disable_secure_flag_patch() {
    local svc_dir="$1"
    log_info "--- Applying Patch 2: Disable Secure Flag (services.jar) ---"

    # 1. DevicePolicyCacheImpl.smali
    local f_dpc
    f_dpc=$(find_smali "$svc_dir" "DevicePolicyCacheImpl.smali")
    if [[ -n "$f_dpc" ]]; then
        log_info "Processing DevicePolicyCacheImpl.smali..."
        local hook_dpc="    invoke-static {}, Landroid/security/kaorios/KaoriosHook;->isSecureFlag()Z

    move-result v0

    if-eqz v0, :cond_kaorios_sec_dpc

    const/4 v0, 0x1

    return v0

    :cond_kaorios_sec_dpc"
        inject_at_method_head "$f_dpc" "isScreenCaptureAllowed(" "$hook_dpc" 2 "cond_kaorios_sec_dpc"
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
        local hook_is_sec="    invoke-static {}, Landroid/security/kaorios/KaoriosHook;->isSecureFlag()Z

    move-result v0

    if-eqz v0, :cond_kaorios_sec_isl

    const/4 v0, 0x0

    return v0

    :cond_kaorios_sec_isl"

        local hook_set_sec="    invoke-static {}, Landroid/security/kaorios/KaoriosHook;->isSecureFlag()Z

    move-result v0

    if-eqz v0, :cond_kaorios_sec_ssl

    return-void

    :cond_kaorios_sec_ssl"

        for file in "${ws_targets[@]}"; do
            log_info "Processing $(basename "$file")..."
            inject_at_method_head "$file" "isSecureLocked(" "$hook_is_sec" 2 "cond_kaorios_sec_isl"
            inject_at_method_head "$file" "setSecureLocked(" "$hook_set_sec" 2 "cond_kaorios_sec_ssl"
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
# Run Selected Patches & Print Execution Summary
# Alphabetical order: Framework (F) -> Services (Se) -> Settings (Set) -> SystemUI (Sy)
# =============================================================================
execute_patches() {
    local do_dev="$1" do_sec="$2" do_ota="$3" do_speed="$4"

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
    [[ "$do_dev" == "true" ]]   && echo "  [x] 1. Hide Developer / ADB Status (framework.jar)"
    [[ "$do_sec" == "true" ]]   && echo "  [x] 2. Disable Secure Flag (services.jar)"
    [[ "$do_ota" == "true" ]]   && echo "  [x] 3. OTA Update Availability (settings.apk)"
    [[ "$do_speed" == "true" ]] && echo "  [x] 4. Network Speed Interval (systemui.apk)"
    echo "============================================================"
    echo ""

    [[ "$do_dev" == "true" ]]   && apply_hide_dev_status_patch "$FRAMEWORK_DIR"
    [[ "$do_sec" == "true" ]]   && apply_disable_secure_flag_patch "$SERVICES_DIR"
    [[ "$do_ota" == "true" ]]   && apply_ota_update_patch "$SETTINGS_DIR"
    [[ "$do_speed" == "true" ]] && apply_speed_interval_patch "$SYSTEMUI_DIR"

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
  - Hide Developer / ADB Status:
    Landroid/provider/Settings$NameValueCache; -> getStringForUser
  - Disable Secure Flag:
    https://github.com/hzzmonetvn/Kaorios-Toolbox/blob/main/Toolbox-docs/V2.0.3%2B/Disable_Secure_Flag.md
  - OTA Update Availability:
    Lcom/oplus/settings/feature/deviceinfo/controller/OtaUpdateController; -> getAvailabilityStatus
  - Status Bar Network Speed Interval:
    Lcom/oplus/systemui/statusbar/phone/netspeed/OplusNetworkSpeedControllerExImpl; -> updateNetworkSpeed

Usage:
  ./KO_patch.sh [options] [patches]

Directories:
  --framework, -f <path>   Path to decompiled framework.jar directory
  --services, -s <path>    Path to decompiled services.jar directory
  --settings, -st <path>   Path to decompiled Settings (settings.apk) directory
  --systemui, -ui <path>   Path to decompiled SystemUI (MiuiSystemUI) directory
  --work-dir, -w <path>    Working directory for auto-detection (default: .)

Patch Selection:
  --all, -a                Apply all patches (Framework + Services + Settings + SystemUI)
  --hide-dev, -hd          1. Hide Developer / ADB Status (framework.jar)
  --secure-flag, -sf       2. Disable Secure Flag (services.jar)
  --ota-update, -ou        3. OTA Update Availability (settings.apk)
  --speed-interval, -si    4. Network Speed Interval (systemui.apk)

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

# =============================================================================
# CLI Argument parsing
# =============================================================================
FRAMEWORK_DIR=""
SERVICES_DIR=""
SETTINGS_DIR=""
SYSTEMUI_DIR=""
WORK_DIR="."
DO_HIDE_DEV=false
DO_SECURE_FLAG=false
DO_OTA_UPDATE=false
DO_SPEED_INTERVAL=false
FORCE_PATCH=0
CLI_MODE=false
FORCE_INTERACTIVE=false

while [[ $# -gt 0 ]]; do
    case "$1" in
        --framework|-f)       FRAMEWORK_DIR="$2";       CLI_MODE=true; shift 2 ;;
        --services|-s)        SERVICES_DIR="$2";        CLI_MODE=true; shift 2 ;;
        --settings|-st)       SETTINGS_DIR="$2";        CLI_MODE=true; shift 2 ;;
        --systemui|-ui)       SYSTEMUI_DIR="$2";        CLI_MODE=true; shift 2 ;;
        --work-dir|-w)        WORK_DIR="$2";            shift 2 ;;
        --hide-dev|-hd)       DO_HIDE_DEV=true;         CLI_MODE=true; shift 1 ;;
        --secure-flag|-sf)    DO_SECURE_FLAG=true;      CLI_MODE=true; shift 1 ;;
        --ota-update|-ou)     DO_OTA_UPDATE=true;       CLI_MODE=true; shift 1 ;;
        --speed-interval|-si) DO_SPEED_INTERVAL=true;   CLI_MODE=true; shift 1 ;;
        --all|-a)
            DO_HIDE_DEV=true
            DO_SECURE_FLAG=true
            DO_OTA_UPDATE=true
            DO_SPEED_INTERVAL=true
            CLI_MODE=true
            shift 1
            ;;
        --force)              FORCE_PATCH=1; shift 1 ;;
        --interactive|-i)     FORCE_INTERACTIVE=true; shift 1 ;;
        --help|-h)            show_help; exit 0 ;;
        *)                    log_error "Unknown argument: $1"; exit 1 ;;
    esac
done

# If CLI mode with flags, validate and run non-interactively
if [[ "$CLI_MODE" == "true" && "$FORCE_INTERACTIVE" == "false" ]]; then
    if [[ "$DO_HIDE_DEV" == "false" && "$DO_SECURE_FLAG" == "false" && "$DO_OTA_UPDATE" == "false" && "$DO_SPEED_INTERVAL" == "false" ]]; then
        [[ -n "$FRAMEWORK_DIR" ]] && DO_HIDE_DEV=true
        [[ -n "$SERVICES_DIR" ]]  && DO_SECURE_FLAG=true
        [[ -n "$SETTINGS_DIR" ]]  && DO_OTA_UPDATE=true
        [[ -n "$SYSTEMUI_DIR" ]]  && DO_SPEED_INTERVAL=true
    fi

    # Validation in alphabetical order: Framework -> Services -> Settings -> SystemUI
    [[ "$DO_HIDE_DEV" == "true" ]]       && validate_cli_dir "$FRAMEWORK_DIR" "Framework" "--framework"
    [[ "$DO_SECURE_FLAG" == "true" ]]    && validate_cli_dir "$SERVICES_DIR"  "Services"  "--services"
    [[ "$DO_OTA_UPDATE" == "true" ]]     && validate_cli_dir "$SETTINGS_DIR"  "Settings"  "--settings"
    [[ "$DO_SPEED_INTERVAL" == "true" ]] && validate_cli_dir "$SYSTEMUI_DIR"  "SystemUI"  "--systemui"

    execute_patches "$DO_HIDE_DEV" "$DO_SECURE_FLAG" "$DO_OTA_UPDATE" "$DO_SPEED_INTERVAL"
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
    echo "1. Apply All Patches (Framework + Services + Settings + SystemUI)"
    echo "2. Hide Developer / ADB Status (framework.jar)"
    echo "3. Disable Secure Flag (services.jar)"
    echo "4. OTA Update Availability (settings.apk)"
    echo "5. Network Speed Interval (systemui.apk)"
    echo "6. Custom Patch Selection (e.g. 1 3, 1-4, all)"
    echo "7. Toggle Force Re-patch (Current: $([ "$FORCE_PATCH" -eq 1 ] && echo "ON" || echo "OFF"))"
    echo "8. Change Working Directory"
    echo "9. Exit"
    echo "------------------------------------------------------------"
    read -rp "Select an option [1-9]: " main_choice

    case "$main_choice" in
        1)
            prompt_for_targets true true true true && execute_patches true true true true
            ;;
        2)
            prompt_for_targets true false false false && execute_patches true false false false
            ;;
        3)
            prompt_for_targets false true false false && execute_patches false true false false
            ;;
        4)
            prompt_for_targets false false true false && execute_patches false false true false
            ;;
        5)
            prompt_for_targets false false false true && execute_patches false false false true
            ;;
        6)
            echo ""
            echo "Available Patches:"
            echo "  [1] Hide Developer / ADB Status (framework.jar)"
            echo "  [2] Disable Secure Flag (services.jar)"
            echo "  [3] OTA Update Availability (settings.apk)"
            echo "  [4] Network Speed Interval (systemui.apk)"
            echo ""
            read -rp "Enter selection (e.g. 1 3, 1-4, all, or 'c' to cancel): " custom_sel
            [[ "$custom_sel" =~ ^[Cc]$ ]] && continue

            selected_patches=$(parse_selection 4 "$custom_sel")
            run_dev=false run_sec=false run_ota=false run_speed=false

            for p in $selected_patches; do
                [ "$p" -eq 1 ] && run_dev=true
                [ "$p" -eq 2 ] && run_sec=true
                [ "$p" -eq 3 ] && run_ota=true
                [ "$p" -eq 4 ] && run_speed=true
            done

            if [ "$run_dev" = false ] && [ "$run_sec" = false ] && [ "$run_ota" = false ] && [ "$run_speed" = false ]; then
                log_warn "No valid patches selected."
                continue
            fi

            prompt_for_targets "$run_dev" "$run_sec" "$run_ota" "$run_speed" && \
                execute_patches "$run_dev" "$run_sec" "$run_ota" "$run_speed"
            ;;
        7)
            if [ "$FORCE_PATCH" -eq 1 ]; then
                FORCE_PATCH=0
                log_info "Force re-patch mode DISABLED."
            else
                FORCE_PATCH=1
                log_warn "Force re-patch mode ENABLED."
            fi
            ;;
        8)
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
        9)
            log_info "Exiting Kaorios Patcher."
            exit 0
            ;;
        *)
            log_warn "Invalid selection. Please choose 1-9."
            ;;
    esac
done
