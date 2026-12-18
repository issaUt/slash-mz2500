# 初めての外部コマンドを作る

[本家 SLANG-compiler](https://github.com/h-o-soft/SLANG-compiler) を使用します。slash 対応の [PR #352](https://github.com/h-o-soft/SLANG-compiler/pull/352) はマージ済みです。対応するインストール環境がある場合は [環境設定](BUILD.md) を確認して最小例へ進みます。

## 最小例

次を hello.sl に保存します。標準出力と引数の準備は APP.LIB が担当します。

~~~text
#include "slash/APP.LIB"
MAIN()
{
    PRINT("Hello from slash",/);
    RETURN 0;
}
~~~

~~~sh
slangbuild -E mz25slash6 hello.sl -o hello
~~~

生成される hello.obj を PC 側の共有フォルダに置きます。4000h独立起動版で drvfile を登録し、次のように試します。従来版0.28では `HOST:hello.obj` を指定します。

~~~text
ls HOS:
HOS:hello
~~~

文字列が一度だけ出てプロンプトへ復帰することを確認します。ディスクからも試す場合は、書込み可能な作業場所に移り、同名がないことを確認します。

~~~text
cp HOS:hello .
ls hello
./hello
./hello > HELLO.TXT
cat HELLO.TXT
~~~

## 次に読むサンプル

コンパイラの examples/mz25slash にある ARGDEMO.SL は、ARGV[0] にもプログラム名があることを表示で確認できます。IOCSDEMO.SL は BOX、PCGDEMO.SL は文字パターン、SOUNDEMO.SL は独自ジングルの例です。音の例では先に drvsnd を登録します。JINGLE.ZMS は作曲用の元データ、JINGLE.MSQ は変換済みの曲です。

examples/mz25iocs の例は BASIC から呼び出す場合の初期化・復帰を調べるのに向いています。slash の引数や常駐サービスを前提とする例とは起動条件を分けてください。

## 本家版の構築例

WSL の Bash、Git、.NET 10 SDK、実行可能な AILZ80ASM を用意し、dotnet と AILZ80ASM に PATH を通します。検証済みのコミットを取得する例です。upstream というディレクトリがまだない場所で実行します。既に対応版がある場合は不要です。

~~~sh
(
  set -e
  git clone https://github.com/h-o-soft/SLANG-compiler.git upstream
  cd upstream
  git switch --detach 0e0081d6690d650a573db674ac2f61bdc3e05aec
  for project in CLI Build SlfsPack HuBasic; do
    dotnet publish "src/SLANGCompiler.$project" -c Release --self-contained false -o "$PWD/install/bin"
  done
  cp -R include runtime examples install/
  cp "$(command -v AILZ80ASM)" install/bin/AILZ80ASM
  install/bin/slangbuild --version
)
~~~

生成された upstream/install の絶対パスを SLASH_COMPILER に設定し、[ビルド手順](BUILD.md) に戻ります。実行時にも対応する .NET ランタイムが必要です。

---

[総合目次](../README.md) ・ [コマンド一覧](../commands/README.md) ・ [トラブル対処](../getting-started/TROUBLESHOOTING.md)
