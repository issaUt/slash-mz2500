# 言語処理系を選ぶ

|やりたいこと|処理系|作業場所|
|---|---|---|
|短いプログラムを対話的に試す|[FuzzyBASIC](../../manuals/FUZZYBASIC.md)|4000h版のシェルから fuzzy|
|S-OS時代のSLANGの書き方でOBJを作る|[元祖SLANG移植版](../../manuals/SLANG.md)|4000h版のシェルから slang|
|BBC BASICで対話入力やプログラム実行を試す|[BBC BASIC](BBC.md)|4000h版の zbasic|
|Z80のソースを実機上でアセンブルする|[Z80AS](Z80AS.md)|4000h版の z80as|
|PCでコンパイルし、MZへ送って実行する|[SLANGクロスコンパイラ](../development/SDK.md)|PCの slangbuild|
|6000h版のシェルを起動する|BASIC-M25|手元のBASICから StartSlash.bas|

## mmlc で演奏データを作る

4000h版の DISK2 と配布HDDには、`smusic/` に `mmlc` と `MMLC.B0` ～ `MMLC.B6` を収録しています。移動や更新の際は同じビルドの8ファイルをまとめて扱います。6000h版では使用できません。

配布HDDで付属のMIDI用サンプルを変換する例です。出力には未使用の名前を指定します。

~~~text
cd HD1:smusic/
mmlc -m testdata/MIDI_TEST.ZMS demo.msq
~~~

FDの場合は書き込み可能な DISK2 のコピーを FD2 に入れます。

~~~text
cd FD2:smusic/
./mmlc -m testdata/MIDI_TEST.ZMS demo.msq
~~~

[MMLCマニュアル](../../manuals/MMLC.md) に作曲・再生の実習、全オプション、必要メモリをまとめています。

`-m` は MIDI または混成曲に指定します。作業ディレクトリを変える場合は `-b HD1:smusic/MMLC` のようにブロックファイル名の拡張子より前を指定します。

## 最初の練習

FuzzyBASIC では `fuzzy` のあとに次を入力します。最後の MON は実行が終わってから入力してください。

~~~basic
10 FOR I=1 TO 3
20 PRINT I,I*I
30 NEXT I
40 END
RUN
MON
~~~

元祖SLANGでは次を BSD の HELLO.SL に保存し、シェルで `slang HELLO.SL HELLO`、続いて `./HELLO` を実行します。

~~~text
MAIN()
{
    PRINT("HELLO",/);
}
~~~

同じ拡張子のソースでも、使える関数、ライブラリの探索、起動時の処理は処理系ごとに異なります。PC用の `#include "slash/APP.LIB"` をそのまま元祖版へ貼ると、想定した起動処理を使えません。

移植版の記録は開発中の拡張を含みます。将来の slangmz、fuzzymz、MML コンパイラの導入はこの冊子の範囲外です。

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
