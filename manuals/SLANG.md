# 元祖SLANG/slash 利用マニュアル

S-OS SLANG Compiler ver1.00の復元を基にしたMZ-2500移植版です。
ホスト上で動くクロスコンパイラとは別処理系です。[処理系の選び方](../docs/languages/README.md)を先に確認してください。

## 作業ディスクで試す

4000h版をFD1で起動し、言語環境の入った書き込み可能な作業ディスクをFD2に入れます。起動ディスクに言語環境を収録した場合は、そのドライブとパスに読み替えてください。

~~~text
cd FD2:
FD2:bin/slang slang/samples/common/HELLO.SL HELLO
./HELLO
~~~

出力を確認したら、同じディレクトリの FUNCTION.SL や INPUT.SL も別の出力名で試せます。以下の例では bin/ にパスを通してあります。

## クロスコンパイラ版との違い

この版はMZ上で直接OBJを作ります。PCでビルドする場合は [SDKの手順](../docs/development/SDK.md) を使います。

ソースを移すときは、変数・配列の宣言、文字列出力、機械語呼び出し、ライブラリの引数を確認してください。たとえば元祖版では `ARRAY BYTE B[8]` が添字0～8の9バイトを確保し、1文字出力には `PRINT(STR$(C,1))` を使います。クロス版の `#ASM` や `SVC` を含む部分は、元祖版の `CODE` や対応する IOCS ライブラリ呼び出しに置き換えます。

## コンパイルと実行

```text
slang slang/samples/common/HELLO.SL HELLO
./HELLO
slang slang/samples/common/HELLO.SL
./slang/samples/common/HELLO.OBJ
```

引数はソース名と省略可能な出力名です。省略時はソースと同じディレクトリに.OBJを付けます。
成功時にslashAPP識別情報付きOBJを生成します。PATHに置くか `./HELLO` 等の明示パスで起動します。
既存OBJはコンパイル成功後に `SLANG: overwrite ...? [y/N]` で確認し、y/Yだけ上書きします。
Enter/ESC/その他は保持します。BSDソースやディレクトリを上書きしません。
コンパイルエラー時は出力しません。上書き承認後は旧OBJを削除して保存するため、媒体障害時の旧版復元は保証しません。

## 最小プログラム・基本構文

```text
DOUBLE(X) { RETURN(X*2); }
MAIN()
{
    VAR I;
    FOR I=1 TO 3 DO PRINT(DOUBLE(I)," "); NEXT;
    PRINT(/);
}
```

MAINが入口です。波括弧でブロックを作り、PRINTの `/` は改行です。
整数・アドレスは基本16ビット符号なし。CONSTで定数、VARで変数、ARRAYで実体配列を宣言します。
関数内部の動的局所領域は原仕様240バイトの制約があり、大きなバッファは大域配列へ置きます。

```text
CONST SIZE=128;
ARRAY BYTE BUFFER[127];
VAR BYTE P[];
```

BUFFERは添字0～127の128バイトです。寸法は末尾添字で、要素数そのものではありません。
PはBYTE間接変数で、実体バッファを確保しません。Pへアドレスを代入してP[i]でアクセスします。
`VAR BYTE B[8]` が受理されても実体配列にはならないため、実体にはARRAYを使ってください。
単純変数・単純引数にクロス版のBYTE型指定を機械的に移さないでください。
文字列は0終端。`PRINT(MSX$(P))` で参照し、1文字出力は `PRINT(STR$(C,1))` です。
元祖のCHR$はクロス版と同じつもりで使わず、検証済み文法を確認してください。

## INCLUDEとライブラリ

```text
#INCLUDE "lib/TEXT.SL"
MAIN() { IOCS_CRTMS("HELLO"); }
```

この例をディスクのslang/配下へ保存すると、slang/lib/TEXT.SLを取り込みます。
INCLUDEはソースファイル基準の相対パス、ドライブ指定、入れ子8段、解決後パス63文字に対応します。
ディレクティブは独立行に置きます。裸のINCLUDEではなく#INCLUDEです。
CR/LF/CRLF対応。条件ディレクティブは `#IF 0;` のようにセミコロンで区切ります。
主ソースは正規化後12,286バイト以内、生成物はランタイム・識別情報込み12,288バイト以内です。
プロジェクト全体は12KBを超えても、同時保持する親の未読部分と子はソース枠へ収める必要があります。
INCLUDE詳細。

| ライブラリ | 用途 | 詳細 |
| --- | --- | --- |
| MZIOCS.SL | 共通IOCS定数 | 基本ライブラリ |
| TEXT.SL | 文字・文字列・位置・幅・キー・行入力 | 文法・使い方 |
| ARGS.SL | slashのARGC/ARGV | 引数 |
| STDIO.SL | PRINT・STDOUT・STDERR | 標準出力 |
| FILES.SL | DIR・情報・PWD・CHDIR | ファイル情報 |
| FILEIO.SL | BSDのOPEN・READ・WRITE・CLOSE | ストリーム |
| GRAPH.SL / FLOAT.SL | 描画・IOCS実数 | 描画と実数 |

ライブラリは必要なものだけ取り込みます。組込みコードと静的バッファも生成物の12KB枠を消費します。
ライブラリ名がクロス版と似ていても、ソースや呼出規約をそのまま共有するものではありません。

## 引数と標準出力

ARGS.SLを取り込み、MAINでINIT_ARGS()を呼びます。成功時だけARGC/ARGVを使います。
ARGV[0]は呼出名、ARGV[1]以降が引数。文字列は終了まで読取り専用の0終端です。
A4パケットの上限は呼出名込み8引数、文字列領域96バイトです。

STDIO.SLを取り込むと、PRINTの出力と初期化・終了処理が接続されます。
STDOUT(byte)は標準出力、STDERR(byte)は画面、STDERR_ON/OFFでPRINTを診断側へ切り替えます。

```text
slang slang/STDTEST.SL STDTEST
./STDTEST hello > OUTPUT.TXT
```

保存は新規BSDのみ、CR改行、256バイトバッファです。既存出力を上書きしません。
コンパイラ自身の診断や独自IOCS表示はこのPRINT経路とは別です。
STDIOを含まない既存ソースは従来の表示のままです。

## ファイルと描画

FILES.SLのIOCS_DIRには2048バイト、IOCS_FILE_INFOには32バイト、IOCS_PWDには64バイトを用意します。
IOCS_FILE_INIT($4000)で初期化し、戻り値0を成功として確認します。
FILEIO.SLは同時1本のBSD、1～256バイト単位、作成は新規のみです。
READ後のIOCS_IO_COUNTとIOCS_IO_EOFを見て、終了時にCLOSE、異常時にABORTします。
TRANS等による別バッファへのコピーも、容量は呼出し側で確保する必要があります。
ディレクトリの再帰表示は [tree](../docs/commands/file/tree.md) で試せます。

GRAPH.SLは320×200／640×200／640×400の16色、点・線・矩形・円・扇形・PAINT・パレットに対応します。
IOCS_GINIT(W,H,16)、IOCS_PSET(X,Y,C)、IOCS_LINE(X1,Y1,X2,Y2,C)等を使います。
座標はM25方式。4096色はパレット選択です。PCG・3Dは未実装です。

FLOAT.SLは5/8バイトのIOCS形式を配列へ保持するAPIで、FLOAT変数や実数式を導入しません。
IOCS_F_FLT0で符号付き整数を変換し、IOCS_F_ADD/SUB/MUL/DIV、SIN/COS/SQR等を呼びます。
結果は配列へ入り、IOCS_FP_ERRORで異常を確認します。クロス版の3バイトFLOATとデータ互換ではありません。

## メモリマップと配置指定

| 論理範囲 | コンパイラ実行中の用途 |
| --- | --- |
| 4000h–7FFFh | コンパイラ本体等16KB枠 |
| 8000h–AFFFh | ソース12KB枠 |
| B000h–DFFFh | 生成コード12KB枠 |
| E000h–FFFFh | 移植処理・バンク管理・ワーク・スタック等 |

本体OBJは空隙込み49,152バイト、実行用6ページです。
別にコンパイル用ワークを初期3ページ、必要時最大8ページ確保します。
C000h–DFFFhを一時的な窓として切り替え、使用後に生成コード側のマップへ戻します。
このワーク拡張でソースや生成OBJの12KB上限が増えるわけではありません。

既定ORG4000h、OFFSET7000hで、コンパイル中はB000hへ生成します。
6000h用を生成する場合は `ORG $6000; OFFSET $5000;` とします。
本コンパイラ自体と生成物の運用対象はslash4000です。slash6000での互換動作を意味しません。
STACK宣言時のIOCS呼出しは起動元の低位スタックを借ります。生の機械語ではこの保護を自動適用できません。

## 機械語と互換性の制限

元祖はCODEでバイト列、^A/^HL等とCALLでレジスタ呼出しを扱います。
クロス版の#ASMとSVCマクロは元祖の文法ではありません。
S-OS固有のSOS/SOSW等、未対応APIは診断して停止します。生のS-OS呼出しを自動変換しません。
機械語からの飛出しやRESETではファイル等の終了処理は保証されません。

---

[アプリ一覧](README.md) ・ [slang の書式](../docs/commands/languages/slang.md) ・ [総合目次](../docs/README.md) ・ [トラブル対処](../docs/getting-started/TROUBLESHOOTING.md)
