 include "aux-main.inc"
 org 5e00h
trread: jp doread
trstore: jp dostore
traccess: jp doaccess
baseop: ld de,0
cachepage: cp 0
 ret
restoretr: ld sp,0
 jp trbad
trincdone: jp doincdone
doread:
 scf
 jr doaccess
dostore:
 or a
doaccess:
 push hl
 push bc
 push de
 push af
 ld hl,(trptr)
 ld bc,(trptr+1) ; B is the high byte of the 24-bit pointer
 ld de,(trbase)
 ld a,d
 or e
 jr nz,trmapped
 ld a,b
 or a
 jp nz,trfail
 ld a,h
 cp 10h
 jp c,trfail
 and 0e0h
 cp 40h
 jr z,trfail
 jp trdirect
 defs 4,0
trmapped:
 ; During this transfer the mapping table is immutable. A checked
 ; four-byte group reuses the current array page until its 8 KiB edge.
 ld a,(trfour)
 or a
 jr z,trlookup
 ld a,h
 and 1fh
 or l
 jr nz,cached
trlookup:
 ld a,b
 cp 32
 jr nc,trfail
 rlca
 rlca
 rlca
 ld b,a
 ld a,h
 rlca
 rlca
 rlca
 and 7
 or b
 push hl
 ld l,a
 ld h,0
 add hl,de
 ld a,h
 and 0e0h
 cp 40h
 jr z,trtablefail
 sub 0a0h
 cp 40h
 jr c,trtablefail
trtable:
 call leasetable
 pop hl
 cp 32
 jr nc,trfail
 cp 2
 jr z,trfail
 ; Map the array through MMR5, leaving the current VRAM page in MMR6.
 call cachepage
 jr z,cached
 ld (cachepage+1),a
 ld c,a
 ld a,5
 out (0b4h),a
 ld a,c
 out (0b5h),a
cached:
 ld a,h
 and 31
 or 0a0h
 ld h,a
trready:
 if defined split7
 ld a,(trfour)
 or a
 jr z,trsingle
 pop af
 jp trcopy4
trsingle:
 endif
 pop af
 jr c,trfetch
 ld (hl),a
trfetch:
 ld a,(hl)
 ld hl,(trptr)
 inc hl
doincdone:
 ld (trptr),hl
 ld d,a
 ld a,h
 or l
 jr nz,trdone
 ld hl,trhigh
 inc (hl)
trdone:
 ld a,d
 pop de
 pop bc
 pop hl
 ret
trtablefail:
trfail:
 jp restoretr
trcopy4:
 push iy
 pop de
 ld a,(trwrite)
 or a
 jr nz,trcopydir
 ex de,hl
trcopydir:
 ld bc,4
 ldir
 ld hl,(trptr)
 ld de,4
 add hl,de
 jp trincdone
trquicktail:
 inc hl
 ld (hl),d
 inc hl
 ld (hl),e
 ld hl,(trptr)
 inc hl
 inc hl
 inc hl
 inc hl
 ld (trptr),hl
 ld a,h
 or l
 ret nz
 ld hl,trhigh
 inc (hl)
 or a
 ret
