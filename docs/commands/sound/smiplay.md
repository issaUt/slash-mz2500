# smiplay　SMIを順次再生する

~~~text
smiplay [--emm-main / --emm-extra] file.smi
~~~

MIDI出力を用意し、drvmidi の登録状態を確認します。最初はオプションなしで試します。先読み時は一度 EMM に格納し、演奏中の媒体アクセスを減らします。

## 操作例

~~~text
smiplay FD2:smusic/testdata/MONITOR.SMI
~~~

## 注意点

--emm-main は標準側ファイルシステムを上書きします。--emm-extra は1 MiB搭載時に上位384 KiBを上書きします。

## 収録先

- 4000h版　`DISK1` の `smusic/smiplay`（HDDでは `HD1:smusic/smiplay`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/smiplay`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/smi/player/SMIPLAY.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
