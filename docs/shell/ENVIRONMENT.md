# PATH とプロンプト

外部コマンドの名前だけを指定するとき、どのディレクトリを探すかを PATH に設定します。FD2 へ移った後も FD1 のツールを使いたい場合はドライブ名まで含めます。

~~~text
set
path
set PATH=FD1:bin/;FD1:smusic/
set PROMPT="$P> "
cd FD2:
pwd
ls
~~~

二つの探索先を半角セミコロンで区切り、各ディレクトリの末尾に / を置きます。`$P` は現在地をプロンプトに表示する設定です。引用符の中の最後の空白は入力位置を見やすくします。

`FD1:bin/ls` は動くのに `ls` が失敗する場合は PATH、両方が失敗する場合は FD1 の内容、本体や実行形式を調べます。複数版を比較するときは `FD2:bin/ls` のようにフルパスで指定すれば起動対象を固定できます。

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
