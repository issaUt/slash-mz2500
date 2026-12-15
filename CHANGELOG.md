# 更新記録

## slash 0.29 ／ kernel 0.5（公開候補）

- 4000h版は互換IOCSで独立起動し、BASIC-M25なしでFD・HDDから利用できます。
- 起動用FD、言語処理系とサンプルのFD、両方の内容を収録した64 MiBのHDDを用意しました。
- SIO-B受信割り込みによるマウスカーソルの自動追従に対応しました。

## slash 0.28 ／ kernel 0.5

- 4000h版の起動用ファイルをビルド結果から生成する make stage を追加。
- 6000h版は FD1 の StartSlash.bas と slashinput を使い、FD2を作業ドライブとして利用できる構成。
- 利用・開発マニュアルの正本を docs/ に配置。make manual でオフライン版を生成。
