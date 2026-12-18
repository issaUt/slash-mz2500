# コマンド一覧

## 4000h 独立起動版

[ALGOの追加](../tutorials/ALGO.md) ・ [起動メディアの作成](../tutorials/MEDIA.md) ・ [EMMの設定](../tutorials/EMM.md) ・ [PCとの共有](../tutorials/SHARED_FOLDER.md)

## コマンド別リファレンス

名前を選ぶと、書式・例・注意点を読めます。角括弧は省略できる部分です。選択肢の区切りの / は入力しません。パス内の / はそのまま入力します。例に出てくるファイル名、サイズ、アドレスは自分のデータに合わせてください。

収録欄には4000h版のディスクとディレクトリを示します。配布HDDでは同じディレクトリを HD1: に収録しています。「基本」は `sys` で新規導入するコマンドです。「6000h版あり」は BASIC_SLASH.D88 にも収録していることを示します。シェル内蔵の命令に別ファイルはありません。

[algo](system/algo.md)　[algoinst](system/algoinst.md)　[iocsstat](system/iocsstat.md)　[args](system/args.md)　[attr](file/attr.md)　[cat](file/cat.md)　[cd](internal/cd.md)　[cgen](internal/cgen.md)　[cls](internal/cls.md)　[cp](file/cp.md)　[date](system/date.md)　[df](file/df.md)　[drivers](system/drivers.md)　[drvfile](drivers/drvfile.md)　[drvman](drivers/drvman.md)　[drvmidi](drivers/drvmidi.md)　[drvsnd](drivers/drvsnd.md)　[dump](file/dump.md)　[edit](editor/edit.md)　[editor](editor/editor.md)　[emconf](drivers/emconf.md)　[emreset](drivers/emreset.md)　[emstat](drivers/emstat.md)　[error](system/error.md)　[exit](internal/exit.md)　[fdisk](system/fdisk.md)　[filetx](file/filetx.md)　[format](system/format.md)　[fuzzy](languages/fuzzy.md)　[gcls](graphics/gcls.md)　[grload](graphics/grload.md)　[help](internal/help.md)　[history](internal/history.md)　[initcrt](graphics/initcrt.md)　[kmode](graphics/kmode.md)　[less](file/less.md)　[ls](file/ls.md)　[mem](system/mem.md)　[midctl](sound/midctl.md)　[midplay](sound/midplay.md)　[midstop](sound/midstop.md)　[midtest](sound/midtest.md)　[mkdir](file/mkdir.md)　[mv](file/mv.md)　[path](internal/path.md)　[pwd](internal/pwd.md)　[rc](internal/rc.md)　[rm](file/rm.md)　[rmdir](file/rmdir.md)　[run](internal/run.md)　[run40](internal/run40.md)　[scroll](graphics/scroll.md)　[set](internal/set.md)　[sl](system/sl.md)　[slang](languages/slang.md)　[smimon](sound/smimon.md)　[smiplay](sound/smiplay.md)　[smiscan](sound/smiscan.md)　[snddual](sound/snddual.md)　[sndfx](sound/sndfx.md)　[sndfxoff](sound/sndfxoff.md)　[sndmon](sound/sndmon.md)　[sndnois](sound/sndnois.md)　[sndplay](sound/sndplay.md)　[sndpsg](sound/sndpsg.md)　[sndpsoff](sound/sndpsoff.md)　[sndpsst](sound/sndpsst.md)　[sndrel](sound/sndrel.md)　[sndrepl](sound/sndrepl.md)　[sndstat](sound/sndstat.md)　[sndstop](sound/sndstop.md)　[sndver](sound/sndver.md)　[sys](system/sys.md)　[term](serial/term.md)　[time](system/time.md)　[tree](file/tree.md)　[width](internal/width.md)　[xrecv](serial/xrecv.md)　[xsend](serial/xsend.md)　[yrecv](serial/yrecv.md)　[ysend](serial/ysend.md)

## シェル内蔵

|名前|用途|収録・対象|
|---|---|---|
|[help](internal/help.md)|内蔵コマンドを確認する|両版|
|[history](internal/history.md)|入力履歴を読む|両版（6000hは拡張入力時）|
|[exit](internal/exit.md)|呼出元へ戻る|両版|
|[cls](internal/cls.md)|文字画面を消す|両版|
|[width](internal/width.md)|文字の横幅を選ぶ|両版|
|[cgen](internal/cgen.md)|文字生成の設定を切り替える|両版|
|[set](internal/set.md)|変数を確認・設定する|両版|
|[path](internal/path.md)|外部コマンドの探索先を指定する|両版|
|[pwd](internal/pwd.md)|作業場所を表示する|両版|
|[cd](internal/cd.md)|作業ドライブやディレクトリを移る|両版|
|[rc](internal/rc.md)|設定行を再読込みする|4000h|
|[run](internal/run.md)|従来形式のプログラムを起動する|4000h|
|[run40](internal/run40.md)|4000h用の実行経路を使う|4000h|

## ファイルとディレクトリ

|名前|用途|収録・対象|
|---|---|---|
|[ls](file/ls.md)|一覧と属性を確認する|DISK1/bin・基本・6000h版あり|
|[cat](file/cat.md)|テキストを続けて表示する|DISK1/bin・基本・6000h版あり|
|[less](file/less.md)|テキストを前後に読む|DISK1/bin・6000h版あり|
|[cp](file/cp.md)|ファイルを複製する|DISK1/bin・基本・6000h版あり|
|[mv](file/mv.md)|名前や配置を変更する|DISK1/bin・基本・6000h版あり|
|[rm](file/rm.md)|ファイルを削除する|DISK1/bin・基本・6000h版あり|
|[mkdir](file/mkdir.md)|作業用ディレクトリを作る|DISK1/bin・基本・6000h版あり|
|[rmdir](file/rmdir.md)|空のディレクトリを削除する|DISK1/bin・基本・6000h版あり|
|[tree](file/tree.md)|階層を見渡す|DISK1/bin・6000h版あり|
|[attr](file/attr.md)|ファイルの保護・種類・アドレスを確認、変更する|DISK1/bin・基本・6000h版あり|
|[df](file/df.md)|ディスクの空きを調べる|DISK1/bin・6000h版あり|
|[dump](file/dump.md)|ファイルやメモリを16進表示する|DISK1/bin・6000h版あり|
|[filetx](file/filetx.md)|HOST の書込み状態を調べる|DISK1/bin・6000h版あり|

## システムと診断

|名前|用途|収録・対象|
|---|---|---|
|[args](system/args.md)|引数の区切りを調べる|DISK1/bin・6000h版あり|
|[mem](system/mem.md)|物理ブロックの割当てを調べる|DISK1/bin・6000h版あり|
|[drivers](system/drivers.md)|登録中のサービスを確認する|DISK1/bin・6000h版あり|
|[error](system/error.md)|メッセージ表から説明を引く|DISK1/bin・6000h版あり|
|[date](system/date.md)|日付を照会・設定する|DISK1/bin・6000h版あり|
|[time](system/time.md)|時計を照会・設定する|DISK1/bin・6000h版あり|
|[algoinst](system/algoinst.md)|純正FDからALGOを取り込む|DISK1/bin・基本|
|[iocsstat](system/iocsstat.md)|IOCSの登録先を確認する|DISK1/bin|
|[algo](system/algo.md)|アプリを登録する|DISK1/bin・基本|
|[fdisk](system/fdisk.md)|HDDの区画を表示・追加する（最大4区画）|DISK1/bin・基本|
|[format](system/format.md)|FD・HDD区画・EMMを初期化する|DISK1/bin・基本・6000h版あり|
|[sys](system/sys.md)|起動メディアの新規作成・システム更新|DISK1/bin・基本|
|[sl](system/sl.md)|列車のアニメーションを表示する|DISK1/bin・6000h版あり|

## 編集

|名前|用途|収録・対象|
|---|---|---|
|[edit](editor/edit.md)|テキストを編集する|DISK1/bin・6000h版あり|
|[editor](editor/editor.md)|ALGOのエディタを呼び出す|DISK1/bin・6000h版あり|

## 画面と画像

|名前|用途|収録・対象|
|---|---|---|
|[gcls](graphics/gcls.md)|グラフィック面を消去する|DISK1/bin・6000h版あり|
|[grload](graphics/grload.md)|GRFや旧画像を表示する|DISK1/bin・6000h版あり|
|[initcrt](graphics/initcrt.md)|文字・画像のモードを設定する|DISK1/bin・6000h版あり|
|[kmode](graphics/kmode.md)|漢字表示のモードを選ぶ|DISK1/bin・6000h版あり|
|[scroll](graphics/scroll.md)|文字スクロールを設定する|DISK1/bin・6000h版あり|

## 通信

|名前|用途|収録・対象|
|---|---|---|
|[term](serial/term.md)|簡易端末で双方向を確認する|DISK1/bin・6000h版あり|
|[xrecv](serial/xrecv.md)|XMODEMで一件受け取る|DISK1/bin・6000h版あり|
|[xsend](serial/xsend.md)|XMODEMで一件送る|DISK1/bin・6000h版あり|
|[yrecv](serial/yrecv.md)|YMODEMで連続受信する|DISK1/bin・6000h版あり|
|[ysend](serial/ysend.md)|複数ファイルをYMODEMで送る|DISK1/bin・6000h版あり|

## 言語処理系

|名前|用途|収録・対象|
|---|---|---|
|[slang](languages/slang.md)|MZ上でSLANGをコンパイルする|DISK2/bin|
|[fuzzy](languages/fuzzy.md)|FuzzyBASICの対話環境を開く|DISK2/bin|
|[zbasic](../languages/BBC.md)|BBC BASICを起動する|DISK2/bin|
|[z80as](../languages/Z80AS.md)|Z80のソースをアセンブルする|DISK2/bin|
|[mmlc](../../manuals/MMLC.md)|MMLを演奏データに変換する|DISK2/smusic|

## 常駐機能と拡張メモリ

|名前|用途|収録・対象|
|---|---|---|
|[drvman](drivers/drvman.md)|管理機構とEMM設定を確認する|DISK1/bin・6000h版あり|
|[drvfile](drivers/drvfile.md)|PCの共有フォルダを接続する|DISK1/bin・基本・6000h版あり|
|[drvsnd](drivers/drvsnd.md)|内蔵音源の演奏サービスを登録する|DISK1/smusic・6000h版あり|
|[drvmidi](drivers/drvmidi.md)|MIDI出力サービスを登録する|DISK1/smusic・6000h版あり|
|[emstat](drivers/emstat.md)|EMMの宣言容量・ディスク容量・上位領域を確認する|DISK1/bin・基本・6000h版あり|
|[emconf](drivers/emconf.md)|EMMの宣言容量とディスク容量を設定する|DISK1/bin・基本・6000h版あり|
|[emreset](drivers/emreset.md)|EMMの利用記録を無効にする|DISK1/bin・6000h版あり|

## 音楽・効果音・MIDI

|名前|用途|収録・対象|
|---|---|---|
|[sndplay](sound/sndplay.md)|曲を読み込み再生を始める|DISK1/smusic・6000h版あり|
|[sndmon](sound/sndmon.md)|曲を演奏し状態を画面で追う|DISK1/smusic・6000h版あり|
|[sndstat](sound/sndstat.md)|曲の再生状態を調べる|DISK1/smusic・6000h版あり|
|[sndstop](sound/sndstop.md)|曲を停止する|DISK1/smusic・6000h版あり|
|[sndrel](sound/sndrel.md)|読み込んだ曲を解放する|DISK1/smusic・6000h版あり|
|[sndrepl](sound/sndrepl.md)|保持中の曲を再演奏する|DISK1/smusic・6000h版あり|
|[sndver](sound/sndver.md)|演奏APIの版を確認する|DISK1/smusic・6000h版あり|
|[snddual](sound/snddual.md)|音階と効果音を同時に試す|DISK1/smusic・6000h版あり|
|[sndfx](sound/sndfx.md)|内蔵効果音を試す|DISK1/smusic・6000h版あり|
|[sndfxoff](sound/sndfxoff.md)|効果音の演奏を止める|DISK1/smusic・6000h版あり|
|[sndpsg](sound/sndpsg.md)|PSGの単音を試す|DISK1/smusic・6000h版あり|
|[sndnois](sound/sndnois.md)|PSGのノイズを試す|DISK1/smusic・6000h版あり|
|[sndpsoff](sound/sndpsoff.md)|PSG効果音を停止する|DISK1/smusic・6000h版あり|
|[sndpsst](sound/sndpsst.md)|PSG効果音の状態を照会する|DISK1/smusic・6000h版あり|
|[midctl](sound/midctl.md)|MIDIの接続先を選び診断する|DISK1/smusic・6000h版あり|
|[midtest](sound/midtest.md)|MIDIの試験出力を行う|DISK1/smusic・6000h版あり|
|[midplay](sound/midplay.md)|MIQを再生する|DISK1/smusic・6000h版あり|
|[midstop](sound/midstop.md)|MIDI演奏を停止する|DISK1/smusic・6000h版あり|
|[smiscan](sound/smiscan.md)|SMIの構造を検査する|DISK1/smusic・6000h版あり|
|[smiplay](sound/smiplay.md)|SMIを順次再生する|DISK1/smusic・6000h版あり|
|[smimon](sound/smimon.md)|SMIの再生をモニターする|DISK1/smusic・6000h版あり|

---

[総合目次](../README.md) ・ [コマンド一覧](README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
