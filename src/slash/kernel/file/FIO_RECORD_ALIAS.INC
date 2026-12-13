; DEFNC and IOCS block transfers map the normal A000h caller page internally.
; Resident buffers in A000h therefore need a stable alias in C000h..DFFFh.
; Call only inside FIO_TRY: it restores all maps/soft maps on an IOCS error.
; No caller data is accessed while slot6 is hidden. Restore before continuing.
FIO_ALIAS_BEGIN:
 LD A,(FS_PAGE)
 JR FIO_ALIAS_ENTER
FIO_ALIAS_CALLER:
 LD A,(FS_CALLER_PAGE)
FIO_ALIAS_ENTER:
 LD (FA_TARGET),A
 LD A,I
 PUSH AF
 DI
 IN A,($B4)
 LD (FA_INDEX),A
 LD A,6
 OUT ($B4),A
 IN A,($B5)
 LD (FA_PAGE),A
 LD A,($0576)
 LD (FA_SOFT),A
 LD A,($057E)
 LD (FA_SOFT+1),A
 LD A,($0586)
 LD (FA_SOFT+2),A
 LD A,(FA_TARGET)
 LD ($0576),A
 LD ($057E),A
 LD ($0586),A
 LD D,A
 LD A,6
 OUT ($B4),A
 LD A,D
 OUT ($B5),A
 LD A,(FA_INDEX)
 OUT ($B4),A
 POP AF
 RET PO
 EI
 RET
FIO_ALIAS_END:
 LD A,I
 PUSH AF
 DI
 LD A,6
 OUT ($B4),A
 LD A,(FA_PAGE)
 OUT ($B5),A
 LD A,(FA_SOFT)
 LD ($0576),A
 LD A,(FA_SOFT+1)
 LD ($057E),A
 LD A,(FA_SOFT+2)
 LD ($0586),A
 LD A,(FA_INDEX)
 OUT ($B4),A
 POP AF
 RET PO
 EI
 RET
FA_INDEX: DB 0
FA_PAGE: DB 0
FA_SOFT: DS 3,0

FA_TARGET: DB 0
