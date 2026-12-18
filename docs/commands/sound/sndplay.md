# sndplay　曲を読み込み再生を始める

~~~text
sndplay [-q] [--vram] [file.msq/file.miq]
~~~

あらかじめ drvsnd を登録します。省略時は内蔵の音階を使います。-q は表示を抑え、--vram は許可された構成で画像用メモリの利用を認めます。曲の形式に応じて対応する演奏方式を選びます。

## 操作例

~~~text
sndplay
sndstat
~~~

## 注意点

画面を保持したい場合は --vram を外します。演奏中の曲を切り替える前に停止を確認します。

## 収録先

- 4000h版　`DISK1` の `smusic/sndplay`（HDDでは `HD1:smusic/sndplay`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/sndplay`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/smusic/player/SNDPLAY.SL`

[関連する解説](../../tutorials/MUSIC.md)　[sndmon](sndmon.md) ・ [sndstat](sndstat.md) ・ [sndstop](sndstop.md) ・ [sndrel](sndrel.md) ・ [sndrepl](sndrepl.md) ・ [sndver](sndver.md) ・ [snddual](snddual.md) ・ [sndfx](sndfx.md) ・ [sndfxoff](sndfxoff.md) ・ [sndpsg](sndpsg.md) ・ [sndnois](sndnois.md) ・ [sndpsoff](sndpsoff.md) ・ [sndpsst](sndpsst.md) ・ [midctl](midctl.md) ・ [midtest](midtest.md) ・ [midplay](midplay.md) ・ [midstop](midstop.md) ・ [smiscan](smiscan.md) ・ [smiplay](smiplay.md) ・ [smimon](smimon.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
