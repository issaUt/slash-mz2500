# gfxext　互換IOCSのグラフィック機能を拡張する

4000h独立起動版のDISK1とHD1に収録しています。起動時に予約された物理ブロック03hへ描画処理を読み込みます。

```text
gfxext
```

引数はありません。成功するとプロンプトに戻り、再起動まで有効です。毎回有効にする場合は、[SLASH.RC](../../shell/STARTUP.md) のPATH設定後、ALGOの登録前にこの1行を追加します。

46h（POSCK）、4Eh（POINT）、57h（CREP）、5Bh（MOVE）、5Ch（PRI）、5Fh（COCNV）、60h（HROLL）などの入口を登録します。`iocsstat -v 4E` でブロック番号03を確認できます。03hの拡張入口の区分は `Other` です。

## 更新と純正IOCS

起動側の互換IOCSと同じ配布セットの `gfxext` を使ってください。[iocsinst --update](../system/iocsinst.md) で起動側を更新しても、外部コマンドは更新されません。IPL RESET後、新しいDISK1をFD2に入れた場合は `FD2:bin/gfxext` で直接実行できます。

純正IOCSを登録する場合は `gfxext` を省略します。純正IOCSが03hを使っている場合や対応する起動環境がない場合は登録できません。

[コマンド一覧](../README.md)
