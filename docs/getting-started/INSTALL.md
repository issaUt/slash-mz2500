# slash 0.31 — ディスクの準備と起動

0.30 または旧0.31の独立起動版を HD1 でお使いの場合は、[UPDATE031.D88 による更新手順](../commands/system/sys.md)を参照してください。システム更新後、再起動してから更新用FDの `update/` から旧0.31では3本、0.30では22本をコピーします。

BASIC起動版の最終公開は0.29です。独立起動版では引き続き6000h配置の外部コマンド（slashCMD 6・7）を使えます。[旧版からの移行](DIFFERENCES.md)を参照してください。

## 免責事項

本ソフトウェアは現状のまま提供され、動作の保証はありません。使用により生じたデータの消失、破損、その他の損害について、作者は法令で認められる範囲で責任を負いません。

使用前に、ディスクイメージとPCの共有フォルダにある重要なデータをバックアップしてください。

## 4000h版を配布イメージから起動する

**4000h独立起動版は、BASIC-M25なしでFDまたはHDDから起動できます。** 電卓などの[純正ALGOアプリを追加する](../tutorials/ALGO.md)場合、手元のBASIC-M25システムFDを使います。

配布時の外部コマンドと `slashkrn` には誤削除を防ぐためファイル保護を設定しています。`ls` の `OBJ*` は保護中の印です。そのまま実行できます。外部コマンドの更新には [cp -f](../commands/file/cp.md)、保護したファイルの削除には [rm -f](../commands/file/rm.md) を使えます。保護状態の変更は [attr](../commands/file/attr.md) を参照してください。

### 最初に使うディスクを選ぶ

ZIPを展開し、イメージを複製して作業用に使います。初めて試すならFD1だけで起動できます。**配布イメージに `fdisk`、`format`、`sys` を実行する必要はありません。**

エミュレータではMZ-2500モードを選び、手元の `IPL.ROM` と `KANJI.ROM` を指定します。HDD起動にはEnhanced SASI対応環境と `SASI.ROM` も必要です。起動媒体をセットしたらIPL RESETを実行します。配布物に純正ROM、BASIC-M25/S25、純正ALGOは含まれません。[互換IOCSの役割と制限](../hardware/COMPAT_IOCS.md)も参照してください。

Web版では手元のROMと展開済みのイメージを選びます。書き込みを許可し、作業後は「起動設定に戻る」または「終了して保存」で変更を保存してください。大切なファイルは再度開いて保存を確認します。

| ファイル | セット先 | 収録内容 | 初期空き容量 |
|---|---|---|---:|
| `slash64.hdd` | HDD1 | HD1に下の2枚分のツール。HD2～HD4はデータ用 | HD1に13,792 KB |
| `DISK1.d88` | FD1 | 起動システム、ファイル操作、エディタ、音源、ドライバ、ALGO導入用コマンド | 127 KB |
| `DISK2.d88` | FD2 | SLANG、FuzzyBASIC、BBC BASIC、Z80AS、mmlc、ライブラリ、サンプル | 284 KB |

**HDDで始める**　`slash64.hdd` をHDD1に接続し、FDを外してリセットします。`HD1:>` が表示されたら起動完了です。配布HDDは初期化済みです。

**FDで始める**　DISK1をFD1にセットして起動します。`FD1:>` が表示されたら、必要に応じてDISK2をFD2にセットします。

### 起動後に試す

```text
ls
cat sample
ls bin/
```

`hello slash` が表示されればサンプルを読み出せています。ファイル名は一覧どおりの大文字・小文字で入力します。プロンプトの `HD1:>` や `FD1:>` は入力しません。

### コマンドの収録場所

DISK1の `bin/` に基本コマンド、`smusic/` に音源・MIDI用コマンド、DISK2の `bin/` に言語処理系があります。配布HDDではすべてHD1に入っています。起動ドライブの `bin/` と `smusic/` は[標準PATH](../shell/STARTUP.md)に含まれます。FD2の言語処理系は `FD2:bin/zbasic` のように指定します。[基本システムへの転送範囲](../tutorials/MEDIA.md)も参照してください。

### DISK2の言語とサンプル

DISK1から起動し、書き込み可能なDISK2のコピーをFD2に入れます。次の例は作業場所をFD2に移し、SLANGでサンプルをコンパイルして実行します。出力名 `HELLO` が未使用であることを確認します。

```text
cd FD2:
FD2:bin/slang slang/samples/common/HELLO.SL HELLO
./HELLO
```

FuzzyBASICの例です。

```text
cd FD2:
FD2:bin/fuzzy fuzzy/samples/common/HELLO.BAS
```

[BBC BASIC](../languages/BBC.md) は `FD2:bin/zbasic FD2:bbc/SQUARE.BAS` で平方数を表示します。メキシカンハットの描画など[サンプル6本](../languages/BBC.md)を収録しています。[Z80AS](../languages/Z80AS.md) では `z80as/HELLO.AS` から実行ファイルを作れます。

配布HDDでは `FD2:` を `HD1:` に読み替えます。SLANGとFuzzyBASICの説明は `slang/README.TXT` と `fuzzy/README.TXT` にあります。音源・MIDI用のコマンドはDISK1の `smusic/`、mmlcとそのブロックファイルはDISK2の `smusic/`、データはDISK2の `smusic/testdata/` にあります。

### マウス描画デモ MDRAW

DISK2なら `FD2:samples/mdraw`、HDDなら `HD1:samples/mdraw` を実行します。起動時の互換IOCSで実行できます。対応するSDL版では `Mouse: IOCS coordinates` のまま、Ctrl+Enterでマウスを取り込みます。互換IOCSの座標を認識しない版では、Optionから `Mouse: Relative movement` を選んでください。マウス入力だけを調べるには `mtest` を実行します。`Missing IOCS` が表示される場合は [iocsstat](../commands/system/iocsstat.md) で登録先を確認してください。

上部の色見本を左クリックして色を選びます。下の描画領域で左クリックすると、始点からマウスまで仮線が伸びます。もう一度左クリックすると選択色で確定します。右ドラッグで円を描き、左右同時押しで消去します。SPACEで指定を取り消し、QまたはESCで終了します。起動時と終了時にグラフィック画面を消去します。

同梱の実行版はPCでビルド済みです。`samples/MDRAW.SL` はMZ上の元祖SLANG用で、付属の `slang/lib/GRAPH.SL` を使います。書き込み可能なDISK2のコピーで次のようにコンパイルできます。HDDの場合は `FD2:` を `HD1:` に読み替えます。出力名 `draw` は未使用の名前を選んでください。

```text
cd FD2:
FD2:bin/slang samples/MDRAW.SL draw
./draw
```

### やりたいことから探す

- [0.28のHDDから0.30への移行](../tutorials/HDD.md)
- [独立起動版のシステム更新](../commands/system/sys.md) — 既存環境はバックアップしてから更新します。
- 描画機能は起動時に自動で有効になります。

- [純正ALGOを追加する](../tutorials/ALGO.md) — 初回の取り込み、電卓の登録、ALGOキー、起動時の自動登録
- [コマンド一覧](../commands/README.md) — 各コマンドの用途と書式
- [空のD88から起動FDを作る・HDDの起動ドライブを設定する](../tutorials/MEDIA.md) — `fdisk`、`format`、`sys`、`HD5:`～`HD8:`
- [SLASH.RC の書き方](../shell/STARTUP.md) — 新規媒体の初期設定、編集、保存と復旧
- [EMMの設定と状態表示](../tutorials/EMM.md) — `emconf`、`emstat`、再初期化。FD・HDDとも初期値は宣言640 KB、ディスク640 KB
- [PCとのファイル共有](../tutorials/SHARED_FOLDER.md) — HOS:
- [トラブル対処と確認範囲](TROUBLESHOOTING.md)
- 配布ZIPの `contents.csv` に収録ファイル、`slash-0.31/LICENSES.md` に配布条件、`SHA256SUMS` にチェックサムを掲載しています。

起動部分、カーネル、ファイル操作用モジュール、媒体管理コマンドは同じ版でそろえてください。
<!-- end-package-readme -->

## 旧版からの移行

[旧版からの移行とコマンド互換性](DIFFERENCES.md)を参照してください。
