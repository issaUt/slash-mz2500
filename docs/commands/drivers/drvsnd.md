# drvsnd　内蔵音源の演奏サービスを登録する

~~~text
drvsnd [-m] [-q] / drvsnd -r / drvsnd -h
~~~

通常は YM2203 を使います。-m は MIDI 対応を要求します。-q は表示を抑えます。登録表示の Driver と Music の値は16進のブロック番号です。

## 操作例

~~~text
drvsnd
sndver
sndplay
~~~

## 注意点

-r は常駐解除です。演奏と効果音を止め、状態を確認してから実行します。

## 収録先

- 4000h版　`DISK1` の `smusic/drvsnd`（HDDでは `HD1:smusic/drvsnd`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/drvsnd`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/smusic/native/DRVSND.ASM`

[関連する解説](../../development/DRIVERS.md)　[drvman](drvman.md) ・ [drvfile](drvfile.md) ・ [drvmidi](drvmidi.md) ・ [emstat](emstat.md) ・ [emconf](emconf.md) ・ [emreset](emreset.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
