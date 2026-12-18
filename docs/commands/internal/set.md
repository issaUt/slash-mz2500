# set　変数を確認・設定する

~~~text
set [NAME[=value]]
~~~

引数なしで一覧、名前で内容を確認します。等号の前後には空白を置きません。プロンプトの末尾に空白を含める場合は二重引用符で囲みます。

## 操作例

~~~text
set
set PATH=FD1:bin/;FD1:smusic/
~~~

## 注意点

再起動時にも使う設定は起動媒体の SLASH.CFG に記載します。

## 対応版

4000h版・6000h版のシェルに内蔵

[関連する解説](../../shell/BASIC.md)　[help](help.md) ・ [history](history.md) ・ [exit](exit.md) ・ [cls](cls.md) ・ [width](width.md) ・ [cgen](cgen.md) ・ [path](path.md) ・ [pwd](pwd.md) ・ [cd](cd.md) ・ [rc](rc.md) ・ [run](run.md) ・ [run40](run40.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
