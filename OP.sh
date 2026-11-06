#!/usr/bin/env bash
set -euo pipefail

# ================= Configuration =================
WORK_DIR="."
CURRENT_ZIP=""
CURRENT_ROM_DIR=""
GROUP_NAME="qti_dynamic_partitions"
SKIP_IMGS='^(boot|init_boot|vendor_boot|dtbo|recovery|super|vbmeta|vbmeta_system|vbmeta_vendor)$'
OOS_IMGS=(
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
SUPER_IMGS=(
    my_bigball_a.img my_carrier_a.img my_company_a.img my_engineering_a.img
    my_heytap_a.img my_manifest_a.img my_preload_a.img my_product_a.img
    my_region_a.img my_stock_a.img odm_a.img product_a.img system_a.img
    system_dlkm_a.img system_dlkm_oki_a.img system_ext_a.img vendor_a.img
    vendor_dlkm_a.img
)
# =================================================

# ================= Generic helpers =================
trim()    { local s="$*"; s="${s#"${s%%[![:space:]]*}"}"; echo "${s%"${s##*[![:space:]]}"}"; }
ask()     { read -rp "$1" ANS; ANS="$(trim "$ANS")"; }          # prompt -> $ANS (trimmed)
pause()   { read -rp "${1:-Press Enter to return to the menu...}"; }
is_c()    { [[ "$1" =~ ^[Cc]$ ]]; }
is_all()  { [[ "$1" =~ ^[Aa][Ll][Ll]$ ]]; }
is_yes()  { [[ "$1" =~ ^[Yy]$ ]]; }
in_range(){ [[ "$1" =~ ^[0-9]+$ ]] && (( $1 >= 1 && $1 <= $2 )); }  # value max
fail()    { echo "[!] $*"; pause; }                              # error + wait (callers then `return 0`)
banner()  { printf '============================================\n  %s\n============================================\n' "$1"; }
ensure_pkg() {
    local cmd="$1"
    local pkg="${2:-$1}"
    command -v "$cmd" &>/dev/null || { echo "[!] '$cmd' ($pkg) is not installed. Installing..."; sudo apt update && sudo apt install -y "$pkg"; }
}
list_items() { local i; for ((i=1; i<=$#; i++)); do printf "  [%2d] %s\n" "$i" "${!i}"; done; }

# choose_one <prompt> <items...> : sets $PICK (1-based index); returns 1 on cancel/invalid
choose_one() {
    local prompt="$1"; shift
    list_items "$@"
    read -rp "$prompt [1-$#, or 'c' to cancel]: " PICK
    is_c "$PICK" && return 1
    in_range "$PICK" "$#" && return 0
    echo "[!] Invalid selection."; return 1
}

# ask_file <prompt> : sets $ANS to an existing file; returns 1 if missing/empty
ask_file() { ask "$1"; [ -n "$ANS" ] && [ -f "$ANS" ] && return 0; echo "[!] File not found."; return 1; }

# Expand "1 3 5", "1, 3", "1-4" or "all" into sorted unique indices within 1..total
parse_selection() {
    local total="$1" tok s e i; local -a r=()
    local raw; raw="$(trim "$2")"
    if is_all "$raw"; then seq 1 "$total" | tr '\n' ' '; return 0; fi
    for tok in ${raw//,/ }; do
        if [[ "$tok" =~ ^([0-9]+)-([0-9]+)$ ]]; then
            s="${BASH_REMATCH[1]}"; e="${BASH_REMATCH[2]}"
            if (( s > e )); then i=$s; s=$e; e=$i; fi
            for ((i=s; i<=e; i++)); do r+=("$i"); done
        elif [[ "$tok" =~ ^[0-9]+$ ]]; then r+=("$tok")
        fi
    done
    if (( ${#r[@]} )); then printf '%s\n' "${r[@]}" | awk -v t="$total" '$1>=1 && $1<=t' | sort -nu | tr '\n' ' '; fi
    return 0
}

# select_parts <verb> : uses PART_NAMES/PART_LABELS; sets PART_CSV (empty = all). Returns 1 on cancel/invalid.
select_parts() {
    echo ""; list_items "${PART_LABELS[@]}"; echo ""
    read -rp "Select partition(s) to $1 (e.g. 1 3, 1-4, 'all', or 'c' to cancel): " ANS
    PART_CSV=""
    is_c "$ANS" && return 1
    if [ -n "$ANS" ] && ! is_all "$ANS"; then
        local idx sel; local -a chosen=()
        sel="$(parse_selection "${#PART_NAMES[@]}" "$ANS")"
        [ -n "$sel" ] || { fail "No valid partitions selected."; return 1; }
        for idx in $sel; do chosen+=("${PART_NAMES[idx-1]}"); done
        PART_CSV="$(IFS=,; echo "${chosen[*]}")"
    fi
}

# collect_dirs <markers...> : fills DIRS with WORK_DIR subfolders containing any marker ("" = all folders)
collect_dirs() {
    DIRS=(); local d m
    shopt -s nullglob
    for d in "$WORK_DIR"/*/; do
        if (( $# == 0 )); then
            DIRS+=("${d%/}")
            continue
        fi
        for m in "$@"; do
            if [ -e "${d}${m}" ]; then
                DIRS+=("${d%/}")
                break
            fi
        done
    done
    shopt -u nullglob
}

resolve_rom_dir() {   # <required_subdir>
    collect_dirs "$1"
    (( ${#DIRS[@]} )) || return 1
    echo "Available ROM folders in '$WORK_DIR':"
    local -a names=(); local d
    for d in "${DIRS[@]}"; do names+=("$(basename "$d")"); done
    choose_one "Select ROM folder" "${names[@]}" || return 1
    CURRENT_ROM_DIR="${DIRS[PICK-1]}"
}

# find_tpl <not-found-message|""> <markers...> : sets TPL_DIR
# Uses the default template folder if valid, else auto-detects/prompts. A non-empty message makes "none found" an error.
find_tpl() {
    local nf_msg="$1"; shift
    TPL_DIR="$WORK_DIR/Super Flasher Template"
    if [ -d "$TPL_DIR" ]; then
        local has_marker=true
        if (( $# > 0 )); then
            has_marker=false
            local m
            for m in "$@"; do
                [ -e "$TPL_DIR/$m" ] && { has_marker=true; break; }
            done
        fi
        [ "$has_marker" = true ] && return 0
    fi

    collect_dirs "$@"
    case ${#DIRS[@]} in
        0) [ -z "$nf_msg" ] && return 0; fail "$nf_msg"; return 1 ;;
        1) TPL_DIR="${DIRS[0]}" ;;
        *) echo "Available Template folders in '$WORK_DIR':"
           local -a names=(); local d
           for d in "${DIRS[@]}"; do names+=("$(basename "$d")"); done
           list_items "${names[@]}"
           read -rp "Select Template folder [1-${#DIRS[@]}]: " ANS
           in_range "$ANS" "${#DIRS[@]}" || { fail "Invalid selection."; return 1; }
           TPL_DIR="${DIRS[ANS-1]}" ;;
    esac
}

select_workspace() {
    banner "Select / Change Workspace Directory"
    local -a ws=(); local d new_dir
    for d in ./*/; do
        [ -d "$d" ] && [ "$(basename "$d")" != ".git" ] && ws+=("$(basename "$d")")
    done
    local total=${#ws[@]}
    if (( total )); then
        echo "Available folders:"; list_items "${ws[@]}"
        echo "  [ m] Enter custom directory path manually"; echo ""
        ask "Select workspace folder [1-$total, 'm', or 'c' to cancel] (current: $WORK_DIR): "
    else
        ask "Enter workspace directory path [current: $WORK_DIR, or 'c' to cancel]: "
    fi
    if is_c "$ANS" || [ -z "$ANS" ]; then return 0; fi
    if (( total )) && [[ "$ANS" =~ ^[Mm]$ ]]; then
        ask "Enter workspace directory path [current: $WORK_DIR]: "
        [ -n "$ANS" ] || return 0
        new_dir="$ANS"
    elif (( total )) && in_range "$ANS" "$total"; then new_dir="./${ws[ANS-1]}"
    else new_dir="$ANS"
    fi

    if [ ! -d "$new_dir" ]; then
        read -rp "Directory '$new_dir' does not exist. Create it? [Y/n]: " ANS
        if [[ "$ANS" =~ ^[Nn]$ ]]; then echo "[!] Workspace change cancelled."; pause; return 0; fi
        mkdir -p "$new_dir"
    fi
    WORK_DIR="$new_dir"; CURRENT_ZIP=""; CURRENT_ROM_DIR=""
    echo "[✓] Workspace set to: $(readlink -f "$WORK_DIR" 2>/dev/null || echo "$WORK_DIR")"
    pause
}

is_valid_lpmake() {
    local bin; bin="$(command -v lpmake 2>/dev/null || true)"
    [ -n "$bin" ] && [ -f "$bin" ] || return 1
    # A downloaded 404 page or any text file is not a real binary: remove it
    if grep -q "^404:" "$bin" 2>/dev/null || file "$bin" 2>/dev/null | grep -qi "text"; then
        sudo rm -f "$bin" 2>/dev/null || rm -f "$bin" 2>/dev/null || true
        return 1
    fi
    lpmake --help &>/dev/null || [ $? -eq 1 ]
}

# ================= Main-menu actions =================
install_dependencies() {
    banner "Installing Required Tools & Binaries"
    echo "[+] Updating apt repositories and installing base packages..."
    sudo apt update
    sudo apt install -y aria2 unzip zip curl tar git android-sdk-libsparse-utils python3 python3-pip erofs-utils p7zip-full e2fsprogs

    echo "[+] Checking/Installing payload-dumper-go..."
    if command -v payload-dumper-go &>/dev/null; then
        echo "[✓] payload-dumper-go is already installed."
    else
        local url
        url=$(curl -s https://api.github.com/repos/ssut/payload-dumper-go/releases/latest \
            | grep "browser_download_url.*linux_amd64.tar.gz" | cut -d '"' -f 4 || true)
        if [ -n "$url" ]; then
            curl -L -o /tmp/payload-dumper-go.tar.gz "$url"
            tar -zxvf /tmp/payload-dumper-go.tar.gz -C /tmp payload-dumper-go
            sudo mv /tmp/payload-dumper-go /usr/local/bin/
            sudo chmod +x /usr/local/bin/payload-dumper-go
            rm -f /tmp/payload-dumper-go.tar.gz
            echo "[✓] payload-dumper-go installed to /usr/local/bin/"
        else
            echo "[!] Failed to fetch payload-dumper-go binary. Using pip fallback..."
            pip install --break-system-packages payload_dumper || pip install payload_dumper
        fi
    fi

    echo "[+] Checking/Installing lpmake..."
    is_valid_lpmake || sudo apt install -y lpmake 2>/dev/null || true
    if is_valid_lpmake; then echo "[✓] lpmake is installed at $(command -v lpmake)"
    else echo "[✓] Built-in Python LP Super packer/unpacker is ready (no external lpmake binary required)."
    fi
    pause
}

download_ota() {
    banner "Download OnePlus OTA"
    ask "Enter OTA Download URL: "
    local url="$ANS"
    [ -n "$url" ] || { echo "[!] URL cannot be empty."; return 0; }

    local clean="${url%%\?*}"; clean="${clean%%#*}"
    local default_name; default_name="$(basename "$clean")"
    ask "Enter ROM filename [press Enter to keep '${default_name:-original name}']: "
    local name="${ANS:-$default_name}"
    if [ -n "$ANS" ] && [[ ! "$name" =~ \.[Zz][Ii][Pp]$ ]]; then name+=".zip"; fi

    mkdir -p "$WORK_DIR"
    echo "[+] Downloading via aria2c to $WORK_DIR..."
    local -a args=(-x 16 -s 16 -d "$WORK_DIR")
    CURRENT_ZIP=""
    if [[ "$name" =~ \.[Zz][Ii][Pp]$ ]]; then args+=(-o "$name"); CURRENT_ZIP="$WORK_DIR/$name"; fi
    aria2c "${args[@]}" "$url"
    [ -n "$CURRENT_ZIP" ] || CURRENT_ZIP="$(ls -t "$WORK_DIR"/*.zip 2>/dev/null | head -n1 || true)"

    echo "[✓] Download complete: ${CURRENT_ZIP:-$WORK_DIR}"
    pause
}

unpack_rom_zip() {
    banner "Unpack ROM ZIP"
    local -a zips=() sel=(); local z
    shopt -s nullglob nocaseglob
    zips=("$WORK_DIR"/*.zip)
    shopt -u nullglob nocaseglob
    local count=${#zips[@]}

    if (( count )); then
        local -a names=(); for z in "${zips[@]}"; do names+=("$(basename "$z")"); done
        echo "Available ROM ZIPs in '$WORK_DIR':"; list_items "${names[@]}"
        echo "  [ m] Enter path to local ROM ZIP manually"; echo ""
        read -rp "Select ROM ZIP(s) to unpack [1-$count, 'all', 'm', or 'c' to cancel]: " ANS
        if is_c "$ANS"; then return 0
        elif [[ "$ANS" =~ ^[Mm]$ ]]; then
            ask_file "Enter path to local ROM ZIP: " || return 0
            sel=("$ANS")
        else
            local idx; local indices; indices="$(parse_selection "$count" "$ANS")"
            [ -n "$indices" ] || { fail "Invalid selection."; return 0; }
            for idx in $indices; do sel+=("${zips[idx-1]}"); done
        fi
    else
        echo "[!] No ROM .zip found in $WORK_DIR."
        ask_file "Enter path to local ROM ZIP (or press Enter to cancel): " || return 0
        sel=("$ANS")
    fi

    local fname raw_dir
    for z in "${sel[@]}"; do
        fname="$(basename "$z")"
        CURRENT_ROM_DIR="$WORK_DIR/${fname%.[Zz][Ii][Pp]}"
        raw_dir="$CURRENT_ROM_DIR/RawFiles"
        mkdir -p "$raw_dir"
        echo "[+] Extracting '$fname' to '$raw_dir'..."
        unzip -o "$z" -d "$raw_dir"
        echo "[✓] Extraction finished. RawFiles are ready in: $raw_dir"
    done
    pause
}

unpack_payload() {
    banner "Unpack payload.bin Images"
    command -v payload-dumper-go &>/dev/null || { fail "Error: payload-dumper-go not found in PATH. Please run Option 1 first."; return 0; }
    resolve_rom_dir "RawFiles" || { fail "No 'RawFiles' folder found in $WORK_DIR. Please run Option 3 first."; return 0; }

    local raw_dir="$CURRENT_ROM_DIR/RawFiles" payload_dir="$CURRENT_ROM_DIR/Payload" payload_file
    payload_file="$(find "$raw_dir" -name "payload.bin" -type f 2>/dev/null | head -n1 || true)"
    [ -n "$payload_file" ] || { fail "payload.bin not found in '$raw_dir'. Please run Option 3 first."; return 0; }
    mkdir -p "$payload_dir"

    echo "Target ROM Folder: $CURRENT_ROM_DIR"
    echo "[*] Reading partition list from payload.bin..."
    PART_NAMES=(); PART_LABELS=()
    local entry pname
    while IFS= read -r entry; do
        entry="$(trim "$entry")"; pname="${entry%% *}"
        [[ "$pname" =~ ^[a-zA-Z0-9_-]+$ ]] && { PART_NAMES+=("$pname"); PART_LABELS+=("$entry"); }
    done < <(payload-dumper-go -l "$payload_file" 2>/dev/null | sed -n '/Found partitions:/,$p' | tail -n +2 | tr ',' '\n' || true)

    PART_CSV=""
    if (( ${#PART_NAMES[@]} )); then
        echo ""; echo "Available partitions in payload.bin:"
        select_parts "extract" || return 0
    else
        echo "[!] Could not parse partition list automatically."
        ask "Enter partition names separated by space (or press Enter for ALL): "
        PART_CSV="${ANS// /,}"
    fi

    local -a sel_args=()
    if [ -n "$PART_CSV" ]; then echo "[+] Dumping selected partition(s): $PART_CSV"; sel_args=(-p "$PART_CSV")
    else echo "[+] Dumping ALL partitions..."; fi
    payload-dumper-go ${sel_args[@]+"${sel_args[@]}"} -o "$payload_dir" "$payload_file"

    echo "[✓] Partition images extracted to: $payload_dir"
    pause
}

# parse_size <value> : "16G", "16GB", "512M", or raw bytes -> bytes
parse_size() {
    if   [[ "$1" =~ ^([0-9]+)[Gg][Bb]?$ ]]; then echo $(( BASH_REMATCH[1] * 1073741824 ))
    elif [[ "$1" =~ ^([0-9]+)[Mm][Bb]?$ ]]; then echo $(( BASH_REMATCH[1] * 1048576 ))
    elif [[ "$1" =~ ^[0-9]+$ ]]; then echo "$1"
    else return 1
    fi
}

# build_super <image_dir> <output_super.img> [size_spec] [auto_delete_src] : assemble *.img files into a sparse super.img
build_super() {
    local src="$1" out="$2" size_in="${3:-}" auto_del="${4:-}" f n b sz total=0 super_size gmax gb
    local -a imgs=() bases=() paths=() sizes=() pa=() pb=() py=()
    shopt -s nullglob; imgs=("$src"/*.img); shopt -u nullglob
    (( ${#imgs[@]} )) || { fail "No .img files found in '$src'."; return 0; }

    echo "[+] Dynamically assembling partitions found in '$src':"
    for f in "${imgs[@]}"; do
        n="$(basename "$f" .img)"
        if [[ "$n" =~ $SKIP_IMGS ]]; then echo "  [-] Skipping non-super image: $n.img"; continue; fi
        sz="$(stat -c%s "$f")"
        if [ "$sz" -eq 0 ]; then continue; fi
        b="${n%_[ab]}"
        total=$((total + sz))
        echo "  [+] Adding partition: ${b}_a (${sz} bytes) + ${b}_b (0 bytes)"
        bases+=("$b"); paths+=("$f"); sizes+=("$sz")
    done

    echo "------------------------------------------------------------"
    echo "  Combined Partitions Size: $total bytes"
    echo "------------------------------------------------------------"
    if [ -n "$size_in" ]; then
        ANS="$size_in"
    else
        ask "Enter Target Super Size in bytes (e.g. 16886267904 or 16G, or 'c' to cancel): "
        if is_c "$ANS" || [ -z "$ANS" ]; then echo "[!] Cancelled."; pause; return 0; fi
    fi
    super_size="$(parse_size "$ANS")" || { fail "Error: Invalid Super Size '$ANS'."; return 0; }

    gmax=$((super_size - 4194304)); (( gmax > 0 )) || gmax="$super_size"
    gb="${GROUP_NAME%_[ab]}"
    echo "  -> Target Super Size : $super_size bytes"
    echo "  -> Dynamic Group A   : ${gb}_a (Max: $gmax bytes)"
    echo "  -> Dynamic Group B   : ${gb}_b (Max: $gmax bytes)"
    if (( total > gmax )); then fail "Error: Combined image size ($total bytes) exceeds max group size ($gmax bytes)!"; return 0; fi

    local i
    for i in "${!bases[@]}"; do
        pa+=(--partition "${bases[i]}_a:readonly:${sizes[i]}:${gb}_a" --image "${bases[i]}_a=${paths[i]}")
        pb+=(--partition "${bases[i]}_b:readonly:0:${gb}_b")
        py+=("${bases[i]}=${paths[i]}")
    done

    mkdir -p "$(dirname "$out")"
    if is_valid_lpmake; then
        echo "[+] Running lpmake to compile sparse super.img..."
        lpmake --metadata-size 65536 --super-name super --metadata-slots 3 --virtual-ab \
            --device super:"$super_size" --group "${gb}_a":"$gmax" --group "${gb}_b":"$gmax" \
            --sparse --output "$out" ${pa[@]+"${pa[@]}"} ${pb[@]+"${pb[@]}"}
    else
        echo "[+] Packing sparse super.img using built-in LP packer..."
        lp_super_helper pack "$out" "$super_size" "$gb" ${py[@]+"${py[@]}"}
    fi

    if [ -s "$out" ]; then
        echo "[✓] super.img generated successfully at: $out"
        if [ -n "$auto_del" ]; then ANS="$auto_del"; else read -rp "Do you want to delete the source images folder '$src'? [y/N]: " ANS; fi
        if is_yes "$ANS"; then rm -rf "$src"; echo "[✓] Deleted '$src'."; else echo "[*] Kept '$src'."; fi
    else
        echo "[!] Error: Failed to generate '$out'. Keeping '$src'."
        [ -n "$size_in" ] && return 1
    fi
    [ -n "$size_in" ] || pause
}

pack_super_img() {
    banner "Pack as super.img"
    local -a dirs=(); local d s
    shopt -s nullglob
    for d in "$WORK_DIR"/*/; do
        for s in Super Payload; do
            [ -d "${d}${s}" ] && dirs+=("${d}${s}")
        done
    done
    [ -d "$WORK_DIR/Super" ] && dirs+=("$WORK_DIR/Super")
    [ -d "$WORK_DIR/Payload" ] && dirs+=("$WORK_DIR/Payload")
    shopt -u nullglob
    (( ${#dirs[@]} )) || { fail "No 'Super' or 'Payload' folder found in $WORK_DIR."; return 0; }

    echo "Available image folders in '$WORK_DIR':"
    local -a labels=(); for d in "${dirs[@]}"; do labels+=("${d#"$WORK_DIR/"}"); done
    choose_one "Select source image folder" "${labels[@]}" || return 0

    local src="${dirs[PICK-1]}"
    CURRENT_ROM_DIR="$(dirname "$src")"
    local info pg
    info="$(find "$CURRENT_ROM_DIR" -maxdepth 2 -name "dynamic_partitions_info.txt" -type f 2>/dev/null | head -n1 || true)"
    if [ -n "$info" ]; then
        pg="$(grep -E "^super_.*_group_size=" "$info" | head -n1 | sed -E 's/^super_(.*)_group_size=.*/\1/' | tr -d '\r' || true)"
        [ -z "$pg" ] || GROUP_NAME="$pg"
    fi
    build_super "$src" "$WORK_DIR/Output/super.img"
}

# ================= super.img inspection =================
select_super_img() {   # sets SELECTED_SUPER_IMG
    SELECTED_SUPER_IMG=""
    local -a files=()
    while IFS= read -r -d '' f; do files+=("$f"); done < <(find "$WORK_DIR" -maxdepth 6 -type f -iname "*super*.img" -print0 2>/dev/null || true)

    if (( ${#files[@]} )); then
        echo "Available super.img files in '$WORK_DIR':"; list_items "${files[@]}"
        echo "  [ m] Enter path to super.img manually"; echo ""
        read -rp "Select super.img [1-${#files[@]}, 'm', or 'c' to cancel]: " ANS
        if is_c "$ANS"; then return 1
        elif [[ "$ANS" =~ ^[Mm]$ ]]; then ask_file "Enter path to super.img: " || return 1; SELECTED_SUPER_IMG="$ANS"
        elif in_range "$ANS" "${#files[@]}"; then SELECTED_SUPER_IMG="${files[ANS-1]}"
        else echo "[!] Invalid selection."; return 1
        fi
    else
        echo "[!] No *super*.img found in $WORK_DIR."
        ask_file "Enter path to super.img (or press Enter to cancel): " || return 1
        SELECTED_SUPER_IMG="$ANS"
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

            if chunk_type in (CHUNK_TYPE_RAW, CHUNK_TYPE_FILL, CHUNK_TYPE_DONT_CARE):
                fill_val = None
                if chunk_type == CHUNK_TYPE_FILL:
                    fill_val = self.fp.read(4) if data_sz >= 4 else b"\x00" * 4
                self.chunk_starts.append(virt_offset)
                self.chunks.append((virt_offset, virt_offset + v_len, chunk_type, data_pos, fill_val))
                virt_offset += v_len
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

        # Table descriptors (offset, count, entry size): partitions, extents, groups, block devices
        descs = [struct.unpack("<III", hdr_raw[o:o + 12]) for o in (80, 92, 104, 116)]
        tables_raw = self.read_at(hdr_base + h_size, t_size)

        def read_table(desc, fmt):
            off, count, entry_sz = desc
            sz = struct.calcsize(fmt)
            return [struct.unpack(fmt, tables_raw[off + i * entry_sz:off + i * entry_sz + sz]) for i in range(count)]

        groups = [{"name": cstr(n), "flags": f, "maximum_size": m}
                  for n, f, m in read_table(descs[2], "<36sIQ")]
        extents = [{"num_sectors": ns, "target_type": tt, "target_data": td}
                   for ns, tt, td, _ in read_table(descs[1], "<QIQI")]

        partitions = []
        for name, attrs, first_ext, num_ext, grp_idx in read_table(descs[0], "<36sIIII"):
            p_exts = extents[first_ext:first_ext + num_ext]
            partitions.append({
                "name": cstr(name),
                "attributes": attrs,
                "group_name": groups[grp_idx]["name"] if grp_idx < len(groups) else "unknown",
                "size_bytes": sum(e["num_sectors"] for e in p_exts) * LP_SECTOR_SIZE,
                "extents": p_exts,
            })

        block_devices = [{"first_logical_sector": fs, "alignment": al, "alignment_offset": ao,
                          "size": sz, "partition_name": cstr(pn)}
                         for fs, al, ao, sz, pn, _ in read_table(descs[3], "<QIIQ36sI")]

        return {
            "geometry": {"metadata_max_size": meta_max_size, "metadata_slot_count": slot_count,
                         "logical_block_size": block_size},
            "header": {"major_version": major, "minor_version": minor},
            "block_devices": block_devices,
            "groups": groups,
            "partitions": partitions,
        }


def cstr(raw):
    """Decode a NUL-padded byte string."""
    return raw.split(b"\x00", 1)[0].decode("utf-8", errors="replace")


def pad36(name):
    """Encode a name into a 36-byte NUL-padded field."""
    return name.encode("utf-8")[:36].ljust(36, b"\x00")


def fmt_bytes(b):
    for shift, unit in ((30, "GiB"), (20, "MiB"), (10, "KiB")):
        if b >= 1 << shift:
            return f"{b} bytes ({b / (1 << shift):.2f} {unit})"
    return f"{b} bytes"


def chunk_hdr(chunk_type, blks, total_sz=12):
    return struct.pack("<2H2I", chunk_type, 0, blks, total_sz)


def pack_sparse_super(out_path, super_size, group_base, part_specs):
    blk_sz, alignment, first_off = 4096, 1048576, 1048576
    max_raw_chunk, buf_sz = 64 << 20, 4 << 20
    group_max = super_size - 4194304 if super_size > 4194304 else super_size

    # Lay partitions out contiguously after the metadata region
    readers, cur = [], first_off
    for spec in part_specs:
        if "=" not in spec:
            continue
        name, path = spec.split("=", 1)
        if name.endswith(("_a", "_b")):
            name = name[:-2]
        r = SuperImageReader(path)
        aligned = -(-r.virtual_size // blk_sz) * blk_sz
        readers.append((name, r, cur, r.virtual_size, aligned))
        cur += aligned
    if cur - first_off > group_max or cur > super_size:
        raise ValueError(f"Partitions require {cur - first_off} bytes, exceeding max group size {group_max} bytes")

    # Slot A partitions (group 1) own the extents; slot B partitions (group 2) are empty
    parts, exts = [], []
    for name, _, start, _, aligned in readers:
        n = 1 if aligned > 0 else 0
        parts.append(struct.pack("<36sIIII", pad36(f"{name}_a"), 1, len(exts) if n else 0, n, 1))
        if n:
            exts.append(struct.pack("<QIQI", aligned // LP_SECTOR_SIZE, LP_TARGET_TYPE_LINEAR, start // LP_SECTOR_SIZE, 0))
    parts += [struct.pack("<36sIIII", pad36(f"{name}_b"), 1, 0, 0, 2) for name, *_ in readers]
    groups = [struct.pack("<36sIQ", pad36(n), 0, m)
              for n, m in (("default", 0), (f"{group_base}_a", group_max), (f"{group_base}_b", group_max))]
    bdevs = [struct.pack("<QIIQ36sI", first_off // LP_SECTOR_SIZE, alignment, 0, super_size, pad36("super"), 0)]

    tables_blob = b"".join(b"".join(t) for t in (parts, exts, groups, bdevs))
    tables_csum = hashlib.sha256(tables_blob).digest()
    desc, off = [], 0
    for ents, esz in ((parts, 52), (exts, 24), (groups, 48), (bdevs, 64)):
        desc += [off, len(ents), esz]
        off += sum(len(e) for e in ents)
    desc_blob = struct.pack("<12I", *desc) + struct.pack("<I124s", 1, bytes(124))

    def header(csum):
        return struct.pack("<IHHI32sI32s", LP_METADATA_HEADER_MAGIC, 10, 2, 256, csum,
                           len(tables_blob), tables_csum) + desc_blob

    def geometry(csum):
        return struct.pack("<II32sIII", LP_METADATA_GEOMETRY_MAGIC, 52, csum, 65536, 3, blk_sz)

    slot_blob = (header(hashlib.sha256(header(bytes(32))).digest()) + tables_blob).ljust(65536, b"\x00")
    geom_blob = geometry(hashlib.sha256(geometry(bytes(32))).digest()).ljust(4096, b"\x00")

    meta_region = bytearray(first_off)
    meta_region[4096:8192] = geom_blob
    meta_region[8192:12288] = geom_blob
    for s in range(6):
        meta_region[12288 + s * 65536:12288 + (s + 1) * 65536] = slot_blob

    total_chunks = 1 + sum(-(-aligned // max_raw_chunk) for *_, aligned in readers) + (super_size > cur)
    os.makedirs(os.path.dirname(os.path.abspath(out_path)), exist_ok=True)
    with open(out_path, "wb") as out_f:
        out_f.write(struct.pack("<I4H4I", SPARSE_HEADER_MAGIC, 1, 0, 28, 12, blk_sz,
                                super_size // blk_sz, total_chunks, 0))
        out_f.write(chunk_hdr(CHUNK_TYPE_RAW, len(meta_region) // blk_sz, 12 + len(meta_region)))
        out_f.write(meta_region)

        for name, r, _, orig_sz, aligned in readers:
            print(f"  [>] Writing {name} ({fmt_bytes(orig_sz)})...")
            for c_start in range(0, aligned, max_raw_chunk):
                c_end = min(c_start + max_raw_chunk, aligned)
                out_f.write(chunk_hdr(CHUNK_TYPE_RAW, (c_end - c_start) // blk_sz, 12 + c_end - c_start))
                for pos in range(c_start, c_end, buf_sz):
                    step = min(buf_sz, c_end - pos)
                    avail = max(0, min(step, orig_sz - pos))
                    out_f.write((r.read_at(pos, avail) if avail else b"").ljust(step, b"\x00"))

        if super_size > cur:
            out_f.write(chunk_hdr(CHUNK_TYPE_DONT_CARE, (super_size - cur) // blk_sz))


def print_info(reader, meta, path):
    sep = "-" * 60
    g, h = meta["geometry"], meta["header"]
    print(sep)
    print(f"  File Path          : {path}")
    print(f"  Image Format       : {'Android Sparse Image' if reader.is_sparse else 'Raw Image'}")
    print(f"  File Size on Disk  : {fmt_bytes(reader.file_size)}")
    print(f"  Logical Image Size : {fmt_bytes(reader.virtual_size)}")
    print(sep)
    print(f"  LP Metadata Version: {h['major_version']}.{h['minor_version']}")
    print(f"  Metadata Max Size  : {g['metadata_max_size']} bytes")
    print(f"  Metadata Slots     : {g['metadata_slot_count']}")
    print(f"  Logical Block Size : {g['logical_block_size']} bytes")
    print(sep)
    print("  [Block Devices]")
    for bd in meta["block_devices"]:
        print(f"    - Name             : {bd['partition_name']}")
        print(f"      Super Size       : {fmt_bytes(bd['size'])}")
        print(f"      Alignment        : {bd['alignment']} bytes (offset: {bd['alignment_offset']})")
        print(f"      First Sector     : {bd['first_logical_sector']} ({bd['first_logical_sector'] * 512} bytes)")
    print(sep)
    print("  [Dynamic Partition Groups]")
    for grp in meta["groups"]:
        print(f"    - Group Name       : {grp['name']}")
        print(f"      Maximum Size     : {fmt_bytes(grp['maximum_size'])}")
        print(f"      Flags            : {grp['flags']} ({'SLOT_SUFFIXED' if grp['flags'] & 1 else 'NONE'})")
    print(sep)
    print("  [Logical Partitions]")
    for p in meta["partitions"]:
        attr = "readonly" if p["attributes"] & 1 else "read-write"
        print(f"    - {p['name']:<22} | Size: {fmt_bytes(p['size_bytes']):<28} | Group: {p['group_name']} ({attr})")
    print(sep)
    used = sum(p["size_bytes"] for p in meta["partitions"])
    super_total = meta["block_devices"][0]["size"] if meta["block_devices"] else reader.virtual_size
    print(f"  Total Allocated    : {fmt_bytes(used)}")
    print(f"  Remaining Free     : {fmt_bytes(max(0, super_total - used))}")
    print(sep)


def main():
    mode, img_path = sys.argv[1], sys.argv[2]
    if mode == "pack":
        pack_sparse_super(img_path, int(sys.argv[3]), sys.argv[4], sys.argv[5:])
        return

    reader = SuperImageReader(img_path)

    if mode == "detect":
        hdr8 = reader.read_at(0, 8)
        if hdr8 == b"ANDROID!":
            print("TYPE=boot\nFS=boot")
            print(f"SPARSE={'true' if reader.is_sparse else 'false'}")
            print(f"SIZE={reader.virtual_size}")
            return

        for base_off in (LP_PARTITION_RESERVED_BYTES, 0):
            geom_raw = reader.read_at(base_off, 4)
            if len(geom_raw) == 4 and struct.unpack("<I", geom_raw)[0] == LP_METADATA_GEOMETRY_MAGIC:
                print("TYPE=super\nFS=super")
                print(f"SPARSE={'true' if reader.is_sparse else 'false'}")
                print(f"SIZE={reader.virtual_size}")
                return

        blk = reader.read_at(1024, 64)
        fs = "unknown"
        if len(blk) >= 4 and blk[:4] == b"\xe2\xe1\xf5\xe0":
            fs = "erofs"
        elif len(blk) >= 4 and blk[:4] == b"\x10\x20\xf5\xf2":
            fs = "f2fs"
        elif len(blk) >= 58 and blk[56:58] == b"\x53\xef":
            fs = "ext4"

        print(f"TYPE={'partition' if fs != 'unknown' else 'unknown'}")
        print(f"FS={fs}")
        print(f"SPARSE={'true' if reader.is_sparse else 'false'}")
        print(f"SIZE={reader.virtual_size}")
        return

    elif mode == "unsparse":
        out_path = sys.argv[3]
        buf_size = 4 * 1024 * 1024
        cur = 0
        rem = reader.virtual_size
        with open(out_path, "wb") as out_f:
            while rem > 0:
                step = min(rem, buf_size)
                out_f.write(reader.read_at(cur, step))
                cur += step
                rem -= step
        return

    meta = reader.parse_lp_metadata()

    if mode == "info":
        print_info(reader, meta, img_path)
    elif mode == "list":
        for p in meta["partitions"]:
            if p["size_bytes"] > 0:
                clean_name = p["name"][:-2] if p["name"].endswith(("_a", "_b")) else p["name"]
                print(f"{p['name']}|{clean_name} ({p['size_bytes'] / (1024 * 1024):.2f} MiB) [group: {p['group_name']}]")
    elif mode == "extract":
        out_dir = sys.argv[3]
        selected = set(sys.argv[4].split(",")) if len(sys.argv) > 4 and sys.argv[4] else None
        buf_size = 4 * 1024 * 1024
        os.makedirs(out_dir, exist_ok=True)
        for p in meta["partitions"]:
            out_name = p["name"][:-2] if p["name"].endswith(("_a", "_b")) else p["name"]
            if p["size_bytes"] == 0 or (selected and p["name"] not in selected and out_name not in selected):
                continue
            print(f"[+] Extracting {out_name}.img ({fmt_bytes(p['size_bytes'])})...")
            with open(os.path.join(out_dir, f"{out_name}.img"), "wb") as out_f:
                for ext in p["extents"]:
                    rem = ext["num_sectors"] * LP_SECTOR_SIZE
                    cur = ext["target_data"] * LP_SECTOR_SIZE
                    linear = ext["target_type"] == LP_TARGET_TYPE_LINEAR
                    while rem > 0:
                        step = min(rem, buf_size)
                        out_f.write(reader.read_at(cur, step) if linear else bytes(step))
                        cur += step
                        rem -= step


if __name__ == "__main__":
    main()
PYEOF
}

view_super_properties() {
    banner "View super.img Properties & Metadata"
    select_super_img || { pause; return 0; }
    echo ""; lp_super_helper info "$SELECTED_SUPER_IMG"; echo ""
    pause
}

unpack_super_img() {
    banner "Unpack super.img"
    select_super_img || { pause; return 0; }

    echo "[*] Reading partition table from '$SELECTED_SUPER_IMG'..."
    PART_NAMES=(); PART_LABELS=()
    local pname plabel
    while IFS='|' read -r pname plabel; do
        [ -z "$pname" ] || { PART_NAMES+=("$pname"); PART_LABELS+=("$plabel"); }
    done < <(lp_super_helper list "$SELECTED_SUPER_IMG")
    (( ${#PART_NAMES[@]} )) || { fail "No non-empty partitions found in '$SELECTED_SUPER_IMG'."; return 0; }

    echo ""; echo "Available partitions in $(basename "$SELECTED_SUPER_IMG"):"
    select_parts "unpack" || return 0

    local rom_dir; rom_dir="$(dirname "$SELECTED_SUPER_IMG")"
    if [ "$(basename "$rom_dir")" = "RawFiles" ] || [ "$(basename "$rom_dir")" = "Payload" ] || [ "$(basename "$rom_dir")" = "Super" ]; then
        rom_dir="$(dirname "$rom_dir")"
    fi
    local def_out="$rom_dir/Super"
    ask "Extract destination directory [Press Enter for '$def_out', or 'c' to cancel]: "
    if is_c "$ANS"; then return 0; fi
    local out_dir="${ANS:-$def_out}"

    mkdir -p "$out_dir"
    lp_super_helper extract "$SELECTED_SUPER_IMG" "$out_dir" "$PART_CSV"
    echo "[✓] Partition images unpacked to: $out_dir"
    pause
}

# ================= Super Flasher Build =================
clone_super_flasher_template() {
    banner "Clone Super Flasher Template"
    ensure_pkg git
    ask "Enter Super Flasher Template GitHub URL (or 'c' to cancel): "
    local repo_url="$ANS"
    if is_c "$repo_url" || [ -z "$repo_url" ]; then return 0; fi

    # Split /tree/<branch> if a web branch URL was pasted
    local url_branch=""
    if [[ "$repo_url" =~ ^(https?://github\.com/[^/]+/[^/]+)/tree/([^/]+)$ ]]; then
        repo_url="${BASH_REMATCH[1]}"; url_branch="${BASH_REMATCH[2]}"
    fi

    local clone_url="$repo_url" ls_out=""
    echo "[*] Fetching available branches from repository..."
    if ! ls_out="$(git ls-remote --heads "$clone_url" 2>/dev/null)"; then
        echo "[!] Could not access repository (may be private)."
        ask "Enter GitHub Personal Access Token (PAT) [or 'c' to cancel]: "
        if is_c "$ANS" || [ -z "$ANS" ]; then return 1; fi
        clone_url="${repo_url/https:\/\/github.com\//https:\/\/${ANS}@github.com\/}"
        ls_out="$(git ls-remote --heads "$clone_url" 2>/dev/null || true)"
    fi

    local -a branches=()
    local line
    while IFS= read -r line; do
        [[ "$line" == *refs/heads/* ]] && branches+=("${line#*refs/heads/}")
    done <<< "$ls_out"

    local b_count=${#branches[@]} selected_branch="$url_branch" range=""
    if (( b_count )); then echo ""; echo "Available branches:"; list_items "${branches[@]}"; echo ""; range="1-$b_count, "; fi
    ask "Select branch [${range}branch name, Enter for default${url_branch:+ ($url_branch)}, or 'c' to cancel]: "
    if is_c "$ANS"; then return 0
    elif (( b_count )) && in_range "$ANS" "$b_count"; then selected_branch="${branches[ANS-1]}"
    elif [ -n "$ANS" ]; then selected_branch="$ANS"
    fi

    local target_dir="$WORK_DIR/Super Flasher Template"
    if [ -d "$target_dir" ]; then
        read -rp "Directory '$target_dir' already exists. Overwrite it? [y/N]: " ANS
        is_yes "$ANS" || { echo "[!] Clone cancelled."; pause; return 0; }
        rm -rf "$target_dir"
    fi

    mkdir -p "$WORK_DIR"
    local -a branch_args=()
    if [ -n "$selected_branch" ]; then branch_args=(-b "$selected_branch"); echo "[+] Cloning branch '$selected_branch' into '$target_dir'..."
    else echo "[+] Cloning default branch into '$target_dir'..."; fi
    git clone ${branch_args[@]+"${branch_args[@]}"} "$clone_url" "$target_dir"

    mkdir -p "$target_dir/OOS_FILES_HERE" "$target_dir/Super"
    echo "[✓] Super Flasher Template cloned to: $target_dir"
    pause
}

# move_imgs <src_dir> <dest_dir> <kind> <imgs...> : move images (also accepts a name without the _a suffix)
move_imgs() {
    local src="$1" dest="$2" kind="$3" n=0 img f found total; shift 3
    local -a missing=()
    total=$#
    echo "[+] Moving $kind images from '$src' to '$dest'..."
    for img in "$@"; do
        found=""
        for f in "$img" "${img%_a.img}.img"; do [ -f "$src/$f" ] && { found="$f"; break; }; done
        if [ -n "$found" ]; then
            mv -f "$src/$found" "$dest/$img"
            echo "  [->] Moved $found -> $(basename "$dest")/$img"; n=$((n + 1))
        else
            echo "  [!] WARNING: Missing $kind image: $img"; missing+=("$img")
        fi
    done
    echo "[✓] Moved $n / $total $kind image(s) to: $dest"
    if (( ${#missing[@]} )); then echo "[!] WARNING: ${#missing[@]} $kind image(s) missing:"; echo "    ${missing[*]}"; fi
    return 0
}

move_to_super_flasher_template() {
    banner "Move Payload Images to Template"
    resolve_rom_dir "Payload" || { fail "No 'Payload' folder found in $WORK_DIR. Please run Option 4 first."; return 0; }
    find_tpl "" OOS_FILES_HERE Super || return 0

    local dest_super="$TPL_DIR/Super"
    mkdir -p "$TPL_DIR/OOS_FILES_HERE" "$dest_super"
    local payload="$CURRENT_ROM_DIR/Payload"
    move_imgs "$payload" "$TPL_DIR/OOS_FILES_HERE" "firmware/boot" "${OOS_IMGS[@]}"
    move_imgs "$payload" "$dest_super" "super partition" "${SUPER_IMGS[@]}"
    pause
}

repack_super_flasher_super() {
    banner "Repack Images into super.img"
    find_tpl "'Super Flasher Template' folder not found in '$WORK_DIR'. Run Option 1 first." Super OOS_FILES_HERE || return 0

    local src="$TPL_DIR/Super"
    [ -d "$src" ] || { fail "No 'Super' folder found in '$TPL_DIR'."; return 0; }

    build_super "$src" "$TPL_DIR/super.img"
}

get_custom_odm_img() {
    banner "Get Custom odm.img"
    find_tpl "" OOS_FILES_HERE Super || return 0
    local dest="$TPL_DIR/Super"
    mkdir -p "$dest"

    collect_dirs ""
    local -a roms=(); local d b
    for d in "${DIRS[@]}"; do
        b="$(basename "$d")"
        [ "$d" = "$TPL_DIR" ] || [ "$b" = ".git" ] || [ "$b" = "Output" ] || roms+=("$d")
    done
    (( ${#roms[@]} )) || { fail "No ROM folders found in '$WORK_DIR'."; return 0; }

    echo "Available ROM folders in '$WORK_DIR':"
    local -a names=(); for d in "${roms[@]}"; do names+=("$(basename "$d")"); done
    choose_one "Select ROM folder" "${names[@]}" || return 0

    local rom="${roms[PICK-1]}" odm="" c
    for c in Super/odm_a.img Super/odm.img Payload/odm_a.img Payload/odm.img odm_a.img odm.img; do
        [ -f "$rom/$c" ] && { odm="$rom/$c"; break; }
    done
    [ -n "$odm" ] || { fail "WARNING: odm.img / odm_a.img not found in '$rom/Super' or '$rom/Payload'."; return 0; }

    echo "[+] Moving '$odm' -> '$dest/odm_a.img'..."
    mv -f "$odm" "$dest/odm_a.img"
    echo "[✓] Custom odm_a.img placed in: $dest/odm_a.img"
    pause
}

zip_super_flasher_template() {
    banner "Zip Super Flasher Template"
    ensure_pkg zip
    find_tpl "Super Flasher Template folder not found in '$WORK_DIR'." OOS_FILES_HERE super.img || return 0

    local default_zip="Super_Flasher_Template.zip"
    ask "Enter desired ZIP filename [press Enter for '$default_zip', or 'c' to cancel]: "
    is_c "$ANS" && return 0
    local zip_name="${ANS:-$default_zip}"
    [[ "$zip_name" =~ \.[Zz][Ii][Pp]$ ]] || zip_name+=".zip"

    local out_zip; out_zip="$(cd "$WORK_DIR" && pwd)/$zip_name"
    echo "[+] Creating ZIP archive: $out_zip"
    (cd "$TPL_DIR" && zip -r "$out_zip" . -x ".git/*" ".git")
    echo "[✓] Super Flasher ZIP created at: $WORK_DIR/$zip_name"
    pause
}

# gofile_upload_file <file_path> : uploads file to GoFile and sets GOFILE_LINK
gofile_upload_file() {
    local target="$1" srv_json server="upload" resp
    GOFILE_LINK=""
    echo "[*] Querying GoFile server..."
    srv_json="$(curl -s https://api.gofile.io/servers || true)"
    if [ -n "$srv_json" ]; then
        server="$(python3 -c 'import sys,json; d=json.loads(sys.stdin.read()).get("data",{}); s=d.get("servers") or d.get("serversAllZone") or []; print(s[0]["name"] if s else "upload")' <<< "$srv_json" 2>/dev/null || echo "upload")"
    fi

    echo "[+] Uploading '$(basename "$target")' via ${server}.gofile.io..."
    resp="$(curl --progress-bar -F "file=@$target" "https://${server}.gofile.io/contents/uploadfile" || true)"
    [ -z "$resp" ] && resp="$(curl --progress-bar -F "file=@$target" "https://upload.gofile.io/uploadfile" || true)"

    GOFILE_LINK="$(python3 -c 'import sys,json; d=json.loads(sys.stdin.read()); print(d.get("data",{}).get("downloadPage","") if d.get("status")=="ok" else "")' <<< "$resp" 2>/dev/null || true)"
    if [ -n "$GOFILE_LINK" ]; then
        echo "------------------------------------------------------------"
        echo "[✓] Upload successful!"
        echo "    Download Link: $GOFILE_LINK"
        echo "------------------------------------------------------------"
        return 0
    else
        echo "[!] Upload failed. Server response: ${resp:-empty}"
        return 1
    fi
}

upload_to_gofile() {
    banner "Upload Repacked ROM to GoFile"
    ensure_pkg curl
    local -a files=(); local f
    shopt -s nullglob nocaseglob
    files=("$WORK_DIR"/*.zip "$WORK_DIR"/Output/*.img "$WORK_DIR"/*/*.img)
    shopt -u nullglob nocaseglob

    local target="" count=${#files[@]}
    if (( count )); then
        local -a names=(); for f in "${files[@]}"; do names+=("${f#"$WORK_DIR/"}"); done
        echo "Available files in '$WORK_DIR':"; list_items "${names[@]}"
        echo "  [ m] Enter file path manually"; echo ""
        read -rp "Select file to upload [1-$count, 'm', or 'c' to cancel]: " ANS
        if is_c "$ANS"; then return 0
        elif [[ "$ANS" =~ ^[Mm]$ ]]; then ask_file "Enter path to file: " || { pause; return 0; }; target="$ANS"
        elif in_range "$ANS" "$count"; then target="${files[ANS-1]}"
        else fail "Invalid selection."; return 0
        fi
    else
        echo "[!] No .zip or .img files found in '$WORK_DIR'."
        ask_file "Enter path to file to upload (or press Enter to cancel): " || { pause; return 0; }
        target="$ANS"
    fi

    gofile_upload_file "$target" || true
    pause
}

# ================= Partition Image Tools =================
# Scoped folder-first search in Payload, Super, and *OS_files
select_partition_img() {
    SELECTED_IMG=""
    local prompt="${1:-Select Partition Image (.img)}"
    local -a raw_dirs=() dirs=()
    local f d

    # 1. Collect directories in Payload, Super, and *OS_files that contain .img files
    while IFS= read -r f; do
        [ -n "$f" ] && raw_dirs+=("$(dirname "$f")")
    done < <(find "$WORK_DIR" -maxdepth 5 -type f -iname "*.img" ! -path "*/.git/*" \
        \( -path "*/[Pp]ayload/*" -o -path "*/[Ss]uper/*" -o -path "*/*[Oo][Ss]*/*" \) 2>/dev/null | sort)

    # Fallback to any directory with .img in WORK_DIR if none found in designated folders
    if (( ${#raw_dirs[@]} == 0 )); then
        while IFS= read -r f; do
            [ -n "$f" ] && raw_dirs+=("$(dirname "$f")")
        done < <(find "$WORK_DIR" -maxdepth 4 -type f -iname "*.img" ! -path "*/.git/*" 2>/dev/null | sort)
    fi

    # Deduplicate sorted directory names
    local last=""
    for d in "${raw_dirs[@]}"; do
        if [ "$d" != "$last" ]; then
            dirs+=("$d")
            last="$d"
        fi
    done

    local d_count=${#dirs[@]}
    local target_dir=""
    if (( d_count == 1 )); then
        target_dir="${dirs[0]}"
    elif (( d_count > 1 )); then
        echo "Available Image Folders:"
        local -a d_display=()
        for d in "${dirs[@]}"; do
            local num; num="$(find "$d" -maxdepth 1 -type f -iname "*.img" 2>/dev/null | wc -l)"
            d_display+=("${d#"$WORK_DIR/"} ($num images)")
        done
        list_items "${d_display[@]}"
        echo "  [ m] Enter image file path manually"; echo ""
        read -rp "Select folder [1-$d_count, 'm', or 'c' to cancel]: " ANS
        if is_c "$ANS"; then return 1
        elif [[ "$ANS" =~ ^[Mm]$ ]]; then
            ask_file "Enter path to .img file: " || return 1
            SELECTED_IMG="$ANS"
            SELECTED_IMGS=("$ANS")
            return 0
        elif in_range "$ANS" "$d_count"; then
            target_dir="${dirs[ANS-1]}"
        else
            echo "[!] Invalid selection."; return 1
        fi
    else
        echo "[!] No .img files found in Payload, Super, or OS_files folders."
        ask_file "Enter path to .img file (or press Enter to cancel): " || return 1
        SELECTED_IMG="$ANS"
        SELECTED_IMGS=("$ANS")
        return 0
    fi

    # Step 2: Select image inside the chosen folder
    local -a files=()
    while IFS= read -r f; do
        [ -n "$f" ] && files+=("$f")
    done < <(find "$target_dir" -maxdepth 1 -type f -iname "*.img" 2>/dev/null | sort)

    local f_count=${#files[@]}
    (( f_count )) || { echo "[!] No .img files found in '$target_dir'."; return 1; }

    echo ""
    echo "Available images in '${target_dir#"$WORK_DIR/"}':"
    local -a f_display=()
    for f in "${files[@]}"; do
        local sz; sz="$(stat -c%s "$f" 2>/dev/null || echo 0)"
        local readable; readable="$(numfmt --to=iec "$sz" 2>/dev/null || echo "${sz}B")"
        f_display+=("$(basename "$f") ($readable)")
    done
    list_items "${f_display[@]}"
    echo ""
    read -rp "$prompt [1-$f_count, 'all', '1 3', '1-4', or 'c' to cancel]: " ANS
    SELECTED_IMGS=()
    if is_c "$ANS"; then return 1
    elif [ -n "$ANS" ]; then
        local idx; local indices; indices="$(parse_selection "$f_count" "$ANS")"
        [ -n "$indices" ] || { fail "Invalid selection."; return 1; }
        for idx in $indices; do SELECTED_IMGS+=("${files[idx-1]}"); done
        SELECTED_IMG="${SELECTED_IMGS[0]}"
    else
        echo "[!] Invalid selection."; return 1
    fi

    (( ${#SELECTED_IMGS[@]} ))
}

select_extracted_partition_dir() {
    SELECTED_DIR=""
    local prompt="${1:-Select an extracted partition folder to repack}"
    local -a dirs=()
    local d p_root

    # Search specifically for immediate partition subdirectories under Partition_image/
    while IFS= read -r p_root; do
        [ -d "$p_root" ] || continue
        while IFS= read -r d; do
            [ -n "$d" ] && dirs+=("$d")
        done < <(find "$p_root" -mindepth 1 -maxdepth 1 -type d 2>/dev/null | sort)
    done < <(find "$WORK_DIR" -maxdepth 4 -type d -name "Partition_image" ! -path "*/.git/*" 2>/dev/null | sort -u)

    # Fallback: folders containing .img_info file
    if (( ${#dirs[@]} == 0 )); then
        while IFS= read -r info; do
            [ -n "$info" ] && dirs+=("$(dirname "$info")")
        done < <(find "$WORK_DIR" -maxdepth 5 -type f -name ".img_info" ! -path "*/.git/*" 2>/dev/null | sort -u)
    fi

    # Fallback to any extracted or unpacked directories if Partition_image is empty
    if (( ${#dirs[@]} == 0 )); then
        while IFS= read -r d; do
            [ -n "$d" ] && dirs+=("$d")
        done < <(find "$WORK_DIR" -maxdepth 3 -type d \( -iname "*extracted*" -o -iname "*unpacked*" \) ! -path "*/.git/*" 2>/dev/null | sort -u)
    fi

    local count=${#dirs[@]}
    if (( count )); then
        echo "Available extracted partition folders:"
        local -a display=()
        for d in "${dirs[@]}"; do
            display+=("${d#"$WORK_DIR/"}")
        done
        list_items "${display[@]}"
        echo "  [ m] Enter directory path manually"; echo ""
        read -rp "$prompt [1-$count, 'all', '1 3', '1-4', 'm', or 'c' to cancel]: " ANS
        SELECTED_DIRS=()
        if is_c "$ANS"; then return 1
        elif [[ "$ANS" =~ ^[Mm]$ ]]; then
            ask "Enter directory path: " || return 1
            [ -d "$ANS" ] || { echo "[!] Directory not found."; return 1; }
            SELECTED_DIRS=("$ANS")
            SELECTED_DIR="$ANS"
        elif [ -n "$ANS" ]; then
            local idx; local indices; indices="$(parse_selection "$count" "$ANS")"
            [ -n "$indices" ] || { fail "Invalid selection."; return 1; }
            for idx in $indices; do SELECTED_DIRS+=("${dirs[idx-1]}"); done
            SELECTED_DIR="${SELECTED_DIRS[0]}"
        else
            echo "[!] Invalid selection."; return 1
        fi
    else
        echo "[!] No extracted partition folders found in Partition_image/."
        ask "Enter path to extracted partition folder (or press Enter to cancel): " || return 1
        [ -n "$ANS" ] && [ -d "$ANS" ] || { echo "[!] Directory not found."; return 1; }
        SELECTED_DIRS=("$ANS")
        SELECTED_DIR="$ANS"
    fi
    (( ${#SELECTED_DIRS[@]} ))
}

unpack_partition_img() {
    banner "Unpack Partition Image (EROFS / EXT4)"
    select_partition_img "Select Partition Image to unpack" || { pause; return 0; }

    local total=${#SELECTED_IMGS[@]}
    local custom_dest=""

    if (( total == 1 )); then
        local cur_img="${SELECTED_IMGS[0]}"
        local pname; pname="$(basename "$cur_img")"
        pname="${pname%.[Ii][Mm][Gg]}"

        local parent_dir; parent_dir="$(dirname "$cur_img")"
        local rom_dir; rom_dir="$(dirname "$parent_dir")"
        local base_dir="$WORK_DIR"
        if [ "$rom_dir" != "$WORK_DIR" ] && [ -d "$rom_dir" ]; then
            base_dir="$rom_dir"
        fi

        local default_dest="$base_dir/Partition_image/$pname"
        ask "Extract destination directory [Press Enter for '$default_dest', or 'c' to cancel]: "
        if is_c "$ANS"; then return 0; fi
        custom_dest="${ANS:-$default_dest}"
    else
        echo "Selected $total partition image(s)."
        ask "Extract destination parent directory [Press Enter for '<rom_dir>/Partition_image', or 'c' to cancel]: "
        if is_c "$ANS"; then return 0; fi
        custom_dest="$ANS"
    fi

    local current=0
    local success_count=0
    local fail_count=0

    for cur_img in "${SELECTED_IMGS[@]}"; do
        current=$((current + 1))
        echo ""
        echo "=========================================================="
        echo "[$current/$total] Processing: $(basename "$cur_img")"
        echo "=========================================================="

        local TYPE="" FS="" SPARSE="" SIZE=""
        eval "$(lp_super_helper detect "$cur_img")"

        if [ "$TYPE" = "boot" ]; then
            echo "[!] Skipping $(basename "$cur_img"): Android Boot image (magic: ANDROID!)."
            fail_count=$((fail_count + 1))
            continue
        elif [ "$TYPE" = "super" ]; then
            echo "[!] Skipping $(basename "$cur_img"): Super Dynamic Partition (Use Menu Option 6)."
            fail_count=$((fail_count + 1))
            continue
        fi

        echo "  -> Detected Type   : ${TYPE^^}"
        echo "  -> Filesystem      : ${FS^^}"
        echo "  -> Sparse format   : $SPARSE"
        [ -n "$SIZE" ] && echo "  -> Virtual Size    : $(numfmt --to=iec "$SIZE" 2>/dev/null || echo "$SIZE bytes")"

        local raw_target="$cur_img"
        local is_temp_raw=false
        if [ "$SPARSE" = "true" ]; then
            echo "[+] Image is Android Sparse. Unsparsing to temporary raw image..."
            raw_target="${cur_img%.img}_temp_raw.img"
            if command -v simg2img &>/dev/null; then
                simg2img "$cur_img" "$raw_target"
            else
                lp_super_helper unsparse "$cur_img" "$raw_target"
            fi
            is_temp_raw=true
            if [ "$FS" = "unknown" ]; then
                eval "$(lp_super_helper detect "$raw_target")"
            fi
        fi

        if [ "$FS" = "unknown" ]; then
            if (( total == 1 )); then
                echo "[!] Filesystem could not be automatically determined."
                echo "  [1] EROFS (Recommended for OnePlus / ColorOS / Android 13+)"
                echo "  [2] EXT4"
                read -rp "Select filesystem type [1-2, or 'c' to cancel]: " ANS
                if is_c "$ANS"; then
                    [ "$is_temp_raw" = true ] && rm -f "$raw_target"
                    continue
                elif [ "$ANS" = "1" ]; then FS="erofs"
                elif [ "$ANS" = "2" ]; then FS="ext4"
                else
                    echo "[!] Invalid selection. Skipping $(basename "$cur_img")..."
                    [ "$is_temp_raw" = true ] && rm -f "$raw_target"
                    fail_count=$((fail_count + 1))
                    continue
                fi
            else
                echo "[!] Filesystem unknown, defaulting to EROFS for Android 13+ / OnePlus..."
                FS="erofs"
            fi
        fi

        local pname; pname="$(basename "$cur_img")"
        pname="${pname%.[Ii][Mm][Gg]}"

        local dest_dir=""
        if (( total == 1 )); then
            dest_dir="$custom_dest"
        elif [ -n "$custom_dest" ]; then
            dest_dir="$custom_dest/$pname"
        else
            local parent_dir; parent_dir="$(dirname "$cur_img")"
            local rom_dir; rom_dir="$(dirname "$parent_dir")"
            local base_dir="$WORK_DIR"
            if [ "$rom_dir" != "$WORK_DIR" ] && [ -d "$rom_dir" ]; then
                base_dir="$rom_dir"
            fi
            dest_dir="$base_dir/Partition_image/$pname"
        fi

        if [ -d "$dest_dir" ]; then
            echo "[*] Existing unpacked folder detected. Removing '$dest_dir'..."
            rm -rf "$dest_dir"
        fi
        mkdir -p "$dest_dir"

        echo "[+] Extracting $FS filesystem to '$dest_dir'..."
        local success=false
        if [ "$FS" = "erofs" ]; then
            ensure_pkg fsck.erofs erofs-utils
            if fsck.erofs --extract="$dest_dir" "$raw_target"; then
                success=true
            else
                echo "[!] fsck.erofs extraction encountered errors."
            fi
        elif [ "$FS" = "ext4" ]; then
            ensure_pkg 7z p7zip-full
            if 7z x -y "$raw_target" -o"$dest_dir" &>/dev/null; then
                success=true
            else
                echo "[*] 7z extraction failed, attempting loop mount..."
                local mnt="/tmp/ext4_mnt_$$"
                mkdir -p "$mnt"
                if sudo mount -o loop,ro "$raw_target" "$mnt" 2>/dev/null; then
                    cp -a "$mnt"/* "$dest_dir"/ 2>/dev/null || cp -r "$mnt"/* "$dest_dir"/
                    sudo umount "$mnt"
                    rmdir "$mnt"
                    success=true
                else
                    echo "[!] Failed to loop mount EXT4 image."
                fi
            fi
        fi

        [ "$is_temp_raw" = true ] && rm -f "$raw_target"

        if [ "$success" = true ]; then
            cat <<EOF > "$dest_dir/.img_info"
FS_TYPE=$FS
ORIG_NAME=$(basename "$cur_img")
ORIG_IMG_PATH=$cur_img
WAS_SPARSE=$SPARSE
ORIG_SIZE=$SIZE
EOF
            echo "[✓] Successfully unpacked $(basename "$cur_img") ($FS) to:"
            echo "    $dest_dir"
            success_count=$((success_count + 1))
        else
            echo "[!] Unpacking failed or incomplete for $(basename "$cur_img")."
            fail_count=$((fail_count + 1))
        fi
    done

    echo ""
    echo "=========================================================="
    echo "[✓] Finished! Unpacked $success_count / $total image(s)."
    [ "$fail_count" -gt 0 ] && echo "[!] Skipped or failed: $fail_count image(s)."
    echo "=========================================================="
    pause
}

repack_partition_img() {
    banner "Repack Partition Image (EROFS / EXT4)"
    select_extracted_partition_dir "Select extracted partition folder to repack" || { pause; return 0; }

    local total=${#SELECTED_DIRS[@]}

    if (( total == 1 )); then
        local cur_dir="${SELECTED_DIRS[0]}"
        local info_file="$cur_dir/.img_info"
        local FS_TYPE="" ORIG_NAME="" WAS_SPARSE="false" ORIG_SIZE="" ORIG_IMG_PATH=""
        if [ -f "$info_file" ]; then
            # shellcheck disable=SC1090
            source "$info_file" 2>/dev/null || true
        fi

        if [ -z "$FS_TYPE" ]; then
            echo "Select target filesystem format:"
            echo "  [1] EROFS (Recommended for OnePlus / ColorOS / Android 13+)"
            echo "  [2] EXT4"
            read -rp "Select filesystem [1-2, or 'c' to cancel]: " ANS
            if is_c "$ANS"; then return 0
            elif [ "$ANS" = "1" ]; then FS_TYPE="erofs"
            elif [ "$ANS" = "2" ]; then FS_TYPE="ext4"
            else echo "[!] Invalid selection."; pause; return 0
            fi
        else
            echo "[*] Configuration loaded: Format = ${FS_TYPE^^}"
        fi

        local parent_dir; parent_dir="$(dirname "$cur_dir")"
        local part_name; part_name="$(basename "$cur_dir")"
        local base_name="${ORIG_NAME:-${part_name%.img}.img}"
        [[ "$base_name" =~ \.img$ ]] || base_name="${base_name}.img"
        local default_out="$parent_dir/$base_name"

        ask "Enter output image path [Press Enter for '$default_out', or 'c' to cancel]: "
        if is_c "$ANS"; then return 0; fi
        local out_img="${ANS:-$default_out}"
        mkdir -p "$(dirname "$out_img")"

        local repack_success=false
        if [ "$FS_TYPE" = "erofs" ]; then
            ensure_pkg mkfs.erofs erofs-utils
            echo "Select EROFS compression algorithm:"
            echo "  [1] lz4hc (High compression - Recommended for Android)"
            echo "  [2] lz4   (Fast compression)"
            echo "  [3] none  (Uncompressed)"
            read -rp "Select compression [1-3, default: 1]: " C_ANS
            local comp_arg="-z lz4hc"
            if [ "$C_ANS" = "2" ]; then comp_arg="-z lz4"
            elif [ "$C_ANS" = "3" ]; then comp_arg=""
            fi

            echo "[+] Compiling EROFS image ($comp_arg)..."
            if mkfs.erofs $comp_arg -T 0 "$out_img" "$cur_dir"; then
                repack_success=true
            fi
        elif [ "$FS_TYPE" = "ext4" ]; then
            ensure_pkg mkfs.ext4 e2fsprogs
            local dir_kb overhead_kb rec_mb
            dir_kb="$(du -sk "$cur_dir" | awk '{print $1}')"
            overhead_kb=$(( dir_kb / 5 + 32768 ))
            rec_mb=$(( (dir_kb + overhead_kb + 1023) / 1024 ))

            ask "Enter target EXT4 image size in MB [Default: ${rec_mb} MB]: "
            local chosen_mb="${ANS:-$rec_mb}"
            echo "[+] Generating EXT4 image (${chosen_mb} MB)..."
            if mkfs.ext4 -d "$cur_dir" -F "$out_img" "${chosen_mb}M"; then
                repack_success=true
            fi
        fi

        if [ "$repack_success" = true ] && [ -s "$out_img" ]; then
            echo "[✓] Base raw image created at: $out_img"
            local def_sparse="n"
            [ "$WAS_SPARSE" = "true" ] && def_sparse="y"
            read -rp "Convert output to Android Sparse image? [y/N, default: $def_sparse]: " SP_ANS
            local make_sparse="${SP_ANS:-$def_sparse}"
            if is_yes "$make_sparse"; then
                echo "[+] Converting raw image to Android Sparse format..."
                ensure_pkg img2simg android-sdk-libsparse-utils
                if img2simg "$out_img" "${out_img}.sparse" 2>/dev/null; then
                    mv -f "${out_img}.sparse" "$out_img"
                    echo "[✓] Output converted to sparse format."
                else
                    echo "[!] img2simg failed. Kept as raw image."
                fi
            fi
            echo "[✓] Partition image successfully repacked to: $out_img"
            local final_sz; final_sz="$(stat -c%s "$out_img" 2>/dev/null || echo 0)"
            echo "    Final size: $(numfmt --to=iec "$final_sz" 2>/dev/null || echo "$final_sz bytes")"

            if [ -n "$ORIG_IMG_PATH" ] && [ -f "$ORIG_IMG_PATH" ] && [ "$out_img" != "$ORIG_IMG_PATH" ]; then
                read -rp "Also copy repacked image to original source ('$ORIG_IMG_PATH')? [y/N]: " CP_ANS
                if is_yes "$CP_ANS"; then
                    cp -f "$out_img" "$ORIG_IMG_PATH"
                    echo "[✓] Updated original: $ORIG_IMG_PATH"
                fi
            fi
        else
            echo "[!] Repacking partition image failed."
        fi
        pause
        return 0
    fi

    echo "Selected $total partition folder(s) for batch repacking."
    echo ""
    echo "Batch Repack Settings:"
    echo "------------------------------------------------------------"

    # 1. EROFS Compression
    echo "Select EROFS compression algorithm:"
    echo "  [1] lz4hc (High compression - Recommended for Android)"
    echo "  [2] lz4   (Fast compression)"
    echo "  [3] none  (Uncompressed)"
    read -rp "Select compression [1-3, default: 1]: " B_C_ANS
    local comp_arg="-z lz4hc"
    if [ "$B_C_ANS" = "2" ]; then comp_arg="-z lz4"
    elif [ "$B_C_ANS" = "3" ]; then comp_arg=""
    fi

    # 2. Android Sparse
    echo ""
    echo "Android Sparse image conversion:"
    echo "  [1] Auto (Convert if original was sparse, via .img_info) [Default]"
    echo "  [2] Yes  (Convert all repacked images to sparse)"
    echo "  [3] No   (Keep all images as raw)"
    read -rp "Select sparse mode [1-3, default: 1]: " B_SP_ANS
    local sparse_mode="${B_SP_ANS:-1}"

    # 3. Copy to original source
    echo ""
    read -rp "Also copy repacked images to original source locations if available? [y/N, default: N]: " B_CP_ANS
    local do_copy=false
    is_yes "$B_CP_ANS" && do_copy=true

    ensure_pkg mkfs.erofs erofs-utils
    ensure_pkg mkfs.ext4 e2fsprogs
    ensure_pkg img2simg android-sdk-libsparse-utils

    local current=0
    local success_count=0
    local fail_count=0

    for cur_dir in "${SELECTED_DIRS[@]}"; do
        current=$((current + 1))
        echo ""
        echo "=========================================================="
        echo "[$current/$total] Repacking: $(basename "$cur_dir")"
        echo "=========================================================="

        local info_file="$cur_dir/.img_info"
        local FS_TYPE="" ORIG_NAME="" WAS_SPARSE="false" ORIG_SIZE="" ORIG_IMG_PATH=""
        if [ -f "$info_file" ]; then
            # shellcheck disable=SC1090
            source "$info_file" 2>/dev/null || true
        fi
        [ -z "$FS_TYPE" ] && FS_TYPE="erofs"

        local parent_dir; parent_dir="$(dirname "$cur_dir")"
        local part_name; part_name="$(basename "$cur_dir")"
        local base_name="${ORIG_NAME:-${part_name%.img}.img}"
        [[ "$base_name" =~ \.img$ ]] || base_name="${base_name}.img"
        local out_img="$parent_dir/$base_name"

        local repack_success=false
        if [ "$FS_TYPE" = "erofs" ]; then
            echo "[+] Compiling EROFS image ($comp_arg)..."
            if mkfs.erofs $comp_arg -T 0 "$out_img" "$cur_dir"; then
                repack_success=true
            fi
        elif [ "$FS_TYPE" = "ext4" ]; then
            local dir_kb overhead_kb rec_mb
            dir_kb="$(du -sk "$cur_dir" | awk '{print $1}')"
            overhead_kb=$(( dir_kb / 5 + 32768 ))
            rec_mb=$(( (dir_kb + overhead_kb + 1023) / 1024 ))
            echo "[+] Generating EXT4 image (${rec_mb} MB)..."
            if mkfs.ext4 -d "$cur_dir" -F "$out_img" "${rec_mb}M"; then
                repack_success=true
            fi
        fi

        if [ "$repack_success" = true ] && [ -s "$out_img" ]; then
            local convert_sparse=false
            if [ "$sparse_mode" = "2" ]; then
                convert_sparse=true
            elif [ "$sparse_mode" = "1" ] && [ "$WAS_SPARSE" = "true" ]; then
                convert_sparse=true
            fi

            if [ "$convert_sparse" = true ]; then
                echo "[+] Converting to Android Sparse format..."
                if img2simg "$out_img" "${out_img}.sparse" 2>/dev/null; then
                    mv -f "${out_img}.sparse" "$out_img"
                fi
            fi

            local final_sz; final_sz="$(stat -c%s "$out_img" 2>/dev/null || echo 0)"
            echo "[✓] Successfully repacked: $(basename "$out_img") ($(numfmt --to=iec "$final_sz" 2>/dev/null || echo "$final_sz bytes"))"

            if [ "$do_copy" = true ] && [ -n "$ORIG_IMG_PATH" ] && [ -f "$ORIG_IMG_PATH" ] && [ "$out_img" != "$ORIG_IMG_PATH" ]; then
                cp -f "$out_img" "$ORIG_IMG_PATH"
                echo "    [->] Updated original: $ORIG_IMG_PATH"
            fi
            success_count=$((success_count + 1))
        else
            echo "[!] Repacking failed for $(basename "$cur_dir")."
            fail_count=$((fail_count + 1))
        fi
    done

    echo ""
    echo "=========================================================="
    echo "[✓] Finished! Repacked $success_count / $total partition(s)."
    [ "$fail_count" -gt 0 ] && echo "[!] Failed: $fail_count partition(s)."
    echo "=========================================================="
    pause
}

convert_img_sparse_raw() {
    banner "Convert Image Format (Sparse <-> Raw)"
    select_partition_img "Select image file to convert" || { pause; return 0; }

    local TYPE="" FS="" SPARSE="" SIZE=""
    eval "$(lp_super_helper detect "$SELECTED_IMG")"

    echo "  Selected: $SELECTED_IMG"
    echo "  Format  : $([ "$SPARSE" = "true" ] && echo "Android Sparse Image" || echo "Raw Image")"
    [ -n "$SIZE" ] && echo "  Size    : $(numfmt --to=iec "$SIZE" 2>/dev/null || echo "$SIZE bytes")"
    echo ""

    if [ "$SPARSE" = "true" ]; then
        local def_out="${SELECTED_IMG%.img}_raw.img"
        ask "Image is Sparse. Convert to Raw? [Press Enter for '$def_out', or 'c' to cancel]: "
        if is_c "$ANS"; then return 0; fi
        local out_raw="${ANS:-$def_out}"
        mkdir -p "$(dirname "$out_raw")"
        echo "[+] Converting sparse image to raw image..."
        if command -v simg2img &>/dev/null; then
            simg2img "$SELECTED_IMG" "$out_raw"
        else
            lp_super_helper unsparse "$SELECTED_IMG" "$out_raw"
        fi
        echo "[✓] Converted to Raw image at: $out_raw"
    else
        local def_out="${SELECTED_IMG%.img}_sparse.img"
        ask "Image is Raw. Convert to Android Sparse? [Press Enter for '$def_out', or 'c' to cancel]: "
        if is_c "$ANS"; then return 0; fi
        local out_sparse="${ANS:-$def_out}"
        mkdir -p "$(dirname "$out_sparse")"
        echo "[+] Converting raw image to Android Sparse format..."
        ensure_pkg img2simg android-sdk-libsparse-utils
        img2simg "$SELECTED_IMG" "$out_sparse"
        echo "[✓] Converted to Android Sparse image at: $out_sparse"
    fi
    pause
}

partition_img_menu() {
    menu_loop "Partition Image Tools (EROFS / EXT4)" "Back to Main Menu" \
        unpack_partition_img "Unpack Partition Image (EROFS / EXT4)" \
        repack_partition_img "Repack Partition Image (EROFS / EXT4)" \
        convert_img_sparse_raw "Convert Image Format (Sparse <-> Raw)"
}

# =================Menus =================
# menu_loop <title> <back-label> <fn1> <label1> [<fn2> <label2> ...]
menu_loop() {
    local title="$1" back="$2"; shift 2
    local -a fns=() lbls=(); local i c
    while (( $# )); do fns+=("$1"); lbls+=("$2"); shift 2; done
    while true; do
        clear
        printf '==============================================\n  %s\n       [Workspace: %s]\n==============================================\n' "$title" "$WORK_DIR"
        for i in "${!fns[@]}"; do echo " $((i + 1))) ${lbls[i]}"; done
        echo " 0) $back"
        echo "=============================================="
        read -rp "Select an option [0-${#fns[@]}]: " c
        if [ "$c" = "0" ]; then return 0
        elif in_range "$c" "${#fns[@]}"; then "${fns[c-1]}"
        else echo "Invalid selection."; sleep 1
        fi
    done
}

super_flasher_patch_menu() {
    menu_loop "Super Flasher Build" "Back to Main Menu" \
        clone_super_flasher_template "Clone Super Flasher Template from GitHub" \
        move_to_super_flasher_template "Move Payload Images to Super Flasher Template" \
        get_custom_odm_img "Get Custom odm.img" \
        repack_super_flasher_super "Repack Images into super.img" \
        zip_super_flasher_template "Zip Super Flasher Template" \
        upload_to_gofile "Upload Repacked ROM to GoFile"
}

standalone_super_menu() {
    menu_loop "Standalone super.img Options" "Back to Main Menu" \
        unpack_super_img "Unpack super.img (One / Multiple / All)" \
        pack_super_img "Pack Extracted Images into super.img" \
        view_super_properties "View super.img Properties & Metadata"
}

if [[ "${BASH_SOURCE[0]}" == "$0" ]]; then
    menu_loop "OnePlus / ColorOS Super Pack Tool" "Exit" \
        install_dependencies "Install Required Tools & Dependencies" \
        download_ota "Download OTA ROM (.zip)" \
        unpack_rom_zip "Unpack ROM ZIP (Extract Rom Files)" \
        unpack_payload "Unpack payload.bin (Manual or All images)" \
        super_flasher_patch_menu "Super Flasher Build" \
        standalone_super_menu "Standalone super.img Options" \
        partition_img_menu "Partition Image Tools (Unpack/Repack EROFS / EXT4)" \
        upload_to_gofile "Upload Repacked ROM to GoFile" \
        select_workspace "Select / Change Workspace Directory"
    echo "Exiting."
fi
