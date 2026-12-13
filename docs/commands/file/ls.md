# ls　一覧と属性を確認する

~~~text
ls [-l / -1 / -C] [path]
~~~

詳細表示の -l では種類、バイト数、ロード・実行位置と日時を読みます。-1 は一行一件、-C は複数列です。単独のディレクトリ名でその内容を表示します。 パターン指定には * と ? を使います。

## 操作例

~~~text
ls
ls -1 *.TXT
ls FD1:bin/
~~~

## 注意点

HOST の応答は PC の名前とサイズを基準にします。削除前には対象パターンで一覧を確認してください。

## 利用条件

`bin/ls`　起動・6000　slashCMD 7　6000h　8,986 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/LS.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
