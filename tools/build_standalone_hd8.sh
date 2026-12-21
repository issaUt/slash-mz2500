#!/usr/bin/env bash
set -eo pipefail
direct=false
case "${1:-}:$#" in
  :0|--update-only:1) ;;
  --boot-obj:5)
    direct=true
    # 入出力パスは呼び出し側を基準にする。
    obj=$(realpath -e -- "$2")
    output=$(realpath -m -- "$5")
    [[ ! -e "$output" ]] || { echo "Output already exists: $output" >&2; exit 1; }
    ;;
  *) echo "Usage: bash tools/build_standalone_hd8.sh [--update-only | --boot-obj FILE LOAD EXEC OUTPUT.d88]" >&2; exit 2 ;;
esac
cd "$(dirname "$0")/.."
root=$PWD
version=$(cat src/slash/VERSION)
archive="slash-${version}-4000-hd8-preview.zip"
source tools/dev-env.sh
set -u
build="$root/.build/hd8"
export MEDIA_OUT="$root/dist/releases/standalone-hd8"
mkdir -p "$build" "$MEDIA_OUT"
work=$(mktemp -d "$build/media.XXXXXXXX")
mkdir "$work/caller" "$work/package"
src="$root/src/standalone/hos"
# 同一ビルドでは全媒体とsys転送表に同じ日時を使う。
reference_epoch=$(sed -n 's/^# SOURCE_DATE_EPOCH=//p' "$src/media.sha256")
export SOURCE_DATE_EPOCH="${SOURCE_DATE_EPOCH:-$(date +%s)}"
command_targets=(commands)
if [[ $# == 1 ]]; then
  # 更新FDには言語処理系を収録しない。後続の組み立てに必要なコマンドだけを生成する。
  command_targets=(command-{attr,emconf,emstat,ls,cat,cp,mv,rm,rmdir,mkdir,format,drvfile,grload,date,df,filetx,kmode,scroll,time,tree,yrecv,ysend})
fi
cp "$src"/*.{rb,asm,inc,ASM} "$work/"
cp src/sdk/native/EXECUTABLE_FOOTER.INC "$src/commands-20261216.sha256" "$work/"
# 専用FDにはシェル、カーネル、外部コマンドは収録しない。
if ! $direct; then
  make SLASH_COMMAND_TARGET=4000 BUILD_DIR="$build" shell4000 kernel "${command_targets[@]}" messages
  cp "$src/contents.csv" "$work/"
  # 純正IOCS用カーネルと出力先を分け、分割保存は独立起動版だけで使用する。
  SLASH_KERNEL_OUTPUT="$build/kernel-hd8" ruby src/slash/kernel/build.rb --standalone
  cp "$build/shell4000/SLASH.obj" "$build/kernel-hd8/SLASHKRN.obj" "$work/"
  cp "$build/bin"/{attr,emconf,emstat,ls,cat,cp,mv,rm,rmdir,mkdir}.obj "$work/caller/"
  cp "$build/bin/format.obj" "$work/format-base.obj"
  "$SLANGBUILD" -E mz25slash6 "$root/samples/mdraw/MDRAW.SL" -o "$work/caller/mdraw" -L "$root/src/slash/runtime"
  "$SLANGBUILD" -E mz25slash6 "$root/samples/mdraw/MTEST.SL" -o "$work/caller/mtest" -L "$root/src/slash/runtime"
  cp samples/mdraw/NATIVE.SL "$work/MDRAW.SL"
  cp "$build/bin"/{grload,date,df,filetx,kmode,scroll,time,tree,yrecv,ysend}.obj "$work/caller/"
  cp "$build/bin/drvfile.obj" "$work/caller/drvfile.obj"
fi
cd "$work"
export SLASH_ROOT="$root" SLASH_BUILD="$build"
asm() { "$AILZ80ASM" -f -i "$1" -o "$2"; }
if $direct; then
  "$AILZ80ASM" -f -i BOOT.ASM -o bridge.bin -dl DIRECT_OBJ=1
else
  asm BOOT.ASM bridge.bin
fi
# Keep the boot bridge and the optional GX03 bridge in separate directories.
mkdir gx03
(
  cd gx03
  ruby "$src/build_gfx.rb" "${PASMO:-pasmo}" "$src/compat"
  "${PASMO:-pasmo}" -I "$src/compat" --bin "$src/compat/bank7.asm" bank7.bin
)
echo 'fa03fd8b70c9a7d08cb770f2577c5427b875ff26c06756fb904b71bee9405454  gx03/gfx02.bin' | sha256sum -c -
head -c 5120 gx03/gfx02.bin > graphics.bin
head -c 1024 gx03/bank7.bin >> graphics.bin
# 07h:5A00～5DFF はカーソル、5E00～5E8F はHD検査、5E90～5FFF は78h拡張。
test "$(stat -c%s gx03/bank7.bin)" -le 3072
dd if=gx03/bank7.bin of=cursor.bin bs=1 skip=1536 count=1024 status=none
truncate -s 1024 cursor.bin
asm hdcheck.asm hdcheck.bin
test "$(stat -c%s hdcheck.bin)" -le 144
cat hdcheck.bin >> cursor.bin
truncate -s 1168 cursor.bin
tail -c +2705 gx03/bank7.bin >> cursor.bin
truncate -s 1536 cursor.bin
if ! $direct; then ruby "$src/pack_shell.rb"; fi

test "$(stat -c%s cursor.bin)" -eq 1536
# The shell reuses 2800h onward after BOOT copies the graphics module.
test "$(stat -c%s bridge.bin)" -le 2048
test "$(stat -c%s graphics.bin)" -le 6144
truncate -s 2048 bridge.bin
cat bridge.bin graphics.bin > boot.bin
asm module.asm fs07.bin
test "$(stat -c%s fs07.bin)" -le 9216
head -c 8192 fs07.bin > fs.bin
tail -c +8193 fs07.bin > ext.bin
truncate -s 1024 ext.bin
cat ext.bin cursor.bin > layout.bin
mv layout.bin cursor.bin
test "$(stat -c%s cursor.bin)" -eq 2560

test "$(stat -c%s fs.bin)" -le 8192
if $direct; then
  ruby boot_obj.rb "$obj" "$3" "$4" "$output"
  exit 0
fi
ruby embed.rb
for cmd in algo algoinst iocsstat fdisk format; do asm "$cmd.asm" "caller/$cmd.obj"; done
ruby plan.rb > plan.inc
asm sys.asm caller/sys.obj
test "$(stat -c%s caller/sys.obj)" -le 8192
dest=$MEDIA_OUT
if [[ $# == 1 ]]; then
  ruby update_fd.rb
  ruby "$root/tests/update_fd.rb" "$work"
  cp UPDATE031.D88 "$dest/"
  exit 0
fi
export MEDIA_OUT="$work/package"
bash "$root/tools/build_companions.sh" "$root" "$build"
ruby "$root/tools/media_notice.rb" NOTICE.TXT
ruby bundle.rb
ruby "$root/tests/standalone_update.rb" "$work"
ruby "$root/tests/standalone_brd.rb" "$work"
SLASH_MANUAL_PACKAGE="$work/package" make -C "$root" manual
cp -r "$src/notices" "package/slash-$version"
cp NOTICE.TXT "package/slash-$version/NOTICE.TXT"
cd package
cmp "$src/contents.csv" contents.csv
if [[ "$SOURCE_DATE_EPOCH" == "$reference_epoch" ]]; then
  sha256sum -c "$src/media.sha256"
fi
find . -type f ! -name SHA256SUMS -printf '%P\n' | LC_ALL=C sort | xargs sha256sum > SHA256SUMS
sha256sum --quiet -c SHA256SUMS
zip -qr "$archive" *.d88 *.hdd README.md contents.csv index.html SHA256SUMS "slash-$version" native4000
unzip -tq "$archive"
cp -r . "$dest/"
echo "Built $dest"
