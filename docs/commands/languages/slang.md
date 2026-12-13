# slang　MZ上でSLANGをコンパイルする

~~~text
slang source [output]
~~~

ソースを読み、出力名を省略すると同じ場所に .OBJ 付きのファイルを作ります。明示名なら例のようにその名前で起動します。

[SLANG 詳細マニュアル](../../../manuals/SLANG.md)

## 操作例

~~~text
slang HELLO.SL HELLO
./HELLO
~~~

## 注意点

上書き承認後に保存に失敗すると旧版を失う恐れがあります。新しい名前を指定します。

## 利用条件

`bin/slang`　追加　slashAPP 1　4000h　49,152 バイト

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/languages/slang/port/SLANG.ASM`

[関連する解説](../../languages/README.md)　[fuzzy](fuzzy.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
