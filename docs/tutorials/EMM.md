# emconf と EMMディスク

[はじめに](../getting-started/INSTALL.md) ／ [コマンド一覧](../commands/README.md) ／ [起動設定](../shell/STARTUP.md)

**`emconf` は容量の設定、`emstat` は状態の確認、`format EMM:` はディスクの初期化に使います。** 設定を保存するために毎回初期化する必要はありません。

## 起動時の自動初期化

配布FD・HDDと `sys` で新規作成した起動媒体は、標準ではEMMを初期化しません。未使用のEMMを使い始めるときは、次のコマンドを手動で実行できます。

```text
format EMM: --if-needed
```

ディスクに割り当てた全バイトがゼロのときだけ、確認なしで初期化します。初回は走査に数秒かかります。`df EMM:` の空きは640 KiB設定で634 KiB、1 MiB設定で1018 KiBです。640 KiB設定では上位384 KiBを読み書きしません。

データが1バイトでも残っている場合は何もしません。未初期化の実機メモリや破損した管理領域もそのまま残ることがあります。空きが0でも、退避が済むまで手動で初期化しないでください。

**EMMは一時保存用です。** SDL版で通常のRESET後に R で再開したときはファイルが残ります。Web版の通常EMMはIPL RESETで初期化されます。SDL版ではバージョンにより保持の扱いが異なります。必要なファイルは先にFDやHDDにコピーしてください。

既存の `SLASH.RC` は更新時に保持されます。自動初期化を使うには、新しい `bin/format` を用意し、上の行を容量設定の後に追加してください。

## emstat の読み方

引数なしの `emstat` で現在の設定を確認できます。FD版・HDD版ともに、標準の起動直後は **宣言容量640 KiB、ディスク容量640 KiB** です。エミュレータ側が1 MiB搭載でも同じです。標準設定で使う場合は `SLASH.RC` への追記は不要です。

![FD起動とHD起動の初期値](images/defaults.png)

| 表示 | 読み方 |
|---|---|
| `declared` | slashに宣言した容量です。ハードウェアを検出した値ではありません。 |
| `active` | EMMの利用状況です。使用中の場合は利用者を停止してから設定を変更します。 |
| `disk` | ディスクに割り当てた容量です。ファイル保存後の空き容量とは異なります。 |
| `region 1: unavailable` | 640 KiB構成のため上位384 KiBの利用は無効です。 |
| `region 1: free` | 1 MiB構成で上位384 KiBが未使用です。 |
| `all regions reserved for disk` | 1 MiBの全領域をディスクに割り当てています。 |

容量の選択肢は [emconf](../commands/drivers/emconf.md) を参照してください。純正640 KiBボードに `--1m` を指定しないでください。6000h版では `--disk=1m` は使えません。

## 1 MiBのうち384 KiBを残す

```text
emstat
emconf --1m --disk=640k
emstat
```

`declared:1024 KiB` と `disk:640 KiB` を確認します。`region 1: free` は上位領域を使用できる状態です。この操作だけでバッファが割り当てられるわけではありません。上位領域を使用するプログラム側で確保します。

## 1 MiB全体を新しいディスクとして使う

**既存のファイルをほかの媒体に退避してから**、EMMを使っているコマンドやドライバを終了します。ディスクのサイズを変更しても、元のデータは新しい構成に移行されません。

```text
emconf --1m --disk=1m
emstat
```

`disk:1024 KiB` と `all regions reserved for disk` を確認します。この状態では上位384 KiBもディスクが使用します。初めて使う場合や容量を変更して作り直す場合は、次を実行します。

```text
format EMM:
```

画面に `format: EMM: 1024 KiB` と表示されることを確認します。**EMM上の全ファイルを消去してよい場合だけ**、大文字で `YES` と入力しEnterを押します。`format: completed` が表示されたら完了です。640 KiBに戻して作り直す場合も、退避、容量設定、表示確認、初期化の順で進めます。

起動ドライブのルートから次のように確認できます。

```text
cp sample EMM:trial
cat EMM:trial
```

`hello slash` と出れば書き込みと読み戻しに成功しています。すでに `trial` があるときは別の名前に変えてください。

![640 KiBと1 MiBの設定、初期化、読み戻しの表示例](images/emm.png)

## 起動時に設定する

毎回同じ構成で使う場合、[SLASH.RC](../shell/STARTUP.md) の `set PATH` の後、EMMを使うドライバやアプリの前に設定行を追加します。1 MiB搭載機で上位384 KiBを残す例です。

```text
set PATH=HD1:bin/;HD1:smusic/
emconf --1m --disk=640k
format EMM: --if-needed
set PROMPT="$P> "
```

FD起動では `FD1:bin/` に読み替えます。自動初期化が不要なら `format EMM: --if-needed` の行は省略してください。確認が必要な `format EMM:` 単独の行は入れません。`rc` は設定行だけを読むため、`emconf` を反映するには手動実行か再起動が必要です。

## 設定を拒否されたとき

| 表示 | 確認すること |
|---|---|
| `invalid disk size` | `--disk=640k` または `--disk=1m` の綴りと等号を確認します。 |
| `disk exceeds memory` | ディスク容量を実装容量以下にします。 |
| `EMM is in use` | `emstat` を確認し、EMMを使っているプログラムを停止します。 |
| `FS06 required` | この配布版の起動媒体とコマンドがそろっているか確認します。 |

`emreset` は利用記録を無効にする別の操作です。ディスクの初期化や通常の容量変更には使いません。
