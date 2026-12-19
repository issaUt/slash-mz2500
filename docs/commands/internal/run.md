# run　従来形式のプログラムを起動する

~~~text
run file
~~~

4000h独立起動版で従来形式のOBJを実行します。開発版ではファイルの LOAD に読み込み、EXEC から実行します。ロード先は4000h以上で、末尾がFFFFh以内に収まり、EXEC は読み込んだ範囲内にある必要があります。公開版0.30では LOAD と EXEC が同じ4000hまたは6000hのOBJに限られます。

例えば、4000hから40KBを読み込んでC000hから開始する場合、ファイルの属性は LOAD=4000、EXEC=C000 です。必要に応じて `attr -l4000 -xC000 GAME` で設定します。これはファイルの属性を書き換える操作で、機械語の再配置は行いません。引数なしの `run` と `run demo` は内蔵デモを実行します。

## 操作例

~~~text
ls GAME
run GAME
~~~

## 注意点

一般の slash コマンドは名前で起動します。出所や復帰方法が不明なファイルは実行しません。

## 対応版

4000h版のシェルに内蔵

[関連する解説](../../shell/BASIC.md)　[help](help.md) ・ [history](history.md) ・ [exit](exit.md) ・ [cls](cls.md) ・ [width](width.md) ・ [cgen](cgen.md) ・ [set](set.md) ・ [path](path.md) ・ [pwd](pwd.md) ・ [cd](cd.md) ・ [rc](rc.md) ・ [run40](run40.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
