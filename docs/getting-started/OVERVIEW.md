# slash の概要

slash は MZ-2500 でファイル操作やプログラムの開発・実行ができる独立起動環境です。

## 配布イメージから直接起動する（4000h独立起動版）

[起動手順](INSTALL.md)に従い、FDなら `DISK1.d88`、HDDなら `slash64.hdd` を使います。FDの言語処理系は `DISK2.d88` にあります。付属の[互換IOCS](../hardware/COMPAT_IOCS.md)で動作するため、BASIC-M25は不要です。純正ALGOは手元のシステムFDから[後で追加](../tutorials/ALGO.md)できます。

## 従来の4000h版を作る場合

従来版0.28の `setup4000.html` は、手元のBASIC-M25から起動FDを作るためのツールです。独立起動版の作成や更新には使いません。

[旧版からの移行とコマンド互換性](DIFFERENCES.md)
