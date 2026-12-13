# コマンド一覧

名前を選ぶと、書式・例・注意点を読めます。角括弧は省略できる部分です。選択肢の区切りの / は入力しません。パス内の / はそのまま入力します。例に出てくるファイル名、サイズ、アドレスは自分のデータに合わせてください。

**収録欄**　起動は4000h版の最小構成、追加は別途用意する外部コマンド、6000はFD1用データディスク候補への収録を示します。収録は実行の保証ではありません。内蔵命令には別ファイルがありません。

[args](system/args.md)　[attr](file/attr.md)　[cat](file/cat.md)　[cd](internal/cd.md)　[cgen](internal/cgen.md)　[cls](internal/cls.md)　[cp](file/cp.md)　[date](system/date.md)　[df](file/df.md)　[drivers](system/drivers.md)　[drvfile](drivers/drvfile.md)　[drvman](drivers/drvman.md)　[drvmidi](drivers/drvmidi.md)　[drvsnd](drivers/drvsnd.md)　[dump](file/dump.md)　[edit](editor/edit.md)　[editor](editor/editor.md)　[emconf](drivers/emconf.md)　[emreset](drivers/emreset.md)　[emstat](drivers/emstat.md)　[error](system/error.md)　[exit](internal/exit.md)　[filetx](file/filetx.md)　[format](system/format.md)　[fuzzy](languages/fuzzy.md)　[gcls](graphics/gcls.md)　[grload](graphics/grload.md)　[help](internal/help.md)　[history](internal/history.md)　[initcrt](graphics/initcrt.md)　[kmode](graphics/kmode.md)　[less](file/less.md)　[ls](file/ls.md)　[mem](system/mem.md)　[midctl](sound/midctl.md)　[midplay](sound/midplay.md)　[midstop](sound/midstop.md)　[midtest](sound/midtest.md)　[mkdir](file/mkdir.md)　[mv](file/mv.md)　[path](internal/path.md)　[pwd](internal/pwd.md)　[rc](internal/rc.md)　[rm](file/rm.md)　[rmdir](file/rmdir.md)　[run](internal/run.md)　[run40](internal/run40.md)　[scroll](graphics/scroll.md)　[set](internal/set.md)　[sl](system/sl.md)　[slang](languages/slang.md)　[smimon](sound/smimon.md)　[smiplay](sound/smiplay.md)　[smiscan](sound/smiscan.md)　[snddual](sound/snddual.md)　[sndfx](sound/sndfx.md)　[sndfxoff](sound/sndfxoff.md)　[sndmon](sound/sndmon.md)　[sndnois](sound/sndnois.md)　[sndplay](sound/sndplay.md)　[sndpsg](sound/sndpsg.md)　[sndpsoff](sound/sndpsoff.md)　[sndpsst](sound/sndpsst.md)　[sndrel](sound/sndrel.md)　[sndrepl](sound/sndrepl.md)　[sndstat](sound/sndstat.md)　[sndstop](sound/sndstop.md)　[sndver](sound/sndver.md)　[sys](system/sys.md)　[term](serial/term.md)　[time](system/time.md)　[tree](file/tree.md)　[width](internal/width.md)　[xrecv](serial/xrecv.md)　[xsend](serial/xsend.md)　[yrecv](serial/yrecv.md)　[ysend](serial/ysend.md)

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
|[ls](file/ls.md)|一覧と属性を確認する|起動・6000|
|[cat](file/cat.md)|テキストを続けて表示する|追加・6000|
|[less](file/less.md)|テキストを前後に読む|追加・6000|
|[cp](file/cp.md)|ファイルを複製する|起動・6000|
|[mv](file/mv.md)|名前や配置を変更する|追加・6000|
|[rm](file/rm.md)|ファイルを削除する|起動・6000|
|[mkdir](file/mkdir.md)|作業用ディレクトリを作る|追加・6000|
|[rmdir](file/rmdir.md)|空のディレクトリを削除する|追加・6000|
|[tree](file/tree.md)|階層を見渡す|追加・6000|
|[attr](file/attr.md)|属性とアドレスを調整する|追加・6000|
|[df](file/df.md)|ディスクの空きを調べる|追加・6000|
|[dump](file/dump.md)|ファイルやメモリを16進表示する|追加・6000|
|[filetx](file/filetx.md)|HOST の書込み状態を調べる|追加・6000|

## システムと診断

|名前|用途|収録・対象|
|---|---|---|
|[args](system/args.md)|引数の区切りを調べる|追加・6000|
|[mem](system/mem.md)|物理ブロックの割当てを調べる|追加・6000|
|[drivers](system/drivers.md)|登録中のサービスを確認する|追加・6000|
|[error](system/error.md)|メッセージ表から説明を引く|起動・6000|
|[date](system/date.md)|日付を照会・設定する|追加・6000|
|[time](system/time.md)|時計を照会・設定する|追加・6000|
|[format](system/format.md)|FDまたは標準EMMを論理初期化する|追加・6000|
|[sys](system/sys.md)|導入済みHDDの起動部分を更新する|起動|
|[sl](system/sl.md)|列車のアニメーションを表示する|追加・6000|

## 編集

|名前|用途|収録・対象|
|---|---|---|
|[edit](editor/edit.md)|テキストを編集する|追加・6000|
|[editor](editor/editor.md)|ALGOのエディタを呼び出す|追加・6000|

## 画面と画像

|名前|用途|収録・対象|
|---|---|---|
|[gcls](graphics/gcls.md)|グラフィック面を消去する|追加・6000|
|[grload](graphics/grload.md)|GRFや旧画像を表示する|追加・6000|
|[initcrt](graphics/initcrt.md)|文字・画像のモードを設定する|追加・6000|
|[kmode](graphics/kmode.md)|漢字表示のモードを選ぶ|追加・6000|
|[scroll](graphics/scroll.md)|文字スクロールを設定する|追加・6000|

## 通信

|名前|用途|収録・対象|
|---|---|---|
|[term](serial/term.md)|簡易端末で双方向を確認する|追加・6000|
|[xrecv](serial/xrecv.md)|XMODEMで一件受け取る|追加・6000|
|[xsend](serial/xsend.md)|XMODEMで一件送る|追加・6000|
|[yrecv](serial/yrecv.md)|YMODEMで連続受信する|追加・6000|
|[ysend](serial/ysend.md)|複数ファイルをYMODEMで送る|追加・6000|

## 言語処理系

|名前|用途|収録・対象|
|---|---|---|
|[slang](languages/slang.md)|MZ上でSLANGをコンパイルする|追加|
|[fuzzy](languages/fuzzy.md)|FuzzyBASICの対話環境を開く|追加|

## 常駐機能と拡張メモリ

|名前|用途|収録・対象|
|---|---|---|
|[drvman](drivers/drvman.md)|管理機構とEMM設定を確認する|追加・6000|
|[drvfile](drivers/drvfile.md)|PCの共有フォルダを接続する|追加・6000|
|[drvsnd](drivers/drvsnd.md)|内蔵音源の演奏サービスを登録する|追加・6000|
|[drvmidi](drivers/drvmidi.md)|MIDI出力サービスを登録する|追加・6000|
|[emstat](drivers/emstat.md)|EMMの宣言容量と使用状況を調べる|追加・6000|
|[emconf](drivers/emconf.md)|利用するEMM容量を宣言する|追加・6000|
|[emreset](drivers/emreset.md)|EMMの利用記録を無効にする|追加・6000|

## 音楽・効果音・MIDI

|名前|用途|収録・対象|
|---|---|---|
|[sndplay](sound/sndplay.md)|曲を読み込み再生を始める|追加・6000|
|[sndmon](sound/sndmon.md)|曲を演奏し状態を画面で追う|追加・6000|
|[sndstat](sound/sndstat.md)|曲の再生状態を調べる|追加・6000|
|[sndstop](sound/sndstop.md)|曲を停止する|追加・6000|
|[sndrel](sound/sndrel.md)|読み込んだ曲を解放する|追加・6000|
|[sndrepl](sound/sndrepl.md)|保持中の曲を再演奏する|追加・6000|
|[sndver](sound/sndver.md)|演奏APIの版を確認する|追加・6000|
|[snddual](sound/snddual.md)|音階と効果音を同時に試す|追加・6000|
|[sndfx](sound/sndfx.md)|内蔵効果音を試す|追加・6000|
|[sndfxoff](sound/sndfxoff.md)|効果音の演奏を止める|追加・6000|
|[sndpsg](sound/sndpsg.md)|PSGの単音を試す|追加・6000|
|[sndnois](sound/sndnois.md)|PSGのノイズを試す|追加・6000|
|[sndpsoff](sound/sndpsoff.md)|PSG効果音を停止する|追加・6000|
|[sndpsst](sound/sndpsst.md)|PSG効果音の状態を照会する|追加・6000|
|[midctl](sound/midctl.md)|MIDIの接続先を選び診断する|追加・6000|
|[midtest](sound/midtest.md)|MIDIの試験出力を行う|追加・6000|
|[midplay](sound/midplay.md)|MIQを再生する|追加・6000|
|[midstop](sound/midstop.md)|MIDI演奏を停止する|追加・6000|
|[smiscan](sound/smiscan.md)|SMIの構造を検査する|追加・6000|
|[smiplay](sound/smiplay.md)|SMIを順次再生する|追加・6000|
|[smimon](sound/smimon.md)|SMIの再生をモニターする|追加・6000|

---

[総合目次](../README.md) ・ [コマンド一覧](README.md) ・ [困ったとき](../FAQ.md)
