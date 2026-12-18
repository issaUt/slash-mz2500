# sndpsg　PSGの単音を試す

~~~text
sndpsg
~~~

あらかじめ drvsnd を登録します。効果音用のトーンを鳴らします。外部データの読込みを介さず、発音経路を確認できます。

## 操作例

~~~text
sndpsg
sndpsst
~~~

## 注意点

曲側とのチャンネル競合が疑われる場合は曲を止めて比較します。

## 収録先

- 4000h版　`DISK1` の `smusic/sndpsg`（HDDでは `HD1:smusic/sndpsg`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndpsg`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDPSG.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
