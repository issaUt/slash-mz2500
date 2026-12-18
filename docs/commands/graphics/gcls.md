# gcls　グラフィック面を消去する

~~~text
gcls [-p]
~~~

画面モードに応じて全描画ページの画像を消去します。表示ページは切り替えません。256色では、320×400の上下両画面を消去します。320×200でも増設VRAMがあれば裏ページまで消去します。別のアプリで色が変わって見える場合は -p でパレットの初期化も指示します。

## 操作例

~~~text
gcls
gcls -p
~~~

## 注意点

4096色モードでは画像と文字がパレットを共有します。背景と文字が同じ色の場合、消去後に文字が見えなくなります。そのまま `gcls -p` と入力して Enter を押すと、標準パレットに戻ります。

表示している画像を後で使う場合は元ファイルを残します。文字面だけなら cls を使います。

## 収録先

- 4000h版　`DISK1` の `bin/gcls`（HDDでは `HD1:bin/gcls`）
- 6000h版　`BASIC_SLASH.D88` の `bin/gcls`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/core/GCLS.SL`

[関連する解説](../../tutorials/GRAPHICS.md)　[grload](grload.md) ・ [initcrt](initcrt.md) ・ [kmode](kmode.md) ・ [scroll](scroll.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
