# mkdir　作業用ディレクトリを作る

~~~text
mkdir path
~~~

現在地に子ディレクトリを作成します。親を先に用意し、一段ずつ作成すると既存ファイルとの衝突を確認できます。

## 操作例

~~~text
mkdir WORK
cd WORK
pwd
~~~

## PCの共有フォルダ（4000h版）

`drvfile -w` で登録すると、`mkdir HOS:WORK` または `cd HOS:` の後に `mkdir WORK` を実行できます。親フォルダから一段ずつ作成します。読み取り専用の場合は `9712` になります。Linux版の共有処理で下位階層が未対応の場合は `9709` になります。

## 注意点


作成後の移動は cd で行います。媒体の空きと書込み保護を確認してください。

## 収録先

- 4000h版　`DISK1` の `bin/mkdir`（HDDでは `HD1:bin/mkdir`）
- 6000h版　`BASIC_SLASH.D88` の `bin/mkdir`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/MKDIR.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
