# args　引数の区切りを調べる

~~~text
args [word ...]
~~~

ARGC は個数、ARGV の添字は各文字列の位置です。先頭の要素も含め、空白を含む部分が何個に分かれたか読み取れます。

## 操作例

~~~text
args one "two words" three
~~~

## 注意点

コピーや転送の前に引用符の扱いを安全に確認できます。各コマンド固有の展開は別途確認します。

## 収録先

- 4000h版　`DISK1` の `bin/args`（HDDでは `HD1:bin/args`）
- 6000h版　`BASIC_SLASH.D88` の `bin/args`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/core/ARGS.SL`

[関連する解説](../../hardware/MEMORY.md)　[mem](mem.md) ・ [drivers](drivers.md) ・ [error](error.md) ・ [date](date.md) ・ [time](time.md) ・ [format](format.md) ・ [sys](sys.md) ・ [sl](sl.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
