# ysend　複数ファイルをYMODEMで送る

~~~text
ysend [-cA/-cB] [-bRATE] [-typeext] file-or-pattern [...]
~~~

ファイル名とサイズをヘッダで渡します。-typeext は元の名前の後ろへ型拡張子を追加します。MZ同士で両端に付けると名前と種類を対応付けられます。 既定はAチャネル、9600 bpsです。ESC または Ctrl+C で中止します。 パターン指定には * と ? を使います。

## 操作例

~~~text
ls *.TXT
ysend -typeext *.TXT
~~~

## 注意点

ロード・実行位置は相手側で指定します。異なるアドレスのOBJをまとめる前に受信条件を分けてください。

## 収録先

- 4000h版　`DISK1` の `bin/ysend`（HDDでは `HD1:bin/ysend`）
- 6000h版　`BASIC_SLASH.D88` の `bin/ysend`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/serial/YSEND.SL`

[関連する解説](../../tutorials/TRANSFER.md)　[term](term.md) ・ [xrecv](xrecv.md) ・ [xsend](xsend.md) ・ [yrecv](yrecv.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
