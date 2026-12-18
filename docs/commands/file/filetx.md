# filetx　HOST の書込み状態を調べる

~~~text
filetx [list / pending / status KEY / recover KEY / abort KEY / release KEY / drain]
~~~

KEY は一覧で確認した32桁の16進識別子です。status で一件を照会し、recover で回復状態を調べます。abort は中止、release は終端結果の解放、drain は残った応答の処理に使います。

## 操作例

~~~text
filetx list
filetx pending
~~~

## 注意点

状態は予約、書込み中、公開中、完了、中止、失敗、不確定を区別します。応答がない場合はPC側の実体を調べ、無条件の再送・中止・解放を避けます。

## 収録先

- 4000h版　`DISK1` の `bin/filetx`（HDDでは `HD1:bin/filetx`）
- 6000h版　`BASIC_SLASH.D88` の `bin/filetx`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/current/filetx/FILETX.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
