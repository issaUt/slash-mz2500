# sndmon　曲を演奏し状態を画面で追う

~~~text
sndmon [-q] [--vram] [file.msq/file.miq]
~~~

あらかじめ drvsnd を登録します。動作確認には短い音階を選び、表示と発音を比べます。-q で付随表示を抑え、--vram で対応する作業領域の使用を許可します。

[SNDMON 詳細マニュアル](../../../manuals/SNDMON.md)

## 操作例

~~~text
sndmon FD2:smusic/testdata/SCALE.MSQ
~~~

## 注意点

Sound API 1.15 以上が必要です。MIQ1 読込みは4096バイトまでです。復帰後は sndstat で状態を確認します。

## 収録先

- 4000h版　`DISK1` の `smusic/sndmon`（HDDでは `HD1:smusic/sndmon`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndmon`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/smusic/player/SNDMON.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
