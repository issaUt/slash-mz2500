# sndstat　曲の再生状態を調べる

~~~text
sndstat
~~~

あらかじめ drvsnd を登録します。再生開始直後と曲の終了後に値を比較します。基本の再生中は0001、停止時は0000です。

## 操作例

~~~text
sndplay
sndstat
~~~

## 注意点

状態照会に失敗したときは drivers と sndver を確認します。失敗時の値を停止と取り違えないでください。

## 収録先

- 4000h版　`DISK1` の `smusic/sndstat`（HDDでは `HD1:smusic/sndstat`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndstat`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDSTAT.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
