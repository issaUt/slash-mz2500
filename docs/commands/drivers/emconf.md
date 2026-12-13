# emconf　利用するEMM容量を宣言する

~~~text
emconf --640k / emconf --1m
~~~

640 KiB と 1 MiB の構成を選択します。1 MiB の場合は上位384 KiBを別用途に使えます。

## 操作例

~~~text
emstat
emconf --640k
emstat
~~~

## 注意点

実装容量を超える宣言はデータ破損の原因になります。使用中と表示されたら利用者を先に停止します。

## 利用条件

`bin/emconf`　追加・6000　slashCMD 6　6000h　4,051 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/drivers/emm/EMCONF.SL`

[関連する解説](../../development/DRIVERS.md)　[drvman](drvman.md) ・ [drvfile](drvfile.md) ・ [drvsnd](drvsnd.md) ・ [drvmidi](drvmidi.md) ・ [emstat](emstat.md) ・ [emreset](emreset.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
