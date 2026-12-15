# cp　ファイルを複製する

~~~text
cp [-obj / -btx / -bsd / -brd] [-lHHHH] [-xHHHH] src dst
~~~

左が元、右が先です。複数のときは既存のディレクトリを指定します。型を明示した取込みで名前を自動生成するときは一致する型拡張子だけを外します。-l はロード先、-x は開始位置の16進4桁です。 パターン指定には * と ? を使います。

## コピー先の日時

独立起動版（4000h版）では、FD・HD・EMM の間でコピーすると、元のファイルに記録された年月日と時刻を分単位で引き継ぎます。元の日時が未設定の場合や、共有フォルダから取り込む場合は、MZ-2500の時計を使ってコピー時の日時を記録します。

BASIC-M25から起動する6000h版では、純正IOCSがコピー時の日時を記録します。

## 操作例

~~~text
cp FD1:SLASH.CFG FD2:COPY.CFG
~~~

共有フォルダから取り込む場合は、[drvfile](../drivers/drvfile.md) を登録します。4000h版では `cp HOS:DEMO.obj HD1:DEMO` のように指定します。

6000h版でロード先・開始位置ともに6000hと分かっているファイルを取り込む例です。

~~~text
cp -obj -l6000 -x6000 HOST:DEMO.obj .
~~~

## 注意点

0106 は同名が存在しスキップしたことを示します。件数を確認してください。PCの共有先への保存には書込み許可が必要です。

## 利用条件

`bin/cp`　起動・6000　slashCMD 7　6000h　12,628 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/CP.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
