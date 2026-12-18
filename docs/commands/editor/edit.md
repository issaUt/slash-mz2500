# edit　テキストを編集する

~~~text
edit [file]
~~~

矢印または Ctrl+B/F/P/N で左・右・上・下、Ctrl+A/E で行頭・行末、Ctrl+V/Z でページ移動します。Ctrl+S は検索です。Ctrl+X に続けて Ctrl+S で保存、Ctrl+X Ctrl+W で別名保存、Ctrl+X Ctrl+C で終了します。

[EDIT 詳細マニュアル](../../../manuals/EDIT.md)

## 操作例

~~~text
edit NOTES.TXT
~~~

## 注意点

最初はローカルの BSD のコピーで試します。Ctrl+G で操作を取り消し、HELP または ESC に続けて ? でキーを確認します。詳しい練習は編集の章にあります。

## 収録先

- 4000h版　`DISK1` の `bin/edit`（HDDでは `HD1:bin/edit`）
- 6000h版　`BASIC_SLASH.D88` の `bin/edit`

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/editor/native/EDIT.SL`

[関連する解説](../../tutorials/EDIT.md)　[editor](editor.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
