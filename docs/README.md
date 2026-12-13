# MZ-2500 用 slash 利用・開発マニュアル

**第1稿　2026年12月13日** slash 0.28 / kernel 0.5

slash は、MZ-2500 のIOCSを利用した新規 (D)OS です。IOCSをベースに SLANGクロスコンパイラ でビルドされたプログラムをMZ-2500上で手軽に実行できる環境として開発しました。そのため、slash運用には実機IOCSのROMイメージが必要です。またALGO機能なども使えるため、起動ディスクを作るには既存BASIC-M25のディスクイメージも必要です。

まずは起動スタイルによる違いを [起動タイプの選択](getting-started/OVERVIEW.md) から確認し、起動ディスクの生成から開始してください。各コマンドの説明は [コマンド一覧](commands/README.md) から引けます。

## ドキュメントの構成

|目的|読むページ|
|---|---|
|ディスク作成|[導入と起動](getting-started/INSTALL.md) ・ [Windows コマンドラインでの作成](getting-started/INSTALL_CLI.md) ・ [4000h版と6000h版の違い](getting-started/DIFFERENCES.md)|
|シェルの使い方|[入力と補完](shell/BASIC.md) ・ [パスとファイル属性](shell/FILESYSTEM.md) ・ [環境変数](shell/ENVIRONMENT.md) ・ [起動設定](shell/STARTUP.md) ・ [出力の保存](shell/REDIRECT.md)|
|代表的な運用方法|[テキスト編集](tutorials/EDIT.md) ・ [PCとの共有](tutorials/HOST.md) ・ [画像表示](tutorials/GRAPHICS.md) ・ [音楽](tutorials/MUSIC.md) ・ [シリアル転送](tutorials/TRANSFER.md) ・ [HDD更新](tutorials/HDD.md)|
|MZの各種仕様|[CPUと起動](hardware/MACHINE.md) ・ [メモリ](hardware/MEMORY.md) ・ [画面と文字](hardware/VIDEO.md) ・ [ディスクと周辺機器](hardware/IO.md)|
|アプリの操作|[アプリケーション別マニュアル](../manuals/README.md)|
|プログラム開発|[処理系の選び方](languages/README.md) ・ [元祖SLANG](../manuals/SLANG.md) ・ [FuzzyBASIC](../manuals/FUZZYBASIC.md)|
|開発環境整備|[ビルド](development/BUILD.md) ・ [SDK](development/SDK.md) ・ [実行形式](development/ABI.md) ・ [メモリ設計](development/MEMORY.md) ・ [ライブラリ](development/LIBRARIES.md) ・ [カーネル](development/KERNEL.md) ・ [ドライバ](development/DRIVERS.md)|
|エラー関連|[FAQ](FAQ.md) ・ [エラーの読み方](shell/ERRORS.md) ・ [エラー表](shell/CODES.md)|
|収録内容確認|[ビルド照合表](development/INVENTORY.md)|

このドキュメントには開発環境のコマンドも含まれています。起動ディスクにすべてが入っていない場合があります。フロッピー運用の場合、 FD1: はシステム、FD2: は書込み可能な作業用として読みます。画面のプロンプトは入力例から省いています。
