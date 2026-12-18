# emreset　EMMの利用記録を無効にする

~~~text
emreset 0 / emreset 1 / emreset 2
~~~

0 は標準側、1 は拡張側、2 は両方です。利用者がすでに終了し、古い占有記録だけが残った場合に使います。

## 操作例

~~~text
emstat
emreset 1
emstat
~~~

## 注意点

内容は消去しません。使用中に実行すると複数の利用者が同じ領域を書き換える危険があります。ファイル管理情報の再作成は format の操作です。

## 収録先

- 4000h版　`DISK1` の `bin/emreset`（HDDでは `HD1:bin/emreset`）
- 6000h版　`BASIC_SLASH.D88` の `bin/emreset`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/drivers/emm/EMRESET.SL`

[関連する解説](../../development/DRIVERS.md)　[drvman](drvman.md) ・ [drvfile](drvfile.md) ・ [drvsnd](drvsnd.md) ・ [drvmidi](drvmidi.md) ・ [emstat](emstat.md) ・ [emconf](emconf.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
