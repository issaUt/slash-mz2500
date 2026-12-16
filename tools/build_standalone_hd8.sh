#!/usr/bin/env bash
set -eo pipefail
cd "$(dirname "$0")/.."
root=$PWD
version=$(cat src/slash/VERSION)
archive="slash-${version}-4000-hd8-preview.zip"
source tools/dev-env.sh
set -u
build="$root/.build/hd8"
export PAYLOAD="$(realpath -e "${1:-dist/releases/v0.28/slash-0.28.zip}")"
export MEDIA_OUT="$root/dist/releases/standalone-hd8"
mkdir -p "$build" "$MEDIA_OUT"
work=$(mktemp -d "$build/media.XXXXXXXX")
mkdir "$work/caller" "$work/package"
src="$root/src/standalone/hos"
make BUILD_DIR="$build" shell4000 kernel command-{attr,emconf,emstat,format,ls,cat,cp,mv,rm,rmdir,mkdir}
cp "$src"/*.{rb,asm,inc,ASM} "$work/"
cp src/sdk/native/EXECUTABLE_FOOTER.INC "$src/contents.csv" "$work/"
cp "$build/shell4000/SLASH.obj" "$build/kernel/SLASHKRN.obj" "$work/"
cp "$build/bin"/{attr,emconf,emstat,ls,cat,cp,mv,rm,rmdir,mkdir}.obj "$work/caller/"
cp "$build/bin/format.obj" "$work/format-base.obj"
"$SLANGBUILD" -E mz25slash6 "$root/samples/mdraw/MDRAW.SL" -o "$work/caller/mdraw" -L "$root/src/slash/runtime"
"$SLANGBUILD" -E mz25slash6 "$root/samples/mdraw/MTEST.SL" -o "$work/caller/mtest" -L "$root/src/slash/runtime"
cp samples/mdraw/NATIVE.SL "$work/MDRAW.SL"
cd "$work"
unzip -p "$PAYLOAD" slash-0.28/MANIFEST.json > public.json
unzip -p "$PAYLOAD" slash-0.28/bin/drvfile.obj > caller/drvfile.obj
echo "65ea87c27668773517f59ac8da5b70fa130a254579a888463fb559eda428af2b  caller/drvfile.obj" | sha256sum -c -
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
echo 'e302d260742c2818d45cf213ccb65de5ace0ea9f8a0136eb9bd5b8643a09f4d1  gx03/bank7.bin' | sha256sum -c -
head -c 6144 gx03/bank7.bin > graphics.bin
tail -c +6657 gx03/bank7.bin > cursor.bin
test "$(stat -c%s cursor.bin)" -le 1024
truncate -s 1024 cursor.bin
cp gx03/gfxext.obj caller/
echo 'b1f9715441c066bf0d2b6360991dc6ffe1e1f27d05a6960568b6f6c152020d34  caller/gfxext.obj' | sha256sum -c -
test "$(stat -c%s cursor.bin)" -eq 1024
# The shell reuses 2800h onward after BOOT copies the graphics module.
test "$(stat -c%s bridge.bin)" -le 2048
test "$(stat -c%s graphics.bin)" -le 6144
truncate -s 2048 bridge.bin
cat bridge.bin graphics.bin > boot.bin
asm module.asm fs.bin
test "$(stat -c%s fs.bin)" -le 8192
ruby embed.rb
for cmd in algo algoinst iocsstat fdisk format; do asm "$cmd.asm" "caller/$cmd.obj"; done
ruby plan.rb > plan.inc
asm iocsinst.asm caller/iocsinst.obj
asm sys.asm caller/sys.obj
test "$(stat -c%s caller/sys.obj)" -le 8192
dest=$MEDIA_OUT
export MEDIA_OUT="$work/package"
cp -r "$root/src/languages/native4000" package/
ruby package/native4000/build.rb caller
ruby bundle.rb
ruby "$root/tests/standalone_update.rb" "$work"
SLASH_MANUAL_PACKAGE="$work/package" make -C "$root" manual
cp -r "$src/slash-0.28" "package/slash-$version"
cd package
cmp "$src/contents.csv" contents.csv
sha256sum -c "$src/media.sha256"
find . -type f ! -name SHA256SUMS -printf '%P\n' | LC_ALL=C sort | xargs sha256sum > SHA256SUMS
sha256sum --quiet -c SHA256SUMS
zip -qr "$archive" *.d88 *.hdd README.md contents.csv index.html SHA256SUMS "slash-$version" native4000
unzip -tq "$archive"
cp -r . "$dest/"
echo "Built $dest"
