# format　FDまたは標準EMMを論理初期化する

~~~text
format FDn: [-y] / format EMM: [-y]
~~~

FD番号は1～4です。物理的に準備した媒体に管理情報を作ります。対象を照合し、消してよいときだけ YES を入力します。-y は確認を省きます。

## 操作例

~~~text
format FD2:
~~~

## 注意点

全データを失う操作です。EMM: は標準640 KiB側の管理領域を作り直します。利用中でも拒否されるとは限りません。HDD・HOST は対象外です。

## 利用条件

`bin/format`　追加・6000　slashCMD 6　6000h　7,069 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/core/FORMAT.SL`

[関連する解説](../../hardware/MEMORY.md)　[args](args.md) ・ [mem](mem.md) ・ [drivers](drivers.md) ・ [error](error.md) ・ [date](date.md) ・ [time](time.md) ・ [sys](sys.md) ・ [sl](sl.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
