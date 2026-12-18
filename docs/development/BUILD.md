# 開発環境を作り、再ビルドする

## 4000h独立起動版の配布候補

起動するだけなら[配布イメージ](../getting-started/INSTALL.md)を使います。開発者が候補を再生成する場合はリポジトリ内の `src/standalone/hos/GUIDE.md` に従い、ルートで `bash tools/build_standalone_hd8.sh` を実行します。元祖SLANG・FuzzyBASICの移植ソースは公開ツリーに含まれません。フルセットでは、手元の移植済み `slang.obj` と `fuzzy.obj` があるフォルダを環境変数 `SLASH_LANGUAGE_OBJS` に指定できます。詳細は `tools/BUILD_REQUIREMENTS.md` を参照してください。旧配布ZIPやBASIC-M25のディスクは不要です。出力先は `dist/releases/standalone-hd8/` です。

更新専用FDだけを作る場合は、開発ツールを設定後に `bash tools/build_standalone_hd8.sh --update-only` を実行します。別リポジトリと上記の2本のOBJは不要です。

## 本体のビルドと従来版のディスク生成

手元のソースから slash 本体と外部コマンドを作るときは Makefile を使います。手元の BASIC イメージにビルド済みのファイルを組み込む操作は [ディスク生成](../getting-started/INSTALL.md) です。make が成功しても起動中のディスクは更新されません。

## 必要なツール

ソースツリーの `tools/BUILD_REQUIREMENTS.md` に従って開発ツールを準備します。Bash、GNU make、[本家 SLANG-compiler](https://github.com/h-o-soft/SLANG-compiler) の slangc と slangbuild、AILZ80ASM を用意します。slash 用プロファイルは [PR #352](https://github.com/h-o-soft/SLANG-compiler/pull/352) で本家 main に入りました。検証したのは [0e0081d](https://github.com/h-o-soft/SLANG-compiler/commit/0e0081d6690d650a573db674ac2f61bdc3e05aec) です。版表示は 0.30.0 ですが、同じ番号の配布物でもマージ前のものがあります。

## 初回の環境設定

本家の対応版を用意し、同じ版の bin、runtime、include をまとめたディレクトリを確認します。以下は WSL でその場所を `~/work/SLANG/upstream/install` とした例です。ソースを取得しただけでは install は作られません。ソースから用意する場合は [本家版の構築例](SDK.md) を参照してください。

slash リポジトリのルートで、初回だけ設定例をコピーします。すでに設定があれば内容を確認して編集します。

~~~sh
test -f build-config/toolchain.local.env || cp build-config/toolchain.env.example build-config/toolchain.local.env
~~~

|設定名|指定する場所|
|---|---|
|SLASH_COMPILER|bin、runtime、include があるディレクトリ。bin 自体は含めません|
|DOTNET_ROOT|dotnet 実行ファイルのあるディレクトリ|
|SLANG_BUILD_CACHE|一時ファイルとキャッシュを作成できる場所|

## ターミナルを開いたら

~~~sh
source tools/dev-env.sh
echo "$SLANG_HOME"
command -v slangbuild
slangbuild --version
ls "$SLANG_HOME"/runtime/env/mz25slash{,6,7}.env
~~~

この操作で SLANG_HOME と PATH、make で使うツールのパスが揃います。想定外の場所が表示されたら、設定ファイルと、別の設定を選択する環境変数 SLASH_TOOLCHAIN_CONFIG を確認します。

~~~sh
command -v make slangc slangbuild AILZ80ASM
make --version
make list-commands
~~~

コマンドを見つけられないときは環境変数を見直します。コンパイラの版だけで判断せず、runtime/env に mz25slash6、mz25slash7、mz25slash の設定があることと include/slash の内容を確かめます。

## 段階ごとに作る

リポジトリのルートで、まず一つのコマンドだけを作ります。

~~~sh
make command-ls
make shell4000
make shell6000
make kernel
~~~

既定の出力先は `.build/modern` です。標準ビルドは `data/sound/` の音階・効果音データを使用します。配布イメージの生成には Git、tar と、次の3つのリポジトリが必要です。既に取得している場合はそのまま使用できます。

~~~sh
git clone https://github.com/issaUt/bbc-mz2500.git projects/bbc
git clone https://github.com/issaUt/z80as-mz2500.git projects/z80as
git clone https://github.com/issaUt/mml-mz2500.git projects/mml-mz2500
bash tools/build_standalone_hd8.sh
~~~

別の場所に取得したときは、配布生成用の環境変数 `SLASH_BBC_ROOT`、`SLASH_Z80AS_ROOT`、`SLASH_MMLC_ROOT` に各リポジトリの絶対パスを指定します。配布ZIPの `native4000/REVISIONS.txt` に採用コミットを記録します。

all は両本体、カーネル、エンジン、外部コマンド、メッセージ、検査をまとめます。単体の mmlc は `make command-mmlc` で作成します。4000h版の配布生成では別リポジトリの zbasic、z80as、mmlc もビルドしてDISK2とHD1へ収録します。通常は make を使い、個別の開発試験には別途 Python 等が必要な場合があります。

## 配布ZIPの作成

マニュアルの生成環境とzipコマンドを用意し、Web版と同じ生成画面・JavaScript・収録JSONを指定します。

~~~sh
make package-setup SETUP_WEB=../mz2500-emu-core/web SETUP_OUT=dist/offline-setup
~~~

出力先は新しいディレクトリを指定します。Web側のLICENSEと各ファイルの参照ハッシュを確認し、マニュアルと利用条件を同梱します。収録内容は指定したWeb版のデータで決まります。slashの再ビルドだけでは更新されません。local-test は SLASH_SETUP_TEST.zip、release は SLASH_SETUP.zip になります。検証版は公開しないでください。

## 従来版のディスクイメージの生成

### 4000h版

配布ZIPの `setup4000.html` で手元のBASIC-M25から作成します。[導入手順](../getting-started/INSTALL.md) を参照してください。`make stage` は開発用の起動ファイルを準備します。

### 6000h版

配布ZIPの `setup6000.html` で `BASIC_SLASH.D88` を作成します。以下は開発用の固定構成をソースから生成する場合の手順です。事前に `tools/BUILD_REQUIREMENTS.md` のディスク生成環境を確認してください。

~~~sh
./tools/disk6000.sh
~~~

環境設定を読み込んだシェルでは `make disk6000` も同じ処理です。ビルド済みのファイルから媒体だけを作り直すには `make package6000` を使います。こちらはソース変更を再コンパイルしません。

生成先は `dist/slash6000/` です。既存の生成物は読戻し確認後に更新されるため、作業に使うイメージは複製しておきます。

- BASIC_SLASH.D88 は本体、ローダ、カーネル、bin、smusic、試聴用データを収録します。Web版で選択したコマンド構成とは異なる場合があります。
- MANIFEST.json は各ファイルの名前、属性、ロード・実行アドレス、元サイズ、SHA-256を記録します。
- SHA256SUMS はD88と収録表の照合に使います。作成日時の違いで再生成時にD88のハッシュが変わる場合があります。

~~~sh
(cd dist/slash6000 && sha256sum -c SHA256SUMS)
~~~

生成には元ディスクが不要です。起動時はBASIC-M25を立ち上げてからFD1を生成したデータディスクに交換し、`RUN "FD1:StartSlash.bas"` を実行します。

## 生成した後

[ビルド照合表](INVENTORY.md) と同じ世代を再現するときは、まず入力の版を揃え、サイズとハッシュを比較します。変更を加えた場合は差の理由を記録します。起動と実使用は別の検査です。複製媒体を起動し、ls の一覧内容、cp の保存と読戻し、rm 後の消失、エラー表示、再起動後の状態まで確認してください。

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
