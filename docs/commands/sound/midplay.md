# midplay　MIQを再生する

~~~text
midplay file.miq
~~~

MIDI出力を用意し、drvmidi の登録状態を確認します。短いMIDIデータの再生試験に使います。事前に接続先の試験出力を確認します。

## 操作例

~~~text
midplay FD2:smusic/testdata/MIDI_TEST.MIQ
~~~

## 注意点

SMI や一般の .mid をリネームしても形式が一致しません。

## 収録先

- 4000h版　`DISK1` の `smusic/midplay`（HDDでは `HD1:smusic/midplay`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/midplay`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/midi/MIDPLAY.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
