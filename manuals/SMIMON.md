# SMIMON ユーザーマニュアル

`smimon` は、SMIに変換したMIDI演奏データを前景再生し、チャンネルの活動を画面で確認するslashコマンドです。表示されるレベルはMIDIイベントから計算した目安です。あらかじめ [drvmidi](../docs/commands/drivers/drvmidi.md) を登録し、MIDIの出力先を設定してください。

## 起動

```text
smimon FD2:smusic/testdata/MONITOR.SMI
smimon -s FD2:smusic/testdata/MONITOR.SMI
smimon HOS:sound/BWV846.SMI
smimon HOST:music/SONG.SMI
```

4000h版の `HOS:` から再生する場合、PC側のファイル名を `sound/BWV846.SMI.BRD` とします。`ls HOS:sound/` で `BWV846.SMI` の種類が `BRD` と表示されることを確認します。末尾の `.BRD` がないと `BSD` として扱われ、`SMI required` が表示されます。再生を途中で止めたときも、操作待ちから終了すると入力を閉じます。

ファイル名は1個、63バイトまでです。HOST:から直接再生するには、共通FILE対応の配布一式と、アクセス先の設定が必要です。SMIに変換済みのデータを指定してください。MIQを再生監視する場合は [SNDMON](SNDMON.md) を使います。

| オプション | 動作 |
| --- | --- |
| `-d` / `--detail` | 詳細表示。既定値 |
| `-s` / `--simple` | 簡易表示 |
| `-emmex` / `--emm-extra` / `--emmex` | 1MB EMMの拡張領域A0000h～FFFFFhへ先読み。主領域640KBは保持 |
| `-emm` / `--emm-main` / `--emm` | EMMの主領域00000h～9FFFFhへ先読み。入力はFD/HDに限定 |

**`-emm` はEMMの主領域にあるファイルシステムを上書きします。** 主領域を保持して先読みする場合は、1MB EMMで `-emmex` を使ってください。オプションを省くと入力を順次読み込みます。先読みでは読み込みと検証が終わってから再生し、再生中は入力ファイルを読み直す必要がありません。

## 再生中と停止後の操作

| キー | 動作 |
| --- | --- |
| `Q` / ESC / Ctrl-C | 再生中は停止。停止後の操作待ちでは終了 |
| `R` / Enter | 停止後に曲の先頭から再生 |

停止すると画面に再生し直すか終了するかの案内が出ます。通常の入力経路では再生し直すとファイルを開き直します。EMMから再生している場合は先読み済みのデータを再利用します。

`MIDI driver error` の場合はドライバの登録状態を確認します。`SMI required` は入力形式が違う場合に表示されます。`EMM load error` や `EMM validation error` の場合は、EMMの構成と空き領域、入力ファイルを確認してください。

---

[アプリ一覧](README.md) ・ [smimon の書式](../docs/commands/sound/smimon.md) ・ [総合目次](../docs/README.md) ・ [トラブル対処](../docs/getting-started/TROUBLESHOOTING.md)
