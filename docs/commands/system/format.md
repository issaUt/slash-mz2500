# format　FD・HDD区画・EMMディスクを初期化する

## 4000h 独立起動版

### EMMを初めて使うとき

`format EMM: --if-needed` はディスクの割当範囲がすべてゼロの場合だけ、確認なしで初期化します。1バイトでもゼロ以外なら書き込みません。FDやHDには指定できません。必要な場合のみ [SLASH.RC](../../shell/STARTUP.md) に追加してください。

### 手動で初期化する

**対象のファイルは失われます。** 退避したうえで次の中から目的の操作を1つだけ実行します。

| 例 | 対象 | 確認方法 |
|---|---|---|
| `format FD2:` | 2DD・640 KiBの空のD88 | `Y` |
| `format HD3:` | HDD1の第3区画。[fdisk](fdisk.md) で確保した容量が表示されます | `Y` |
| `format EMM:` | [emconf](../drivers/emconf.md) で設定した640 KiBまたは1 MiBのディスク | `YES` とEnter |

FD・HDの番号は1～4です。起動元と通常起動に指定されたHD区画は対象外です。FD・HDで `Format verified` と出れば完了です。起動用にする場合のみ、続けて [sys](sys.md) で同じ対象にシステムを転送します。

[空のD88とHDDの準備](../../tutorials/MEDIA.md) ・ [EMMの再初期化](../../tutorials/EMM.md)

[コマンド一覧](../README.md)
