# slash for SHARP MZ-2500

slash 0.28 ／ kernel 0.5　公開準備版

MZ-2500でファイル操作、プログラム起動、音楽再生などを行うシェルです。

## ディスクを作成する

配布ZIPを展開して、使いたい版のファイルをブラウザで開きます。オフラインで利用できます。

|目的|開くファイル|生成するディスク|
|---|---|---|
|FD1から直接起動する（ALGO対応）|`setup4000.html`|`SLASH_BOOT.D88`|
|起動済みのBASIC-M25から呼び出す|`setup6000.html`|`BASIC_SLASH.D88`|

Windowsでは `setup4000.cmd` と `setup6000.cmd` も使えます。4000h版の生成にはお手持ちのBASIC-M25 V2のD88が必要です。6000h版は元ディスクなしで生成でき、実行時にBASIC-M25が必要です。

## マニュアル

配布版では `docs/index.html` を開きます。

- [利用・開発マニュアル](docs/README.md)
- [アプリケーション別マニュアル](manuals/README.md)
- [手元のBASICから起動ディスクを作る／6000h版を起動する](docs/getting-started/INSTALL.md)
- [コマンドを探す](docs/commands/README.md)
- [ビルド手順](docs/development/BUILD.md)
- [更新記録](CHANGELOG.md) ・ [MITライセンス](LICENSE) ・ [配布条件](LICENSES.md)

## 編集する場所

|場所|内容|
|---|---|
|docs/|本体の解説とコマンドリファレンス|
|manuals/|アプリケーション別の詳細マニュアル|
|src/slash/|シェル、カーネル、ドライバ、外部コマンド|
|src/sdk/、src/shared/|開発用の定義と共通処理|
|src/sound/、src/languages/|音源・言語処理系|
|src/third_party/|由来とライセンスを保持する外部ソース|
|data/|エラー定義と起動設定|
|tools/、build-config/|生成処理と設定例|
|samples/、tests/|作例と構成の検査|

## 原稿を直して読む

初回の準備は[開発ツールの前提条件](tools/BUILD_REQUIREMENTS.md)を参照してください。

~~~sh
make manual
~~~

出力先は dist/manual/index.html です。本文は docs/ と manuals/ 以下で修正します。目次は docs/README.md、docs/commands/README.md、manuals/README.md で管理します。既存の章フォルダに追加したMarkdownはHTMLにも含まれます。テンプレートは tools/manual.html です。

## ビルドと媒体

標準コンパイラは [本家 SLANG-compiler](https://github.com/h-o-soft/SLANG-compiler) の slash 対応版です。[初回設定と確認方法](docs/development/BUILD.md) に従い、Bash で `source tools/dev-env.sh` を実行します。

開発用の設定を用意してから make all で全体を検査します。make stage はその後、起動用11ファイルと STAGE_MANIFEST.json を .build/modern/stage/ に生成します。利用者所有のBASICディスクを入力する処理は別です。生成済みの起動D88やROMを公開ファイルに混ぜないでください。
