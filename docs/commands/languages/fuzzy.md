# fuzzy　FuzzyBASICの対話環境を開く

~~~text
fuzzy [source]
~~~

行番号を付けて入力し、LIST で確認、RUN で実行します。MON でシェルへ戻ります。ソースを指定する手順は言語編を参照してください。

[FUZZYBASIC 詳細マニュアル](../../../manuals/FUZZYBASIC.md)

## 操作例

~~~text
fuzzy
~~~

## 注意点

NEW や終了の前に必要なプログラムを保存します。BASIC-M25 のローダを読み込む用途には使えません。

## 収録先

- 4000h版　`DISK2` の `bin/fuzzy`（HDDでは `HD1:bin/fuzzy`）
- 6000h版　収録していません

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/languages/fuzzybasic/port/FUZZY.ASM`

[関連する解説](../../languages/README.md)　[slang](slang.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
