# sys　導入済みHDDの起動部分を更新する

~~~text
sys [--check] FD1: HD4:
~~~

左が更新元、右が導入済みの対象です。チェックで起動部分の条件を確認し、バックアップを確保した場合にだけ --check を外します。

## 操作例

~~~text
sys --check FD1: HD4:
~~~

## 注意点

未初期化HDDへの導入には使えません。本体とカーネルや bin のコピーも別途必要です。

## 利用条件

`bin/sys`　起動　slashCMD 7　6000h　8,563 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/system/SYS.SL`

[関連する解説](../../hardware/MEMORY.md)　[args](args.md) ・ [mem](mem.md) ・ [drivers](drivers.md) ・ [error](error.md) ・ [date](date.md) ・ [time](time.md) ・ [format](format.md) ・ [sl](sl.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
