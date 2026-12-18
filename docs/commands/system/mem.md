# mem　物理ブロックの割当てを調べる

~~~text
mem
~~~

左から00～0F、10～1F、20～2Fの各16行です。AT は管理属性、CPU と SH は実行中と復帰時の窓をビットで示します。最下部は未参照の主記憶候補数です。

## 操作例

~~~text
mem
~~~

## 注意点

GFREE を主記憶に足さないでください。ドライバの前後で比較すると常駐分を見積もれます。

## 収録先

- 4000h版　`DISK1` の `bin/mem`（HDDでは `HD1:bin/mem`）
- 6000h版　`BASIC_SLASH.D88` の `bin/mem`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/core/MEM.SL`

[関連する解説](../../hardware/MEMORY.md)　[args](args.md) ・ [drivers](drivers.md) ・ [error](error.md) ・ [date](date.md) ・ [time](time.md) ・ [format](format.md) ・ [sys](sys.md) ・ [sl](sl.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
