# algo　ALGOアプリをメモリに登録する

## 4000h 独立起動版

```text
algo アプリ名 [保存先]
```

[algoinst](algoinst.md) で取り込んだファイルを使います。最初の登録時に `manager.algo` を自動で読み込みます。`algo calc` なら `calc.algo` を登録します。コマンドには拡張子を付けません。旧版の `.obj` は[移行手順](../../tutorials/ALGO.md)に従って改名してください。`ALGO registered` が表示されたら、プロンプトで**ALGOキー**を押してアイコンを選び、Enterで開きます。アプリから戻るときもALGOキーです。

| 入力 | 登録するアプリ |
|---|---|
| `algo calc` | 電卓 |
| `algo calendar` | カレンダー |
| `algo editor` | 純正エディタ |
| `algo color` | カラーシミュレーション |
| `algo directory` | ディレクトリ |

省略時は起動ドライブの `algo/` から読み込みます。別の区画に保存した場合は `algo calc HD2:` のように指定します。登録は再起動まで有効です。毎回使うものは `SLASH.RC` の `set PATH` 行の後に1行ずつ追加します。`rc` では登録行は再実行されません。

[自動登録の例](../../shell/STARTUP.md) ・ [対応アプリと使用手順](../../tutorials/ALGO.md)

[コマンド一覧](../README.md)
