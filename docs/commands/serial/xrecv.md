# xrecv　XMODEMで一件受け取る

~~~text
xrecv [-cA/-cB] [-bRATE] [-text / -obj -lHHHH -xHHHH] file [bytes]
~~~

受信側が名前を決めます。-obj では元サイズが必須で1～65408バイトです。ロード・開始の既定は6000hです。例の3211を送信元の正確な値に置き換えます。 既定はAチャネル、9600 bpsです。ESC または Ctrl+C で中止します。

## 操作例

~~~text
xrecv -text NOTE.TXT
xrecv -obj -l6000 -x6000 DEMO 3211
~~~

## 注意点

128バイト方式を選びます。-text はサイズ指定や -obj と併用できません。既存名を避けます。

## 収録先

- 4000h版　`DISK1` の `bin/xrecv`（HDDでは `HD1:bin/xrecv`）
- 6000h版　`BASIC_SLASH.D88` の `bin/xrecv`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/serial/XRECV.SL`

[関連する解説](../../tutorials/TRANSFER.md)　[term](term.md) ・ [xsend](xsend.md) ・ [yrecv](yrecv.md) ・ [ysend](ysend.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
