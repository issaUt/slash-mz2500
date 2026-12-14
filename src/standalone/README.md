# slash 単独起動試験 04

開発用のFD1専用2DD。BASIC-M25のディスクやALGOを取り込まず、空の媒体から生成する。
本体のIPL・IOCSは引き続き必要。通常のsetup4000、setup6000、sysの処理には組み込んでいない。

## 生成

リポジトリ直下で、通常のビルドにより .build/modern に4000h本体、
カーネル、ls、catを用意する。開発用Rubyとmz2500-toolsのmzd88.rbを使用する。
既定の参照先は ../slash-local/mz2500-tools/mzd88.rb で、環境変数
SLASH_D88_TOOLで変更できる。出力には未使用のファイル名を指定する。

~~~sh
source tools/dev-env.sh
ruby src/standalone/make_disk.rb .build/standalone-test.d88
~~~

## 確認

FD1に書込み保護をかけてコールドブートする。作業用HDDの接続は不要。
次の順序で確認する。regtestと16文字名のOBJは呼出規約の試験専用。

~~~text
regtest
cat test
cd work
ls
/ls
/cat item
cd ..
pwd
cat work/item
cd absent
pwd
ls hel*
hello
~~~

testは255バイト、work/itemは260バイト。254バイトの境界をまたぐ
2レコードのBSDで、各末尾に test END または work/item END が出る。
work内の一覧にはitemが出る。cd absentは00A8で失敗し、pwdはFD1:のまま。
試験用SDLが出力した各入力と画面の配列は ruby src/standalone/check.rb RESULTS.json で照合する。

## 実装範囲

* 48～79番レコードを起動用に予約し、物理ページ0Ehの2000h窓にロードする。
  3800hからの初期化はシェル起動前だけ実行する。常駐部は26C0hより前に収める。
* カーネルは論理ユニットの検査時に0588hのページを選ぶ。
  DEVFNの入口でページ0Ehを再選択する。02C4hからの低位スタブは02F5hの直前まで。
* 読込み専用。連続OBJと論理ユニット1のBSD逐次入力を対象とする。
  2700hのバッファは共用なので、読込み中の別ファイル操作は想定しない。
* 名前は16バイト以内。作業ディレクトリはルート直下の1階層で検証。
  多階層、破損媒体、書込み、交換、FD2、HDD、ALGO領域の再利用は対象外。
  実機・Webと一般配布向けの確認は別途行う。
