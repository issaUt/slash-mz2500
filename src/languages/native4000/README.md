# slash 4000h 版の言語処理系

- [BBCZ80](https://github.com/rtrussell/BBCZ80) を公開された Richard T. Russell 氏に感謝いたします。MZ-2500 向け BBC BASIC は、この実装をもとに IOCS に対応させました。
- [Z80AS](https://github.com/Laci1953/Z80AS) の Ladislau Szilagyi 氏、Hector Peraza 氏をはじめ、アセンブラの開発と公開に携わった皆様に感謝いたします。
- クロスアセンブラ [AILZ80ASM](https://github.com/AILight/AILZ80ASM) の AILight 氏と [Pasmo](https://pasmo.speccy.org/pasmodoc.html) の Julián Albo 氏に感謝いたします。言語処理系や互換 IOCS のビルドに活用しています。

BBCZ80 の改変版には bbc/licence.txt が適用されます。Z80AS の移植版は GPL-2.0-or-later です。z80as/port/LICENSE_NOTES.md、COPYING および third_party/Z80AS/LICENSE を参照してください。

Ruby と AILZ80ASM を PATH に置き、このディレクトリで `ruby build.rb out` を実行すると、同梱の移植済み ASM から両 OBJ を生成します。Z80AS の上流ソースと移植部から Z80AS.ASM を再生成する場合のみ、既存の z80as/port/prepare.py を使用します。2026-12-15 に移植部の OBJ 確保を DE=F600h 方式に変更しました。
