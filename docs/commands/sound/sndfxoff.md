# sndfxoff　効果音の演奏を止める

~~~text
sndfxoff
~~~

あらかじめ drvsnd を登録します。効果音の再生を中断します。曲を伴う試験では曲側が続くかも確認します。

## 操作例

~~~text
sndfx
sndfxoff
~~~

## 注意点

短い音は入力前に終了していることがあります。PSGの直接効果音には sndpsoff を使います。

## 収録先

- 4000h版　`DISK1` の `smusic/sndfxoff`（HDDでは `HD1:smusic/sndfxoff`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndfxoff`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDFXOFF.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
