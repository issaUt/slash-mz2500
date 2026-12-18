# rmdir　空のディレクトリを削除する

~~~text
rmdir path
~~~

親に移動してから空の子を指定します。必要なファイルを先に退避します。

## 操作例

~~~text
ls EMPTY/
rmdir EMPTY
~~~

## PCの共有フォルダ（4000h版）

`drvfile -w` で登録すると、`rmdir HOS:WORK` または `cd HOS:` の後に `rmdir WORK` を実行できます。空のフォルダだけを削除できます。現在地から親へ移ってから実行してください。読み取り専用の場合は `9712` になります。Linux版の共有処理で下位階層が未対応の場合は `9709` になります。

## 注意点


配下にファイルや別のディレクトリがあれば内容を確認します。再帰削除を前提にしないでください。

## 収録先

- 4000h版　`DISK1` の `bin/rmdir`（HDDでは `HD1:bin/rmdir`）
- 6000h版　`BASIC_SLASH.D88` の `bin/rmdir`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/RMDIR.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
