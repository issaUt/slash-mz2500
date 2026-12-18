# どのライブラリを選ぶか

## クロスコンパイラ側の入口

|場所|役割|
|---|---|
|include/slash/APP.LIB|通常コマンドの起動と終了|
|include/slash/ARGS.LIB、STDIO.LIB|引数と標準入出力|
|include/slash/NATIVE_APP.LIB、NATIVE_ARGS.LIB|4000hアプリ用|
|include/slash/IOCS.LIB、IOCS_CALL.LIB、IOCS_TRY.LIB|IOCSの呼出しと復帰処理|
|include/slash/GRAPHIC.LIB、PCG.LIB|描画と文字パターン|
|include/slash/SOUND.LIB、SOUND_API.INC|演奏サービス|
|include/mz25iocs/|IOCS向けの共通処理|

APP.LIB を使う最小例で起動と終了を確認した後、用途ごとに必要なものを加えます。引数や出力を準備するコードを重ねて初期化しないよう、すでに include されているものを先に読みます。

## slash の開発ツリーで共通処理を使う

`src/sdk/cross` には本体とコマンド共用の実装があります。SLASH_COMMON_PATH は名前の扱い、SLASH_COMMON_DIRECTORY と HOST_ENUM 系は列挙、SLASH_COMMON_SOURCE と READER 系は逐次入力、WRITER 系は出力、COPY や REMOVE は操作の共通部分です。末尾の判定は SLASH_EXECUTABLE、診断は SLASH_ERROR_REPORT などを参照します。

一つのファイルを読むだけなら SOURCE 側から利用例をたどります。名前を列挙し、一件ずつ開き、指定量を読む場合には、列挙の終了とファイルの終端、エラー復帰を個別に扱います。データが短いときに画像本文の検査を通さない例は grload が参考になります。

元祖SLANGの `lib/TEXT.SL` などはMZ上の処理系用です。コンパイラ同梱の .LIB と本体開発ツリーの .LIB、MZ上の .SL をそれぞれの検索先に置きます。

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
