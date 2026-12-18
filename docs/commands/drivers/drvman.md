# drvman　管理機構とEMM設定を確認する

~~~text
drvman [--1m / --640k]
~~~

管理機構はカーネルに含まれます。必要な拡張容量を指定する前に機器側の実装を確認します。

## 操作例

~~~text
drvman
drivers
~~~

## 注意点

管理機構そのものの解放要求 -r は拒否されます。個別に登録したものを各コマンドから解除します。

## 収録先

- 4000h版　`DISK1` の `bin/drvman`（HDDでは `HD1:bin/drvman`）
- 6000h版　`BASIC_SLASH.D88` の `bin/drvman`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/drivers/manager/commands/DRVMAN.SL`

[関連する解説](../../development/DRIVERS.md)　[drvfile](drvfile.md) ・ [drvsnd](drvsnd.md) ・ [drvmidi](drvmidi.md) ・ [emstat](emstat.md) ・ [emconf](emconf.md) ・ [emreset](emreset.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
