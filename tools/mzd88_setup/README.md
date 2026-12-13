# mzd88 共通生成処理

D88操作は issaUt/mz2500-tools の mzd88.c と lib/ で管理します。
ライブラリAPIを含む作業版が必要です。公開mainへの反映前は feature/slash-disk の作業コピーを使います。
起動領域・ALGO保持・収録内容はこのディレクトリで管理します。
MZD88 にツールのルート、WEB にエミュレータの web、OUT に空の作業ディレクトリを絶対パスで指定します。

~~~sh
cc -std=c11 -O2 -DMZD88_LIBRARY -c "$MZD88/mzd88.c" -o "$OUT/mzd88.o"
ruby native.rb "$WEB/slash-install-payload.json" > "$OUT/assets.h"
cc -std=c11 -O2 -I"$OUT" -I"$MZD88/lib" slash_disk.c native.c "$OUT/mzd88.o" -o "$OUT/setup"
~~~

Windows のMSVC開発者プロンプトでは次のようにビルドします。assets.h は上記と同じです。

~~~bat
cl /std:c11 /utf-8 /O2 /DMZD88_LIBRARY /I"%MZD88%/lib" /I"%OUT%" "%MZD88%/mzd88.c" slash_disk.c native.c /Fe:setup-win64.exe
~~~

WebAssembly版は次の手順で生成します。WASI_LIBC は wasm32-wasi 用 libc.a のパスです。

~~~sh
clang --target=wasm32-wasi --sysroot="$WASI_SYSROOT" -Os -ffunction-sections -fdata-sections -DMZD88_LIBRARY -c "$MZD88/mzd88.c" -o "$OUT/mzd88.o"
clang --target=wasm32-wasi --sysroot="$WASI_SYSROOT" -Os -ffunction-sections -fdata-sections -I"$MZD88/lib" -c slash_disk.c -o "$OUT/slash.o"
wasm-ld --no-entry --export-memory --export=source_ptr --export=file_ptr --export=path_ptr --export=begin_disk --export=add_item --export=finish_disk -z stack-size=262144 "$OUT/mzd88.o" "$OUT/slash.o" "$WASI_LIBC" -o "$OUT/slash.wasm"
ruby embed.rb "$OUT/slash.wasm" "$WEB"
~~~

Web側の生成JSとHTMLの参照ハッシュを更新したら、slashルートで make package-setup を実行します。
生成JSは直接編集せず slash-install.in.js を直します。読戻し検査はJS側で独立して実行します。
収録JSONを変えたらネイティブ版も再生成します。FIXED_TEST_TIME は時刻固定の比較試験専用です。
