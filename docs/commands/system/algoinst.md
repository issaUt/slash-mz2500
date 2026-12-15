# algoinst　純正FDからALGOを取り込む

## 4000h 独立起動版

```text
algoinst 読込元FD 保存先
```

純正FDのコピーを書き込み禁止にして使用します。`cp` と同じく、**第1引数が読込元、第2引数が保存先**です。両方とも必須です。FD2からFD1に取り込む場合は `algoinst FD2: FD1:` と入力します。

```text
algoinst FD1: HD2:
ls HD2:algo/
algo calc HD2:
```

保存先はHD1～4またはFD1～4、読込元は別のFDです。検出できた対応アプリとマネージャをASCII名で保存します。`verified` は照合済み、`unchanged` は既存ファイルと一致、`absent` は対象なし、`conflict` は同名ファイルの内容が異なるため中断したことを示します。

純正ファイルを取り込んだ媒体は再配布しないでください。

[algo](algo.md) ・ [取り込みから自動登録まで](../../tutorials/ALGO.md)

[コマンド一覧](../README.md)
