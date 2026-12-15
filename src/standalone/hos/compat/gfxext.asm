; Optional slashCMD 6. Only publish after checking the split boot and copying bank 03.
 org 6000h
 ld a,i
 di
 jp po,disabled
 ld a,0fbh
 jr saveiff
disabled: xor a
saveiff:
 ld (restoreiff),a
 push iy
 ld (spold),sp
 ld sp,stacktop
 ld hl,(03dbh)
 ld de,5a90h
 or a
 sbc hl,de
 jp nz,refuse
 ld a,(03ddh)
 cp 2
 jp nz,refuse
 ld a,(0543h)
 cp 0d0h
 jp nz,refuse
 ld a,(0470h)
 cp 7
 jp nz,refuse
 ld a,(0547h)
 cp 0d0h
 jp nz,refuse
 in a,(0b4h)
 ld (oldsel),a
 ld a,4
 out (0b4h),a
 in a,(0b5h)
 ld (oldmap),a
 ld a,4
 out (0b4h),a
 ld a,2
 out (0b5h),a
 ld hl,93f0h
 ld de,signature
 ld b,5
compare:
 ld a,(de)
 cp (hl)
 jp nz,wrong
 inc hl
 inc de
 djnz compare
 ; Check all nine BOOT stubs before changing any of them.
 ld iy,stublist
 ld b,9
inspect:
 ld l,(iy+0)
 ld h,(iy+1)
 inc iy
 inc iy
 push hl
 ld a,(hl)
 cp 0c5h
 jp nz,failpop
 inc hl
 ld a,(hl)
 cp 0eh
 jp nz,failpop
 inc hl
 ld a,(iy+16)
 cp (hl)
 jp nz,failpop
 inc hl
 ld a,(hl)
 cp 0cdh
 jp nz,failpop
 inc hl
 ld a,(hl)
 or a
 jp nz,failpop
 inc hl
 ld a,(hl)
 cp 40h
 jr z,nextstub
 cp 5ch
 jp nz,failpop
nextstub:
 pop hl
 djnz inspect
 call putbridge
 ld iy,stublist
 ld b,9
hook:
 ld l,(iy+0)
 ld h,(iy+1)
 inc iy
 inc iy
 ld de,5
 add hl,de
 ld (hl),5ch
 djnz hook
 ld a,4
 out (0b4h),a
 ld a,3
 out (0b5h),a
 ld hl,payload
 ld de,8000h
 ld bc,payloadend-payload
 ldir
 call putbridge
 call restoremap
 ld hl,5c03h
 ld (041ah),hl
 ld a,2
 ld (041ch),a
 ld hl,ids
 ld de,4000h
register:
 ld a,(hl)
 or a
 jr z,success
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
putbridge:
 ld hl,bridge
 ld de,9c00h
 ld bc,bridgeend-bridge
 ldir
 ld de,8
 ret
failpop:
 pop hl
wrong:
 call restoremap
refuse:
 ld hl,1
 jr exitcmd
success:
 ld hl,0
exitcmd:
 ld sp,(spold)
 pop iy
restoreiff: nop
 ret
restoremap:
 ld a,4
 out (0b4h),a
 ld a,(oldmap)
 out (0b5h),a
 ld a,(oldsel)
 out (0b4h),a
 ret
stublist: dw 9a80h,9a88h,9a90h,9a98h,9aa0h,9aa8h,9ae0h,9af8h,9b08h
 dw 45h,48h,49h,4bh,4ch,4dh,4ah,58h,59h
oldsel: db 0
oldmap: db 0
spold: dw 0
signature: db "GX03",3
ids: db 46h,4eh,57h,5bh,5ch,5fh,60h,0
 defs 32,0
stacktop:
payload:
 incbin "gx03.bin"
payloadend:
 if payloadend-payload > 1c00h
 .error Bank 03 code overlaps bridge
 endif
bridge:
 incbin "bridge.bin"
bridgeend:
 if $ > 7ff0h
 .error Extension exceeds command
 endif
 db "slashCMD",6,0
 dw 0e000h,512,992
