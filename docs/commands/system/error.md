# error　メッセージ表から説明を引く

~~~text
error table.MSG domain hex-code [command]
~~~

順に表の位置、分野、16進コード、任意の見出しを渡します。例では cd に対応する説明を表示します。

## 操作例

~~~text
error FD1:bin/ERRORS.MSG iocs 00A8 cd
~~~

## 注意点

分野が違うと同じ番号でも意味が異なります。表がない場合も画面の番号を記録してください。

## 収録先

- 4000h版　`DISK1` の `bin/error`（HDDでは `HD1:bin/error`）
- 6000h版　`BASIC_SLASH.D88` の `bin/error`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/core/ERROR.SL`

[関連する解説](../../hardware/MEMORY.md)　[args](args.md) ・ [mem](mem.md) ・ [drivers](drivers.md) ・ [date](date.md) ・ [time](time.md) ・ [format](format.md) ・ [sys](sys.md) ・ [sl](sl.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
