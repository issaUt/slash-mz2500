# MDRAW　マウスで描く直線と円

slash用のSLANGサンプルです。グラフィック画面を初期化するため、実行前の絵は消えます。起動時の互換IOCSで使えます。

1. 配布HDDで `HD1:samples/mdraw`、FDではDISK2をFD2に入れて `FD2:samples/mdraw` を実行します。
2. SDL版ではMouse: IOCS coordinates（MZMS未対応の場合は Mouse: Relative movement）を選び、Ctrl+Enterでマウスを取得します。SIO Bを使う他の通信ソフトは終了しておきます。
3. 上部の色見本を左クリックします。白枠が現在の色です。左端の黒は背景色です。

| 操作 | 動作 |
|---|---|
| キャンバスで左クリックを2回 | 始点と終点を結びます。始点を指定した後でもパレットで色を変えられます |
| 右ボタンを押して移動し、離す | 押した位置を中心に、離した位置までの距離を半径とする円を描きます。画面に収まるよう半径を制限します |
| 両ボタンを同時に押す | キャンバスを消去します。両方を離すまで次の描画を待ちます |
| SPACE | 直線・円の指定を取り消します |
| Q / ESC | マウスを停止し、画面を消去して戻ります |

640×400、16色。上48ドットは操作欄です。右ドラッグを操作欄で終えると円を描きません。カーソルはテキストの文字単位で表示し、描画にはIOCSのドット座標を使います。通常は +、直線の終点待ちは X、円の指定中は O です。互換IOCSの49h LINE（02h:5A90h）では色指定84hで緑プレーンをXORし、仮線を表示します。同じ線を再描画すると元の絵に戻ります。パレット上では仮線を隠します。純正IOCSでは確定時だけ描画します。

必要なIOCSは7Ah（マウス）、51h、45h、49h（LINE）、4Bh（BOX）、4Dh（CIRCLE）とテキスト処理です。入口が003Bhか0000hの場合は該当番号を表示して中止します。マウスの01hは初期位置設定時だけ使用し、80h・81h・82hで読み取ります。

## MZ上の元祖SLANG版

NATIVE.SL は配布メディアの samples/MDRAW.SL と同じソースです。付属の slang/lib/GRAPH.SL と組み合わせます。書き込み可能なHD1で、draw が未使用なら次の手順で試せます。

```text
cd HD1:
HD1:bin/slang samples/MDRAW.SL draw
./draw
```

## PCでのクロス版ビルド

slashリポジトリのルートで実行します。

```sh
source tools/dev-env.sh
mkdir -p .build/mdraw
slangbuild -E mz25slash6 "$PWD/samples/mdraw/MDRAW.SL" -o "$PWD/.build/mdraw/mdraw" -L "$PWD/src/slash/runtime"
```

生成物は6000hロード、6000h実行のslashCMD形式です。
