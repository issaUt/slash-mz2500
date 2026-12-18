# ソースから開発する場合の前提条件

配布ZIPを使う場合は、同梱の README.txt に従ってください。

- ソースビルド用には Ruby と GNU make を用意し、`ruby --version` と `make list-commands` で確認します。
- マニュアルと配布ZIPの生成には `gem install kramdown-parser-gfm` で必要なライブラリを用意します。配布ZIPの作成には zip も使います。
- 開発用の固定構成を作る `make disk6000` は Ruby 版 mzd88.rb を使います。既定位置はリポジトリの隣の slash-local/mz2500-tools/mzd88.rb です。別の場所なら SLASH_D88_TOOL に絶対パスを指定します。
- 配布用の生成エンジンを更新するときは [mzd88_setup](mzd88_setup/README.md) を参照してください。

## 言語処理系と付属ライブラリ

開発元の標準ビルドでは、元祖SLANGとFuzzyBASICの移植版を `src/languages/*/port/` のソースからアセンブルします。元のディスクや原版のBINファイルは読み込みません。各移植版の出典と条件は [配布条件](../LICENSES.md) を参照してください。

この2本の移植ソースは公開ツリーに含めていません。フルセットを公開ツリーから組み立てる場合は、同じ版の移植済み実行ファイルをそれぞれ `slang.obj`、`fuzzy.obj` としてビルド出力先とは別のフォルダに用意してください。いずれもヘッダーなし、slashAPPフッター付きのOBJ本体です。元祖SLANGと開発用クロスコンパイラは別物です。

~~~sh
export SLASH_LANGUAGE_OBJS=/path/to/language-objects
bash tools/build_standalone_hd8.sh
~~~

指定したときだけ、この2本をそのまま収録します。OBJの生成は行いません。ソースビルドに戻すときは `unset SLASH_LANGUAGE_OBJS` を実行します。更新専用FDの生成にはこの2本は不要です。

元祖SLANG用のライブラリは生成済みのものを収録しています。IOCS接続部分を変更して5本を再生成する場合だけ、開発環境を設定した後にPython 3を使います。

~~~sh
for name in files fileio float graph; do
  python3 "src/languages/slang/iocs/generate_${name}.py" || exit 1
done
python3 src/sdk/native/generate_slang.py
~~~

`make stage` の後に `ruby tests/layout.rb`、`ruby tests/iocs_adapters.rb`、`ruby tests/language_payload.rb` で起動ファイルとコマンド、言語処理系を検査できます。配布用ZIPの作成には、これらの成果物と一致するWeb側の言語データが必要です。
