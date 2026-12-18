# smiscan　SMIの構造を検査する

~~~text
smiscan file.smi
~~~

SMI1形式のストリームを検査します。MIDI出力やdrvmidiの登録は不要です。読込みの失敗と出力機器の問題を分けるのに便利です。

## 操作例

~~~text
smiscan FD2:smusic/testdata/BWV846.SMI
~~~

## 注意点

SMI2形式の `MONITOR.SMI` は検査対象外です。`smimon` で再生を確認してください。検査に成功しても実時間の発音は別途確認が必要です。

## 収録先

- 4000h版　`DISK1` の `smusic/smiscan`（HDDでは `HD1:smusic/smiscan`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/smiscan`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/smi/SMISCAN.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
