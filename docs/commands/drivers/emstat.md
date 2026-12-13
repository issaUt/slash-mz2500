# emstat　EMMの宣言容量と使用状況を調べる

~~~text
emstat
~~~

先読み前後で標準側と拡張側の使用状況を確認します。表示容量はソフトが扱う宣言値です。

## 操作例

~~~text
emstat
~~~

## 注意点

実際に搭載された容量をこの表示だけから判断せず、機器の設定と照らし合わせます。

## 利用条件

`bin/emstat`　追加・6000　slashCMD 6　6000h　4,060 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/drivers/emm/EMSTAT.SL`

[関連する解説](../../development/DRIVERS.md)　[drvman](drvman.md) ・ [drvfile](drvfile.md) ・ [drvsnd](drvsnd.md) ・ [drvmidi](drvmidi.md) ・ [emconf](emconf.md) ・ [emreset](emreset.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
