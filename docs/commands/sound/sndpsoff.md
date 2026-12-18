# sndpsoff　PSG効果音を停止する

~~~text
sndpsoff
~~~

あらかじめ drvsnd を登録します。トーンまたはノイズの効果音を止め、状態を読み直します。

## 操作例

~~~text
sndpsoff
sndpsst
~~~

## 注意点

BGM全体の停止には sndstop を使います。

## 収録先

- 4000h版　`DISK1` の `smusic/sndpsoff`（HDDでは `HD1:smusic/sndpsoff`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndpsoff`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDPSOFF.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
