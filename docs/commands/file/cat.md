# cat　テキストを続けて表示する

~~~text
cat file-or-pattern
~~~

短い設定ファイルを開かずに読むときに便利です。複数に一致する指定では意図したファイルだけが含まれるか先に ls で確認します。 パターン指定には * と ? を使います。

## 操作例

~~~text
cat FD1:SLASH.CFG
cat *.TXT
~~~

## 注意点

OBJ や画像の制御文字で画面が乱れる場合があります。バイトの確認には dump を使います。

## 収録先

- 4000h版　`DISK1` の `bin/cat`（HDDでは `HD1:bin/cat`）
- 6000h版　`BASIC_SLASH.D88` の `bin/cat`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/host/CAT.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
