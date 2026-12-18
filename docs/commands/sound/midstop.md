# midstop　MIDI演奏を停止する

~~~text
midstop
~~~

MIDI出力を用意し、drvmidi の登録状態を確認します。midplay による再生を止めます。停止後に出力先の変更や登録解除を行います。

## 操作例

~~~text
midstop
~~~

## 注意点

相手機器で音が残る場合は接続断や出力ポートの変更を確認します。

## 収録先

- 4000h版　`DISK1` の `smusic/midstop`（HDDでは `HD1:smusic/midstop`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/midstop`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/midi/MIDSTOP.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
