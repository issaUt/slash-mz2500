# date　日付を照会・設定する

~~~text
date [YY-MM-DD]
~~~

値なしで読み取ります。設定例は date 26-12-13 です。年は2000～2099年として扱います。

## 操作例

~~~text
date
~~~

## 注意点

書込み前に日付を合わせるとディスクの更新履歴を追いやすくなります。設定は他の処理にも影響します。

## 収録先

- 4000h版　`DISK1` の `bin/date`（HDDでは `HD1:bin/date`）
- 6000h版　`BASIC_SLASH.D88` の `bin/date`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/clock/DATE.SL`

[関連する解説](../../hardware/MEMORY.md)　[args](args.md) ・ [mem](mem.md) ・ [drivers](drivers.md) ・ [error](error.md) ・ [time](time.md) ・ [format](format.md) ・ [sys](sys.md) ・ [sl](sl.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
