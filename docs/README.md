# MZ-2500 用 slash 0.31（実機試験版） 利用・開発マニュアル

本書では、メモリやディスクの容量を 1 KB＝1,024 バイト、1 MB＝1,024 KB と表記します。

## 免責事項

本ソフトウェアは現状のまま提供され、動作の保証はありません。使用により生じたデータの消失、破損、その他の損害について、作者は法令で認められる範囲で責任を負いません。

使用前に、ディスクイメージとPCの共有フォルダにある重要なデータをバックアップしてください。

## 4000h 独立起動版

[配布イメージから起動](getting-started/INSTALL.md) ・ [空のFD・HDDを準備](tutorials/MEDIA.md) ・ [ALGOの追加](tutorials/ALGO.md) ・ [EMMの設定](tutorials/EMM.md) ・ [トラブル対処](getting-started/TROUBLESHOOTING.md)

4000h版は配布FD・HDDから直接起動します。6000h版はBASIC-M25から起動します。PCとの共有には [drvfile](commands/drivers/drvfile.md) を使います。

## ドキュメントの構成

|目的|読むページ|
|---|---|
|起動方法を選ぶ|[版の選び方](getting-started/OVERVIEW.md) ・ [互換IOCSと必要なROM](hardware/COMPAT_IOCS.md)|
|従来版のディスク生成と版の違い|[Windows コマンドラインでの作成](getting-started/INSTALL_CLI.md) ・ [4000h版と6000h版の違い](getting-started/DIFFERENCES.md)|
|コマンド|[コマンド一覧と書式](commands/README.md)|
|シェルの使い方|[入力と補完](shell/BASIC.md) ・ [パスとファイル属性](shell/FILESYSTEM.md) ・ [環境変数](shell/ENVIRONMENT.md) ・ [起動設定](shell/STARTUP.md) ・ [出力の保存](shell/REDIRECT.md)|
|代表的な運用方法|[テキスト編集](tutorials/EDIT.md) ・ [PCとの共有](tutorials/SHARED_FOLDER.md) ・ [画像表示](tutorials/GRAPHICS.md) ・ [音楽](tutorials/MUSIC.md) ・ [シリアル転送](tutorials/TRANSFER.md) ・ [独立起動版の更新](commands/system/sys.md) ・ [従来版のHDD更新](tutorials/HDD.md)|
|MZの各種仕様|[CPUと起動](hardware/MACHINE.md) ・ [メモリ](hardware/MEMORY.md) ・ [画面と文字](hardware/VIDEO.md) ・ [ディスクと周辺機器](hardware/IO.md)|
|アプリの操作|[アプリケーション別マニュアル](../manuals/README.md)|
|プログラム開発|[処理系の選び方](languages/README.md) ・ [元祖SLANG](../manuals/SLANG.md) ・ [FuzzyBASIC](../manuals/FUZZYBASIC.md)|
|開発環境整備|[ビルド](development/BUILD.md) ・ [SDK](development/SDK.md) ・ [実行形式](development/ABI.md) ・ [メモリ設計](development/MEMORY.md) ・ [ライブラリ](development/LIBRARIES.md) ・ [カーネル](development/KERNEL.md) ・ [ドライバ](development/DRIVERS.md)|
|エラー関連|[エラーの読み方](shell/ERRORS.md) ・ [エラー表](shell/CODES.md)|
|収録内容確認|[ビルド照合表](development/INVENTORY.md)|

このドキュメントには開発環境のコマンドも含まれています。起動ディスクにすべてが入っていない場合があります。フロッピー運用の場合、 FD1: はシステム、FD2: は書込み可能な作業用として読みます。画面のプロンプトは入力例から省いています。
