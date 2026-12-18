# SNDMON ユーザーマニュアル

`sndmon` は、SOUNDドライバの演奏状態を表示し、曲の停止や再演奏を操作するslashコマンドです。MSQとMIQ1を扱います。キー表示やレベルメーターはドライバ状態から計算した表示です。

## 起動

```text
sndmon
sndmon FD2:smusic/testdata/SCALE.MSQ
sndmon FD2:smusic/testdata/MIDI_TEST.MIQ
```

引数なしなら、登録済みのSOUNDドライバの状態を開きます。曲を指定するとファイルを読み込んで演奏を始めます。すでに演奏中の場合は、引数なしで起動して `S` で止めてから曲を指定してください。

内蔵音源では先に [drvsnd](../docs/commands/drivers/drvsnd.md) を実行します。YM2203とMIDIを含む混成MSQには `drvsnd -m` が必要です。SMIの再生監視は [SMIMON](SMIMON.md) を参照してください。

| オプション | 動作 |
| --- | --- |
| `-q` | 曲用メモリの確保・解放についての通知を抑える |
| `--vram` | 曲の読み込みにVRAMバッファの使用を許可 |

## 画面操作

| キー | 動作 |
| --- | --- |
| `S` | 演奏を停止 |
| `R` | ロード済みの曲を先頭から再演奏 |
| `Q` / ESC | モニターを閉じてslashに戻る。演奏中の曲は続く |

画面では `PLAYING` / `STOPPED`、チャンネルごとのキーとレベルを確認できます。終了時にも演奏を止めるには先に `S` を押します。

## ファイルとエラー

ファイルを指定する場合は、ワイルドカードを含まない名前を1個入力します。MIQ1の上限は4096バイトです。MSQはドライバが確保できる曲領域に収まるものを選びます。

`driver error` や `sound API 1.15 required` が出る場合はSOUNDドライバの登録と版を確認します。`no safe RAM/GFREE buffer` は曲用の読み込み領域を確保できない場合に表示されます。`invalid MSQ data` / `MIQ1 required` が出る場合はファイル形式を確認してください。

---

[アプリ一覧](README.md) ・ [sndmon の書式](../docs/commands/sound/sndmon.md) ・ [総合目次](../docs/README.md) ・ [トラブル対処](../docs/getting-started/TROUBLESHOOTING.md)
