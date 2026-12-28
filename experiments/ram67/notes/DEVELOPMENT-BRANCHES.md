# 開発系統

公開済み main は維持する。通常改修とROM/RAM同時改修を混ぜず、確定した通常修正だけを必要に応じて同時改修へ取り込む。コミットのタイミングは本人に確認し、可能なら公開時にまとめる。今回の整理ではコミット・push・公開・定位置更新を行っていない。

| 系統 | リポジトリ・ブランチ | 作業場所 |
|---|---|---|
| 通常のROM互換性改修 | ipl-compat / dev/maintenance | /home/utsu/work/mz2500/worktrees/ipl-maintenance |
| ROM/RAM同時改修のROM側 | ipl-compat / dev/ram67-b05-irq | /home/utsu/work/mz2500/worktrees/ipl-ram67 |
| ROM/RAM同時改修のRAM側 | slash / dev/ram67-b05-irq | /home/utsu/work/mz2500/worktrees/iocs-ram67 |

mainを直接checkoutし直したり、SLASH本体の別のworktreeを変更したりしない。ROMとRAMは別リポジトリなので同じブランチ名で対応を表し、組み合わせは試験記録で管理する。

通常改修は公開0.1.637の8cb96c81a02b0ec190413e1284c8d7ac76fa36acを基準に、従来の637 trial05のソース差分6ファイルを引き継いだ。生成SHA256は9f96ac42f7f4484f7b1c2c1499143c9a2836e590cd666da8d14ff3c5e4ff115c。元のram67lab/rom68とipl83.romに一致した。

同時改修ROMは同じ基準からlow.asm・driver.asm・rsirq.asmを変更したrom142候補。SHA256は50d731d6c5febdaa74cc436e4dfa6143107ea5d572b7ec399da67a06b01e9c98。通常改修候補の6ファイルはまだ混ぜていない。双方の表示は試験用として0.1.637のままで、内容を版番号だけで識別しない。

RAMは既存試作の基準98c6e8b5b27652eaf1a6de45309ed74fe43f3e82から分岐した。元のD:/home/Codex/ram67devで未コミットだったsrc/standalone/hos/module.asmの差分をコピーし、元worktreeを変更せず保持。追加の隔離実装ソースはexperiments/ram67に整理した。

試験用BASIC・D88・純正ROM・音声・画像・個別テストプログラム・エミュ診断ハーネスは /home/utsu/work/mz2500/lab/basic-m25/ に残す。Gitへ追加しない。旧D:/home/Codexの試作も削除していない。

ROMの再生成はPASMOに /home/utsu/work/mz2500/ipl-compat/.tools/pasmo/pasmo を指定して各worktreeの build.sh を実行する。生成先.buildは除外済み。RAMの独立ソース確認は python3 experiments/ram67/tools/build_sources.py。現在は基礎モジュールとSIO部品の照合であり、通常のSLASHビルドや差し替えBASIC全体の完成を意味しない。
