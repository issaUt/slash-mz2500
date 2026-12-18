# sndpsst　PSG効果音の状態を照会する

~~~text
sndpsst
~~~

あらかじめ drvsnd を登録します。PSG専用の効果音の状態を調べます。開始直後と停止後を比較すると、音が残っている原因の切分けに使えます。

## 操作例

~~~text
sndpsst
~~~

## 注意点

曲の状態は sndstat で別に確認します。

## 収録先

- 4000h版　`DISK1` の `smusic/sndpsst`（HDDでは `HD1:smusic/sndpsst`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndpsst`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDPSST.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
