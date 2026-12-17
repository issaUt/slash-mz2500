#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")/.."
root=$PWD
version=$(cat src/slash/VERSION)
archive="slash-${version}-4000-hd8-preview.zip"
source tools/dev-env.sh
set -u
build="$root/.build/hd8"
[[ $# == 0 ]] || { echo "Usage: bash tools/build_standalone_hd8.sh" >&2; exit 2; }
export MEDIA_OUT="$root/dist/releases/standalone-hd8"
mkdir -p "$build" "$MEDIA_OUT"
work=$(mktemp -d "$build/media.XXXXXXXX")
mkdir "$work/caller" "$work/package"
src="$root/src/standalone/hos"
# 照合対象と同じビルド日時を再現する。新しい配布候補は環境変数で指定可能。
export SOURCE_DATE_EPOCH="${SOURCE_DATE_EPOCH:-$(sed -n 's/^# SOURCE_DATE_EPOCH=//p' "$src/media.sha256")}"
test -n "$SOURCE_DATE_EPOCH"
make BUILD_DIR="$build" shell4000 kernel commands messages
cp "$src"/*.{rb,asm,inc,ASM} "$work/"
cp src/sdk/native/EXECUTABLE_FOOTER.INC "$src/contents.csv" "$work/"
cp "$build/shell4000/SLASH.obj" "$build/kernel/SLASHKRN.obj" "$work/"
cp "$build/bin"/{attr,emconf,emstat,ls,cat,cp,mv,rm,rmdir,mkdir}.obj "$work/caller/"
cp "$build/bin/format.obj" "$work/format-base.obj"
"$SLANGBUILD" -E mz25slash6 "$root/samples/mdraw/MDRAW.SL" -o "$work/caller/mdraw" -L "$root/src/slash/runtime"
"$SLANGBUILD" -E mz25slash6 "$root/samples/mdraw/MTEST.SL" -o "$work/caller/mtest" -L "$root/src/slash/runtime"
cp samples/mdraw/NATIVE.SL "$work/MDRAW.SL"
cd "$work"
export SLASH_ROOT="$root" SLASH_BUILD="$build"
cp "$build/bin/drvfile.obj" caller/drvfile.obj
asm() { "$AILZ80ASM" -f -i "$1" -o "$2"; }
asm BOOT.ASM bridge.bin
# Keep the boot bridge and the optional GX03 bridge in separate directories.
mkdir gx03
(
  cd gx03
  for part in bank7 gx03 bridge gfxext; do
    output="$part.bin"
    if [[ "$part" == gfxext ]]; then output=gfxext.obj; fi
    "${PASMO:-pasmo}" -I "$src/compat" --bin "$src/compat/$part.asm" "$output"
  done
)
# Bank 07 reserves 5800h..59FFh for the two serial receive buffers.
echo '03afdeee2541ce730e9c4f35561f04f71c71644274babe432ba447493a9ccd2e  gx03/bank7.bin' | sha256sum -c -
head -c 6144 gx03/bank7.bin > graphics.bin
tail -c +6657 gx03/bank7.bin > cursor.bin
test "$(stat -c%s cursor.bin)" -le 1024
truncate -s 1024 cursor.bin
asm hdcheck.asm hdcheck.bin
test "$(stat -c%s hdcheck.bin)" -le 512
cat hdcheck.bin >> cursor.bin
truncate -s 1536 cursor.bin

cp gx03/gfxext.obj caller/
echo 'b1f9715441c066bf0d2b6360991dc6ffe1e1f27d05a6960568b6f6c152020d34  caller/gfxext.obj' | sha256sum -c -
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
ruby embed.rb
for cmd in algo algoinst iocsstat fdisk format; do asm "$cmd.asm" "caller/$cmd.obj"; done
ruby plan.rb > plan.inc
asm sys.asm caller/sys.obj
test "$(stat -c%s caller/sys.obj)" -le 8192
dest=$MEDIA_OUT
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
sha256sum -c "$src/media.sha256"
find . -type f ! -name SHA256SUMS -printf '%P\n' | LC_ALL=C sort | xargs sha256sum > SHA256SUMS
sha256sum --quiet -c SHA256SUMS
zip -qr "$archive" *.d88 *.hdd README.md contents.csv index.html SHA256SUMS "slash-$version" native4000
unzip -tq "$archive"
cp -r . "$dest/"
echo "Built $dest"
