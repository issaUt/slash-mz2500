# slash for SHARP MZ-2500

slash 0.28 ／ kernel 0.5　公開準備版

slash は MZ-2500上で動く、既存IOCS.ROM をベースとした Linuxライクなコマンド体系を持つ新しいOSです。MZ-2500 のファイルシステム、ALGO機能 を踏襲し、slash上でファイル操作、プログラム起動、プログラム開発、音楽再生などを行うシステムです。詳しくはドキュメントを参照してください。

## ディスクを作成する

配布ZIPを展開して、使いたい版のファイルをブラウザで開きます。オフラインで利用できます。

|目的|開くファイル|生成するディスク|
|---|---|---|
|FD1から直接起動する（ALGO対応）|`setup4000.html`|`SLASH_BOOT.D88`|
|起動済みのBASIC-M25から呼び出す|`setup6000.html`|`BASIC_SLASH.D88`|

Windowsでは `setup4000.cmd` と `setup6000.cmd` も使えます。4000h版の生成にはお手持ちのBASIC-M25 V2のD88が必要です。6000h版は元ディスクなしで生成でき、実行時にBASIC-M25が必要です。

## マニュアル

 `docs/index.html` から参照してください。

- [利用・開発マニュアル](docs/README.md)
- [アプリケーション別マニュアル](manuals/README.md)
- [手元のBASICから起動ディスクを作る／6000h版を起動する](docs/getting-started/INSTALL.md)
- [コマンドを探す](docs/commands/README.md)
- [ビルド手順](docs/development/BUILD.md)
- [更新記録](CHANGELOG.md) ・ [MITライセンス](LICENSE) ・ [配布条件](LICENSES.md)

## 各ファイル内容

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


## システムのビルド方法

標準コンパイラは [本家 SLANG-compiler](https://github.com/h-o-soft/SLANG-compiler) の slash 対応版です。[初回設定と確認方法](docs/development/BUILD.md) に従い、Bash で `source tools/dev-env.sh` を実行します。

## 謝辞

- [SLANGクロスコンパイラ](https://github.com/h-o-soft/SLANG-compiler) の作者である H.O SOFT / OGINO Hiroshi 氏には、MZ-2500への対応に加え、slash向けビルド環境の本家への取り込みにもご協力いただきました。
- MZ-2500用OS「FENIX」およびシェル「fsh」の作者である S.Uchida 氏に、深く感謝いたします。
- Common Source Code Project の武田俊也氏と、[Qt/Linux 移植版](https://github.com/Artanejp/common_source_project-fm7) の K.Ohta（Artanejp）氏に深く感謝いたします。お二人のエミュレータを活用し、slashの起動処理から各コマンドの動作まで、繰り返し検証することができました。
- S-OS、SLANG、FuzzyBASICの開発者の皆様、ならびに貴重なソフトウェアや技術資料を保存・公開されている皆様に感謝いたします。
