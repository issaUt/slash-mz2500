# 更新記録

## slash 0.31 ／ kernel 0.8（実機確認用）

4000h 独立起動版の更新です。互換 IOCS のシリアル受信に割り込み処理を追加し、256色の画面退避・復元と、320×400 表示で ALGO 終了後に下半分が消える問題を修正しました。旧互換版で退避した256色の画像バッファは再取得してください。

### 0.30 から変わった外部コマンド

HD1 の `bin/` と `smusic/` を比較し、実行形式や共通ライブラリの変更による再ビルド分も含めています。変更は `bin/` の20本です。

| コピー元 | 対象 |
| --- | --- |
| 更新用 FD の `bin/` | `attr`、`cat`、`cp`、`grload`、`iocsstat`、`ls`、`mv`、`rm` |
| 更新用 FD のルート | `HD1SYS` を HD1 用の `bin/sys` としてコピーします |
| 0.31 の通常版 DISK1 の `bin/`（更新用 FD には未収録） | `date`、`df`、`fdisk`、`filetx`、`kmode`、`mkdir`、`rmdir`、`scroll`、`time`、`tree`、`ysend` |

`sys --update` は外部コマンドを交換しません。更新後に FD を抜いて IPL RESET し、HD1 からの再起動後に更新用 FD を FD1 に戻してください。特に `grload` は今回の描画処理と合わせて交換してください。HD1 用のコピー例を示します。

```text
FD1:bin/cp -f FD1:bin/grload HD1:bin/grload
FD1:bin/cp -f FD1:HD1SYS HD1:bin/sys
```

更新用 FD の `bin/sys` は FD1 用です。`HD1SYS` は HD1 専用です。受信側の `xrecv` と `yrecv` は変更ありません。受信割り込みの修正はシステム更新で反映されます。

## slash 0.30 ／ kernel 0.7

4000h 独立起動版の更新です。[0.29 の HDD からの更新手順](docs/commands/system/sys.md)に従って、更新専用 FD を使用してください。0.28 からの直接更新には対応していません。

- 16 KB を超える OBJ の分割コピーに対応しました。FD から HDD への 48 KB のコピーを確認しました。
- `mv` で同じ親ディレクトリ内のフォルダ名を変更できるようになりました。
- 互換 IOCS の 6000h 宛ての読み込みと、シリアル通信の処理を更新しました。
- 画面の退避・復元でブロック表を指定したときの GGET・GPUT の処理を修正しました。
- `algo` で純正とユーザー製のアプリを合わせて最大10件まで登録できます。FD・HDD 共通になり、ドライブを省略すると起動元の `algo/` を参照します。

`sys --update` は外部コマンドを交換しません。HD1 用の `HD1SYS` と共通の `bin/algo` は再起動後にコピーしてください。`cp`、`mv`、`algoinst` の交換は不要です。

## slash 0.29 ／ kernel 0.6

- 4000h版は互換IOCSで独立起動し、BASIC-M25なしでFD・HDDから利用できます。
- 起動用FD、言語処理系とサンプルのFD、両方の内容を収録した64 MBのHDDを用意しました。
- SIO-B受信割り込みによるマウスカーソルの自動追従に対応しました。

## slash 0.28 ／ kernel 0.5

- 4000h版の起動用ファイルをビルド結果から生成する make stage を追加。
- 6000h版は FD1 の StartSlash.bas と slashinput を使い、FD2を作業ドライブとして利用できる構成。
- 利用・開発マニュアルの正本を docs/ に配置。make manual でオフライン版を生成。
