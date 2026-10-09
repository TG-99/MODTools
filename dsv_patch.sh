#!/bin/bash
# =============================================================================
# patch.sh - Android Framework/Services Signature Bypass Patcher
# =============================================================================
# Usage:
#   ./patch.sh --framework <path/to/framework_dir> --services <path/to/services_dir>
#
# Description:
#   Patches decompiled smali files (output of apktool or similar) to bypass
#   Android signature verification checks using the modsCenter helper class.
#
#   Targets standard AOSP framework and services smali files.
#   OEM-specific jars (e.g., oplus-framework) are NOT targeted.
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
CYAN='\033[0;36m'
NC='\033[0m' # No Color

# ---- Logging helpers ----
log_info()    { printf "\033[0;36m[INFO]\033[0m  %s\n" "$*" | tr -d '\r'; }
log_ok()      { printf "\033[0;32m[PATCH]\033[0m %s\n" "$*" | tr -d '\r'; }
log_skip()    { printf "\033[1;33m[SKIP]\033[0m  %s\n" "$*" | tr -d '\r'; }
log_error()   { printf "\033[0;31m[ERROR]\033[0m %s\n" "$*" | tr -d '\r'; }

# =============================================================================
# Argument parsing
# =============================================================================
FRAMEWORK_DIR=""
SERVICES_DIR=""

while [[ $# -gt 0 ]]; do
    case "$1" in
        --framework|-f) FRAMEWORK_DIR="$2"; shift 2 ;;
        --services|-s)  SERVICES_DIR="$2";  shift 2 ;;
        --help|-h)
            sed -n '2,15p' "$0" | sed 's/^# \?//'
            exit 0
            ;;
        *) log_error "Unknown argument: $1"; exit 1 ;;
    esac
done

if [[ -z "$FRAMEWORK_DIR" || -z "$SERVICES_DIR" ]]; then
    log_error "Both --framework and --services paths are required."
    echo "Usage: $0 --framework <path> --services <path>"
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
# Helper: replace an entire method body with a modsCenter stub
#
# Usage: replace_method_body <file> <method_sig> <stub_body>
#   file        - path to smali file
#   method_sig  - the .method declaration line (exact match)
#   stub_body   - the replacement body (between .method and .end method)
# =============================================================================
replace_method_body() {
    local file="$1"
    local method_sig="${2//$'\r'/}"   # strip \r in case script has CRLF endings
    local stub_body="$3"

    if [[ ! -f "$file" ]]; then
        log_skip "File not found: $file"
        return 1
    fi

    # Extract the method suffix (name + signature) to allow flags like greylist-max-o
    local sig_part1="${method_sig%%(*}"
    local sig_part2="${method_sig#*(}"
    local method_name="${sig_part1##* }"
    local suffix="${method_name}(${sig_part2}"

    # Check if method exists (using the flexible suffix match)
    local found
    found=$(awk -v suffix="$suffix" '
        {
            line = $0
            gsub(/\r/, "", line)
            gsub(/[ \t]+$/, "", line)
            if (line ~ /^[ \t]*\.method /) {
                if (substr(line, length(line) - length(suffix) + 1) == suffix) {
                    print "found"
                    exit 0
                }
            }
        }
    ' "$file")

    if [[ "$found" != "found" ]]; then
        log_skip "Method not found in $(basename "$file"): $suffix"
        return 1
    fi

    # Run awk replacement using suffix match, keeping original .registers/.locals count
    awk -v suffix="$suffix" -v stub="$stub_body" '
        BEGIN { in_method=0; reg_line="" }
        {
            line = $0
            gsub(/\r/, "", line)
            gsub(/[ \t]+$/, "", line)

            is_decl = 0
            if (line ~ /^[ \t]*\.method /) {
                if (substr(line, length(line) - length(suffix) + 1) == suffix) {
                    is_decl = 1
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
# Helper: insert a line BEFORE a specific matching line (first occurrence)
# =============================================================================
insert_before_line() {
    local file="$1"
    local match_line="${2//$'\r'/}"   # strip \r in case script has CRLF endings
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

    # Only insert if the insert_line is not already present immediately before match
    # Uses gsub (not sub) to strip ALL leading/trailing whitespace correctly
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
            prev = $0
        }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"

    log_ok "Inserted before '$(printf '%s' "$match_line" | tr -d '\r')' in $(basename "$file")"
}

# =============================================================================
# Helper: replace line containing a pattern with a new line
# =============================================================================
replace_line_containing() {
    local file="$1"
    local pattern="$2"
    local replacement="$3"

    if [[ ! -f "$file" ]]; then
        log_skip "File not found: $file"
        return 1
    fi

    if ! grep -qF "$pattern" "$file"; then
        log_skip "Pattern not found in $(basename "$file"): $pattern"
        return 1
    fi

    # Use pure awk to avoid double-escaping pitfalls with special characters in sed
    awk -v pat="$pattern" -v rep="$replacement" '
        index($0, pat) > 0 { print rep; next }
        { print }
    ' "$file" > "${file}.tmp" && mv "${file}.tmp" "$file"
    log_ok "Replaced line with '$pattern' in $(basename "$file")"
}

# =============================================================================
# STEP 1: Write modsCenter.smali into framework
# =============================================================================
write_mods_center() {
    local fw_dir="$1"

    # Find the last smali or classes directory in framework
    local smali_dir
    smali_dir=$(find "$fw_dir" -maxdepth 1 -type d \( -name "smali*" -o -name "classes*" \) 2>/dev/null | awk '
        {
            num = 1
            match($0, /[0-9]+$/)
            if (RLENGTH > 0) {
                num = substr($0, RSTART, RLENGTH) + 0
            }
            if (num > max_num) {
                max_num = num
                best_dir = $0
            }
        }
        END {
            if (best_dir != "") print best_dir
        }
    ')

    if [[ -z "$smali_dir" ]]; then
        log_error "No smali or classes directory found in: $fw_dir"
        exit 1
    fi

    local dest="$smali_dir/modsCenter.smali"

    log_info "Writing modsCenter.smali -> $dest"

    cat > "$dest" << 'SMALI_EOF'
.class public LmodsCenter;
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

    const-string v0, "ModsCenter Active"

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

    const-string v0, "ModsCenter"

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

    log_ok "modsCenter.smali written."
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

    # ------------------------------------------------------------------
    # 2a. SigningDetails.smali  (modern AOSP - uses SigningDetails type)
    # ------------------------------------------------------------------
    local RETURN_TRUE_STUB="    invoke-static {}, LmodsCenter;->RETURN_TRUE()Z

    move-result v0

    return v0"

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
    else
        log_skip "SigningDetails.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2b. PackageParser$SigningDetails.smali (legacy - uses its own type)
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
    else
        log_skip "PackageParser\$SigningDetails.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2b. AssetManager.smali
    #     containsAllocatedTable() -> RETURN_FALSE
    # ------------------------------------------------------------------
    local RETURN_FALSE_STUB="    invoke-static {}, LmodsCenter;->RETURN_FALSE()Z

    move-result v0

    return v0"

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
    # 2c. ApkSignatureVerifier.smali
    #     getMinimumSignatureSchemeVersionForTargetSdk -> RETURN_TRUE
    # ------------------------------------------------------------------
    local f_av
    f_av=$(find_smali "$fw_dir" "ApkSignatureVerifier.smali")
    if [[ -n "$f_av" ]]; then
        replace_method_body "$f_av" \
            ".method public static getMinimumSignatureSchemeVersionForTargetSdk(I)I" \
            "$RETURN_TRUE_STUB"
    else
        log_skip "ApkSignatureVerifier.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2d. ApkSignatureSchemeV2Verifier.smali
    #     Inject RETURN_TRUE before Signature->verify result check
    #     Inject RETURN_TRUE before MessageDigest->isEqual result check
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

        # Single awk pass: inject RETURN_TRUE after both Signature->verify and
        # MessageDigest->isEqual calls (halves file I/O vs two separate passes)
        awk '
            {
                print $0
                if ($0 ~ /invoke-virtual.*Ljava\/security\/Signature;->verify\(\[B\)Z/ ||
                    $0 ~ /invoke-static.*Ljava\/security\/MessageDigest;->isEqual\(\[B\[B\)Z/) {
                    print ""
                    print "    invoke-static {}, LmodsCenter;->RETURN_TRUE()Z"
                }
            }
        ' "$f_apk" > "${f_apk}.tmp" && mv "${f_apk}.tmp" "$f_apk"
        log_ok "Injected RETURN_TRUE after Signature->verify / MessageDigest->isEqual in $smali_name"
    done

    # ------------------------------------------------------------------
    # 2e. StrictJarVerifier.smali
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
            "    invoke-static {}, LmodsCenter;->RETURN_TRUE()Z

    move-result v0

    return v0"

        # Private static verifyMessageDigest
        replace_method_body "$f_sjv" \
            ".method private static verifyMessageDigest([B[B)Z" \
            "    invoke-static {}, LmodsCenter;->RETURN_TRUE()Z

    move-result v0

    return v0"

        # Force signatureSchemeRollbackProtectionsEnforced = false in constructor
        # Insert "const/4 p4, 0x0" before the iput-boolean line
        insert_before_line "$f_sjv" \
            "iput-boolean p4, p0, Landroid/util/jar/StrictJarVerifier;->signatureSchemeRollbackProtectionsEnforced:Z" \
            "    const/4 p4, 0x0" \
            "true"
    else
        log_skip "StrictJarVerifier.smali not found in framework."
    fi

    # ------------------------------------------------------------------
    # 2f. StrictJarFile.smali
    #     In constructor <init>: after findEntry call, force v6=1 so the
    #     null-entry check never throws a SecurityException.
    # ------------------------------------------------------------------
    local f_sjf
    f_sjf=$(find_smali "$fw_dir" "StrictJarFile.smali")
    if [[ -n "$f_sjf" ]]; then
        insert_before_line "$f_sjf" \
            "if-eqz v6, :cond_56" \
            "    const/4 v6, 0x1" \
            "true"
    else
        log_skip "StrictJarFile.smali not found in framework."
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

    local RETURN_TRUE_STUB="    invoke-static {}, LmodsCenter;->RETURN_TRUE()Z

    move-result v0

    return v0"

    local RETURN_FALSE_STUB="    invoke-static {}, LmodsCenter;->RETURN_FALSE()Z

    move-result v0

    return v0"

    local RETURN_VOID_STUB="    return-void"

    # ------------------------------------------------------------------
    # 3a. KeySetManagerService.smali
    #     checkUpgradeKeySetLocked -> RETURN_TRUE
    # ------------------------------------------------------------------
    local f_ksm
    f_ksm=$(find_smali "$svc_dir" "KeySetManagerService.smali")
    if [[ -n "$f_ksm" ]]; then
        replace_method_body "$f_ksm" \
            ".method public checkUpgradeKeySetLocked(Lcom/android/server/pm/pkg/PackageStateInternal;Lcom/android/server/pm/pkg/AndroidPackage;)Z" \
            "$RETURN_TRUE_STUB"
    else
        log_skip "KeySetManagerService.smali not found in services."
    fi

    # ------------------------------------------------------------------
    # 3b. PackageManagerServiceUtils.smali
    #     verifySignatures -> RETURN_FALSE (bypasses mismatch exceptions)
    #     checkDowngrade (all overloads) -> return-void (disables downgrade checks)
    #     matchSignaturesCompat -> RETURN_FALSE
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
            "$RETURN_FALSE_STUB"

        replace_method_body "$f_pmsu" \
            ".method private static matchSignaturesRecover(Ljava/lang/String;Landroid/content/pm/SigningDetails;Landroid/content/pm/SigningDetails;I)Z" \
            "$RETURN_FALSE_STUB"
    else
        log_skip "PackageManagerServiceUtils.smali not found in services."
    fi

    # ------------------------------------------------------------------
    # 3c. ReconcilePackageUtils.smali
    #     <clinit>: force ALLOW_NON_PRELOADS_SYSTEM_SHAREDUIDS = true
    #     Inject RETURN_TRUE at start of static constructor
    # ------------------------------------------------------------------
    local f_rpu
    f_rpu=$(find_smali "$svc_dir" "ReconcilePackageUtils.smali")
    if [[ -n "$f_rpu" ]]; then
        # Replace the static constructor body to force the field to true
        replace_method_body "$f_rpu" \
            ".method static constructor <clinit>()V" \
            "    invoke-static {}, LmodsCenter;->RETURN_TRUE()Z

    move-result v0

    sput-boolean v0, Lcom/android/server/pm/ReconcilePackageUtils;->ALLOW_NON_PRELOADS_SYSTEM_SHAREDUIDS:Z

    return-void"
    else
        log_skip "ReconcilePackageUtils.smali not found in services."
    fi

    # ------------------------------------------------------------------
    # 3d. VerifyingSession.smali
    #     isVerificationEnabled -> RETURN_FALSE (disables install-time verification)
    # ------------------------------------------------------------------
    local f_vs
    f_vs=$(find_smali "$svc_dir" "VerifyingSession.smali")
    if [[ -n "$f_vs" ]]; then
        replace_method_body "$f_vs" \
            ".method private isVerificationEnabled(Landroid/content/pm/PackageInfoLite;ILjava/util/List;)Z" \
            "    invoke-static {}, LmodsCenter;->RETURN_FALSE()Z

    move-result v0

    return v0"
    else
        log_skip "VerifyingSession.smali not found in services."
    fi
}

# =============================================================================
# MAIN
# =============================================================================
write_mods_center "$FRAMEWORK_DIR"
patch_framework   "$FRAMEWORK_DIR"
patch_services    "$SERVICES_DIR"

echo ""
echo "============================================================"
log_ok "All patches applied successfully!"
echo "============================================================"
echo ""
log_info "Next steps:"
echo "  1. Rebuild jars:   apktool b <framework_dir> -o framework.jar"
echo "  2. Rebuild jars:   apktool b <services_dir>  -o services.jar"
echo "  3. Sign and push updated jars to device /system/framework/"
echo ""
