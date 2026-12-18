# yrecv　YMODEMで連続受信する

~~~text
yrecv [-cA/-cB] [-bRATE] [-typeext] [-obj -lHHHH -xHHHH] [dir]
~~~

引数なしでは現在地へ保存します。通常は送信名を保ち BSD で保存します。-typeext は型を表す末尾を一つ外して属性に反映します。-obj とアドレス指定は受信全体に適用します。 既定はAチャネル、9600 bpsです。ESC または Ctrl+C で中止します。

## 操作例

~~~text
yrecv
yrecv -typeext FD2:WORK/
~~~

## 注意点

受信前に同名を調べます。W は待機、転送後は保存件数とサイズを確認します。0107 が出たファイルを実行しないでください。

## 収録先

- 4000h版　`DISK1` の `bin/yrecv`（HDDでは `HD1:bin/yrecv`）
- 6000h版　`BASIC_SLASH.D88` の `bin/yrecv`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/serial/YRECV.SL`

[関連する解説](../../tutorials/TRANSFER.md)　[term](term.md) ・ [xrecv](xrecv.md) ・ [xsend](xsend.md) ・ [ysend](ysend.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
