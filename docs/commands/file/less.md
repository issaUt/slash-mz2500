# less　テキストを前後に読む

~~~text
less [-a] file
~~~

j と k で行、空白と b でページ、g と G で先頭と末尾へ移ります。/ で検索し n で次を探します。q で終了します。

[LESS 詳細マニュアル](../../../manuals/LESS.md)

## 操作例

~~~text
less NOTES.TXT
~~~

## 注意点

日本語の判定が合わないテキストは -a で単バイト表示を試します。

## 収録先

- 4000h版　`DISK1` の `bin/less`（HDDでは `HD1:bin/less`）
- 6000h版　`BASIC_SLASH.D88` の `bin/less`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/view/LESS.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
