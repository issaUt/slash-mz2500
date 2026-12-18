# sndstop　曲を停止する

~~~text
sndstop
~~~

あらかじめ drvsnd を登録します。ループ曲を止めるときに使います。次の曲へ移る前に停止を確認できます。

## 操作例

~~~text
sndstop
sndstat
~~~

## 注意点

停止直後に使用中なら状態を読み直します。保持データの解放は sndrel です。

## 収録先

- 4000h版　`DISK1` の `smusic/sndstop`（HDDでは `HD1:smusic/sndstop`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndstop`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDSTOP.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
