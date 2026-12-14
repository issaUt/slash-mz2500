# slash 0.28 独立起動4000h版 RC1

64 MiBの新規HDDにslashと14コマンドを収録した試験配布版。HD1～HD4に分割済み。BASICなしでHD1から起動できる。通常版の全コマンドは収録していない。6000h版には適用しない。

## 最初の起動

1. ZIPを展開し、slash64.hdd のコピーを作る。既存の運用ディスクとは別に保管する。
2. MZ-2500の開発版SDLエミュレータで、手元のIPL、IOCS、漢字ROM、Enhanced SASIドライバを設定し、コピーをHDDとして接続する。ROMや補助プログラムは同梱していない。
3. FDなしでHD1から起動する。HD1のプロンプトで help、ls bin/、cat sample を試す。最後に hello slash と出れば読み込み成功。
4. HOSとALGOは任意。どちらも設定せずに使える。

## 純正ALGOを使う場合

純正マネージャとアプリは同梱していない。自分のシステムFDの複製を書き込み禁止にしてFD1へ挿入し、HD1で次を実行する。

    algoinst
    ls hd1:algo/

HD1:algo/ を自動作成し、manager.obj と検出したアプリをASCII名で保存する。verified は読み戻し照合済み、unchanged は既存ファイルと一致、absent は任意ファイルが見つからないことを示す。conflict は既存ファイルと相違するため上書きせず中断する。途中まで成功したファイルは残る。ALGO: failed の場合はFDの種類、ファイルの有無・サイズ、HDの空き、使用中のブロックを確認する。版違いや断片化したFDは未検証。取り込み済みのHDDは再配布しないこと。

FDを外し、以下から必要なものを選ぶ。起動するたびに最初の呼び出しでマネージャを先に登録する。同じセッションでは登録済みアプリを再利用する。シェルからの呼び出しにはコマンドを使い、アプリから戻るにはALGOキー（検証環境ではF13）を使う。

    algo calc
    algo editor
    algo calendar
    algo directory

editor は純正ALGOエディタ。slashの edit の常駐化は将来の検討項目。カラーシミュレーションは color.obj の取り込みのみ。シェル待機中のALGOキー起動、任意のアプリ登録、実機動作は未対応または未確認。ファイルの長さと簡易チェックサムは版の取り違えを検出するためのもので、改ざんは防げない。信頼できるシステムFDだけを使う。

## 動作確認と制約

- SDL版で、初回取り込み、同じFDでの再実行、名前衝突時の書き込み停止を確認。FDを外して再起動し、電卓（123を入力）、純正エディタ、カレンダー、ディレクトリ、電卓の順で呼び出した。各回ALGOキーで戻り、最後に ls を実行した。純正エディタの保存や各アプリの全操作は未検証。
- 登録時は物理1Eh、1Fhをマネージャとアプリに使用。純正エディタだけは1Bh～1Dhも使用する。解放は再起動時。電卓が1800hを使用するため呼び出し中は1000h～1CFFhを退避し復元する。アプリから戻るまでは他のプログラムを実行しない。
- 試験用EMMで cp sample emm:trial と cat emm:trial を確認した。HD2～HD4では ls による一覧表示を確認した。
- 配布用HDDは未取り込み状態で保管する。ZIP内の SHA256SUMS で各ファイルを照合できる。ライセンスは LICENSE と LICENSES.md を参照。

## HOSでWindowsフォルダを使う

開発中のSDL版、Windows用FILE補助プログラム、既存IPL・IOCS、Enhanced SASIで検証した。ROM・BASIC・補助プログラムは同梱しない。slash64.hddの複製をHD1起動で使い、共有先には試験用フォルダを指定する。MZ2500_HOST_ROOT と MZ2500_FILE_HELPER は開発版の既存設定を使う。新しいポートやエミュレータ改修は不要。既存HOST:も利用できる。

## 操作

    drvfile
    cd hos:
    ls
    cd sub
    cat msg.txt
    cd ..
    cp raw.obj hd2:plain
    attr -l4000 -x4000 hd2:plain
    cd hd1:

drvfile は読取り専用。Windows側へ新規ファイルを作る場合は HD1: で drvfile -w を実行し、cp sample hos:note や cp bin/ls hos:tool.obj を使う。共有先の権限にも従う。HOS側の属性変更、既存ファイルの上書き、削除、改名、フォルダ作成はサポートしない。Windows側にMZ属性を保存しない。接続前の cd hos: は0083で拒否する。

## 表示と実行

- 1要素は空白・区切り・ワイルドカードを除く印字可能ASCIIで16バイト以内。先頭がドットのもの、漢字、長い名前、65535バイト超のファイルは除外。全体はデバイス名を含め63バイト以内。英字の大小を無視して名前順に並べ、先頭62件を公開する。残り2件は . と .. 。ルートで .. を指定しても外に出ない。表示された綴りで指定する。
- .OBJ は大文字小文字を問わずOBJ。それ以外のファイルはBSD扱い。OBJの末尾16バイトをdrvfileで読み、SDKの EXECUTABLE_FOOTER.INC で判定する。対応slashCMDは6000h、対応slashAPPは4000h、ABIなし・短すぎる・不正は0000h。ロードと実行は同じ値。拡張子だけで実行を許可しない。
- 実行例は hos:cmd.obj hd3: または cd hos: 後の ./cmd.obj hd3: 。4000hアプリは検証後に既存のHOSTローダーに渡す。信頼できるファイルだけ実行する。ABIは安全性を保証しない。

## 再生成と制約

    python install4.py new.hdd
    python install4.py buffer.hdd --profile buffer
    python install4.py disk.hdd --profile disk

標準は640 KiB。1 MiB搭載時だけbuffer（ディスク640 KiB）またはdisk（ディスク1 MiB）を選ぶ。EMMの容量変更は中身を移行しない。初期化は内容退避後に format emm: を使用する。

- HDは64 MiBの4区画で、起動はHD1。今回の組合せ専用。06hは8069バイト。M_FIND=4512h、M_CALL=439Bh のカーネル内部入口とE000h～E1FFhの一時退避を使用。ほかのカーネルと混用しない。大きなフォルダは全件列挙とOBJの末尾照会に時間がかかる。複数同時アクセス、切断復旧、大型アプリ全般、実機・SDは未検証。通常のHD側OBJ作成上限は16 KiB。

## ビルドの補足

同梱バイナリを使う場合はPython 3のみで再生成できる。生成先は新規ファイルを指定する。ソースからの再構築は slash の ff1df24 を元にした専用作業コピーで git apply standalone.patch を実行する。4000hシェルの復帰検査、ヘルプ、EMM管理、attrの変更を含む。通常版への直接適用は避ける。変更後のシェルとカーネル、外部コマンドを同じ版でそろえる。

ZIPのルートで AILZ80ASM を用いて以下の4ファイルを組み立てられる。common.inc は両コマンドの共通処理。リポジトリ版の module.asm はSDKを相対パスで参照し、ZIP版は同階層の同一ファイルを参照する。

    AILZ80ASM -f -i BOOT.ASM -o boot.bin
    AILZ80ASM -f -i module.asm -o fs.bin
    AILZ80ASM -f -i algoinst.asm -o caller/algoinst.obj
    AILZ80ASM -f -i algo.asm -o caller/algo.obj
