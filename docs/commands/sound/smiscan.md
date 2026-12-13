# smiscan　SMIの構造を検査する

~~~text
smiscan file.smi
~~~

MIDI出力を用意し、drvmidi の登録状態を確認します。SMI ストリームを読み、演奏に入る前に入力形式を調べます。読込みの失敗と出力機器の問題を分けるのに便利です。

## 操作例

~~~text
smiscan FD1:smusic/testdata/MONITOR.SMI
~~~

## 注意点

検査に成功しても実時間の発音は別途確認が必要です。

## 利用条件

`smusic/smiscan`　追加・6000　slashCMD 6　6000h　7,111 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/smi/SMISCAN.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
