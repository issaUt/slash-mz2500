# sys　起動メディアの新規作成・システム更新

## 4000h 独立起動版

```text
sys FD2:
sys HD3:
```

上はそれぞれ独立した例です。指定するのは転送先だけです。[format](format.md) 直後の空の媒体を使い、対象を確認して `Y` を押します。FDとHDの番号は1～4です。

- `sys FD2:` で作成したD88はFD1に移し、再起動します。
- `sys HD3:` はHD3へ転送し、通常の起動先をHD3に設定します。ほかの区画の起動指定は解除されます。既存区画の起動指定だけを変更する機能はありません。

新規転送の対象はBOOT、互換IOCS、slash本体、保護付きの `slashkrn` です。転送先のルートに見えるファイルは `slashkrn` だけです。`bin/`、`smusic/`、`SLASH.RC`、サンプルは作成しません。配布版のFD・HDDには引き続きコマンド一式が入っています。

再起動後のプロンプトは `slash>` です。`pwd` で起動先を確認できます。`ls` や `cp` を使うときは、配布用DISK1をFD2に入れて `FD2:bin/ls` のように指定します。[外部コマンドの追加例](../../tutorials/MEDIA.md)も参照してください。

### 既存の起動メディアを更新する

`--update` は、既存の4000h版の互換IOCS一式（06hを含む）、BOOT、シェル、`slashkrn` を更新します。**更新先をバックアップし、format は実行しないでください。** 更新先のドライブ設定、HDの起動指定、外部コマンド、`SLASH.RC`、ALGO、ユーザーファイルは維持します。

HD1から起動し、新しいDISK1をFD2に入れた場合の例です。

```text
FD2:bin/sys --update FD2: HD1:
```

第1装置のHD1で起動したまま、第2装置に新しい配布HDDを接続する場合は、次のように更新します。第2装置の先頭区画は `HD5:` です。起動中の環境でも第2装置を読み出せることが前提です。

```text
HD5:/bin/sys --update HD5: HD1:
```

`sys` 自身を含む外部コマンドは自動更新されません。更新成功後は更新先から IPL RESET で起動し直してから、同じ配布版の `bin/attr`、`bin/ls`、`bin/rm`、`bin/mv`、`bin/drvfile`、`bin/sys` を別途コピーしてください。

`--update` では保護中の `slashkrn` も確認後に更新します。既存コマンドと `slashkrn` の保護状態は変わりません。カーネルのサイズと日時は更新元に合わせます。更新前にバックアップを取り、更新元が読めることを確認します。保護中のコマンドを差し替える例です。

~~~text
ls HD5:bin/drvfile
attr -protect:off HD1:bin/drvfile
rm HD1:bin/drvfile
cp HD5:bin/drvfile HD1:bin/.
attr -protect:on HD1:bin/drvfile
ls HD1:bin/drvfile
~~~

各操作の成功を確認してから次に進んでください。最後に `OBJ*` を確認します。`attr`、`rm`、`cp` 自体を置き換えるときは、更新元の `HD5:bin/attr`、`HD5:bin/rm`、`HD5:bin/cp` を使用できます。

HOS: の入力解放に関する修正には、互換IOCSとカーネルの両方が必要です。`--update` を使用し、IPL RESET 後に上記の手順で `bin/drvfile` と `bin/sys` を差し替えます。旧版の `drvfile` には `--close` がありません。[共有フォルダの操作例](../../tutorials/SHARED_FOLDER.md)も参照してください。

新しいDISK1でFD1から起動し、FD2の起動FDを更新する場合はこちらです。

```text
sys --update FD1: FD2:
```

更新元のコマンドを使い、更新元、更新先の順に異なるドライブを指定してください。更新元はFD1～4・HD1～8、更新先はFD1～4・HD1～4です。システム領域の配置とカーネルの登録位置・サイズが一致する媒体に対応します。旧0.29候補の15,978バイトから16,005バイトへの更新は、同じ63セクタに収まるため対応しています。確認画面で `Y` を押すと差分を書き込み、読み戻して照合します。`N` で中止できます。完了まで媒体を交換しないでください。途中での書き込み失敗や電源断に対する自動復元機能はありません。

`Update verified` が表示されたら更新先から起動できる状態にし、**IPL RESET** を行います。

### 互換IOCS一式だけを更新する

シェルとカーネルを残して、BOOTと互換IOCS一式を更新します。06hと07hの処理もセットで入れ替えます。純正IOCSへの切り替えには対応していません。

更新先をバックアップし、**更新元のDISK1に収録された sys** を実行します。HD1から起動して新しいDISK1をFD2に入れた例です。

```text
FD2:bin/sys --iocsonly FD2: HD1:
```

新しいDISK1をFD1から起動した場合は以下のように指定します。

```text
FD1:bin/sys --iocsonly FD1: HD1:
```

転送元、転送先の順です。同じシステム配置の4000h版を使い、更新元はFD1～4・HD1～8、更新先はFD1～4・HD1～4から異なるドライブを指定します。確認画面で更新先と `IOCS update` を確認し、Yで実行、Nで中止します。`Update verified` の後、更新先から起動できる状態にして **IPL RESET** を行ってください。

外部コマンド、`SLASH.RC`、ユーザーファイル、起動区画の指定は維持します。描画拡張の [gfxext](../graphics/gfxext.md) は更新元と同じ配布セットのものを使ってください。

[fdisk](fdisk.md) ・ [転送内容と作成手順](../../tutorials/MEDIA.md) ・ [SLASH.RC](../../shell/STARTUP.md)

[コマンド一覧](../README.md)
