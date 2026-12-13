# drvfile　PCの共有フォルダを接続する

~~~text
drvfile [-root:folder] [-w / -ro] / drvfile -r / drvfile -h
~~~

初回は読取り専用で共有先を確認します。-w で書込みを要求、-ro で読取り専用へ戻し、-r で解除します。-root: は中継側が許可するルートを指定します。

## 操作例

~~~text
drvfile
ls HOST:
drvfile -w
~~~

## 注意点

--status、--test、--reconnect で接続を確認できます。--outlog と --nolog はログ設定です。使用中のファイルを閉じてから変更します。

## 利用条件

`bin/drvfile`　追加・6000　slashCMD 7　6000h　16,104 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/drivers/file/current/DRVFILE.SL`

[関連する解説](../../development/DRIVERS.md)　[drvman](drvman.md) ・ [drvsnd](drvsnd.md) ・ [drvmidi](drvmidi.md) ・ [emstat](emstat.md) ・ [emconf](emconf.md) ・ [emreset](emreset.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
