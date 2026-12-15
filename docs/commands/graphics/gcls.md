# gcls　グラフィック面を消去する

~~~text
gcls [-p]
~~~

画面モードに応じて全描画ページの画像を消去します。表示ページは切り替えません。別のアプリで色が変わって見える場合は -p でパレットの初期化も指示します。

## 操作例

~~~text
gcls
gcls -p
~~~

## 注意点

表示している画像を後で使う場合は元ファイルを残します。文字面だけなら cls を使います。

## 利用条件

`bin/gcls`　追加・6000　slashCMD 6　6000h　3,601 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/core/GCLS.SL`

[関連する解説](../../tutorials/GRAPHICS.md)　[grload](grload.md) ・ [initcrt](initcrt.md) ・ [kmode](kmode.md) ・ [scroll](scroll.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
