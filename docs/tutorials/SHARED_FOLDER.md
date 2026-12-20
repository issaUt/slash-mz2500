# PCの共有フォルダを使う

## 4000h版でHOS:を使う

slash 0.30の4000h独立起動版で、PCの共有フォルダを `HOS:` として開きます。以下はHD1から起動した場合です。FD1から起動した場合は、戻り先を `FD1:` に読み替えます。

### 1. PCで共有先を用意する

対応エミュレータとFILE補助プログラムを設定し、転送用のフォルダを共有先に指定します。開発版SDL環境では `MZ2500_HOST_ROOT` と `MZ2500_FILE_HELPER` を使用します。PCで共有先にASCIIテキストの `note.txt` を置き、音楽も試す場合は `sound` フォルダに変換済みの `BWV846.SMI.BRD` と `TEST.MSQ.OBJ` を用意します。

~~~text
drvfile
ls HOS:
cd HOS:
ls
cat note.txt
cd HD1:
~~~

引数なしの `drvfile` は読み取り専用です。`FILE registered` と `access: read-only` を確認し、`share` がPCで指定したフォルダを指していることを確かめます。共有先を指定して登録する書式は `drvfile -root:folder` です。 [drvfileの設定と診断](../commands/drivers/drvfile.md)

### 2. PC名とMZ属性を確認する

| PC上の名前 | HOS:で指定する名前 | MZ属性 |
| --- | --- | --- |
| `hello.obj` | `hello` | OBJ |
| `source.BTX` | `source` | BTX |
| `memo.txt.BSD` | `memo.txt` | BSD |
| `BWV846.SMI.BRD` | `BWV846.SMI` | BRD |
| `note.txt` | `note.txt` | BSD |

PCから読むときは、末尾の `.OBJ`・`.BTX`・`.BSD`・`.BRD` のうち一致する1個を大小文字を問わず外し、MZ属性にします。それ以外の末尾は名前に残り、属性はBSDです。ディレクトリ名はそのままです。MZからPCへ新規作成するときは、MZ名の末尾に属性を表す大文字の拡張子が1個付きます。例えばBSDの `note.txt` はPCで `note.txt.BSD` になります。PC側で `hello.obj` と `hello.BSD` を同じフォルダに置くとどちらも `hello` になるので、変換後の名前が重ならないようにします。

- 変換後の1要素は印字可能なASCIIで16バイト以内、デバイス名を含むパス全体は63バイト以内です。日本語、空白、区切り文字、ワイルドカードを含む名前や、先頭がドットの名前は一覧の対象外です。
- 一覧は名前の大小文字を区別せずに並べ、対象の先頭62件までを表示します。操作時は表示された綴りを使います。
- BRD以外は65,535バイトまでです。BRDは32バイト単位で最大512KBです。
- OBJのロード・実行アドレスは末尾の形式情報から取得します。対応する `slashCMD` は6000h、`slashAPP` は4000h、情報がなければ0000hです。実行前に出所とアドレスを確認してください。
- 書き込みを許可すると、ファイルやディレクトリを作成できます。[mv](../commands/file/mv.md) でファイル名を変更する場合は、一覧に表示された名前を使います。

### 3. PCから取り込み、別名で返す

権限や共有先を変えるときは、ファイルを閉じてから登録を解除し、必要な設定で再登録します。

HD1の作業先で `NOTE.IN` が未使用であることを確認します。PC側でも `note-copy.BSD` と `listing.BSD` が未使用であることを確認してください。

~~~text
cd HD1:
cp HOS:note.txt NOTE.IN
cat NOTE.IN
drvfile -r
drvfile -w
cp NOTE.IN HOS:note-copy
ls HOS: > HOS:listing
~~~

`-w` は書き込みを要求する指定です。`access: read/write` を確認します。PCの共有フォルダを補助プログラムが書き込める必要があります。PC側に `note-copy.BSD` と `listing.BSD` ができたら、それぞれコピーした本文と一覧が入っていることを確認します。 `ls >` の出力先には新規名を使います。続けて読み取りだけを行う場合は `drvfile -r` で解除し、`drvfile` で再登録します。

### 共有フォルダに作業用ディレクトリを作る

書き込み可能な登録で、共有先に同名のフォルダがないことを確認して試します。

~~~text
mkdir HOS:WORK
cd HOS:
ls
rmdir WORK
cd HD1:
~~~

ディレクトリ名にはファイル属性の拡張子を付けません。Windows版の共有処理では、`cd HOS:WORK` の後に `mkdir SUB` と `rmdir SUB` も使えます。Linux版で下位階層の作成・削除が `9709` になる場合は共有直下で試してください。空でないフォルダは `9715` になり、内容は残ります。

ディレクトリ改名に対応したWindows版・Linux版の共有ヘルパーでは、例えば共有直下で `mv HOS:WORK HOS:ARCHIVE` を実行すると、中身を保ったまま名前を変更できます。上の例で試す場合は `rmdir WORK` の代わりに実行します。別の親への移動、現在地や祖先の改名、同名の上書きはできません。

### 4. 共有フォルダの曲を再生する


**SMIを再生する場合**は、MIDI出力先を用意し、MIDIドライバを登録します。

~~~text
ls HOS:sound/
drvmidi
smimon HOS:sound/BWV846.SMI
~~~

PCの `sound/BWV846.SMI.BRD` は一覧に `BWV846.SMI`、属性 `BRD` として表示されます。演奏中に `Q` で停止し、もう一度 `Q` で終了します。PC名が `BWV846.SMI` のままだとBSD扱いになり、`SMI required` が出ます。PC側で末尾に `.BRD` を付け、一覧で属性を確認します。

**MSQを再生する場合**は、内蔵YM2203用のSOUNDドライバを登録します。MIDIを含むMSQの場合は `drvsnd -m` を使います。

~~~text
drvsnd
sndmon HOS:sound/TEST.MSQ
~~~

PC側のファイル名は `sound/TEST.MSQ.OBJ` です。`S` で停止してから `Q` で画面を閉じます。演奏中に `Q` を押すと、画面を閉じた後も演奏は続きます。

### 複数のエミュレータで同じフォルダを使う

引数なしの `drvfile` で新規登録すると、複数のエミュレータから読み取り専用で利用できます。`drvfile -w` で書き込みを有効にできるのは同時に1台です。書き込み側を交代するときは、先に使っていた側でファイルを閉じ、`drvfile -r` で登録を解除します。設定時に `9A04` が出た場合は、別のエミュレータの起動状況と開いたファイルを確認します。

### 5. 登録解除と使用状態の確認

通常はコマンド終了時にファイルが自動で閉じます。元のドライブに戻ってから登録を解除します。

~~~text
cd HD1:
drvfile -r
~~~

共有先と接続状態は `drvfile --status`、通信は `drvfile --test` で確認します。ファイルの一覧表示には、名前・件数・サイズの制限があります。新規出力には書き込み権限と未使用の名前が必要です。

一覧取得とファイルの読み書きは別々に処理されます。入力が開いたままの場合、`ls` で一覧を表示できても、出力時に `0083`、登録解除時に `9203 Driver busy` が返ることがあります。

コマンド終了後に **`FILE: reading` が残っているときだけ** `drvfile --close` を実行します。再度 `drvfile --status` で `FILE: idle` を確認したら、出力を試し直すか、元のドライブへ戻って `drvfile -r` を実行します。`FILE: writing` や `FILE: pending` では `--close` が解放を拒否します。 `FILE: idle` でも出力に失敗する場合は、権限・同名ファイル・接続を確認します。 [drvfileの復旧手順](../commands/drivers/drvfile.md)

### 既存の起動媒体の更新

入力の自動クローズ修正には互換IOCSとカーネルの両方が必要です。既存媒体をバックアップし、新しい配布版の `sys --update` で更新します。 `Update verified` の後、更新先からIPL RESETで起動し直します。続けて同じ配布版の外部コマンド `bin/drvfile` と `bin/sys` を別途差し替えます。書式と対象媒体、保護されたコマンドの差し替え方法は更新手順を参照してください。 [sysの更新手順](../commands/system/sys.md)

## 6000h版でHOST:を使う

### 最初は読取りだけで試す

PC側で転送専用の共有フォルダに NOTE.TXT を一つ置きます。エミュレータや中継アプリで実際に指定された共有先を確認します。別の環境の share と取り違えないよう、ファイルの長さも控えます。

~~~text
drvfile
drivers
ls HOST:
dump HOST:NOTE.TXT 0 32
~~~

share と access の表示を確認します。HOST: は登録後に使います。PCのドライブ文字を直接入力する必要はありません。一覧に出ないときは `drvfile --status`、`drvfile --test` の順で接続と共有先を確認します。

### 読み込む、編集する、別名で返す

~~~text
cd FD2:
cp -bsd HOST:NOTE.TXT .
cat NOTE.TXT
edit NOTE.TXT
drvfile -r
drvfile -w
cp NOTE.TXT HOST:RETURN.TXT
ls HOST:
drvfile -r
drvfile
~~~

コピー前に両方の宛先が空いていることを確認します。書込み権限は転送時だけ与える運用ができます。PC 側で実際に作成された名前、長さ、改行を調べます。MZ用属性を示す拡張子が付く場合があるため、名前は一覧で確認してください。

### OBJと画像

対応する本体と cp では、識別可能な slash 実行ファイルの情報を取込みの手掛かりにできます。アドレスが不明な従来OBJでは作者の指定を確認します。受信元が6000hロード・6000h開始と明記されている例は `cp -obj -l6000 -x6000 HOST:DEMO.obj .` です。確認後に `./DEMO` を実行します。

画像は `cp -brd HOST:images/DEMO.GRF.BRD .` で取り込み、`ls DEMO.GRF` で型と長さを調べます。大きな画像で読み出しだけ成功しコピーが失敗する場合は、入力・出力とサイズ管理を分け、先の空き、属性、カーネルと drvfile と cp の組合せを確認します。

### 応答がなくなったら

ファイルを開いているプログラムを閉じ、PC 側の結果を先に確認します。`filetx list` で識別子を控え、状態が不明なら同じ書込みを直ちに繰り返さないでください。[filetx](../commands/file/filetx.md) に各操作をまとめています。

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
