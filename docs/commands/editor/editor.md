# editor　ALGOのエディタを呼び出す

~~~text
editor
~~~

ALGO機能選択時にエディタを組み込んだ環境用の呼出し口です。起動設定と空きメモリを確認します。

## 操作例

~~~text
editor
~~~

## 注意点

ALGO未導入の構成や通常のテキスト編集には edit を選びます。ALGO側の保存操作はその環境で確認してください。

## 利用条件

`bin/editor`　追加・6000　slashCMD 6　6000h　159 バイト

標準出力の転送フラグはありません。画面で確認してください。

実装の入口　`src/slash/commands/editor/EDITOR.ASM`

[関連する解説](../../tutorials/EDIT.md)　[edit](edit.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [困ったとき](../../FAQ.md)
