# drivers　登録中のサービスを確認する

~~~text
drivers
~~~

ドライバを登録した直後に使い、サービス名と使用ブロックを確認します。管理機構やファイルサービスも識別します。

## 操作例

~~~text
drivers
mem
~~~

## 注意点

登録済みでも接続相手の応答までは保証されません。共有先の確認には4000h版で `ls HOS:`、6000h版で `ls HOST:` を使います。

## 利用条件

`bin/drivers`　追加・6000　slashCMD 6　6000h　4,987 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/drivers/DRIVERS.SL`

[関連する解説](../../hardware/MEMORY.md)　[args](args.md) ・ [mem](mem.md) ・ [error](error.md) ・ [date](date.md) ・ [time](time.md) ・ [format](format.md) ・ [sys](sys.md) ・ [sl](sl.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
