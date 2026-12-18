; DI, 03 mapped. One foreground context per code bank, no IRQ clients.
; Choose longest free run (ties: lowest address), claim only first block.
lease:
 xor a
 ld (owned),a
 ld hl,workbase
 ld b,1
 ld c,0
 ld a,(workbusy)
 ld d,a
leasewalk:
 ld a,b
 and d
 jr nz,leaseskip
 ld a,b
 ld e,0
leaselen:
 inc e
 add a,a
 cp 1 SHL IOCS_WORK_BLOCKS
 jr nc,leasetest
 push af
 and d
 jr nz,leasebreak
 pop af
 jr leaselen
leasebreak:
 pop af
leasetest:
 ld a,c
 cp e
 jr nc,leaseskip
 ld c,e
 ld (leasebase),hl
 ld a,b
 ld (leasenext),a
leaseskip:
 inc h
 inc h
 sla b
 ld a,b
 cp 1 SHL IOCS_WORK_BLOCKS
 jr c,leasewalk
 ld a,c
 or a
 scf
 ret z
 ld hl,(leasebase)
 ld (leaseend),hl
growlease:
 ld a,(leasenext)
 cp 1 SHL IOCS_WORK_BLOCKS
 ccf
 ret c
 ld hl,workbusy
 ld b,a
 and (hl)
 scf
 ret nz
 ld a,b
 or (hl)
 ld (hl),a
 ld a,(owned)
 or b
 ld (owned),a
 sla b
 ld a,b
 ld (leasenext),a
 ld hl,(leaseend)
 inc h
 inc h
 ld (leaseend),hl
 ld hl,(leasebase)
 or a
 ret
releaselease:
 ld a,(owned)
 cpl
 ld hl,workbusy
 and (hl)
 ld (hl),a
 xor a
 ld (owned),a
 ret
leasebase: dw 0
leaseend: dw 0
leasenext: db 0
owned: db 0
 if not defined native03
; Caller array table may live behind the work window. No stack while hidden.
leasetable:
 ld a,h
 and 0e0h
 cp 60h
 ld a,(hl)
 ret nz
 ld a,3
 out (0b4h),a
 ld a,(poolold3)
 out (0b5h),a
 ld a,(hl)
 ld c,a
 ld a,3
 out (0b4h),a
 ld a,workbank
 out (0b5h),a
 ld a,c
 ret
 endif
