; slash用：資料の0570hマップと059Ehエラー入口の契約を実装する。
; ROMの割込み表で未使用と記載された02C4h..02F5hの専用部分を使用。
 DI
 LD (02F5H),A
 LD SP,(0592H)
 LD HL,0570H
 LD BC,08B5H
 XOR A
 OUT (0B4H),A
 OTIR
 LD A,(02F5H)
 LD HL,(059EH)
 JP (HL)
