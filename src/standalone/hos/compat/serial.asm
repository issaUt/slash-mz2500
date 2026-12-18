if not defined combined
 org 4000h
endif
serialbase equ $
 jp serial
mouse_entry: jp mouse
 jp pump
; Write-only CD shadow. Set by installer before first open.
clock: db 9
; Per-channel records: owner (0/free 1/serial 2/mouse), read/write,
; sticky error, buffer high, control port, saved clock, old OPN route.
cha: db 0,0,0,0,high bufa,0a1h,0,0
chb: db 0,0,0,0,high bufb,0a3h,0,0
 ; serialbase+1Ah = WR1; zero for polling, 10h only with a receive interrupt bridge.
rxmode: db 0
; Read-only mouse ABI. Preserve the three jump slots, clock and WR1.
 if $-mouse_entry != 24
 .error Mouse descriptor position
 endif
 db "MZMS",1,16
 dw chb-4000h,mx-4000h,my-4000h,640,400
serial:
 push iy
 push hl
 push af
 ld a,i
 di
 push af
 pop hl
 ex (sp),hl
 push hl
 pop af
 ld iy,cha
 bit 0,c
 jr z,channel
 ld iy,chb
channel:
 if defined combined
 call ext_dispatch
 else
 call rs
 endif
leave:
 push af
 pop hl
 pop af
 jp po,disabled
 push hl
 pop af
 pop hl
 pop iy
 ei
 ret
disabled:
 push hl
 pop af
 pop hl
 pop iy
 ret
rs:
 push af
 ld a,c
 cp 2
 ld c,(iy+5)
 jr nc,badpop
 pop af
 cp 2
 jp c,success
 jr z,open
 cp 3
 jr z,close
 push af
 ld a,(iy+0)
 cp 1
 jr nz,badpop
 pop af
 cp 4
 jp z,transmit
 cp 5
 jp z,receive
 cp 12
 jp z,success
 jr error
badpop:
 pop af
error:
 ld e,0f2h
failure:
 ld a,e
 or a
 scf
 ret
success:
 xor a
 ld e,a
 ret
open:
 ld a,(iy+0)
 or a
 jr nz,error
 ld a,(ix+1)
 or (ix+3)
 jr nz,error
 ld a,(ix+2)
 cp 3
 jr nz,error
 ld a,(ix+0)
 cp 9
 jr nc,error
 ld d,a
 ld e,1
 jp configure
close:
 ld a,(iy+0)
 cp 2
 jr z,error
 or a
 ret z
release:
 ld c,(iy+5)
 ld hl,0
waitempty:
 ld a,1
 out (c),a
 in a,(c)
 bit 0,a
 jr nz,drained
 dec hl
 ld a,h
 or l
 jr nz,waitempty
drained:
 ld a,18h
 out (c),a
 xor a
 ld (iy+0),a
 ld d,(iy+6)
 call setclock
 bit 1,c
 jr z,success
 ld e,(iy+7)
 call route
 jr success
; E=owner D=baud index
configure:
 ld (iy+0),e
 xor a
 ld (iy+1),a
 ld (iy+2),a
 ld (iy+3),a
 ld a,(clock)
 ld (iy+6),a
 bit 1,c
 jr z,routeok
 dec e
 sla e
 sla e
 sla e
 call route
 ld (iy+7),a
routeok:
 ld a,d
 cp 8
 jr nz,rate
 dec d
rate:
 bit 1,c
 jr nz,rateb
 sla d
 sla d
 sla d
rateb:
 call setclock
 ld a,(iy+0)
 cp 2
 jp z,mouseconfig
 xor a
 out (c),a
 ld a,18h
 out (c),a
 ld a,4
 out (c),a
 ld a,(ix+0)
 cp 8
 ld a,44h
 jr nz,format
 ld a,84h
format:
 out (c),a
 ld a,1
 out (c),a
 ld a,(rxmode)
 out (c),a
 ld a,3
 out (c),a
 ld a,0c1h
 out (c),a
 ld a,5
 out (c),a
 ld a,0eah
 out (c),a
 jp success
setclock:
 ld a,38h
 bit 1,c
 jr z,combine
 ld a,7
combine:
 ld l,a
 and d
 ld h,a
 ld a,l
 cpl
 ld l,a
 ld a,(clock)
 and l
 or h
 and 7fh
 ld (clock),a
 out (0cdh),a
 ret
serialwaitopn:
 in a,(0c8h)
 rlca
 jr c,serialwaitopn
 ret
route:
 call serialwaitopn
 ld a,14
 out (0c8h),a
 call serialwaitopn
 in a,(0c9h)
 ld l,a
 and 0f7h
 or e
 out (0c9h),a
 ld a,l
 and 8
 ret
transmit:
 ld hl,0
txloop:
 xor a
 out (c),a
 in a,(c)
 bit 2,a
 jr nz,send
 dec hl
 ld a,h
 or l
 jr nz,txloop
 ld e,80h
 jp failure
send:
 dec c
 out (c),b
 jp success
receive:
 call drain
 ld a,(iy+3)
 or a
 jr z,fetch
 ld e,a
 ld (iy+3),0
 jp failure
fetch:
 ld a,(iy+1)
 cp (iy+2)
 jr nz,available
 jp success
available:
 ld l,a
 ld h,(iy+4)
 ld b,(hl)
 inc (iy+1)
 ld e,0
 ld a,1
 or a
 ret
; Drain at most eight characters per visit. Ring capacity 255.
drain:
 ld c,(iy+5)
 ld b,8
rxloop:
 xor a
 out (c),a
 in a,(c)
 bit 0,a
 ret z
 ld a,1
 out (c),a
 in a,(c)
 and 70h
 ld e,a
 dec c
 in a,(c)
 inc c
 ld d,a
 ld a,e
 or a
 jr z,good
 ld a,30h
 out (c),a
 jr lost
good:
 ld l,(iy+2)
 ld a,l
 inc a
 cp (iy+1)
 ld e,8
 jr z,lost
 ld h,(iy+4)
 ld (hl),d
 ld (iy+2),a
 jr more
lost:
 ld (iy+3),e
more:
 djnz rxloop
 ret
; CALL from mapped, DI context. Caller owns IRQ acknowledge.
pump:
 push af
 push bc
 push de
 push hl
 push iy
 ld iy,cha
 ld a,(cha)
 or a
 call nz,drain
 ld iy,chb
 ld a,(chb)
 cp 1
 call z,drain
 pop iy
 pop hl
 pop de
 pop bc
 pop af
 ret
 include "mouse.asm"
 if defined combined
 if $ > 5710h
 .error Serial overlaps work API
 endif
 defs 5710h-$,0
 include "work07.inc"
 defs 5760h-$,0
 include "term09.inc"
 if $ > 5800h
 .error TERM overflow
 endif
 endif
 defs (256-($ & 255)) & 255,0
bufa equ $
bufb equ bufa+256
if not defined combined
 defs 512,0
endif

