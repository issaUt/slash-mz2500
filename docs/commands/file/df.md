# df　ディスクの空きを調べる

~~~text
df [device ...]
~~~

コピー前に元と先を並べて確認します。ファイルが占める管理単位やディレクトリ領域も考慮して余裕を持たせます。

## 操作例

~~~text
df FD1: FD2:
~~~

## 注意点

主記憶の空きは mem、EMM の設定状況は emstat で確認します。

## 収録先

- 4000h版　`DISK1` の `bin/df`（HDDでは `HD1:bin/df`）
- 6000h版　`BASIC_SLASH.D88` の `bin/df`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/core/DF.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
