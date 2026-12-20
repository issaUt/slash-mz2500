# drvfile　PCの共有フォルダを使う

`drvfile` はPCの共有フォルダにアクセスするためのFILEドライバを登録します。エミュレータ側で共有フォルダとFILE補助プログラムを設定してから使います。

| slashの版 | 共有先の指定 | 使い方 |
|---|---|---|
| 4000h版（独立起動） | `HOS:` | `cd HOS:` で共有フォルダに移動し、`ls` や `cp` を使います。 |
| 6000h版（BASICから起動） | `HOST:` | `ls` や `cp` の引数に `HOST:` を付けます。`cd HOS:` は使えません。 |

## 4000h版で共有フォルダに移動する

配布HDDから起動し、共有フォルダでファイルを一覧表示してからHD1に戻る例です。FD1から起動した場合は `cd FD1:` で戻ります。

```text
drvfile
cd HOS:
ls
cd HD1:
drvfile -r
```

`HOS:` は対象を名前順に並べ、先頭62件を表示します。PC側の末尾の .OBJ、.BTX、.BSD、.BRD はファイル属性として扱います。変換後の名前はASCIIで16バイト以内です。日本語を含むファイル名・フォルダ名は `HOS:` の操作対象外です。`ls` の一覧にも表示されません。

実行形式の情報がないOBJのロード・実行アドレスは0000hです。書き込みを許可した場合は新規ファイルを作成できます。ファイルの改名には [mv](../file/mv.md) を使います。対応するWindows版・Linux版の共有ヘルパーでは、同じ親の中でディレクトリ名も変更できます。

[HOSの使用例と制限](../../tutorials/SHARED_FOLDER.md)

## 6000h版でHOST:を使う

PCの共有フォルダに `NOTE.TXT` を置き、一覧を確認してから、現在の作業ディレクトリにコピーします。コピー先に同名ファイルがないことを確認してください。

```text
drvfile
ls HOST:
cp -bsd HOST:NOTE.TXT .
cat NOTE.TXT
drvfile -r
```

[HOST:でPCとMZのファイルを受け渡す](../../tutorials/SHARED_FOLDER.md)

## 両版共通の書式とオプション

```text
drvfile [-root:folder] [-w]
drvfile -r
drvfile --status
drvfile --close
drvfile -h
```

| 入力 | 動作 |
|---|---|
| `drvfile` | 読み取り専用で登録します。`share` と `access` で共有先と権限を確認します。 |
| `drvfile -root:folder` | 中継側で許可された共有先を指定します。 |
| `drvfile -w` | 書き込みを要求します。PC側のアクセス権限も必要です。 |
| `drvfile -r` | 登録を解除します。 |
| `drvfile --status` | 登録中のFILEの使用状態とエミュレータとの接続状態を表示します。 |
| `drvfile --close` | 4000h独立起動版で、コマンド終了後に残ったHOS:の入力を閉じます。 |
| `drvfile -h` | ヘルプを表示します。 |

設定変更や解除の前にファイルを閉じ、`HOS:` で作業中なら元のドライブへ戻ります。接続状況は `--status`、通信テストは `--test`、再接続は `--reconnect` を使います。`--outlog` と `--nolog` はログ設定です。

## 登録内容を変更する

登録中はアクセス権と共有先を変更できません。ファイルを閉じ、HOS: がカレントの場合は先に元のドライブへ戻ります。`drvfile -r` で登録を解除し、書き込みを許可する場合は `drvfile -w`、読み取り専用に戻す場合は `drvfile` で登録します。共有先を指定する場合は登録時に `-root:folder` を付けます。登録済みの状態で登録操作を行うと `FILE already registered; remove with drvfile -r` と表示し、元の設定を維持します。

## 共有設定で 9A04 が出たとき

同じ共有フォルダに書き込めるのは一度に1台です。別のエミュレータで `drvfile -w` を使っている場合は、その側でファイル操作を終えて `drvfile -r` を実行します。その後、書き込みたい側で `drvfile -w` を再実行します。別のエミュレータがない場合は、現在の接続に開いたファイルが残っていないか `drvfile --status` で確認します。

## Driver busy が出たとき

`ls` で一覧が読めても、以前開いたファイルが残っていると新しい出力や登録解除ができない場合があります。通常はコマンドの終了時に自動で閉じます。4000h独立起動版でコマンド終了後も `9203 Driver busy` が続くときは、次の順に確認します。

```text
drvfile --status
drvfile --close
drvfile --status
```

`FILE: reading` が残っているときだけ、2行目を実行します。`FILE: idle` に戻ったら元の操作を再試行してください。`--close` は登録や共有先の設定を維持します。`FILE: writing`（書き込み中）と `FILE: pending`（通信処理中）では強制解放を拒否します。通信の再接続やドライバの登録解除は行いません。6000h版の `HOST:` 用の復旧操作には使用しません。

## 収録先

- 4000h版　`DISK1` の `bin/drvfile`（HDDでは `HD1:bin/drvfile`）
- 6000h版　`BASIC_SLASH.D88` の `bin/drvfile`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/drivers/file/current/DRVFILE.SL`

[関連する解説](../../development/DRIVERS.md)　[drvman](drvman.md) ・ [drvsnd](drvsnd.md) ・ [drvmidi](drvmidi.md) ・ [emstat](emstat.md) ・ [emconf](emconf.md) ・ [emreset](emreset.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
