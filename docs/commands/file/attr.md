# attr　属性とアドレスを調整する

~~~text
attr [-obj / -btx] [-lHHHH] [-xHHHH] file-or-pattern
~~~

受け取った内容が6000h開始の機械語だと判明している場合の例です。変更前後で TYP、LOAD、EXEC を比較します。 パターン指定には * と ? を使います。

## 操作例

~~~text
ls TEST
attr -obj -l6000 -x6000 TEST
ls TEST
~~~

## 注意点

内容の変換や ABI の付加は行いません。受信末尾の余分なバイトは属性を変えても残ります。

## 利用条件

`bin/attr`　追加・6000　slashCMD 6　6000h　7,581 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/current/attr/ATTR.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
