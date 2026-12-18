# sl　列車のアニメーションを表示する

~~~text
sl
~~~

起動後、列車が動くところとプロンプトへの復帰を確認します。q、ESC、BREAK で途中終了できます。

## 操作例

~~~text
sl
~~~

## 注意点

実行サイズが8 KiB以下でも2ブロック契約が必要です。古いローダで拒否されたら本体とコマンドの版を照合します。

## 収録先

- 4000h版　`DISK1` の `bin/sl`（HDDでは `HD1:bin/sl`）
- 6000h版　`BASIC_SLASH.D88` の `bin/sl`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/view/SL.SL`

[関連する解説](../../hardware/MEMORY.md)　[args](args.md) ・ [mem](mem.md) ・ [drivers](drivers.md) ・ [error](error.md) ・ [date](date.md) ・ [time](time.md) ・ [format](format.md) ・ [sys](sys.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
