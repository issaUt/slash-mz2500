# run40　4000h用の実行経路を使う

~~~text
run40 file
~~~

4000h版の低位復帰処理を使う対象向けです。対象プログラムの配布説明に指定がある場合に選びます。 上限は48 KiBです。

## 操作例

~~~text
run40 DEMO
~~~

## 注意点

ABIエラーの回避に流用すると常駐領域や画面状態を壊す恐れがあります。

## 対応版

4000h版のシェルに内蔵

[関連する解説](../../shell/BASIC.md)　[help](help.md) ・ [history](history.md) ・ [exit](exit.md) ・ [cls](cls.md) ・ [width](width.md) ・ [cgen](cgen.md) ・ [set](set.md) ・ [path](path.md) ・ [pwd](pwd.md) ・ [cd](cd.md) ・ [rc](rc.md) ・ [run](run.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
