# midctl　MIDIの接続先を選び診断する

~~~text
midctl [-l / --status / --test / --reconnect] / midctl [-p:N] [-d:MS] [--outlog / --nolog]
~~~

MIDI出力を用意し、drvmidi の登録状態を確認します。-l で一覧を取得し、表示された番号を -p:N に指定します。-d:MS はミリ秒の遅延指定、--outlog と --nolog は出力ログを制御します。

## 操作例

~~~text
midctl -l
midctl --status
midctl --test
~~~

## 注意点

機器を抜き差ししたら一覧を取り直します。接続が失われたときは --reconnect を試します。

## 収録先

- 4000h版　`DISK1` の `smusic/midctl`（HDDでは `HD1:smusic/midctl`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/midctl`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/midi/MIDCTL.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
