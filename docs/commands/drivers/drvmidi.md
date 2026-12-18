# drvmidi　MIDI出力サービスを登録する

~~~text
drvmidi [-r]
~~~

外部の出力機器やエミュレータ側の中継を利用します。登録後にポート一覧を確認して出力先を選びます。

## 操作例

~~~text
drvmidi
midctl --status
~~~

## 注意点

-r の前に演奏を終了します。別の常駐サービスが同じ出力を使用中の場合は drivers を確認します。

## 収録先

- 4000h版　`DISK1` の `smusic/drvmidi`（HDDでは `HD1:smusic/drvmidi`）
- 6000h版　`BASIC_SLASH.D88` の `smusic/drvmidi`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/drivers/manager/commands/DRVMIDI.SL`

[関連する解説](../../development/DRIVERS.md)　[drvman](drvman.md) ・ [drvfile](drvfile.md) ・ [drvsnd](drvsnd.md) ・ [emstat](emstat.md) ・ [emconf](emconf.md) ・ [emreset](emreset.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
