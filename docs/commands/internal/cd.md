# cd　作業ドライブやディレクトリを移る

~~~text
cd path
~~~

デバイス名には末尾のコロンが必要です。emm は同名の子ディレクトリ、EMM: はデバイスを指します。.. で親へ移ります。

## 操作例

~~~text
cd FD2:
cd work
pwd
cd ..
~~~

## 注意点

00A8 のときは親で ls を実行し、名前と DIR 属性を確認します。

## 対応版

4000h版・6000h版のシェルに内蔵

[関連する解説](../../shell/BASIC.md)　[help](help.md) ・ [history](history.md) ・ [exit](exit.md) ・ [cls](cls.md) ・ [width](width.md) ・ [cgen](cgen.md) ・ [set](set.md) ・ [path](path.md) ・ [pwd](pwd.md) ・ [rc](rc.md) ・ [run](run.md) ・ [run40](run40.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
