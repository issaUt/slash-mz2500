# run　従来形式のプログラムを起動する

~~~text
run file
~~~

4000h版で従来の実行経路を明示的に選びます。事前に ls で OBJ のロード先と開始位置を調べてください。 run demo は内蔵デモです。ファイルは4000hまたは6000h配置の対象を指定します。

## 操作例

~~~text
run DEMO
~~~

## 注意点

一般の slash コマンドは名前で起動します。出所や復帰方法が不明なファイルは実行しません。

## 対応版

4000h版のシェルに内蔵

[関連する解説](../../shell/BASIC.md)　[help](help.md) ・ [history](history.md) ・ [exit](exit.md) ・ [cls](cls.md) ・ [width](width.md) ・ [cgen](cgen.md) ・ [set](set.md) ・ [path](path.md) ・ [pwd](pwd.md) ・ [cd](cd.md) ・ [rc](rc.md) ・ [run40](run40.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
