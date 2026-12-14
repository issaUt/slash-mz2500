# slash 単独起動試験 06

開発用のFD1・FD2対応の2DD。BASIC-M25のディスクやALGOを取り込まず、空の媒体から生成する。
本体のIPL・IOCSは引き続き必要。通常のsetup4000、setup6000、sysの処理には組み込んでいない。

## 生成

リポジトリ直下で、通常のビルドにより .build/modern に4000h本体、
カーネル、ls、cat、cp、rmを用意する。開発用Rubyとmz2500-toolsのmzd88.rbを使用する。
既定の参照先は ../slash-local/mz2500-tools/mzd88.rb で、環境変数
SLASH_D88_TOOLで変更できる。出力には未使用のファイル名を指定する。

~~~sh
source tools/dev-env.sh
ruby src/standalone/make_disk.rb .build/standalone-test.d88
~~~

## FD2と媒体交換

作業用2DDは次のように別々に生成する。どちらにも空のworkディレクトリがある。

~~~sh
ruby src/standalone/make_disk.rb --work .build/a.d88
ruby src/standalone/make_disk.rb --work .build/b.d88
~~~

FD1に起動ディスクを残し、FD2に書込み可能なAを入れる。PATHはFD1:を参照する。

~~~text
cp test fd2:new
cat fd2:new
cd fd2:work
pwd
~~~

FD2:workと表示されたら、プロンプトでアクセス終了を待ち、FD2をBに交換する。
pwdはFD2:に戻り、lsにnewは出ない。Aに戻すとcat newで末尾のtest ENDまで読める。
rm newで削除できる。未挿入時はcd fd1:で起動側へ戻れる。

管理レコード15のオフセット200に識別子SFD6、204に生成時の乱数4バイトを置く。
サブディレクトリの再利用時、BSD入力の次レコード取得時、書込み前に媒体を照合する。
複製したD88は同じ番号になる。交換はコマンド終了後に限る。転送途中の交換や
書込み中断からの復旧は保証しない。旧試験媒体や通常の作業ディスクは使用しない。

## 確認

読込み試験ではFD1に書込み保護をかけてコールドブートする。作業用HDDの接続は不要。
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

## 書込みの確認

試験用2DDを複製し、複製側だけFD1の書込み保護を解除する。原本は照合用に保管する。
この照合中は媒体を交換しない。pictureはバイナリ照合用のBRDで、表示用画像ではない。

~~~text
cp picture pic
ls pic
cp hello greet
greet
ls > log
cp log work/new
cp test copy
~~~

ここでエミュを終了し、書込み後の媒体を保存する。さらにその複製から起動し直して次を実行する。

~~~text
greet
cat copy
cat work/new
cp hello copy
rm greet
rm copy
rm pic
rm work/new
rm log
ls
~~~

greetはHello from SLASHを表示する。copyにはtestの末尾、work/newには一覧の末尾が残る。
cp hello copyは既存名のため0106でスキップする。rmの5件は各1件削除する。
エミュ終了後、各段階のD88を次の順で検査する。

~~~sh
ruby src/standalone/verify_media.rb original.d88 created.d88 deleted.d88
~~~

ディスクからファイルを抽出し、名前、属性、アドレス、本文、ブロックの重複、割当表と
起動領域を照合する。削除は領域の解放であり、解放したセクタの消去は行わない。
別途、原本の複製を書込み保護した状態で cp test copy と rm test が00A9を返し、
媒体全体が変化しないことを確認する。

## 実装範囲

* 48～79番レコードをIPL用に予約し、物理ページ0Ehの2000h窓にロードする。
  常駐部は26C0hより前と3600h～3BFFhに置く。3E00hからの初期化は起動時のみ。
* 02C4h～02F5hでエラー復帰と窓1の再選択を行う。論理ユニットの検査で
  0588hのページを選んだ後のDEVFN、PWD、DEVNMに対応する。
* ディレクトリ検索は2700h、割当表は3C00h、BSD入力は3D00h、出力は3E00h、
  BRD索引は3F00hを使う。入力1本と出力1本を想定し、cpとリダイレクトを同時には使わない。
* BSDは254バイトと次レコード番号、OBJとBTXは連続配置、BRDは32バイト単位の長さと
  4KiB単位の索引で扱う。BTXは個別の実行試験を行っていない。新規作成日時は未設定。
* 書込みは管理表にSFD6を付けた専用媒体で試す。作成時は割当表、次にディレクトリを更新し、
  削除時は逆順で更新する。更新途中の電源断や破損媒体からの復旧は未対応。
* 名前は16バイト以内。ルート直下1階層で検証。多階層、HDD、
  ALGO領域の再利用、実機・Web版での確認と一般配布は別途行う。
