# midtest　MIDIの試験出力を行う

~~~text
midtest
~~~

MIDI出力を用意し、drvmidi の登録状態を確認します。出力先を選択したあと、曲ファイルを用意せずに受信機器の反応を確認します。

## 操作例

~~~text
midctl --status
midtest
~~~

## 注意点

音源側の音量とポートを確認します。送信が成功しても発音したかは相手で確認します。

## 収録先

- 4000h版　`DISK1` の `smusic/midtest`（HDDでは `HD1:smusic/midtest`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/midtest`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/drivers/manager/commands/MIDTEST.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
