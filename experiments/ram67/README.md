# 06h/07h・b05h 同時改修の作業ソース

ブランチ dev/ram67-b05-irq。公開保守とは別の未確定試作。全体の配置と基準は notes/DEVELOPMENT-BRANCHES.md を参照。

- base/module.asm はtrial04bの基礎ソース。通常ビルドで使うsrc/standalone/hos/module.asmとは別の固定レイアウト試作用。
- sio はsio146の完全な自作ソース依存。PDDコード4800～56CAと実行時ワーク5800～59FFを予約する。
- overlay は追加処理のアセンブリ。LOADのobj_load_descriptorは比較中で、採用確定ではない。
- history は従来のパッチ生成スクリプトをそのまま保存した履歴資料。旧labの絶対パスと私有媒体を前提とするため、新環境での統合ビルド手順ではない。
- notes は配置・検証・未解決点。IRQ単体の合格と、BASIC/ゲーム全体の合格を区別する。
- SOURCE-MANIFEST.json はコピー元のソースハッシュと基準コミット。
- tools/build_sources.py は新worktree内のソースから基礎モジュールとSIOを再生成し、元の試作と照合する。私有媒体不要。

SIO単体の新ROMとの組み合わせはIRQ-PAIR-154、LOADの比較候補はFILELOAD-160を参照。現在の試験候補trial20は私有labに残る。trial21はLOAD経路の対照で、不採用。historyから無条件に最新番号を採用しない。

標準Makefileや配布用ローダへの統合、LOADモード規約、マウス認識、全号メニュー、旧b07単独入口の回帰は未完了。コミット・push・公開は本人の確認後に行う。
