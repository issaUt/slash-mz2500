# time　時計を照会・設定する

~~~text
time [HH:MM:SS]
~~~

時分秒の順で、例えば time 09:05:00 と指定します。読み直して時計が進むことを確認します。

## 操作例

~~~text
time
~~~

## 注意点

エミュレータでは再起動後にホスト時刻が使われる場合があります。

## 収録先

- 4000h版　`DISK1` の `bin/time`（HDDでは `HD1:bin/time`）
- 6000h版　`BASIC_SLASH.D88` の `bin/time`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/clock/TIME.SL`

[関連する解説](../../hardware/MEMORY.md)　[args](args.md) ・ [mem](mem.md) ・ [drivers](drivers.md) ・ [error](error.md) ・ [date](date.md) ・ [format](format.md) ・ [sys](sys.md) ・ [sl](sl.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
