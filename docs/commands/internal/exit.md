# exit　呼出元へ戻る

~~~text
exit
~~~

6000h版を StartSlash.bas から起動した場合は起動時のディレクトリへ戻り、BASICの CALL の次へ進みます。

## 操作例

~~~text
pwd
exit
~~~

## 注意点

起動媒体を戻し、書込みが終わってから実行します。4000h版では起動側の復帰処理に従います。

## 対応版

4000h版・6000h版のシェルに内蔵

[関連する解説](../../shell/BASIC.md)　[help](help.md) ・ [history](history.md) ・ [cls](cls.md) ・ [width](width.md) ・ [cgen](cgen.md) ・ [set](set.md) ・ [path](path.md) ・ [pwd](pwd.md) ・ [cd](cd.md) ・ [rc](rc.md) ・ [run](run.md) ・ [run40](run40.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
