# initcrt　文字・画像のモードを設定する

~~~text
initcrt text columns rows / initcrt graph width height colors
~~~

文字は40または80桁、12・20・25行。画像は320×200、640×200、640×400で8色または16色を使えます。4色は640×400、256色は320×200に限ります。

## 操作例

~~~text
initcrt
initcrt text 80 25
initcrt graph 640 400 16
~~~

## 注意点

まず引数なしで用法を確認します。256色時は文字幅にも注意します。grload の上下連結画像には専用の表示処理があります。

## 収録先

- 4000h版　`DISK1` の `bin/initcrt`（HDDでは `HD1:bin/initcrt`）
- 6000h版　`BASIC_SLASH.D88` の `bin/initcrt`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/graphics/INITCRT.SL`

[関連する解説](../../tutorials/GRAPHICS.md)　[gcls](gcls.md) ・ [grload](grload.md) ・ [kmode](kmode.md) ・ [scroll](scroll.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
