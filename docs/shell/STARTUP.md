# SLASH.RC の書き方

[はじめに](../getting-started/INSTALL.md) ／ [メディア作成](../tutorials/MEDIA.md) ／ [ALGO](../tutorials/ALGO.md)

## 新しいディスクに何を書けばよいか

**最初は何も書く必要がありません。** `sys` が起動ドライブのルートに `SLASH.RC` を作ります。起動元の個人設定やALGOの登録行は引き継ぎません。設定を変えたいときだけ編集します。ファイルはASCIIのBSDテキストで、1行に1つの設定かコマンドを書きます。

**FD2に作成し、FD1へ移して起動する場合**

```text
set PATH=FD1:bin/
set PROMPT="$P> "
```

**HD3を起動先にした場合**

```text
set PATH=HD3:bin/
set PROMPT="$P> "
```

標準の起動設定ではEMMを初期化しません。任意で追加できる `format EMM: --if-needed` はディスク割当範囲がすべてゼロの場合だけ初期化します。容量を指定する場合は、この行の前に [emconf](../commands/drivers/emconf.md) を置きます。[初期化とリセットの違い](../tutorials/EMM.md)も参照してください。

上記は `sys` で作った基本システムの例です。配布版の設定は下記のとおりです。`PATH` は外部コマンドを探す場所です。ドライブ番号は実際の起動先に合わせます。`PROMPT` の `$P` は現在の作業場所を表します。`>` の後の空白も含めるため、値は半角の二重引用符で囲みます。`=` の前後に空白は入れません。

## 設定を変更する

1. 起動イメージを丸ごと複製し、作業用コピーを使います。起動ドライブのルートで `cat SLASH.RC` を実行し、現在の値を確認します。
2. 下の表から該当する方法で開きます。`sys` で作った基本システムには `edit` が入っていないので、配布版のDISK1を使います。
3. 必要な行を追加します。`Ctrl-X` に続けて `Ctrl-S` で保存し、`Ctrl-X` に続けて `Ctrl-C` で終了します。入れ替え用の空き容量が必要です。
4. `cat SLASH.RC` で保存内容を確認します。`rc` は `set` 行を読み直します。アプリの登録やドライバの読み込みは再起動して確認します。

| 作業環境 | 開き方 |
|---|---|
| 配布版DISK1または配布HDDのルート | `edit SLASH.RC` |
| 新規FDをFD1から起動し、配布版DISK1をFD2に入れた場合 | `FD2:bin/edit FD1:SLASH.RC` |
| HD3から起動し、配布版DISK1をFD1に入れた場合 | `FD1:bin/edit HD3:SLASH.RC` |

## 電卓を起動時に登録する

[純正FDから取り込み](../tutorials/ALGO.md)を済ませ、手動で `algo calc` が成功してから、`set PATH` の後に登録行を追加します。次は配布HDDの例です。

```text
set PATH=HD1:bin/;HD1:smusic/
algo calc
set PROMPT="$P> "
```

再起動時に `ALGO registered` と出れば成功です。電卓を開くときはプロンプトでALGOキーを押します。別の区画に取り込んだ場合は `algo calc HD2:` のように指定します。

![保存したSLASH.RCによる電卓の自動登録](images/autoreg.png)

## 配布メディアの標準PATH

DISK1では `set PATH=FD1:bin/;FD1:smusic/`、配布HDDでは `set PATH=HD1:bin/;HD1:smusic/` を設定済みです。`path` で確認できます。`drvsnd` や `drvmidi` は名前だけで実行できます。試聴ファイルはFD2またはHD1の `smusic/testdata/` にあります。

FD2は作業ディスクとしても使うため、標準の検索先には含めていません。DISK2を入れて `FD2:bin/zbasic` や `FD2:bin/z80as` と指定します。DISK2を常用する場合は次の設定で言語処理系も名前だけで呼べます。

~~~text
set PATH=FD1:bin/;FD1:smusic/;FD2:bin/
~~~

`sys --update` は以前の設定を維持します。音源コマンドが見つからない場合は、起動ドライブに `smusic/` があることを確かめ、上記の標準PATHに合わせてください。

## 設定を戻す

検索先を誤った場合は、配布HDDなら `HD1:bin/edit HD1:SLASH.RC` のようにエディタの場所を指定し、先頭の初期設定例に戻します。起動できない場合は退避したディスクのコピーを使います。`format` や `sys` を設定の修復に使う必要はありません。

## 6000h版の起動設定

6000h版の FD1 用構成では StartSlash.bas と SLASH.CFG を対にします。カレントを FD2 に移すのは起動後の作業です。設定確認のために exit するときは起動媒体へアクセスできる状態を保ちます。
