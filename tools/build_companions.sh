#!/usr/bin/env bash
# 配布ソースと実行ファイルは同じコミットから作る。未登録の作業ファイルは取り込まない。
set -euo pipefail
root=$1
build=$2
dst=$PWD/package/native4000
mkdir "$dst"
for name in bbc z80as mml-mz2500; do
  case "$name" in
    bbc) repo=${SLASH_BBC_ROOT:-$root/projects/bbc}; paths=(bbc docs build.rb LICENSE README.md SAMPLES.md) ;;
    z80as) repo=${SLASH_Z80AS_ROOT:-$root/projects/z80as}; paths=(z80as docs third_party build.rb COPYING README.md) ;;
    mml-mz2500) repo=${SLASH_MMLC_ROOT:-$root/projects/mml-mz2500}; paths=(Makefile src/compiler LICENSE LICENSES.md) ;;
  esac
  [[ -e "$repo/.git" ]] || { echo "Missing checkout: $repo" >&2; exit 1; }
  rev=$(git -C "$repo" rev-parse HEAD)
  git -C "$repo" diff --exit-code --quiet "$rev" -- "${paths[@]}" || { echo "Uncommitted changes: $repo" >&2; exit 1; }
  mkdir "$dst/$name"
  git -C "$repo" archive "$rev" -- "${paths[@]}" | tar -x -C "$dst/$name"
  echo "$name $rev" >> "$dst/REVISIONS.txt"
  if [[ "$name" == mml-mz2500 ]]; then
    make -C "$root" BUILD_DIR="$build" SLASH_MUSIC_ROOT="$dst/$name" command-mmlc
  else
    ruby "$dst/$name/build.rb" "$PWD/caller"
  fi
done
