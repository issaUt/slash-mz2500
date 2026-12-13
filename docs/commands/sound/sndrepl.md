# sndrepl　保持中の曲を再演奏する

~~~text
sndrepl
~~~

あらかじめ drvsnd を登録します。読み込んだ曲を保持したまま先頭から演奏し直します。短いジングルを再確認するときに便利です。

## 操作例

~~~text
sndstop
sndrepl
~~~

## 注意点

停止位置からの再開ではありません。解放後はファイルをもう一度指定します。

## 利用条件

`smusic/sndrepl`　追加・6000　slashCMD 6　6000h　562 バイト

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/SNDREPL.ASM`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
