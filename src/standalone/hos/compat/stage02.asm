native03 equ 1
 include "iocswork.inc"
; A000hで実行。02hの主コードとスタブはBOOTが配置済み。
 org 0a000h
 ld hl,pool
 ld de,5400h
 ld bc,poolend-pool
 ldir
 ld hl,aux
 ld de,5e00h
 ld bc,240
 ldir
 ld hl,bridge
 ld de,5c00h
 ld bc,bend-bridge
 ldir
 ld hl,5c03h
 ld (041ah),hl
 ld hl,hooks
 ld b,9
hook:
 ld e,(hl)
 inc hl
 ld d,(hl)
 inc hl
 ld a,5ch
 ld (de),a
 djnz hook
 ; 03hを窓2へ。両バンクで同じ位置にブリッジを置く。
 ld a,2
 out (0b4h),a
 inc a
 out (0b5h),a
 xor a
 ld (workbusy),a
 ld hl,graph
 ld de,4000h
 ld bc,gend-graph
 ldir
 ld hl,bridge
 ld de,5c00h
 ld bc,bend-bridge
 ldir
 ld hl,ids
 ld de,4000h
register:
 ld a,(hl)
 or a
 jr z,unpack
 inc hl
 push hl
 ld l,a
 ld h,0
 ld c,a
 ld b,h
 add hl,hl
 add hl,bc
 ld bc,0300h
 add hl,bc
 ld (hl),e
 inc hl
 ld (hl),d
 inc hl
 ld (hl),3
 pop hl
 inc de
 inc de
 inc de
 jr register
hooks: dw 5a85h,5a8dh,5a95h,5a9dh,5aa5h,5aadh,5ae5h,5afdh,5b0dh
ids: db 46h,4eh,57h,5bh,5ch,5fh,60h,0
unpack:
 ; 媒体はBT5。展開後の常駐ブリッジは従来のBT4 ABIを提供。
 ld a,34h
 ld (200ah),a
 ld a,2
 out (0b4h),a
 ld a,8
 out (0b5h),a
 ld hl,0c000h
 ld de,4000h
 ; フラグは下位ビットから8個。距離0で終了。
group:
 ld a,(hl)
 inc hl
 scf
 rra
 jr token
next:
 srl a
 jr z,group
token:
 jr c,match
 ldi
 jr next
match:
 push af
 ld c,(hl)
 inc hl
 ld a,(hl)
 inc hl
 ld b,a
 and 0f0h
 rrca
 rrca
 rrca
 rrca
 add a,3
 push af
 ld a,b
 and 15
 ld b,a
 or c
 jr z,done
 pop af
 push hl
 ld h,d
 ld l,e
 or a
 sbc hl,bc
 ld c,a
 ld b,0
 ldir
 pop hl
 pop af
 jr next
done:
 pop af
 pop af
 ret
pool: incbin "pool.bin"
poolend:
aux: incbin "arrayaux.bin"
graph: incbin "gx03.bin"
gend:
bridge: incbin "bridge.bin"
bend:
 if $ > 0bde0h
 .error Stage overflow
 endif
