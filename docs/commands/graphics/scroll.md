# scroll　文字スクロールを設定する

~~~text
scroll [0/1]
~~~

0 で通常、1 で滑らかなスクロールを選びます。値を省略すれば現在の設定を調べられます。

## 操作例

~~~text
scroll
scroll 0
~~~

## 注意点

設定変更で文字画面が消えます。滑らかなスクロールでは漢字表示が制限されます。

## 収録先

- 4000h版　`DISK1` の `bin/scroll`（HDDでは `HD1:bin/scroll`）
- 6000h版　`BASIC_SLASH.D88` の `bin/scroll`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/clock/SCROLL.SL`

[関連する解説](../../tutorials/GRAPHICS.md)　[gcls](gcls.md) ・ [grload](grload.md) ・ [initcrt](initcrt.md) ・ [kmode](kmode.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
