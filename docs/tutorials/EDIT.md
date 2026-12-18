# edit でメモを作り、読み戻す

書込み可能な FD2 で ls を実行し、NOTES.TXT が未使用であることを確認します。`edit NOTES.TXT` を実行し、短い文を二行入力します。Ctrl+X Ctrl+S は Ctrl と X を押してから Ctrl と S を押す連続操作です。

|操作|キー|
|---|---|
|一文字・一行移動|矢印、または Ctrl+B / F / P / N|
|行頭・行末|Ctrl+A / Ctrl+E|
|ページ移動|Ctrl+V / Ctrl+Z|
|先頭・末尾|ESC の後に < または >|
|再描画|Ctrl+L|
|直前・カーソル位置の削除|BS または DEL / Ctrl+D|
|行末まで切取り|Ctrl+K|
|範囲の開始・コピー・貼付け|Ctrl+Space、ESC の後に w、Ctrl+Y|
|検索・操作の取消し|Ctrl+S / Ctrl+G|
|保存・別名保存・終了|Ctrl+X の後に Ctrl+S / Ctrl+W / Ctrl+C|

最初の行へ移動し、Ctrl+A、Ctrl+Space、Ctrl+E の順に押します。ESC を離して w を押し、二行目の末尾へ移って Ctrl+Y を押します。コピー領域は2 KiBなので、長文は小分けに扱います。

Ctrl+X Ctrl+S で保存したことを確認してから終了し、`cat NOTES.TXT` で改行と内容を読み戻します。保存に失敗した場合は編集を続けたまま書込み可能な媒体に別名保存します。起動設定の編集は、元ファイルと復旧用ディスクを残してから行ってください。

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
