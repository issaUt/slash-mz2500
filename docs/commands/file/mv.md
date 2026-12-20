# mv　名前や配置を変更する

~~~text
mv src dst
~~~

同じドライブで名前を変更する例です。HOST 内の変更には中継側の対応と書込み権限が必要です。

## 操作例

~~~text
mv OLD.TXT NEW.TXT
~~~

## フォルダの名前変更（4000h独立起動版・改名対応の更新FD適用後）

親ディレクトリに移動して、変更前と変更後の名前を指定します。中のファイルや子フォルダはそのまま残ります。

~~~text
mv draft work
cd work
ls
~~~

変更先には未使用の名前を指定します。別の親ディレクトリやドライブへの移動、カレントディレクトリやその祖先の改名はできません。親ディレクトリの登録欄が満杯の場合も改名できません。

フォルダ自身と親の名前欄を順に更新するため、処理中はメディアの取り外しやリセットを避けてください。公開版0.29のままでは使えません。[更新手順](../system/sys.md)に従ってシステムを更新してください。mv コマンドの交換は不要です。

## ドライブ間の移動

~~~text
mv HD1:report.txt EMM:report.txt
~~~

移動先にファイルを作成し、コピーとクローズが成功してから元のファイルを削除します。FD・HD・EMM間では元のファイルの日時を引き継ぎます。同名のファイルがある場合は上書きしません。`copied, but source remains` と表示された場合は両方のファイルを確認してください。

## HOS: 内のファイル名変更（4000h版）

共有フォルダに書き込める状態で `drvfile -w` を登録し、`ls` に表示される名前で指定します。

~~~text
mv HOS:tiny.bas HOS:mini.bas
~~~

例えば共有フォルダの `tiny.bas.BTX` は `mini.bas.BTX` になります。末尾の属性用拡張子とその大文字・小文字を保持します。変更後の表示名は16バイト以内です。共有フォルダ内の別のディレクトリへファイルを移すこともできます。

### 共有フォルダ内のディレクトリ名を変更する

ディレクトリ改名に対応したWindows版またはLinux版の共有ヘルパーと `drvfile -w` が必要です。旧ヘルパーやWeb版では利用できません。共有側が未対応と応答すると、`mv: Directory rename is not supported on this device.` と表示します。

~~~text
mv HOS:old HOS:renamed
cd HOS:renamed/
mv sub sub2
~~~

この例では、共有直下の `old` を `renamed` に変更し、その中の `sub` を `sub2` に変更します。中身のあるディレクトリも同じ親の中で改名できます。変更後の名前は先頭がドットでない表示可能なASCIIで16バイト以内とし、既存の名前は指定できません。現在地やその祖先を改名する場合は、先に対象の親に移ってください。

旧 `HOST:` の一括移動で `not enough RAM for HOST list` と出た場合、まだファイルは移動されていません。対象を絞るか、空きRAMを1ブロック増やしてください。

## 注意点

保護されたファイルは移動も改名もできません。必要な場合は [attr](attr.md) の `-protect:off` で解除してください。

異なる媒体間は cp、読戻し、元の削除を個別に行うと失敗箇所を確認できます。

## 収録先

- 4000h版　`DISK1` の `bin/mv`（HDDでは `HD1:bin/mv`）
- 6000h版　`BASIC_SLASH.D88` の `bin/mv`

標準出力の転送を宣言しています。画面の直接描画や通信内容は対象外です。

実装の入口　`src/slash/commands/file-tools/common/current/mv/MV.SL`

[関連する解説](../../shell/FILESYSTEM.md)　[ls](ls.md) ・ [cat](cat.md) ・ [less](less.md) ・ [cp](cp.md) ・ [rm](rm.md) ・ [mkdir](mkdir.md) ・ [rmdir](rmdir.md) ・ [tree](tree.md) ・ [attr](attr.md) ・ [df](df.md) ・ [dump](dump.md) ・ [filetx](filetx.md)

---

[総合目次](../../README.md) ・ [コマンド一覧](../README.md) ・ [トラブル対処](../../getting-started/TROUBLESHOOTING.md)
