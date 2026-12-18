# sndver　演奏APIの版を確認する

~~~text
sndver
~~~

あらかじめ drvsnd を登録します。常駐側へ版を問い合わせます。新しいコマンドだけを入れ替えたときに、必要な機能があるか調べる手掛かりになります。

## 操作例

~~~text
sndver
~~~

## 注意点

シェル、カーネル、登録コマンドの表示版と API の版は別々に記録します。

## 収録先

- 4000h版　`DISK1` の `smusic/sndver`（HDDでは `HD1:smusic/sndver`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndver`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDVER.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
