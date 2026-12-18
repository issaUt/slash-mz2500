# sndfx　内蔵効果音を試す

~~~text
sndfx
~~~

あらかじめ drvsnd を登録します。コマンドが持つ効果音データをドライバへ分割転送し、登録完了後に鳴らします。外部の曲ファイルは不要です。

## 操作例

~~~text
sndfx
~~~

## 注意点

登録途中で失敗したら利用できる効果音機能と使用状態を確認します。

## 収録先

- 4000h版　`DISK1` の `smusic/sndfx`（HDDでは `HD1:smusic/sndfx`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndfx`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDFX.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
