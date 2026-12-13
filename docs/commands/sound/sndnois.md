# sndnois　PSGのノイズを試す

~~~text
sndnois
~~~

あらかじめ drvsnd を登録します。効果音用のノイズを鳴らします。sndpsg の音程のある音と比較してください。

## 操作例

~~~text
sndnois
~~~

## 注意点

PSGには共有資源があるため、同時使用時の結果と単独試験を分けます。

## 利用条件

`smusic/sndnois`　追加・6000　slashCMD 6　6000h　654 バイト

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDNOIS.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
