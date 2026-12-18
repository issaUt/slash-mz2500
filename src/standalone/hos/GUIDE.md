# 4000h 独立起動版のビルド

[利用ガイド](../../../docs/getting-started/INSTALL.md) ／ [媒体作成](../../../docs/tutorials/MEDIA.md) ／ [ALGO](../../../docs/tutorials/ALGO.md)

## 更新専用FDだけを作る

開発ツールと `build-config/toolchain.local.env` を用意して、ルートで `bash tools/build_standalone_hd8.sh --update-only` を実行します。出力は `dist/releases/standalone-hd8/UPDATE030.D88` です。以下の別リポジトリと元祖SLANG・FuzzyBASICは不要です。

## フルセット用の言語処理系

元祖SLANG・FuzzyBASICの移植ソースは非公開です。手元にソースがない場合は、[開発ツールの準備](../../../tools/BUILD_REQUIREMENTS.md)に従い `SLASH_LANGUAGE_OBJS` に移植済みOBJの場所を指定してください。

## 別リポジトリの準備

Git と tar を用意し、slash のルートで次の3件を取得します。既に取得済みならその作業ツリーを使います。

~~~sh
git clone https://github.com/issaUt/bbc-mz2500.git projects/bbc
git clone https://github.com/issaUt/z80as-mz2500.git projects/z80as
git clone https://github.com/issaUt/mml-mz2500.git projects/mml-mz2500
~~~

別の場所に取得した場合は、`SLASH_BBC_ROOT`、`SLASH_Z80AS_ROOT`、`SLASH_MMLC_ROOT` に各リポジトリの絶対パスを指定できます。

各リポジトリの HEAD からビルドに必要なソースとライセンスを取り出し、同じソースを ZIP の `native4000/` に同梱します。追跡中の対象ファイルに未コミット変更があれば停止します。新規ファイルもコミットしてから生成してください。使用したコミットは `native4000/REVISIONS.txt` で確認できます。既存の配布物を再現するときは、生成前に各リポジトリで記録されたコミットをチェックアウトします。

## 配布候補を作る

リポジトリのルートで実行します。Ruby（kramdown、kramdown-parser-gfm）、bash、make、zip、unzip、sha256sum、Pasmo（環境変数 `PASMO` でパス指定可）と、`tools/dev-env.sh` が読み込むSLANG・AILZ80ASMの設定が必要です。

```sh
bash tools/build_standalone_hd8.sh
cd dist/releases/standalone-hd8
sha256sum -c SHA256SUMS
```

コマンドとドライバはこのツリーからビルドします。言語サンプルは samples/languages、SLANGのライブラリは src/languages/slang/iocs/lib、音楽データは samples/smusic を参照します。

シェル、カーネル、基本コマンド、FS06、ALGO、媒体管理コマンドはソースからビルドします。作業ファイルは `.build/hd8/` 以下です。配布対象は `dist/releases/standalone-hd8/` のZIPです。

配布ZIPの `README.md` は [起動ガイド](../../../docs/getting-started/INSTALL.md) から生成します。`index.html` は `make manual` と共通の原稿を使います。配布条件の原稿は `src/standalone/hos/notices/` に置き、ZIPでは本体の版番号に合わせた `slash-0.30/` に収録します。収録表は同階層の `contents.csv` で管理します。

## 変更時の確認

- `src/standalone/hos/contents.csv` は媒体別の収録順とファイルサイズの一覧です。`install4.rb` が基本システムを配置し、`bundle.rb` が追加ツールを収録します。
- `embed.rb` がEMM用の処理を組み込み、`plan.rb` がFDとHD用の転送表を生成します。`sys` は8 KiB以内の実サイズで出力します。新規転送と更新で同じシステム転送表を使用します。外部コマンドとRCは配布媒体の生成時にだけ追加します。FS06の上限は8,192バイトで、この候補では8,139バイトです。
- `SLASH.RC` はシステム予約領域の後に配置します。起動ファイルの保護と設定ファイルの保存を個別に確認します。
- 4000h版の bin/ と smusic/ 直下の外部コマンドは、初回配布時とパス・SHA256が一致すれば 26/12/16 12:55 を維持します。新規・変更分にはビルド日時（日本時間、分単位）を記録します。基準表 commands-20261216.sha256 は初回配布ZIP（SHA256 439048aef54339081ffc87037530cdb22e937617ff0da98e51d9c4f63b3f472e）のFD2枚とHD1から取得しました。更新FDのみ作る場合は `bash tools/build_standalone_hd8.sh --update-only` を使います。再現時だけ `SOURCE_DATE_EPOCH` に基準日時を秒で指定します。基準日時に一致する場合のみ媒体全体を既存の期待値と比較し、通常版も生成ごとに SHA256SUMS を作成・検証します。
- `media.sha256` は確認済みの3イメージの期待値です。内容を意図して変更した場合は、差分を確認して動作試験を行い、その後に期待値を更新します。
- 既存のHDDを使わず、空の試験用媒体でFD起動、HDD起動、別区画への導入、HD5以降のコピー、未接続時の書き込み拒否を確認します。純正ファイルを取り込んだイメージは配布物に含めません。

## 可変容量の試験

リポジトリ直下で `ruby tests/standalone_partitions.rb` を実行します。第1引数にビルド済みの `fs.bin`、`boot.bin`、`caller/` 等がある作業ディレクトリを指定すると、区画表、管理セクタ、起動印も検査します。

その作業ディレクトリで `ruby install4.rb trial.hdd --mib 20 --parts 8,max --boot HD2` を実行すると基本システム入りの試験用HDDを新規作成できます。`--parts` 省略時は最大4区画に均等配分します。`max` は残りのうち最大16,320 KiBです。出力先に既存ファイルは指定できません。

## 互換IOCSの配置

`compat/bank7.asm` をPasmoで組み立てます。起動ブリッジは先頭2 KiBを使い、続く5 KiBを物理02hの4000h、残り1 KiBを07hの5400hに転送します。03hは描画拡張用に予約し、04h・05hは空けます。描画は4000h、通信は5400h、マウスは5403hが入口です。06hにはFS06を置きます。シェル本体は08hから配置します。シェルの格納枠の末尾1 KiB（9C00h～9FFFh）はカーソル用に確保し、起動時に07hの5A00hへ転送します。シェルの上限は23 KiBです。

`sys --iocsonly` は互換IOCS一式を更新します。ファイル管理は06hと07hを併用し、17hは使用しません。

7Ahの使用中はSIO-Bを占有し、共通領域02C4h～02F5hと受信ベクタ02F8hを使います。領域が空いていない場合は登録を拒否します。A側の受信がたまっている間は座標を更新しながら再描画を遅らせます。

### SDL用マウス座標情報（MZMS v1）

IOCS 7Ahのベクトル（046Ehの16ビット入口と0470hの物理ブロック番号）を参照します。入口は4000h～5FFFhです。入口の24バイト後に次の16バイトを置きます。ワードはリトルエンディアンで、オフセットは同じ8 KiBブロックの先頭を基準にします。

| バイト位置 | 内容 |
|---|---|
| 0～3 | ASCII `MZMS` |
| 4、5 | 版番号1、長さ16 |
| 6～7 | SIO Bの使用者を示す1バイトへのオフセット。2がマウス使用中 |
| 8～9、10～11 | X、Y座標の各符号付き16ビット値へのオフセット |
| 12～13、14～15 | 座標の幅と高さ。現在は640×400 |

SDLは読取専用で参照し、1回の移動量を各軸−128～127に制限してSIO Bに送ります。座標情報を持たない互換版では相対移動を使用してください。

### HDD データ区画の割当単位

データ区画の生成時は、区画のレコード数がクラスタあたりのレコード数の 1,992 倍以下になる最小の単位を選びます。1 レコードは 256 バイトで、1 クラスタは 1、2、4、8、16、32、64 レコードのいずれかです。末尾の不完全なクラスタは数えません。独立起動版のシステム区画は起動配置に合わせて 64 レコード単位を使います。

既存のデータ区画では R15 末尾の値に 1 を足したものがクラスタあたりのレコード数です。書き込み時には区画長との整合性を検査します。ストリーム出力中は R15 全体を保持し、書き込み前に再照合します。

区画表の長さは16ビット、開始レコードは24ビットです。先頭33レコードを予約し、データ区画には最低27レコード、起動区画には最低1,536レコードを確保します。
