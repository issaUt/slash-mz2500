# emstat　EMMの宣言容量・ディスク容量・上位領域を確認する

## 4000h 独立起動版

```text
emstat
```

引数はありません。`declared` はslashへの宣言値、`active` は使用状況、`disk` はディスクの割り当て容量です。`disk` は空き容量とは異なります。

| 宣言 / ディスク | 表示 | 意味 |
|---|---|---|
| 640 / 640 KiB | `region 1: unavailable` | FD・HDD共通の初期値。上位領域は無効 |
| 1024 / 640 KiB | `region 1: free` | 上位384 KiBが未使用 |
| 1024 / 1024 KiB | `all regions reserved for disk` | 全体をディスクに使用中 |

[emconf](emconf.md) の前後で実行し、[画面例](../../tutorials/EMM.md)と照合してください。

[コマンド一覧](../README.md)
