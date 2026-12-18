# cgen　文字生成の設定を切り替える

~~~text
cgen 0 / cgen 1
~~~

文字表示に使うキャラクタジェネレータの設定を番号で選択します。既存画面への影響は英数字と記号を並べて確認できます。

## 操作例

~~~text
cgen 0
~~~

## 注意点

文字の見え方が変わったときは以前の値を指定し直します。ファイルの文字コード変換には使えません。

## 対応版

4000h版・6000h版のシェルに内蔵

[関連する解説](../../shell/BASIC.md)　[help](help.md) ・ [history](history.md) ・ [exit](exit.md) ・ [cls](cls.md) ・ [width](width.md) ・ [set](set.md) ・ [path](path.md) ・ [pwd](pwd.md) ・ [cd](cd.md) ・ [rc](rc.md) ・ [run](run.md) ・ [run40](run40.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
