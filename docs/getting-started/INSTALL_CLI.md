# 従来版のディスク作成（Windowsコマンドライン）

4000h独立起動版は[配布イメージから直接起動](INSTALL.md)します。以下は従来版0.28の生成ツールを使う場合の手順です。

`setup4000.cmd` と `setup6000.cmd` はブラウザで生成画面を開きます。ブラウザを使わずに D88 を作る場合は、別配布のネイティブ版 ZIP を展開し、`setup-win64.exe` があるフォルダで PowerShell またはコマンドプロンプトを開きます。

次の例はそれぞれ単独で実行できます。作成したいディスクの例を一つ選んでください。`standard` は標準セット、`base` は基本セットです。コマンドを個別に選ぶ場合はブラウザ版を使います。

## 4000h版（ALGO対応）

~~~bat
.\setup-win64.exe basic standard SLASH_BOOT.D88 BASIC.D88
~~~

出力ファイル名の**後ろ**に、お手持ちの BASIC-M25 の起動ディスク（標準2DD、単一D88、ALGO一式を収録）を指定します。`BASIC.D88` は入力例です。別のフォルダにある場合は `"D:\MZ Disks\BASIC.D88"` のように指定できます。生成した `SLASH_BOOT.D88` を FD1 にセットして起動します。この起動ディスクは再配布しないでください。

## 6000h版（BASICから呼び出すデータディスク）

~~~bat
.\setup-win64.exe sub standard BASIC_SLASH.D88
~~~

入力ディスクの指定は不要です。BASIC-M25 を起動してから FD1 を `BASIC_SLASH.D88` に交換し、`RUN "FD1:StartSlash.bas"` を実行します。

## 外部コマンド追加ディスク

~~~bat
.\setup-win64.exe commands standard SLASH_CMD.D88
~~~

`SLASH_CMD.D88` を FD2 にセットし、起動済みの slash で `ls FD2:bin/` を実行して確認します。

## 保存先と完了の確認

どの例でも `D88 saved` と表示されれば作成完了です。出力先をファイル名だけで指定すると、現在のフォルダに保存されます。既存ファイルは上書きできません。`cannot create output (already exists?)` が出たら、新しいファイル名を指定し、保存先に書き込めることを確認してください。

---

[ディスクの準備と起動に戻る](INSTALL.md) ・ [総合目次](../README.md) ・ [トラブル対処](TROUBLESHOOTING.md)
