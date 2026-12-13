# PCとMZのファイルを受け渡す

## 最初は読取りだけで試す

PC側で転送専用の共有フォルダに NOTE.TXT を一つ置きます。エミュレータや中継アプリで実際に指定された共有先を確認します。別の環境の share と取り違えないよう、ファイルの長さも控えます。

~~~text
drvfile
drivers
ls HOST:
dump HOST:NOTE.TXT 0 32
~~~

share と access の表示を確認します。HOST: は登録後に使います。PCのドライブ文字を直接入力する必要はありません。一覧に出ないときは `drvfile --status`、`drvfile --test` の順で接続と共有先を確認します。

## 読み込む、編集する、別名で返す

~~~text
cd FD2:
cp -bsd HOST:NOTE.TXT .
cat NOTE.TXT
edit NOTE.TXT
drvfile -w
cp NOTE.TXT HOST:RETURN.TXT
ls HOST:
drvfile -ro
~~~

コピー前に両方の宛先が空いていることを確認します。書込み権限は転送時だけ与える運用ができます。PC 側で実際に作成された名前、長さ、改行を調べます。MZ用属性を示す拡張子が付く場合があるため、名前は一覧で確認してください。

## OBJと画像

対応する本体と cp では、識別可能な slash 実行ファイルの情報を取込みの手掛かりにできます。アドレスが不明な従来OBJでは作者の指定を確認します。受信元が6000hロード・6000h開始と明記されている例は `cp -obj -l6000 -x6000 HOST:DEMO.obj .` です。確認後に `./DEMO` を実行します。

画像は `cp -brd HOST:images/DEMO.GRF.BRD .` で取り込み、`ls DEMO.GRF` で型と長さを調べます。大きな画像で読み出しだけ成功しコピーが失敗する場合は、入力・出力とサイズ管理を分け、先の空き、属性、カーネルと drvfile と cp の組合せを確認します。

## 応答がなくなったら

ファイルを開いているプログラムを閉じ、PC 側の結果を先に確認します。`filetx list` で識別子を控え、状態が不明なら同じ書込みを直ちに繰り返さないでください。[filetx](../commands/file/filetx.md) に各操作をまとめています。

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [困ったとき](../FAQ.md)
