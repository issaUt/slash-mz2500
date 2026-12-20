# rm　ファイルを削除する

~~~text
rm [-f] file-or-pattern
~~~

指定に一致したファイルを削除します。例は不要と確認した作業用ファイルだけを対象とします。ディレクトリは rmdir を使います。 パターン指定には * と ? を使います。

## 保護されたファイルを削除する

`rm -f TEMP.TXT` は、ファイルの保護を解除して確認なしで削除します。保護解除後に削除が失敗すると、保護を戻す処理を行います。媒体の書き込み禁止や共有フォルダの権限は変更しません。ディレクトリは削除しません。

ワイルドカードを使う場合は、先に `ls` で対象を確認してください。途中で失敗しても削除済みのファイルは戻りません。

~~~text
ls TEMP*.TXT
rm -f TEMP*.TXT
~~~

## 共有フォルダのファイルを削除する（4000h版）

`drvfile -w` で登録し、`ls HOS:` に表示された名前を指定します。たとえば、共有フォルダの `demo.obj` が `demo`（OBJ）と表示されていれば、`rm HOS:demo` でホスト側の `demo.obj` が削除されます。共有フォルダ内に移動した後は相対パスも使えます。

ワイルドカードを使うときは、先に同じ指定で `ls` を実行して対象を確認してください。読み取り専用の場合は `9712` になり、`-f` でも削除できません。

## 操作例

~~~text
ls TEMP.TXT
rm TEMP.TXT
ls
~~~

## 注意点

配布コマンドの削除は、更新元のファイルが読めることを確認してから行ってください。詳細一覧で種類に `*` が付いたファイルは保護されています。通常の rm で削除する場合は対象を確認してから `attr -protect:off TEMP.TXT` で解除します。起動ファイルも配置位置だけでは保護されません。削除すると起動できなくなる場合があります。

元に戻せません。途中エラーでは処理済み件数を見て、残りを再度一覧にしてください。

## 収録先

- 4000h版　`DISK1` の `bin/rm`（HDDでは `HD1:bin/rm`）
- 6000h版　`BASIC_SLASH.D88` の `bin/rm`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/current/rm/RM.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
