; TVRAM一時マッピング共通処理。呼出側が次のEQUを定義し、一度だけincludeする。
; MZ_TV_SLOT=CPU窓番号、MZ_TV_PAGE=元ページ1byte保存先、MZ_TV_INDEX=MMU選択1byte保存先、
; MZ_TV_IFF=LD A,IのAF保存先2bytes。各保存領域はマップ対象窓の外に置く。
; AF/HLを破壊、BC/DE/IX/IYを保持。MAPからUNMAPまでネスト禁止・IOCS呼出し禁止。
; 呼出コード・スタックも対象窓の外に置く。UNMAP後は窓・選択番号・IFFを復元する。
MZ_TV_MAP:
 LD A,I
 PUSH AF
 POP HL
 LD (MZ_TV_IFF),HL
 DI
 IN A,(0B4H)
 LD (MZ_TV_INDEX),A
 LD A,MZ_TV_SLOT
 OUT (0B4H),A
 IN A,(0B5H)
 LD (MZ_TV_PAGE),A
 LD A,MZ_TV_SLOT
 OUT (0B4H),A
 LD A,38H
 OUT (0B5H),A
 RET
MZ_TV_UNMAP:
 LD A,MZ_TV_SLOT
 OUT (0B4H),A
 LD A,(MZ_TV_PAGE)
 OUT (0B5H),A
 LD A,(MZ_TV_INDEX)
 OUT (0B4H),A
 LD HL,(MZ_TV_IFF)
 PUSH HL
 POP AF
 RET PO
 EI
 RET
