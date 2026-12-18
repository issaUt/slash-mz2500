# xsend　XMODEMで一件送る

~~~text
xsend [-cA/-cB] [-bRATE] [-text] file
~~~

相手で XMODEM 受信を始めます。進捗は送信率で読みます。-text は各改行を CRLF に変換します。 既定はAチャネル、9600 bpsです。ESC または Ctrl+C で中止します。

## 操作例

~~~text
xsend -text NOTE.TXT
~~~

## 注意点

変換後も65408バイト以内に収めます。バイナリ受信側には元のバイト数を別途知らせます。

## 収録先

- 4000h版　`DISK1` の `bin/xsend`（HDDでは `HD1:bin/xsend`）
- 6000h版　`BASIC_SLASH.D88` の `bin/xsend`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/serial/XSEND.SL`

[関連する解説](../../tutorials/TRANSFER.md)　[term](term.md) ・ [xrecv](xrecv.md) ・ [yrecv](yrecv.md) ・ [ysend](ysend.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
