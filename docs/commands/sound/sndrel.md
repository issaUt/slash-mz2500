# sndrel　読み込んだ曲を解放する

~~~text
sndrel
~~~

あらかじめ drvsnd を登録します。停止を確認した曲の保持を終了します。別の曲の読込み前に容量を空けたい場合に使います。

## 操作例

~~~text
sndstop
sndstat
sndrel
~~~

## 注意点

再演奏には改めて sndplay で曲を読みます。ドライバを外す操作は drvsnd -r です。

## 収録先

- 4000h版　`DISK1` の `smusic/sndrel`（HDDでは `HD1:smusic/sndrel`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndrel`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDREL.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
