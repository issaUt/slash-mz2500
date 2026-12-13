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

## 注意点

配下にファイルや別のディレクトリがあれば内容を確認します。再帰削除を前提にしないでください。

## 利用条件

`bin/rmdir`　追加・6000　slashCMD 6　6000h　5,736 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/RMDIR.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
