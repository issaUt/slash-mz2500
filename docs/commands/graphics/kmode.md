# kmode　漢字表示のモードを選ぶ

~~~text
kmode [0/1]
~~~

状態を照会し、1 で日本語表示、0 で解除します。Shift-JIS のテキストを確認する場合は通常スクロールで試します。

## 操作例

~~~text
kmode
scroll 0
kmode 1
~~~

## 注意点

UTF-8 などのファイルを自動変換する機能はありません。PC側で文字コードを確認します。

## 収録先

- 4000h版　`DISK1` の `bin/kmode`（HDDでは `HD1:bin/kmode`）
- 6000h版　`BASIC_SLASH.D88` の `bin/kmode`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/clock/KMODE.SL`

[関連する解説](../../tutorials/GRAPHICS.md)　[gcls](gcls.md) ・ [grload](grload.md) ・ [initcrt](initcrt.md) ・ [scroll](scroll.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
