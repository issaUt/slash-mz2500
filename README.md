# slash for SHARP MZ-2500

slash 0.28 ／ kernel 0.5

slash は MZ-2500上で動く、既存IOCS.ROM をベースとした Linuxライクなコマンド体系を持つ新しいOSです。MZ-2500 のファイルシステム、ALGO機能 を踏襲し、slash上でファイル操作、プログラム起動、プログラム開発、音楽再生などを行うシステムです。詳しくはドキュメントを参照してください。

## ディスクの準備

[MZ-2500 Web](https://issaut.github.io/mz2500-emu/web/) に「slash運用ディスク作成」タブがある場合は、そこで用途と収録コマンドを選び、「ディスクを作成」からD88を保存します。タブが表示されない版では作成できません。

|用途|Web版の選択項目|使い方|
|---|---|---|
|4000h版をFD1から起動（ALGO対応）|slash起動ディスク（ALGO対応）|手元のBASIC-M25の起動ディスク（標準2DD、単一D88、ALGO一式を収録）を指定し、生成した `SLASH_BOOT.D88` で起動します。|
|6000h版をBASICから起動|BASIC-M25用サブプロセス版|元ディスクの指定は不要です。BASIC-M25を起動後、FD1を `BASIC_SLASH.D88` に交換し、`RUN "FD1:StartSlash.bas"` を実行します。|
|コマンドを追加|外部コマンド追加ディスク|`SLASH_CMD.D88` をFD2にセットし、起動済みのslashから使います。|

**BASIC-M25、ROM、ALGOは同梱していません。** お手元のBASIC-M25から生成した起動ディスクは再配布しないでください。

[GitHub Releases](https://github.com/issaUt/slash-mz2500/releases) に掲載する `SLASH_UPDATE.D88` は導入済み環境の更新用です。起動には使えません。[HDD更新の手順](docs/tutorials/HDD.md) を確認し、更新前にバックアップを取ってください。

## マニュアル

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
