# rm　ファイルを削除する

~~~text
rm file-or-pattern
~~~

指定に一致したファイルを削除します。例は不要と確認した作業用ファイルだけを対象とします。ディレクトリは rmdir を使います。 パターン指定には * と ? を使います。

## 操作例

~~~text
ls TEMP.TXT
rm TEMP.TXT
ls
~~~

## 注意点

元に戻せません。途中エラーでは処理済み件数を見て、残りを再度一覧にしてください。

## 利用条件

`bin/rm`　起動・6000　slashCMD 7　6000h　8,927 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/current/rm/RM.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
