# MMLC

MMLCはslash 0.30の4000h独立起動版で、Z-MUSIC v2系のMMLソースからMZ-2500用の共通MSQ v0を作るコマンドです。FM・PSGの曲のほか、MIDI単独や混成の曲にも対応します。

## 配布媒体で試す

DISK2と配布HDDの `smusic/` に、コマンド `mmlc`（OBJ、4000h）と `MMLC.B0` ～ `MMLC.B6`（各8192バイト、BSD）が入っています。移動・更新時は同じビルドの8ファイルをまとめて扱います。既定では現在のディレクトリからバンクを読みます。

DISK1から起動し、書き込み可能なDISK2のコピーをFD2に挿入した場合の例です。 `DEMO.MSQ` は未使用の名前にします。

~~~text
cd FD2:smusic/
./mmlc -m testdata/MIDI_TEST.ZMS DEMO.MSQ
./drvsnd -m
./sndmon DEMO.MSQ
~~~

配布HDDから起動した場合は `cd HD1:smusic/` に読み替えます。コンパイルに成功すると `compiled … bytes / … records` が表示されます。MIDI出力先の設定とMIDI対応のSOUNDドライバが必要です。再生後は `S` で停止し、`Q` でモニターを閉じます。 [再生の操作](SNDMON.md) [SOUNDドライバ](../docs/commands/drivers/drvsnd.md)

## 短い曲を作る

`edit SCALE.ZMS` で次の内容を入力し、BSDテキストとして保存します。保存は `Ctrl-X Ctrl-S`、終了は `Ctrl-X Ctrl-C` です。

~~~text
.comment MIDI scale
(i)
(m1,4096)
(aMIDI1,1)
(t1) t120 o4 l4 c d e f g a b <c
(p)
~~~

`(i)` は初期化、`(m1,4096)` は論理トラック1の確保、`(aMIDI1,1)` はMIDIチャンネル1への割当てです。`(t1)` が本文の開始で、`t120` はテンポ、`o4` はオクターブ、`l4` は既定の四分音符、`<` は1オクターブ上げる指定です。`(p)` で曲を閉じます。

~~~text
./mmlc -m -l SCALE.ZMS SCALE-NEW.MSQ
./sndmon SCALE-NEW.MSQ
~~~

MIDI対応のSOUNDドライバが登録済みなら、MIDIチャンネル1でドから1オクターブ上のドまで鳴ります。四分音符8個なので、MIDIの長さ表示は `8 Q` が目安です。 [EDITの操作](EDIT.md) [MMLガイド](https://github.com/issaUt/mml-mz2500/blob/main/docs/MML.md)

## 書式とオプション

~~~text
mmlc [-b prefix] [-m] [-l] [-v] [--drum-order 1:2:3] 入力.zms 出力.msq
~~~

| 指定 | 動作 |
| --- | --- |
| `-b prefix` | バンクの共通パス。 `-b HD1:smusic/MMLC` なら `HD1:smusic/MMLC.B0` ～ `.B6` を読む |
| `-m` | MIDI単独またはYM2203／MIDI混成をコンパイル。省略時はYM2203／PSG向け |
| `-l` / `--track-lengths` | 通常コンパイルはトラック別の長さ、`-m` ではMIDI全体の長さと更新回数を表示。48カウントが四分音符1個 |
| `-v` | 旧版との互換指定。現行版は省略してもデータ用VRAMを優先する |
| `--drum-order 3:1` | PSG-Bを共有する打楽器トラックで3、1、残りの番号順に優先。省略時は番号順。MIDIには適用しない |

入力と出力は明示し、ワイルドカードは使いません。既存の出力には上書きしないため、別名を指定します。いずれの音源向けも出力は共通MSQ v0です。同梱の `MIDI_TEST.MIQ` は別形式の再生用データです。複数トラックの曲全体ループでは境界をそろえます。 [MSQ v0の仕様](https://github.com/issaUt/mml-mz2500/blob/main/docs/MSQ_V0.md)

## メモリと実行時の注意

本体は44KB＋16バイトのフッターで、起動にはアプリ用の主RAMが8KB×6ページ必要です。そのうち2ページを切替コードの実行に使い、空きがあれば最大2ページを実行キャッシュとして追加します。外部7バンクの保存イメージと入力・出力・中間データはVRAMを優先し、足りなければ主RAMを使用します。処理できる曲の規模は空きページとデータ量によって変わります。

**シェルの `--vram` によるアプリ配置は使用できません。** MMLCの命令は主RAMで実行します。旧互換の `mmlc -v` とは別の指定です。VRAMを使うため、残しておきたいグラフィック画面がある場合は先に退避します。

`block load error` はカレントディレクトリ、`-b` の指定、同じビルドのバンク7個を確認します。`mmlc: error … at 行:桁` は表示位置の構文や音色・トラック設定を確認します。メモリ不足では不要な常駐処理を終了し、空きページを確認します。MIDI中間イベントは1024件までで、曲によっては先にメモリや出力容量の上限に達します。 [メモリ方針](https://github.com/issaUt/mml-mz2500/blob/main/docs/MMLC_MEMORY_POLICY.md)

## PC上のRuby版との違い

Ruby版はPCでZMSの検証、共通MSQの生成、標準MIDIファイルへの変換や試聴に使えます。MMLCはMZ-2500上でMSQを生成します。同一MIDIチャンネルへのトラック割当てとPSG-Bの `--drum-order` は両方で利用できます。

Ruby版の `/* ... */` はMMLCで使えません。共通の原稿では行頭の `.comment` または `/` の行コメントを使います。Ruby版の旧 `--drum-priority` はMMLCのオプションではありません。ガイドに載るSysExの書式はPC側のMIDI用で、共通MSQへのSysEx追加は未対応です。Ruby版の検査後も、実際に使うMMLCでコンパイルを確認してください。 [Ruby CLI](https://github.com/issaUt/mml-mz2500/blob/main/docs/CLI.md) [対応構文とコメント](https://github.com/issaUt/mml-mz2500/blob/main/docs/MML.md)

---

[アプリケーション別マニュアル](README.md) ・ [コマンド一覧](../docs/commands/README.md)
