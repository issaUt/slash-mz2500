# dump　ファイルやメモリを16進表示する

~~~text
dump [-n] file [offset [count]] / dump -m address [count] / dump -b block [offset [count]]
~~~

数値は10進または 0x 付きです。-m は実行中の論理アドレス、-b は物理ブロック0～47とブロック内位置0～8191を指定します。-n はページ待ちを省きます。

## 操作例

~~~text
dump TEST 0 64
dump -m 0x0540 48
dump -b 0 0 32
~~~

## 注意点

待機中は q または ESC で中断します。dump 自身がマップされた状態なので、シェル待機中の配置とは異なります。

## 収録先

- 4000h版　`DISK1` の `bin/dump`（HDDでは `HD1:bin/dump`）
- 6000h版　`BASIC_SLASH.D88` の `bin/dump`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/core/DUMP.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
