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

## 収録先

- 4000h版　`DISK2` の `bin/slang`（HDDでは `HD1:bin/slang`）
- 6000h版　収録していません

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/languages/slang/port/SLANG.ASM`

[関連する解説](../../languages/README.md)　[fuzzy](fuzzy.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
