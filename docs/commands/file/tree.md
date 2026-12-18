# tree　階層を見渡す

~~~text
tree [dir]
~~~

指定場所から下の階層をたどります。対象を省略するときは pwd で開始場所を確認しておきます。

## 操作例

~~~text
tree FD1:bin/
~~~

## 注意点

深いディスクでは読込みが増えます。直下だけの調査には ls が便利です。

## 収録先

- 4000h版　`DISK1` の `bin/tree`（HDDでは `HD1:bin/tree`）
- 6000h版　`BASIC_SLASH.D88` の `bin/tree`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/TREE.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
