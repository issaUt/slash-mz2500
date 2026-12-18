# term　簡易端末で双方向を確認する

~~~text
term [-cA/-cB] [-bRATE] [echo] [crlf/lf]
~~~

既定は A、9600、8N1、ローカルエコーなし、Enter は CR です。echo で入力を自画面にも表示し、crlf または lf で送信改行を選びます。

## 操作例

~~~text
term
term -cB -b9600 echo crlf
~~~

## 注意点

Ctrl+] または BREAK で終了します。ESC と Ctrl+C は相手に送ります。文字変換や VT100 解釈はありません。

## 収録先

- 4000h版　`DISK1` の `bin/term`（HDDでは `HD1:bin/term`）
- 6000h版　`BASIC_SLASH.D88` の `bin/term`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/serial/TERM.SL`

[関連する解説](../../tutorials/TRANSFER.md)　[xrecv](xrecv.md) ・ [xsend](xsend.md) ・ [yrecv](yrecv.md) ・ [ysend](ysend.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
