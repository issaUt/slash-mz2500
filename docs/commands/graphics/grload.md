# grload　GRFや旧画像を表示する

~~~text
grload [--graph W H C] [--cblock N] [--check] [--direct / --hidden] [--exit default/wait/return] file
~~~

GRF は画面情報を内包します。旧形式では幅・高さ・色数を指定します。256色で固定する成分は 0 が青、1 が赤、2 が緑です。--hidden は読込中の画像を隠します。

## 操作例

~~~text
grload --check DEMO.GRF
grload --exit wait DEMO.GRF
grload --graph 320 200 256 --cblock 1 OLD
~~~

## 注意点

4096色画像のパレットによっては文字が背景と同じ色になります。画像を消して標準パレットに戻すには `gcls -p` を実行します。

default は即終了、wait はキー待ち後に画像保持、return はキー待ち後に文字画面へ復帰します。--check は描画しません。途中中止は ESC です。

## 収録先

- 4000h版　`DISK1` の `bin/grload`（HDDでは `HD1:bin/grload`）
- 6000h版　`BASIC_SLASH.D88` の `bin/grload`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/graphics/GRLOAD.SL`

[関連する解説](../../tutorials/GRAPHICS.md)　[gcls](gcls.md) ・ [initcrt](initcrt.md) ・ [kmode](kmode.md) ・ [scroll](scroll.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
