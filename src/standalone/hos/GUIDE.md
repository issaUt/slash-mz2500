# HOS: 独立起動4000h版 試験キット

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
- WindowsのDドライブ上で試験。results/origin.png はABI判定とHD2へのコピー、app.png と cmd.png は直接実行、round.png は双方向転送とコピー後の属性変更、ceil.png は上限試験。f01～f64を逆順に作成し、f62読出し成功、f63は00A8、新規作成は0084。既存HOSTとの直接実行比較、ナビゲーション、読取り専用試験はABI自動判定追加前の画像を含む。

## 再生成と制約

    python install4.py new.hdd
    python install4.py buffer.hdd --profile buffer
    python install4.py disk.hdd --profile disk

標準は640 KiB。1 MiB搭載時だけbuffer（ディスク640 KiB）またはdisk（ディスク1 MiB）を選ぶ。EMMの容量変更は中身を移行しない。初期化は内容退避後に format emm: を使用する。

- HDは64 MiBの4区画で、起動はHD1。今回の組合せ専用。06hは7801バイト。M_FIND=4512h、M_CALL=439Bh のカーネル内部入口とE000h～E1FFhの一時退避を使用。ほかのカーネルと混用しない。大きなフォルダは全件列挙とOBJの末尾照会に時間がかかる。複数同時アクセス、切断復旧、大型アプリ全般、実機・SDは未検証。通常のHD側OBJ作成上限は16 KiB。
- slash ff1df24 の専用作業コピーに standalone.patch を適用すると独立版のEMM管理とattr対応ソースが得られる。通常版に直接適用しない。module.asm は同梱のSDK includeを使用し、BOOT.ASM とともにAILZ80ASMでアセンブルする。キット内のバイナリからHDDを再作成する場合はPython 3のみでよい。
