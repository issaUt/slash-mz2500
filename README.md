# slash for SHARP MZ-2500

slash は、SHARP MZ-2500 で動作する独自のOS環境です。MZ-2500のファイルシステムを使いながら、Linuxでおなじみの `ls`、`cd`、`cp` などのコマンドでファイルを操作できます。

付属のエディタでプログラムを書き、SLANG、FuzzyBASIC、BBC BASIC、Z80ASで開発できます。内蔵音源（YM2203）やMIDIを使った音楽再生にも対応しています。

[初めて使う方へ](docs/getting-started/INSTALL.md) ・ [コマンド一覧](docs/commands/README.md) ・ [アプリケーション別マニュアル](manuals/README.md)

## 4000h 独立起動版 RC4 HD8

この開発版（slash 0.29 ／ kernel 0.6）は、付属の互換IOCSを使い、**BASIC-M25のシステムディスクなしでFDまたはHDDから起動できます。**

エミュレータではMZ-2500モードを選び、お手元の `IPL.ROM` と `KANJI.ROM` を指定してください。ROM、BASIC-M25、純正ALGOは同梱していません。[純正ALGOアプリを追加する](docs/tutorials/ALGO.md)場合は、BASIC-M25のシステムディスクが必要です。

## 起動方法

配布ZIPを展開し、使いたいイメージのコピーを用意します。まず試すならFD1だけで起動できます。言語処理系やサンプルもまとめて使うならHDD版が便利です。

| イメージ | 接続先 | 収録内容 |
|---|---|---|
| `DISK1.d88` | FD1 | 起動システム、コマンド、エディタ、音源ツール、ドライバ |
| `DISK2.d88` | FD2 | 言語処理系、ライブラリ、サンプル |
| `slash64.hdd` | HDD1 | HD1にFD2枚分の内容を収録。HD2～HD4はデータ用 |

### FDから起動する

1. `DISK1.d88` をFD1にセットします。言語処理系やサンプルを使う場合は、`DISK2.d88` もFD2にセットします。
2. IPL RESETを実行します。`FD1:>` が表示されたら起動完了です。

### HDD版の起動方法（MZ-2500 SDL版）

HDDから起動するには、純正のSASIボードのROMイメージを使うか、あるいは、すーぱーたーぼ氏の [Enhanced SASI driver for MZ-2500](https://github.com/SuperTurboZ/Enhanced-SASI-driver-for-MZ-2500) を使用します。ドライバROMはslashの配布物に含まれていません。FDだけで使う場合は、この手順は不要です。以下、Enhanced SASI driver for MZ-2500 の導入方法になります。

1. [公式配布ZIP](https://github.com/SuperTurboZ/Enhanced-SASI-driver-for-MZ-2500/releases/download/v20220524/MZ2500_EHSASI_20220524.zip) を展開し、`ROM/SASIROM.BIN`（32 KiB）を取り出します。[ROM単体](https://github.com/SuperTurboZ/Enhanced-SASI-driver-for-MZ-2500/blob/main/ROM/SASIROM.BIN) からも入手できます。
2. `SASIROM.BIN` を `SASI.ROM` にリネームし、エミュレータのROMフォルダにある `IPL.ROM`、`KANJI.ROM` と同じ場所に置きます。
3. エミュレータを起動し、配布イメージ `slash64.hdd` のコピーをHDD1に接続します。**初期化やフォーマットは不要です。**
4. FDをすべて外し、IPL RESETを実行します。`HD1:>` が表示されたら起動完了です。

### 起動したら

`ls` で現在のディレクトリを、`ls /bin` で外部コマンドの一覧を表示できます。マウスで図形を描くデモを試すには、FD版では `FD2:samples/mdraw`、HDD版では `HD1:samples/mdraw` を実行します。終了は Q または ESC です。

## マニュアル

- [利用・開発マニュアル](docs/README.md)
- [ディスクの準備と起動](docs/getting-started/INSTALL.md)
- [空のFDとHDDを準備する](docs/tutorials/MEDIA.md)
- [互換IOCSの対応範囲](docs/hardware/COMPAT_IOCS.md)
- [更新記録](CHANGELOG.md)

## ソースからビルドする

標準コンパイラは [SLANG-compiler](https://github.com/h-o-soft/SLANG-compiler) のslash対応版です。[ビルド環境の初期設定](docs/development/BUILD.md)を済ませ、Bashで `source tools/dev-env.sh` を実行します。

[独立起動版のビルド手順](src/standalone/hos/GUIDE.md)に従って生成したイメージと配布ZIPは `dist/releases/standalone-hd8/` に出力されます。

### リポジトリの構成

|場所|内容|
|---|---|
|docs/|本体の解説とコマンドリファレンス|
|manuals/|アプリケーション別の詳細マニュアル|
|src/standalone/hos/|独立起動版のブート処理、互換IOCS、ディスクイメージ生成|
|src/slash/|シェル、カーネル、ドライバ、外部コマンド|
|src/sdk/、src/shared/|開発用の定義と共通処理|
|src/sound/、src/languages/|音源・言語処理系|
|src/third_party/|由来とライセンスを保持する外部ソース|
|data/|エラー定義と起動設定|
|tools/、build-config/|生成処理と設定例|
|samples/、tests/|作例と構成の検査|

## ライセンス

slash本体は[MITライセンス](LICENSE)です。同梱ソフトウェアのライセンスと配布条件は [LICENSES.md](LICENSES.md) をご確認ください。

## 謝辞

- [BBCZ80](https://github.com/rtrussell/BBCZ80) を公開された Richard T. Russell 氏に感謝いたします。MZ-2500 向け BBC BASIC は、この実装をもとに IOCS に対応させました。
- [Z80AS](https://github.com/Laci1953/Z80AS) の Ladislau Szilagyi 氏、Hector Peraza 氏をはじめ、アセンブラの開発と公開に携わった皆様に感謝いたします。
- クロスアセンブラ [AILZ80ASM](https://github.com/AILight/AILZ80ASM) の AILight 氏と [Pasmo](https://pasmo.speccy.org/pasmodoc.html) の Julián Albo 氏に感謝いたします。言語処理系や互換 IOCS のビルドに活用しています。
- [SLANGクロスコンパイラ](https://github.com/h-o-soft/SLANG-compiler) の作者である H.O SOFT / OGINO Hiroshi 氏には、MZ-2500への対応に加え、slash向けビルド環境の本家への取り込みにもご協力いただきました。
- MZ-2500用OS「FENIX」およびシェル「fsh」の作者である S.Uchida 氏に、深く感謝いたします。
- [Enhanced SASI driver for MZ-2500](https://github.com/SuperTurboZ/Enhanced-SASI-driver-for-MZ-2500) を開発・公開されたすーぱーたーぼ氏に感謝いたします。おかげさまで、slashのHDD起動や複数区画でのファイル操作を検証できました。
- Common Source Code Project の武田俊也氏と、[Qt/Linux 移植版](https://github.com/Artanejp/common_source_project-fm7) の K.Ohta（Artanejp）氏に深く感謝いたします。お二人のエミュレータを活用し、slashの起動処理から各コマンドの動作まで、繰り返し検証することができました。
- S-OS、SLANG、FuzzyBASICの開発者の皆様、ならびに貴重なソフトウェアや技術資料を保存・公開されている皆様に感謝いたします。
