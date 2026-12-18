# smimon　SMIの再生をモニターする

~~~text
smimon [-s / -d] [-emm / -emmex] file.smi
~~~

MIDI出力を用意し、drvmidi の登録状態を確認します。-s は簡易、-d は詳細表示です。出力と画面の動きを比較します。先読みは -emm が標準側、-emmex が拡張側です。

[SMIMON 詳細マニュアル](../../../manuals/SMIMON.md)

## 操作例

~~~text
smimon -s FD2:smusic/testdata/BWV846.SMI
~~~

## 注意点

先読み領域の既存データは失われます。特に -emm は EMM: の内容を退避してから使います。

## 収録先

- 4000h版　`DISK1` の `smusic/smimon`（HDDでは `HD1:smusic/smimon`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/smimon`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/smi/monitor/SMIMON.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndplay](sndplay.md) ・ [sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
