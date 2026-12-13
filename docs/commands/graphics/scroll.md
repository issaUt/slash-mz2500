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

## 利用条件

`bin/scroll`　追加・6000　slashCMD 6　6000h　3,756 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/clock/SCROLL.SL`

[関連する解説](../../tutorials/GRAPHICS.md)　[gcls](gcls.md) ・ [grload](grload.md) ・ [initcrt](initcrt.md) ・ [kmode](kmode.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
