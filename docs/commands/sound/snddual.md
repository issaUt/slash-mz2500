# snddual　音階と効果音を同時に試す

~~~text
snddual
~~~

あらかじめ drvsnd を登録します。コマンド内の音階を曲として読み込み、続けて効果音を開始します。単独再生との聴き比べに使います。

## 操作例

~~~text
snddual
sndstat
~~~

## 注意点

現在の曲を入れ替えるため、残したい演奏がある間は使いません。

## 収録先

- 4000h版　`DISK1` の `smusic/snddual`（HDDでは `HD1:smusic/snddual`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/snddual`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDDUAL.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
