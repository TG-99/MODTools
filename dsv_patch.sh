#!/bin/bash
# =============================================================================
# dsv_patch.sh - Android Framework/Services Signature Bypass Patcher
# =============================================================================
# Usage:
#   ./dsv_patch.sh --framework <path/to/framework_dir> --services <path/to/services_dir> [options]
#
# Options:
#   --framework, -f <path>   Path to decompiled framework directory
#   --services, -s  <path>   Path to decompiled services directory
#   --force                  Force re-patch even if already patched
#   --help, -h               Show this help message
#
# Description:
#   Patches decompiled smali files (output of apktool or similar) to bypass
#   Android signature verification checks using the CorePatchHelper helper class.
#   Prevents repeat/duplicate patching if already applied.
#
#   Targets standard AOSP & OEM framework and services smali files.
#
# Requirements:
#   - bash (or any POSIX-compatible shell)
#   - find, awk, sed, cp, mkdir (standard Unix tools - no Python required)
# =============================================================================

# CRLF guard: always run from a temp LF-clean copy of this script.
# The _PATCH_LF env var prevents infinite re-exec loops.
if [[ -z "$_PATCH_LF" ]]; then
    _TMPDIR="${TMPDIR:-${TEMP:-${TMP:-/tmp}}}"
    _TMP=$(mktemp "${_TMPDIR}/patch_XXXX.sh" 2>/dev/null || echo "${_TMPDIR}/patch_$$.sh")
    awk '{gsub(/\r/,""); print}' "$0" > "$_TMP" && {
        export _PATCH_LF=1
        exec bash "$_TMP" "$@"
        # exec replaces the process; lines below are never reached
    }
    # awk failed (e.g. disk full) — clean up and abort
    rm -f "$_TMP"
    exit 1
fi

# Note: we do NOT use set -e — patches may legitimately skip missing methods.

# ---- Color codes ----
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
PURPLE='\033[0;35m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# ---- Logging helpers ----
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
log_error()           { printf "\033[0;31m[ERROR]\033[0m            %s\n" "$*" | tr -d '\r'; }

# =============================================================================
# Argument parsing
# =============================================================================
FRAMEWORK_DIR=""
SERVICES_DIR=""
FORCE_PATCH=0

while [[ $# -gt 0 ]]; do
    case "$1" in
        --framework|-f) FRAMEWORK_DIR="$2"; shift 2 ;;
        --services|-s)  SERVICES_DIR="$2";  shift 2 ;;
        --force)        FORCE_PATCH=1;      shift ;;
        --help|-h)
            sed -n '/^# Usage:/,/^# ======/p' "$0" | sed 's/^# \?//'
            exit 0
            ;;
        *) log_error "Unknown argument: $1"; exit 1 ;;
    esac
done

if [[ -z "$FRAMEWORK_DIR" || -z "$SERVICES_DIR" ]]; then
    log_error "Both --framework and --services paths are required."
    echo "Usage: $0 --framework <path> --services <path> [--force]"
    exit 1
fi

if [[ ! -d "$FRAMEWORK_DIR" ]]; then
    log_error "Framework directory not found: $FRAMEWORK_DIR"
    exit 1
fi

if [[ ! -d "$SERVICES_DIR" ]]; then
    log_error "Services directory not found: $SERVICES_DIR"
    exit 1
fi

echo ""
echo "============================================================"
echo "  Android Signature Bypass Patcher"
echo "============================================================"
log_info "Framework : $FRAMEWORK_DIR"
log_info "Services  : $SERVICES_DIR"
echo ""

# =============================================================================
# Helper: find a smali file by filename recursively
# =============================================================================
find_smali() {
    local base_dir="$1"
    local filename="$2"
    find "$base_dir" -type f -name "$filename" 2>/dev/null | head -1
}

# =============================================================================
# Helper: replace an entire method body with a CorePatchHelper stub
#
# Usage: replace_method_body <file> <method_sig> <stub_body>
#   file        - path to smali file
#   method_sig  - the .method declaration line or signature suffix
#   stub_body   - the replacement body (between .registers/.locals and .end method)
# =============================================================================
replace_method_body() {
    local file="$1"
    local method_sig="${2//$'\r'/}"   # strip \r in case script has CRLF endings
    local stub_body="$3"

    if [[ ! -f "$file" ]]; then
        log_skip "File not found: $file"
        return 1
    fi

    # Extract the method suffix (name + signature) to allow flags like blacklist, greylist-max-o, etc.
    local sig_part1="${method_sig%%(*}"
    local sig_part2="${method_sig#*(}"
    local method_name="${sig_part1##* }"
    local suffix="${method_name}(${sig_part2}"

    # Check method existence and whether it is already patched
    local check_result
    check_result=$(awk -v suffix="$suffix" -v stub="$stub_body" '
        BEGIN {
            in_method = 0
            found_method = 0
            method_body = ""
            stub_inst = ""

            # Extract instructions from stub
            n_stub = split(stub, stub_lines, "\n")
            for (i = 1; i <= n_stub; i++) {
                s = stub_lines[i]
                gsub(/\r/, "", s)
                gsub(/^[ \t]+|[ \t]+$/, "", s)
                if (s != "" && s !~ /^\./) {
                    if (stub_inst != "") stub_inst = stub_inst "\n" s
                    else stub_inst = s
                }
            }
        }
        {
            line = $0
            gsub(/\r/, "", line)
            gsub(/[ \t]+$/, "", line)

            if (!in_method && line ~ /^[ \t]*\.method /) {
                if (substr(line, length(line) - length(suffix) + 1) == suffix) {
                    prefix_char = substr(line, length(line) - length(suffix), 1)
                    if (prefix_char == " " || prefix_char == "\t" || prefix_char == "") {
                        in_method = 1
                        found_method = 1
                        method_body = ""
                        next
                    }
                }
            }

            if (in_method) {
                if (line ~ /^[ \t]*\.end method/) {
                    if (method_body == stub_inst || ((index(stub_inst, "LCorePatchHelper;") > 0 || index(stub_inst, "LmodsCenter;") > 0) && (index(method_body, "LCorePatchHelper;") > 0 || index(method_body, "LmodsCenter;") > 0))) {
                        print "already_patched"
                    } else {
                        print "needs_patch"
                    }
                    exit 0
                }
                # Collect instructions (ignore directives and blank lines)
                s = line
                gsub(/^[ \t]+|[ \t]+$/, "", s)
                if (s != "" && s !~ /^\./) {
                    if (method_body != "") method_body = method_body "\n" s
                    else method_body = s
                }
            }
        }
        END {
            if (!found_method) print "not_found"
        }
    ' "$file")

    if [[ "$check_result" == "not_found" || -z "$check_result" ]]; then
        log_skip "Method not found in $(basename "$file"): $suffix"
        return 1
    fi

    if [[ "$FORCE_PATCH" -ne 1 && "$check_result" == "already_patched" ]]; then
        log_already_patched "$(basename "$file"): $suffix"
        return 0
    fi

    # Run awk replacement using suffix match with word boundary, keeping original .registers/.locals count
    awk -v suffix="$suffix" -v stub="$stub_body" '
        BEGIN { in_method=0; reg_line="" }
        {
            line = $0
            gsub(/\r/, "", line)
            gsub(/[ \t]+$/, "", line)

            is_decl = 0
            if (line ~ /^[ \t]*\.method /) {
                if (substr(line, length(line) - length(suffix) + 1) == suffix) {
                    prefix_char = substr(line, length(line) - length(suffix), 1)
                    if (prefix_char == " " || prefix_char == "\t" || prefix_char == "") {
                        is_decl = 1
                    }
                }
            }

            if (!in_method && is_decl) {
                in_method=1
                reg_line=""
                print $0
                next
            }
            if (in_method) {
                if (line ~ /^[ \t]*\.(registers|locals) /) {
                    reg_line = $0
                }
                if (line ~ /^[ \t]*\.end method/) {
                    if (reg_line != "") {
                        print reg_line
                    } else {
                        print "    .registers 4"
                    }
                    print ""
                    print stub
                    print $0
                    in_method=0
                }
                next
            }
            print $0
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Patched: $(basename "$file") -> $suffix"
    return 0
}

# =============================================================================
# Helper: insert a line BEFORE a specific matching line
# =============================================================================
insert_before_line() {
    local file="$1"
    local match_line="${2//$'\r'/}"
    local insert_line="${3//$'\r'/}"
    local add_blank_line="${4:-false}"

    if [[ ! -f "$file" ]]; then
        log_skip "File not found: $file"
        return 1
    fi

    if ! grep -qF "$match_line" "$file"; then
        log_skip "Line not found in $(basename "$file"): $match_line"
        return 1
    fi

    local check_status
    check_status=$(awk -v needle="$match_line" -v ins="$insert_line" '
        BEGIN {
            check_ins = ins
            gsub(/^[ \t]+/, "", check_ins)
            gsub(/[ \t\r\n]+$/, "", check_ins)
            res = "needs_patch"
        }
        {
            prev_trimmed = prev
            gsub(/^[ \t]+/, "", prev_trimmed)
            gsub(/[ \t\r\n]+$/, "", prev_trimmed)

            if (index($0, needle) > 0) {
                if (prev_trimmed == check_ins) {
                    res = "already_patched"
                }
                exit 0
            }
            if ($0 !~ /^[ \t\r\n]*$/) {
                prev = $0
            }
        }
        END { print res }
    ' "$file")

    if [[ "$FORCE_PATCH" -ne 1 && "$check_status" == "already_patched" ]]; then
        log_already_patched "$(basename "$file"): before '$(printf '%s' "$match_line" | tr -d '\r')'"
        return 0
    fi

    # Only insert if the insert_line is not already present immediately before match
    awk -v needle="$match_line" -v ins="$insert_line" -v add_blank="$add_blank_line" '
        BEGIN {
            check_ins = ins
            gsub(/^[ \t]+/, "", check_ins)
            gsub(/[ \t\r\n]+$/, "", check_ins)
        }
        {
            prev_trimmed = prev
            gsub(/^[ \t]+/, "", prev_trimmed)
            gsub(/[ \t\r\n]+$/, "", prev_trimmed)

            if (index($0, needle) > 0) {
                if (prev_trimmed != check_ins) {
                    print ins
                    if (add_blank == "true") {
                        print ""
                    }
                }
            }
            print $0
            if ($0 !~ /^[ \t\r\n]*$/) {
                prev = $0
            }
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Inserted before '$(printf '%s' "$match_line" | tr -d '\r')' in $(basename "$file")"
    return 0
}

# =============================================================================
# Helper: insert a line BEFORE a matching line inside a specific method
# =============================================================================
insert_in_method() {
    local file="$1"
    local method_pattern="${2//$'\r'/}"
    local match_line="${3//$'\r'/}"
    local insert_line="${4//$'\r'/}"
    local add_blank_line="${5:-false}"

    if [[ ! -f "$file" ]]; then
        log_skip "File not found: $file"
        return 1
    fi

    if ! grep -qF "$match_line" "$file"; then
        log_skip "Line not found in $(basename "$file"): $match_line"
        return 1
    fi

    local check_status
    check_status=$(awk -v method_pat="$method_pattern" -v needle="$match_line" -v ins="$insert_line" '
        BEGIN {
            in_target_method = 0
            check_ins = ins
            gsub(/^[ \t]+/, "", check_ins)
            gsub(/[ \t\r\n]+$/, "", check_ins)
            res = "needs_patch"
        }
        {
            line = $0
            gsub(/\r/, "", line)
            gsub(/[ \t]+$/, "", line)

            if (line ~ /^[ \t]*\.method /) {
                if (index(line, method_pat) > 0) {
                    in_target_method = 1
                } else {
                    in_target_method = 0
                }
            } else if (line ~ /^[ \t]*\.end method/) {
                in_target_method = 0
            }

            if (in_target_method && index($0, needle) > 0) {
                prev_trimmed = prev
                gsub(/^[ \t]+/, "", prev_trimmed)
                gsub(/[ \t\r\n]+$/, "", prev_trimmed)
                if (prev_trimmed == check_ins) {
                    res = "already_patched"
                }
                exit 0
            }

            if ($0 !~ /^[ \t\r\n]*$/) {
                prev = $0
            }
        }
        END { print res }
    ' "$file")

    if [[ "$FORCE_PATCH" -ne 1 && "$check_status" == "already_patched" ]]; then
        log_already_patched "$(basename "$file") ($method_pattern): before '$(printf '%s' "$match_line" | tr -d '\r')'"
        return 0
    fi

    awk -v method_pat="$method_pattern" -v needle="$match_line" -v ins="$insert_line" -v add_blank="$add_blank_line" '
        BEGIN {
            in_target_method = 0
            check_ins = ins
            gsub(/^[ \t]+/, "", check_ins)
            gsub(/[ \t\r\n]+$/, "", check_ins)
        }
        {
            line = $0
            gsub(/\r/, "", line)
            gsub(/[ \t]+$/, "", line)

            if (line ~ /^[ \t]*\.method /) {
                if (index(line, method_pat) > 0) {
                    in_target_method = 1
                } else {
                    in_target_method = 0
                }
            } else if (line ~ /^[ \t]*\.end method/) {
                in_target_method = 0
            }

            if (in_target_method && index($0, needle) > 0) {
                prev_trimmed = prev
                gsub(/^[ \t]+/, "", prev_trimmed)
                gsub(/[ \t\r\n]+$/, "", prev_trimmed)
                if (prev_trimmed != check_ins) {
                    print ins
                    if (add_blank == "true") {
                        print ""
                    }
                }
            }

            print $0
            if ($0 !~ /^[ \t\r\n]*$/) {
                prev = $0
            }
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Inserted in method '$method_pattern' before '$(printf '%s' "$match_line" | tr -d '\r')' in $(basename "$file")"
    return 0
}

# =============================================================================
# STEP 1: Write CorePatchHelper.smali into framework
# =============================================================================
write_core_patch_helper() {
    local fw_dir="$1"

    local existing
    existing=$(find_smali "$fw_dir" "CorePatchHelper.smali")
    if [[ -z "$existing" ]]; then
        existing=$(find_smali "$fw_dir" "modsCenter.smali")
    fi
    local dest=""

    if [[ -n "$existing" ]]; then
        if [[ "$FORCE_PATCH" -ne 1 ]]; then
            log_already_patched "CorePatchHelper.smali already exists at $existing (skipping)"
            return 0
        fi
        log_info "Overwriting existing CorePatchHelper.smali at $existing (--force)"
        dest="$existing"
    else
        # Find the last available smali directory in framework
        local smali_dir
        smali_dir=$(find "$fw_dir" -maxdepth 1 -type d \( -name "smali*" -o -name "classes*" \) 2>/dev/null | awk '
            {
                bname = $0
                sub(/.*[\/\\]/, "", bname)
                num = 0
                if (bname ~ /^(smali|classes)$/) {
                    num = 1
                } else if (bname ~ /^(smali_classes|classes)[0-9]+$/) {
                    match(bname, /[0-9]+$/)
                    num = substr(bname, RSTART, RLENGTH) + 0
                }
                if (num > 0) {
                    if (max_dir == "" || num > max_num) {
                        max_num = num
                        max_dir = $0
                    }
                }
            }
            END {
                print max_dir
            }
        ')

        if [[ -z "$smali_dir" ]]; then
            smali_dir="$fw_dir/smali"
            mkdir -p "$smali_dir"
        fi
        dest="$smali_dir/CorePatchHelper.smali"
    fi

    log_info "Writing CorePatchHelper.smali -> $dest"

    cat > "$dest" << 'SMALI_EOF'
.class public LCorePatchHelper;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static ADD(II)I
    .registers 3

    add-int v0, p0, p1

    return v0
.end method

.method public static CONCAT(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1
.end method

.method public static GET_STRING()Ljava/lang/String;
    .registers 1

    const-string v0, "CorePatchHelper Active"

    return-object v0
.end method

.method public static IS_EQUAL(II)Z
    .registers 3

    if-ne p0, p1, :cond_4

    const/4 v0, 0x1

    return v0

    :cond_4
    const/4 v0, 0x0

    return v0
.end method

.method public static LOG(Ljava/lang/String;)V
    .registers 3

    const-string v0, "CorePatchHelper"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public static RETURN_FALSE()Z
    .registers 1

    const/4 v0, 0x0

    return v0
.end method

.method public static RETURN_INT_ONE()I
    .registers 1

    const/4 v0, 0x1

    return v0
.end method

.method public static RETURN_INT_ZERO()I
    .registers 1

    const/4 v0, 0x0

    return v0
.end method

.method public static RETURN_TRUE()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method
SMALI_EOF

    log_ok "CorePatchHelper.smali written."
}

# Alias for backwards compatibility
write_mods_center() {
    write_core_patch_helper "$@"
}

# =============================================================================
# STEP 2: Patch framework smali files
# =============================================================================
patch_framework() {
    local fw_dir="$1"
    echo ""
    echo "------------------------------------------------------------"
    log_info "Patching FRAMEWORK files..."
    echo "------------------------------------------------------------"

    local RETURN_TRUE_STUB="    invoke-static {}, LCorePatchHelper;->RETURN_TRUE()Z

    move-result v0

    return v0"

    local RETURN_FALSE_STUB="    invoke-static {}, LCorePatchHelper;->RETURN_FALSE()Z

    move-result v0

    return v0"

    local RETURN_INT_ZERO_STUB="    invoke-static {}, LCorePatchHelper;->RETURN_INT_ZERO()I

    move-result v0

    return v0"

    # ------------------------------------------------------------------
    # 2a. SigningDetails.smali
    # ------------------------------------------------------------------
    local f_sd
    f_sd=$(find_smali "$fw_dir" "SigningDetails.smali")
    if [[ -n "$f_sd" ]]; then
        replace_method_body "$f_sd" \
            ".method public checkCapability(Landroid/content/pm/SigningDetails;I)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_sd" \
            ".method public checkCapability(Ljava/lang/String;I)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_sd" \
            ".method public checkCapabilityRecover(Landroid/content/pm/SigningDetails;I)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_sd" \
            ".method public signaturesMatchExactly(Landroid/content/pm/SigningDetails;)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_sd" \
            ".method public hasCommonAncestor(Landroid/content/pm/SigningDetails;)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_sd" \
            ".method public hasAncestorOrSelf(Landroid/content/pm/SigningDetails;)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_sd" \
            ".method public hasAncestorOrSelfWithDigest(Ljava/util/Set;)Z" \
            "$RETURN_TRUE_STUB"
    else
        log_skip "SigningDetails.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2b. PackageParser$SigningDetails.smali
    # ------------------------------------------------------------------
    local f_ppsd
    f_ppsd=$(find_smali "$fw_dir" "PackageParser*SigningDetails.smali")
    if [[ -n "$f_ppsd" ]]; then
        replace_method_body "$f_ppsd" \
            ".method public checkCapability(Landroid/content/pm/PackageParser\$SigningDetails;I)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_ppsd" \
            ".method public checkCapability(Ljava/lang/String;I)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_ppsd" \
            ".method public checkCapabilityRecover(Landroid/content/pm/PackageParser\$SigningDetails;I)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_ppsd" \
            ".method public signaturesMatchExactly(Landroid/content/pm/PackageParser\$SigningDetails;)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_ppsd" \
            ".method public hasCommonAncestor(Landroid/content/pm/PackageParser\$SigningDetails;)Z" \
            "$RETURN_TRUE_STUB"
        replace_method_body "$f_ppsd" \
            ".method public hasAncestorOrSelf(Landroid/content/pm/PackageParser\$SigningDetails;)Z" \
            "$RETURN_TRUE_STUB"
    else
        log_skip "PackageParser\$SigningDetails.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2c. PackageParser$PackageParserException.smali
    #     Force error field = 0 in constructors
    # ------------------------------------------------------------------
    local f_pppe
    f_pppe=$(find_smali "$fw_dir" "PackageParser*PackageParserException.smali")
    if [[ -n "$f_pppe" ]]; then
        insert_before_line "$f_pppe" \
            "iput p1, p0, Landroid/content/pm/PackageParser\$PackageParserException;->error:I" \
            "    const/4 p1, 0x0" \
            "true"
    else
        log_skip "PackageParser\$PackageParserException.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2d. PackageParser.smali
    #     collectCertificates: force minSignatureSchemeVersion = 1 before unsafeGetCertsWithoutVerification
    #     parseBaseApkCommon: force skipValidateName check result = 1 if present
    # ------------------------------------------------------------------
    local f_pp
    f_pp=$(find_smali "$fw_dir" "PackageParser.smali")
    if [[ -n "$f_pp" ]]; then
        insert_in_method "$f_pp" \
            "collectCertificates" \
            "invoke-static {v2, v0, v1}, Landroid/util/apk/ApkSignatureVerifier;->unsafeGetCertsWithoutVerification" \
            "    const/4 v1, 0x1" \
            "true"

        # Force skipValidateName check to true after skipValidateName call if present
        if grep -q "skipValidateName" "$f_pp" 2>/dev/null; then
            local pp_status
            pp_status=$(awk '
                BEGIN { in_method=0; after_skip=0; res="needs_patch" }
                {
                    if ($0 ~ /^[ \t]*\.method / && $0 ~ /parseBaseApkCommon/) in_method=1
                    else if ($0 ~ /^[ \t]*\.end method/) { in_method=0; after_skip=0 }

                    if (in_method) {
                        if ($0 ~ /skipValidateName/) after_skip=1
                        if (after_skip && $0 ~ /if-nez[ \t]+([a-z0-9]+),[ \t]*:cond_/) {
                            match($0, /if-nez[ \t]+([a-z0-9]+)/)
                            reg = substr($0, RSTART, RLENGTH)
                            sub(/if-nez[ \t]+/, "", reg)
                            if (reg == "") reg = "v14"

                            prev_trimmed = prev
                            gsub(/^[ \t]+/, "", prev_trimmed)
                            gsub(/[ \t\r\n]+$/, "", prev_trimmed)
                            if (prev_trimmed == "const/4 " reg ", 0x1") {
                                res = "already_patched"
                            }
                            exit 0
                        }
                    }
                    if ($0 !~ /^[ \t\r\n]*$/) prev = $0
                }
                END { print res }
            ' "$f_pp")

            if [[ "$FORCE_PATCH" -ne 1 && "$pp_status" == "already_patched" ]]; then
                log_already_patched "PackageParser.smali (parseBaseApkCommon): skipValidateName check"
            else
                awk '
                    BEGIN { in_method=0; after_skip=0 }
                    {
                        if ($0 ~ /^[ \t]*\.method / && $0 ~ /parseBaseApkCommon/) in_method=1
                        else if ($0 ~ /^[ \t]*\.end method/) { in_method=0; after_skip=0 }

                        if (in_method) {
                            if ($0 ~ /skipValidateName/) after_skip=1
                            if (after_skip && $0 ~ /if-nez[ \t]+([a-z0-9]+),[ \t]*:cond_/) {
                                match($0, /if-nez[ \t]+([a-z0-9]+)/)
                                reg = substr($0, RSTART, RLENGTH)
                                sub(/if-nez[ \t]+/, "", reg)
                                if (reg == "") reg = "v14"

                                prev_trimmed = prev
                                gsub(/^[ \t]+/, "", prev_trimmed)
                                gsub(/[ \t\r\n]+$/, "", prev_trimmed)
                                if (prev_trimmed != "const/4 " reg ", 0x1") {
                                    print "    const/4 " reg ", 0x1"
                                    print ""
                                }
                                after_skip=0
                            }
                        }
                        print $0
                        if ($0 !~ /^[ \t\r\n]*$/) prev = $0
                    }
                ' "$f_pp" > "${f_pp}.tmp" && mv "${f_pp}.tmp" "$f_pp"
                log_ok "Bypassed skipValidateName check in PackageParser.smali"
            fi
        fi
    else
        log_skip "PackageParser.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2e. AssetManager.smali
    #     containsAllocatedTable() -> RETURN_FALSE
    # ------------------------------------------------------------------
    local f_asset
    f_asset=$(find_smali "$fw_dir" "AssetManager.smali")
    if [[ -n "$f_asset" ]]; then
        replace_method_body "$f_asset" \
            ".method public containsAllocatedTable()Z" \
            "$RETURN_FALSE_STUB"
    else
        log_skip "AssetManager.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2f. ApkSignatureVerifier.smali
    #     getMinimumSignatureSchemeVersionForTargetSdk -> RETURN_INT_ZERO (0)
    #     verifyV3AndBelowSignatures -> force verifyFull=false (const/4 p3, 0x0)
    # ------------------------------------------------------------------
    local f_av
    f_av=$(find_smali "$fw_dir" "ApkSignatureVerifier.smali")
    if [[ -n "$f_av" ]]; then
        replace_method_body "$f_av" \
            ".method public static getMinimumSignatureSchemeVersionForTargetSdk(I)I" \
            "$RETURN_INT_ZERO_STUB"

        insert_before_line "$f_av" \
            "invoke-static {p0, p1, p3}, Landroid/util/apk/ApkSignatureVerifier;->verifyV1Signature(Landroid/content/pm/parsing/result/ParseInput;Ljava/lang/String;Z)Landroid/content/pm/parsing/result/ParseResult;" \
            "    const/4 p3, 0x0" \
            "true"
    else
        log_skip "ApkSignatureVerifier.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2g. ApkSignatureSchemeV2/V3/V4Verifier.smali & ApkSigningBlockUtils.smali
    #     Inject RETURN_TRUE after Signature->verify and MessageDigest->isEqual
    # ------------------------------------------------------------------
    for smali_name in \
        "ApkSignatureSchemeV2Verifier.smali" \
        "ApkSignatureSchemeV3Verifier.smali" \
        "ApkSignatureSchemeV4Verifier.smali" \
        "ApkSigningBlockUtils.smali"
    do
        local f_apk
        f_apk=$(find_smali "$fw_dir" "$smali_name")
        if [[ -z "$f_apk" ]]; then
            log_skip "$smali_name not found in framework."
            continue
        fi

        if [[ "$FORCE_PATCH" -ne 1 ]] && grep -Eq "L(CorePatchHelper|modsCenter);->RETURN_TRUE\(\)" "$f_apk" 2>/dev/null; then
            log_already_patched "$smali_name: RETURN_TRUE injection"
            continue
        fi

        if ! grep -Eq "(Signature;->verify\(|MessageDigest;->isEqual\()" "$f_apk" 2>/dev/null; then
            log_skip "Verification call not found in $smali_name."
            continue
        fi

        awk '
            {
                print $0
                if ($0 ~ /invoke-virtual.*Ljava\/security\/Signature;->verify\(\[B\)Z/ ||
                    $0 ~ /invoke-static.*Ljava\/security\/MessageDigest;->isEqual\(\[B\[B\)Z/) {
                    print ""
                    print "    invoke-static {}, LCorePatchHelper;->RETURN_TRUE()Z"
                }
            }
        ' "$f_apk" > "${f_apk}.tmp" && mv "${f_apk}.tmp" "$f_apk"
        log_ok "Injected RETURN_TRUE after Signature->verify / MessageDigest->isEqual in $smali_name"
    done

    # ------------------------------------------------------------------
    # 2h. StrictJarVerifier.smali
    #     -$$Nest$smverifyMessageDigest -> RETURN_TRUE stub
    #     verifyMessageDigest (private static) -> RETURN_TRUE stub
    #     constructor: force signatureSchemeRollbackProtectionsEnforced=false
    # ------------------------------------------------------------------
    local f_sjv
    f_sjv=$(find_smali "$fw_dir" "StrictJarVerifier.smali")
    if [[ -n "$f_sjv" ]]; then
        # Bridge synthetic method
        replace_method_body "$f_sjv" \
            ".method static bridge synthetic -\$\$Nest\$smverifyMessageDigest([B[B)Z" \
            "$RETURN_TRUE_STUB"

        # Private static verifyMessageDigest
        replace_method_body "$f_sjv" \
            ".method private static verifyMessageDigest([B[B)Z" \
            "$RETURN_TRUE_STUB"

        # Force signatureSchemeRollbackProtectionsEnforced = false in constructor
        insert_before_line "$f_sjv" \
            "iput-boolean p4, p0, Landroid/util/jar/StrictJarVerifier;->signatureSchemeRollbackProtectionsEnforced:Z" \
            "    const/4 p4, 0x0" \
            "true"
    else
        log_skip "StrictJarVerifier.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2i. StrictJarFile.smali
    #     In constructor <init>: remove the if-eqz missing entry check
    #     so findEntry null does not throw SecurityException.
    # ------------------------------------------------------------------
    local f_sjf
    f_sjf=$(find_smali "$fw_dir" "StrictJarFile.smali")
    if [[ -n "$f_sjf" ]]; then
        local sjf_status
        sjf_status=$(awk '
            BEGIN { state = 0; reg = ""; res = "already_patched" }
            {
                line = $0
                gsub(/\r/, "", line)
                trimmed = line
                gsub(/^[ \t]+|[ \t]+$/, "", trimmed)

                if (state == 0) {
                    if (line ~ /invoke-virtual.*Landroid\/util\/jar\/StrictJarFile;->findEntry/) {
                        state = 1
                    }
                    next
                }

                if (state == 1) {
                    if (trimmed == "" || trimmed ~ /^[\.#]/) {
                        next
                    }
                    if (trimmed ~ /^move-result-object[ \t]+[a-z0-9]+/) {
                        split(trimmed, parts, /[ \t]+/)
                        reg = parts[2]
                        state = 2
                        next
                    }
                    exit 0
                }

                if (state == 2) {
                    if (trimmed == "" || trimmed ~ /^[\.#]/) {
                        next
                    }
                    if (trimmed ~ ("^if-eqz[ \t]+" reg ",[ \t]*:cond_")) {
                        res = "needs_patch"
                        exit 0
                    }
                    exit 0
                }
            }
            END { print res }
        ' "$f_sjf")

        if [[ "$FORCE_PATCH" -ne 1 && "$sjf_status" == "already_patched" ]]; then
            log_already_patched "StrictJarFile.smali (<init>): missing manifest entry check"
        else
            awk '
                BEGIN { state = 0; reg = ""; cond_label = ""; skip_blank = 0 }
                {
                    if (skip_blank && $0 ~ /^[ \t\r]*$/) {
                        skip_blank = 0
                        next
                    }
                    skip_blank = 0

                    if (cond_label != "" && $0 ~ ("^[ \t]*" cond_label "([ \t\r\n]|$)")) {
                        cond_label = ""
                        next
                    }

                    line = $0
                    gsub(/\r/, "", line)
                    trimmed = line
                    gsub(/^[ \t]+|[ \t]+$/, "", trimmed)

                    if (state == 0) {
                        if (line ~ /invoke-virtual.*Landroid\/util\/jar\/StrictJarFile;->findEntry\(Ljava\/lang\/String;\)Ljava\/util\/zip\/ZipEntry;/) {
                            state = 1
                        }
                        print $0
                        next
                    }

                    if (state == 1) {
                        if (trimmed == "" || trimmed ~ /^[\.#]/) {
                            print $0
                            next
                        }
                        if (trimmed ~ /^move-result-object[ \t]+[a-z0-9]+/) {
                            split(trimmed, parts, /[ \t]+/)
                            reg = parts[2]
                            state = 2
                            print $0
                            next
                        }
                        state = 3
                        print $0
                        next
                    }

                    if (state == 2) {
                        if (trimmed == "" || trimmed ~ /^[\.#]/) {
                            print $0
                            next
                        }
                        if (trimmed ~ ("^if-eqz[ \t]+" reg ",[ \t]*:cond_")) {
                            match(trimmed, /:cond_[0-9a-f]+/)
                            cond_label = substr(trimmed, RSTART, RLENGTH)
                            state = 3
                            skip_blank = 1
                            next
                        }
                        state = 3
                        print $0
                        next
                    }

                    print $0
                }
            ' "$f_sjf" > "${f_sjf}.tmp" && mv "${f_sjf}.tmp" "$f_sjf"
            log_ok "Removed missing manifest entry check in StrictJarFile.smali"
        fi
    else
        log_skip "StrictJarFile.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2j. ParsingPackageUtils.smali
    #     In parseSharedUser: force isError() result = false (const/4 v4, 0x0)
    #     before the if-eqz branch associated with "<manifest> specifies bad sharedUserId name"
    # ------------------------------------------------------------------
    local f_ppu
    f_ppu=$(find_smali "$fw_dir" "ParsingPackageUtils.smali")
    if [[ -n "$f_ppu" ]]; then
        local ppu_status
        ppu_status=$(awk '
            BEGIN { in_method=0; after_check=0; res="needs_patch" }
            {
                line = $0
                gsub(/\r/, "", line)

                if (line ~ /^[ \t]*\.method / && line ~ /parseSharedUser/) {
                    in_method = 1
                } else if (line ~ /^[ \t]*\.end method/) {
                    in_method = 0
                    after_check = 0
                }

                if (in_method) {
                    if (line ~ /isError\(\)Z/ || line ~ /validateName/) {
                        after_check = 1
                    }
                    if (after_check && line ~ /^[ \t]*if-eqz[ \t]+([a-z0-9]+),[ \t]*:cond_/) {
                        match(line, /if-eqz[ \t]+([a-z0-9]+)/)
                        reg_str = substr(line, RSTART, RLENGTH)
                        sub(/if-eqz[ \t]+/, "", reg_str)
                        if (reg_str == "") reg_str = "v4"

                        prev_trimmed = prev
                        gsub(/^[ \t]+/, "", prev_trimmed)
                        gsub(/[ \t\r\n]+$/, "", prev_trimmed)

                        if (prev_trimmed == "const/4 " reg_str ", 0x0") {
                            res = "already_patched"
                        }
                        exit 0
                    }
                }
                if ($0 !~ /^[ \t\r\n]*$/) prev = $0
            }
            END { print res }
        ' "$f_ppu")

        if [[ "$FORCE_PATCH" -ne 1 && "$ppu_status" == "already_patched" ]]; then
            log_already_patched "ParsingPackageUtils.smali (parseSharedUser): isError check"
        else
            awk '
                BEGIN { in_method=0; after_check=0 }
                {
                    line = $0
                    gsub(/\r/, "", line)

                    if (line ~ /^[ \t]*\.method / && line ~ /parseSharedUser/) {
                        in_method = 1
                    } else if (line ~ /^[ \t]*\.end method/) {
                        in_method = 0
                        after_check = 0
                    }

                    if (in_method) {
                        if (line ~ /isError\(\)Z/ || line ~ /validateName/) {
                            after_check = 1
                        }
                        if (after_check && line ~ /^[ \t]*if-eqz[ \t]+([a-z0-9]+),[ \t]*:cond_/) {
                            match(line, /if-eqz[ \t]+([a-z0-9]+)/)
                            reg_str = substr(line, RSTART, RLENGTH)
                            sub(/if-eqz[ \t]+/, "", reg_str)
                            if (reg_str == "") reg_str = "v4"

                            prev_trimmed = prev
                            gsub(/^[ \t]+/, "", prev_trimmed)
                            gsub(/[ \t\r\n]+$/, "", prev_trimmed)

                            if (prev_trimmed != "const/4 " reg_str ", 0x0") {
                                print "    const/4 " reg_str ", 0x0"
                                print ""
                            }
                            after_check = 0
                        }
                    }

                    print $0
                    if ($0 !~ /^[ \t\r\n]*$/) prev = $0
                }
            ' "$f_ppu" > "${f_ppu}.tmp" && mv "${f_ppu}.tmp" "$f_ppu"
            log_ok "Forced sharedUserId isError()=false in ParsingPackageUtils.smali"
        fi
    else
        log_skip "ParsingPackageUtils.smali not found in framework."
    fi
}

# =============================================================================
# STEP 3: Patch services smali files
# =============================================================================
patch_services() {
    local svc_dir="$1"
    echo ""
    echo "------------------------------------------------------------"
    log_info "Patching SERVICES files..."
    echo "------------------------------------------------------------"

    local RETURN_TRUE_STUB="    invoke-static {}, LCorePatchHelper;->RETURN_TRUE()Z

    move-result v0

    return v0"

    local RETURN_FALSE_STUB="    invoke-static {}, LCorePatchHelper;->RETURN_FALSE()Z

    move-result v0

    return v0"

    local RETURN_INT_ZERO_STUB="    invoke-static {}, LCorePatchHelper;->RETURN_INT_ZERO()I

    move-result v0

    return v0"

    local RETURN_VOID_STUB="    return-void"

    # ------------------------------------------------------------------
    # 3a. InstallPackageHelper.smali
    #     In assertPackageWithSharedUserIdIsPrivileged: bypass check
    # ------------------------------------------------------------------
    local f_iph
    f_iph=$(find_smali "$svc_dir" "InstallPackageHelper.smali")
    if [[ -n "$f_iph" ]]; then
        local iph_status
        iph_status=$(awk '
            BEGIN { in_method=0; after_leaving=0; res="needs_patch" }
            {
                if ($0 ~ /^[ \t]*\.method / && $0 ~ /assertPackageWithSharedUserIdIsPrivileged/) in_method=1
                else if ($0 ~ /^[ \t]*\.end method/) { in_method=0; after_leaving=0 }

                if (in_method) {
                    if ($0 ~ /isLeavingSharedUser/) after_leaving=1
                    if (after_leaving && $0 ~ /if-(nez|eqz)[ \t]+([a-z0-9]+),[ \t]*:cond_/) {
                        match($0, /if-(nez|eqz)[ \t]+([a-z0-9]+)/)
                        reg = substr($0, RSTART, RLENGTH)
                        sub(/if-(nez|eqz)[ \t]+/, "", reg)
                        if (reg == "") reg = "v0"

                        prev_trimmed = prev
                        gsub(/^[ \t]+/, "", prev_trimmed)
                        gsub(/[ \t\r\n]+$/, "", prev_trimmed)

                        if (prev_trimmed == "const/4 " reg ", 0x1") {
                            res = "already_patched"
                        }
                        exit 0
                    }
                }
                if ($0 !~ /^[ \t\r\n]*$/) prev = $0
            }
            END { print res }
        ' "$f_iph")

        if [[ "$FORCE_PATCH" -ne 1 && "$iph_status" == "already_patched" ]]; then
            log_already_patched "InstallPackageHelper.smali (assertPackageWithSharedUserIdIsPrivileged)"
        else
            awk '
                BEGIN { in_method=0; after_leaving=0; patched=0 }
                {
                    if ($0 ~ /^[ \t]*\.method / && $0 ~ /assertPackageWithSharedUserIdIsPrivileged/) {
                        in_method=1
                        after_leaving=0
                        patched=0
                    }
                    else if ($0 ~ /^[ \t]*\.end method/) {
                        in_method=0
                        after_leaving=0
                        patched=0
                    }

                    if (in_method && !patched) {
                        if ($0 ~ /isLeavingSharedUser/) after_leaving=1
                        if (after_leaving && $0 ~ /if-(nez|eqz)[ \t]+([a-z0-9]+),[ \t]*:cond_/) {
                            match($0, /if-(nez|eqz)[ \t]+([a-z0-9]+)/)
                            reg = substr($0, RSTART, RLENGTH)
                            sub(/if-(nez|eqz)[ \t]+/, "", reg)
                            if (reg == "") reg = "v0"

                            prev_trimmed = prev
                            gsub(/^[ \t]+/, "", prev_trimmed)
                            gsub(/[ \t\r\n]+$/, "", prev_trimmed)
                            if (prev_trimmed != "const/4 " reg ", 0x1") {
                                print "    const/4 " reg ", 0x1"
                                print ""
                            }
                            after_leaving=0
                            patched=1
                        }
                    }
                    print $0
                    if ($0 !~ /^[ \t\r\n]*$/) prev = $0
                }
            ' "$f_iph" > "${f_iph}.tmp" && mv "${f_iph}.tmp" "$f_iph"
            log_ok "Bypassed assertPackageWithSharedUserIdIsPrivileged in InstallPackageHelper.smali"
        fi
    else
        log_skip "InstallPackageHelper.smali not found in services."
    fi

    # ------------------------------------------------------------------
    # 3b. KeySetManagerService.smali
    #     checkUpgradeKeySetLocked -> RETURN_TRUE
    #     shouldCheckUpgradeKeySetLocked -> RETURN_TRUE
    # ------------------------------------------------------------------
    local f_ksm
    f_ksm=$(find_smali "$svc_dir" "KeySetManagerService.smali")
    if [[ -n "$f_ksm" ]]; then
        replace_method_body "$f_ksm" \
            ".method public checkUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/pkg/AndroidPackage;)Z" \
            "$RETURN_TRUE_STUB"

        replace_method_body "$f_ksm" \
            ".method public shouldCheckUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/pkg/SharedUserApi;I)Z" \
            "$RETURN_FALSE_STUB"
    else
        log_skip "KeySetManagerService.smali not found in services."
    fi

    # ------------------------------------------------------------------
    # 3c. PackageManagerServiceUtils.smali
    #     verifySignatures -> RETURN_FALSE (bypasses mismatch exceptions)
    #     checkDowngrade (all overloads) -> return-void (disables downgrade checks)
    #     matchSignatureInSystem -> RETURN_FALSE
    #     matchSignaturesCompat -> RETURN_TRUE
    #     matchSignaturesRecover -> RETURN_FALSE
    # ------------------------------------------------------------------
    local f_pmsu
    f_pmsu=$(find_smali "$svc_dir" "PackageManagerServiceUtils.smali")
    if [[ -n "$f_pmsu" ]]; then
        replace_method_body "$f_pmsu" \
            ".method public static verifySignatures(Lcom/android/server/pm/PackageSetting;Lcom/android/server/pm/SharedUserSetting;Lcom/android/server/pm/PackageSetting;Landroid/content/pm/SigningDetails;ZZZ)Z" \
            "$RETURN_FALSE_STUB"

        replace_method_body "$f_pmsu" \
            ".method private static checkDowngrade(JI[Ljava/lang/String;[ILandroid/content/pm/PackageInfoLite;)V" \
            "$RETURN_VOID_STUB"

        replace_method_body "$f_pmsu" \
            ".method public static checkDowngrade(Lcom/android/server/pm/PackageSetting;Landroid/content/pm/PackageInfoLite;)V" \
            "$RETURN_VOID_STUB"

        replace_method_body "$f_pmsu" \
            ".method public static checkDowngrade(Lcom/android/server/pm/pkg/AndroidPackage;Landroid/content/pm/PackageInfoLite;)V" \
            "$RETURN_VOID_STUB"

        replace_method_body "$f_pmsu" \
            ".method private static matchSignatureInSystem(Ljava/lang/String;Landroid/content/pm/SigningDetails;Lcom/android/server/pm/PackageSetting;)Z" \
            "$RETURN_FALSE_STUB"

        replace_method_body "$f_pmsu" \
            ".method private static matchSignaturesCompat(Ljava/lang/String;Lcom/android/server/pm/PackageSignatures;Landroid/content/pm/SigningDetails;)Z" \
            "$RETURN_TRUE_STUB"

        replace_method_body "$f_pmsu" \
            ".method private static matchSignaturesRecover(Ljava/lang/String;Landroid/content/pm/SigningDetails;Landroid/content/pm/SigningDetails;I)Z" \
            "$RETURN_FALSE_STUB"
    else
        log_skip "PackageManagerServiceUtils.smali not found in services."
    fi

    # ------------------------------------------------------------------
    # 3d. ReconcilePackageUtils.smali
    #     <clinit>: force ALLOW_NON_PRELOADS_SYSTEM_SHAREDUIDS = true
    # ------------------------------------------------------------------
    local f_rpu
    f_rpu=$(find_smali "$svc_dir" "ReconcilePackageUtils.smali")
    if [[ -n "$f_rpu" ]]; then
        replace_method_body "$f_rpu" \
            ".method static constructor <clinit>()V" \
            "    invoke-static {}, LCorePatchHelper;->RETURN_TRUE()Z

    move-result v0

    sput-boolean v0, Lcom/android/server/pm/ReconcilePackageUtils;->ALLOW_NON_PRELOADS_SYSTEM_SHAREDUIDS:Z

    return-void"
    else
        log_skip "ReconcilePackageUtils.smali not found in services."
    fi

    # ------------------------------------------------------------------
    # 3e. VerifyingSession.smali
    #     isVerificationEnabled -> RETURN_FALSE (disables install-time verification)
    # ------------------------------------------------------------------
    local f_vs
    f_vs=$(find_smali "$svc_dir" "VerifyingSession.smali")
    if [[ -n "$f_vs" ]]; then
        replace_method_body "$f_vs" \
            ".method private isVerificationEnabled(Landroid/content/pm/PackageInfoLite;ILjava/util/List;)Z" \
            "$RETURN_FALSE_STUB"
    else
        log_skip "VerifyingSession.smali not found in services."
    fi
}

# =============================================================================
# MAIN
# =============================================================================
write_core_patch_helper "$FRAMEWORK_DIR"
patch_framework         "$FRAMEWORK_DIR"
patch_services          "$SERVICES_DIR"

echo ""
echo "============================================================"
log_ok "All patch operations processed successfully!"
echo "============================================================"
echo ""
log_info "Next steps:"
echo "  1. Rebuild jars:   apktool b <framework_dir> -o framework.jar"
echo "  2. Rebuild jars:   apktool b <services_dir>  -o services.jar"
echo "  3. Sign and push updated jars to device /system/framework/"
echo ""
