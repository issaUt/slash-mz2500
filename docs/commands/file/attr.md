# attr　ファイルの保護・種類・アドレスを確認、変更する

~~~text
attr [-obj|-btx] [-lHHHH] [-xHHHH] [-protect:on|-protect:off] file-or-pattern
~~~

オプションを省くと、種類、サイズ、ロード・実行アドレス、属性値を表示します。種類の直後の `*` は保護中を示します。たとえば `OBJ*` は保護された機械語ファイルです。

## 配布時の設定

配布ディスクでは `bin/` と `smusic/` 直下の外部コマンドとドライバ、エラー表示用の `bin/ERRORS.MSG`に保護を設定しています。ルートの `slashkrn` と6000h版の `slash6000` も保護対象です。4000h独立起動版のシェル本体は起動領域に格納され、一覧に `SLASH` というファイルはありません。従来のBASICディスクから生成する構成ではルートの `SLASH` も保護します。保護したまま実行や読み出しができます。ディレクトリ自体、設定ファイル、サンプル、`smusic/testdata/` の曲データには設定していません。追加したファイルが置き場所だけで保護されることもありません。

## 保護と解除

~~~text
attr TEST
attr -protect:on TEST
ls TEST
attr -protect:off TEST
~~~

`-protect:on` で保護し、`-protect:off` で解除します。OBJ、BTX、BSD、BRD のファイルが対象です。保護中は削除、改名、アドレス変更などが拒否されます。ディスク全体の書き込み禁止は解除できません。PC の共有フォルダの権限を変更する機能もありません。

ワイルドカードも使えます。まず `ls *.TXT` で対象を確認し、`attr -protect:on *.TXT` を実行してください。変更はファイルごとに行うため、途中で失敗しても、それまでの変更は残ります。

## 種類やアドレスと一緒に変更する

~~~text
attr -obj -l6000 -x6000 -protect:on TEST
attr -protect:off -l6200 -x6200 TEST
~~~

最初の例は、内容が6000h開始の機械語だと確認できている未保護のファイルをOBJにし、ロード・実行アドレスを指定してから保護します。次の例は保護を解除してからアドレスを変更します。指定順によらず解除、種類・アドレス変更、保護の順です。途中の失敗時は `attr TEST` で状態を確認してください。保護中のファイルに `-protect:on` を重ねても、一時解除はしません。

種類の変更はOBJとBTXの間だけです。内容の変換やABIの付加は行いません。アドレスは16進4桁で指定します。保護指定は1回だけです。

## BASIC-M25との対応

IOCS 3Fh（LOCK）の A=01h が保護、00h が解除、FFh が照会です。ディレクトリエントリ先頭から +12h のビット0が1なら保護中です。ほかのビットは保持します。純正BASIC-M25では次の操作に対応します。

~~~text
SET "TEST","P"
FILES
SET "TEST",""
~~~

slash の `set` は環境変数用です。ファイル保護には `attr` を使います。

## 収録先

- 4000h版　`DISK1` の `bin/attr`（HDDでは `HD1:bin/attr`）
- 6000h版　`BASIC_SLASH.D88` の `bin/attr`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/current/attr/ATTR.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [mv](mv.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
