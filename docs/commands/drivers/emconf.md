# emconf　EMMの宣言容量とディスク容量を設定する

**6000h版では `--disk=1m` は使用できません。** 1 MiBのEMMを搭載していても、6000h版で使えるEMMディスクの容量は640 KiBまでです。

## 4000h 独立起動版

```text
emconf --640k
emconf --1m [--disk=640k / --disk=1m]
```

FD・HDDともに初期値は宣言容量640 KiB、ディスク容量640 KiBです。第1引数で搭載容量をslashに知らせ、`--disk=` で `EMM:` に割り当てる容量を指定します。搭載量の自動検出は行いません。

| 使い方 | 入力 | ディスク外に残る容量 |
|---|---|---:|
| 純正640 KiBボード | `emconf --640k` | なし |
| 1 MiB搭載、上位をバッファ用に残す | `emconf --1m --disk=640k` | 384 KiB |
| 1 MiB搭載、全体をディスクにする | `emconf --1m --disk=1m` | なし |

標準状態で `emconf --1m` だけを実行した場合、ディスクは640 KiBのままです。上位384 KiBを残しても自動でバッファは作られません。

### 設定例

```text
emstat
emconf --1m --disk=640k
emstat
```

`declared:1024 KiB`、`disk:640 KiB`、`region 1: free` を確認します。毎回使う場合は [SLASH.RC](../../shell/STARTUP.md) の `set PATH` 行より後、EMMを使うドライバの登録より前（自動初期化を追加した場合はその前）に `emconf` の行だけを追加します。

**容量を変更する前にファイルを退避してください。** データは自動移行されません。`EMM is in use` と出たら利用中のプログラムを止めます。`disk exceeds memory` は宣言容量を超える指定です。実際の搭載量を超えて宣言しないでください。

[emstat](emstat.md) ・ [初期化と読み戻しの実例](../../tutorials/EMM.md) ・ [format](../system/format.md)

[コマンド一覧](../README.md)
