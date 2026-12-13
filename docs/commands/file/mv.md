# mv　名前や配置を変更する

~~~text
mv src dst
~~~

同じドライブで名前を変更する例です。HOST 内の変更には中継側の対応と書込み権限が必要です。

## 操作例

~~~text
mv OLD.TXT NEW.TXT
~~~

## 注意点

異なる媒体間は cp、読戻し、元の削除を個別に行うと失敗箇所を確認できます。

## 利用条件

`bin/mv`　追加・6000　slashCMD 7　6000h　14,106 バイト

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/current/mv/MV.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
