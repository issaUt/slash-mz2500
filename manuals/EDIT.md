# EDIT ユーザーマニュアル

`edit` はslashから使うテキストエディタです。

## 開く・書く・保存する

```text
edit
edit FD1:NOTES.TXT
```

引数なしで新規文書を作ります。既存文書を編集する場合はファイル名を指定します。新規文書では、文字を入力して `Ctrl-X Ctrl-S` を押すと、最初の保存先を入力できます。終了は `Ctrl-X Ctrl-C` です。未保存の変更があれば破棄するか確認します。

`Ctrl-X Ctrl-S` はCtrlを押しながらX、続けてCtrlを押しながらSを入力する操作です。`ESC v` のような操作はESCを離してから次のキーを押します。

## キー操作

| キー | 動作 |
| --- | --- |
| ← / → / ↑ / ↓ | 左 / 右 / 上 / 下に移動 |
| Ctrl-Space → 移動 → ESC w | 範囲をコピー。Ctrl-Y で貼り付け |
| Ctrl-F / Ctrl-B | 1文字右 / 左 |
| Ctrl-N / Ctrl-P | 次 / 前の論理行 |
| Ctrl-A / Ctrl-E | 論理行の先頭 / 末尾 |
| Ctrl-V / Ctrl-Z または ESC v | 20論理行下 / 上 |
| ESC < / ESC > | 文書の先頭 / 末尾 |
| Ctrl-L | 現在の論理行付近から再表示 |
| Enter / TAB | 改行 / TABを挿入 |
| Backspace・Ctrl-H・ASCII DEL / Ctrl-D | 手前の文字 / 次の文字を削除 |
| Ctrl-K / Ctrl-Y | 行末まで切り取り / 貼り付け。切り取りは2KBまで |
| Ctrl-S | 検索文字列を入力。末尾に達すると先頭から検索 |
| Ctrl-X Ctrl-S | 現在名で保存 |
| Ctrl-X Ctrl-W | 別名保存。既存名なら `y` で上書き確認 |
| Ctrl-X Ctrl-C | 終了 |
| Ctrl-G / BREAK | 接頭キーや通知を取り消す |
| HELP / ESC ? | キー操作一覧。任意のキーで編集画面へ戻る |

画面上の折り返しは論理行に数えません。行末でCtrl-Kを押すと改行を切り取ります。範囲コピーの練習は [編集の手順](../docs/tutorials/EDIT.md) を参照してください。

## ファイル形式と保存時の注意

BSDテキストを最大65,535バイトまで扱います。読み込み時はCRLFとLFをCRにそろえ、保存時もCRを使います。NULを含むファイルは開けません。非ASCIIのファイルは読み取り専用で、移動と検索ができます。TABは画面上で `>` と表示されます。

上書き保存では、同じディレクトリへ一時ファイルを作り、書き終えてから元の名前と入れ替えます。文書全体をもう1つ置ける空き容量が必要です。`Save recovery:` や `Saved; backup:` が出た場合は、表示された退避ファイルを残して内容を確認してください。

HOST:の文書はローカル媒体へコピーして編集します。

---

[アプリ一覧](README.md) ・ [edit の書式](../docs/commands/editor/edit.md) ・ [総合目次](../docs/README.md) ・ [トラブル対処](../docs/getting-started/TROUBLESHOOTING.md)
