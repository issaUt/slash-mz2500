; Planar tile rows, MSB left. Cache source before mapping the VRAM window.
; Shared scratch starts on a 256-byte boundary.
; tilelen is in work03.inc
; planes is in work03.inc
; rowptr is in work03.inc
boxpattern:
 ld hl,workbase
 ld l,(ix+11)
 ld h,(ix+12)
 ld a,(ix+13)
 call loadtile
 jp fillbox
loadtile:
 or a
 jp z,error
 ld (tilelen),a
 ld c,a
 ld b,0
 ld a,(mask)
 cp 255
 ld a,4
 jr nz,planesok
 add a,a
planesok:
 ld (planes),a
 dec a
 and c
 jp nz,error
 ld de,workbase
 call usercopy
 ret
tilerow:
 ld hl,(ay)
 ld a,(planes)
 cp 8
 jr nz,four
 add hl,hl
four:
 add hl,hl
 add hl,hl
 ld a,(tilelen)
 ld e,a
 ld d,0
rowmod:
 or a
 sbc hl,de
 jr nc,rowmod
 add hl,de
 ld a,workbase/256
 ld h,a
 ld (rowptr),hl
 ret
tilepixel:
 ld hl,(rowptr)
 ld a,(ax)
 and 7
 inc a
 ld b,a
 ld a,1
tileshift:
 rrca
 djnz tileshift
 ld e,a
 call fourbits
 ld c,a
 ld a,(planes)
 cp 8
 ld a,c
 jr nz,tiledone
 rlca
 rlca
 rlca
 rlca
 ld c,a
 call fourbits
 or c
tiledone:
 ld (colour),a
 ret
fourbits:
 ld d,0
 ld b,4
plane:
 ld a,(hl)
 and e
 neg
 rr d
 inc hl
 djnz plane
 ld a,d
 rrca
 rrca
 rrca
 rrca
 ret

; IOCS single precision radians. 804 steps per revolution, connected with
; half-open Bresenham edges so adjacent edges do not XOR their shared endpoint.
arc:
 ld a,(ix+1)
 cp 4
 jp nc,error
 ld (operation),a
 ld a,(ix+0)
 ld (colour),a
 ld a,(ix+8)
 cp 4
 jp nc,error
 ld (radii),a
 ld a,(ix+19)
 cp 81h
 jp nz,error
 ld a,(ix+20)
 or (ix+21)
 or (ix+22)
 or (ix+23)
 jp nz,error
 ld l,(ix+2)
 ld h,(ix+3)
 ld (cx),hl
 ld l,(ix+4)
 ld h,(ix+5)
 ld (cy),hl
 ld l,(ix+6)
 ld h,(ix+7)
 ld a,h
 cp 8
 jp nc,error
 ld (radius),hl
 push ix
 pop hl
 ld de,9
 add hl,de
 call angle
 jp c,error
 ld (theta),hl
 push ix
 pop hl
 ld de,14
 add hl,de
 call angle
 jp c,error
 ld (lastangle),hl
 ld de,(theta)
 or a
 sbc hl,de
 jr nc,arcforward
 ld de,804
 add hl,de
arcforward:
 ld (remaining),hl
 ld (sweep),hl
 ld hl,0ffffh
 ld (pattern),hl
 call initwrite
 ld hl,(cx)
 ld (ax),hl
 ld hl,(cy)
 ld (ay),hl
 call endpoint
 ld a,(radii)
 and 1
 call nz,walk
 ld hl,(bx)
 ld (ax),hl
 ld (firstx),hl
 ld hl,(by)
 ld (ay),hl
 ld (firsty),hl
arcloop:
 ld hl,(remaining)
 ld a,h
 or l
 jr z,arcend
 dec hl
 ld (remaining),hl
 ld hl,(theta)
 inc hl
 ld (theta),hl
 call endpoint
 call walk
 jr arcloop
arcend:
 ld a,(radii)
 bit 1,a
 jr z,noendline
 ld hl,(cx)
 ld (bx),hl
 ld hl,(cy)
 ld (by),hl
 call walk
 ld a,(radii)
 bit 0,a
 jp nz,ok
 jr arcfinal
noendline:
 ld hl,(ax)
 ld de,(firstx)
 or a
 sbc hl,de
 jr nz,arcfinal
 ld hl,(ay)
 ld de,(firsty)
 sbc hl,de
 jr nz,arcfinal
 ld hl,(sweep)
 ld de,804
 or a
 sbc hl,de
 jr nz,arcfinal
 ld hl,(radius)
 ld a,h
 or l
 jp nz,ok
arcfinal:
 call renderpx
 jp ok
endpoint:
 ld hl,(theta)
 call arcsin
 ld hl,(cy)
 or a
 sbc hl,de
 ld (by),hl
 ld hl,(theta)
 ld de,201
 add hl,de
 call arcsin
 ld hl,(cx)
 add hl,de
 ld (bx),hl
 ret
arcsin:
 ld b,0
 ld de,201
quadrant:
 or a
 sbc hl,de
 jr c,fold
 inc b
 jr quadrant
fold:
 add hl,de
 bit 0,b
 jr z,arclookup
 ex de,hl
 or a
 sbc hl,de
arclookup:
 ld de,(radius)
 ld a,l
 cp 201
 jr z,signarc
 ld de,sines
 add hl,de
 ld a,(hl)
 ld hl,(radius)
 ld e,l
 ld d,0
 call times8
 ld e,h
 ld d,0
 jr nc,highpart
 inc de
highpart:
 push de
 ld hl,(radius)
 ld e,h
 ld d,0
 call times8
 pop de
 add hl,de
 ex de,hl
signarc:
 bit 1,b
 ret z
 ld hl,0
 or a
 sbc hl,de
 ex de,hl
 ret
times8:
 ld hl,0
 ld c,8
mulbit:
 rrca
 jr nc,skipadd
 add hl,de
skipadd:
 sla e
 rl d
 dec c
 jr nz,mulbit
 bit 7,l
 jr z,noround
 scf
 ret
noround:
 or a
 ret
; cx is in work03.inc
; cy is in work03.inc
; theta is in work03.inc
; lastangle is in work03.inc
; remaining is in work03.inc
; sweep is in work03.inc
; radius is in work03.inc
; firstx is in work03.inc
; firsty is in work03.inc
; radii is in work03.inc
; Discover vertical bands before changing VRAM.
; This also works when the tile contains the boundary or original colour.
; These two pointers reuse inactive transfer fields during flood.
spanbase equ trptr
borderlist equ trbase
; tail is in work03.inc
; limitx is in work03.inc
; bordercount is in work03.inc
flood:
 ld hl,workbase
 xor a
 ld (tilelen),a
 ld (operation),a
 ld l,(ix+0)

 ld h,(ix+1)
 ld (ax),hl
 ld l,(ix+2)
 ld h,(ix+3)
 ld (ay),hl
 ld a,(ix+7)
 or a
 jr z,plainpaint
 cp 1
 jp nz,error
 ld l,(ix+8)
 ld h,(ix+9)
 ld a,(ix+10)
 call loadtile
 jr discover
plainpaint:
 ld a,(ix+9)
 ld (colour),a
 ld de,workbase
discover:
 ; DE follows the optional tile. Keep the first border as an immediate
 ; and append only additional colours before the discovered bands.
 ld a,(ix+6)
 dec a
 cp 126
 jp nc,error
 ld (bordercount),a
 ld c,a
 ld b,0
 ld l,(ix+4)
 ld h,(ix+5)
 call userread
 ld (borderfirst+1),a
 inc hl
 ld (borderlist),de
 ld a,c
 or a
 jr z,queuebase
 call usercopy
queuebase:
 ld (spanbase),de
 ld (tail),de
 jr discoveryready
discoveryready:
 call initwrite

 call eligible
 jp nz,ok
 ld ix,initialspan
 call addspan
 ld ix,(spanbase)
processspan:
 call unpack
 ld (limitx),de
 dec hl
 ld (ay),hl
 call adjacent
 call unpack
 call bandheight
 ld e,a
 ld d,0
 add hl,de
 inc hl
 ld (ay),hl
 call adjacent
 call nextspan

 jr nz,processspan
 ld ix,(spanbase)
drawspan:
 call unpack
 ld (ay),hl
 ld (limitx),de
 call bandheight
 ld (rowcount),a
drawband:
 call spanstart
 ld a,(tilelen)
 or a
 jr nz,drawtile
 ld de,(limitx)
 call solidrow
 jr banddone
drawtile:
 call tilerow
drawone:
 call tilepixel
 call checkedpx
 call stepwithin
 jr nc,drawone
banddone:
 ld hl,(ay)
 inc hl
 ld (ay),hl
 ld hl,rowcount
 dec (hl)
 jp p,drawband
 call nextspan
 jr nz,drawspan
 jp ok
bandheight:
 ld a,(ix+1)
 and 70h
 rept 4
 rrca
 endm
 ret
nextspan:
 ld de,4
 add ix,de
 push ix
 pop hl
 ld de,(tail)
 or a
 sbc hl,de
 ret
; X0 low, Y8:H2..0:X1hi:X0hi, X1 low, Y low. Height is H+1.
unpack:
 ld l,(ix+3)
 ld h,0
 bit 7,(ix+1)
 jr z,shorty
 inc h
shorty:
 ld e,(ix+2)
 ld a,(ix+1)
 rrca
 rrca
 and 3
 ld d,a
 ret
spanstart:
 ld l,(ix+0)
 ld a,(ix+1)
 and 3
 ld h,a
 ld (ax),hl
 ret
stepwithin:
 ld hl,(ax)
 inc hl
 ld (ax),hl
 ex de,hl
 ld hl,(limitx)
 or a
 sbc hl,de
 ret
adjacent:
 call spanstart
findrun:
 call eligible
 jr nz,stepone
 ; If the pixel is in a known run, skip to its end.
 ld iy,(spanbase)
lookupspan:
 push iy
 pop hl
 ld de,(tail)
 or a
 sbc hl,de
 jr z,newrun
 ld hl,(ay)
 ld e,(iy+3)
 ld d,0
 bit 7,(iy+1)
 jr z,knownlow
 inc d
knownlow:
 or a
 sbc hl,de
 ld a,h
 or a
 jr nz,nextknown
 ld a,(iy+1)
 and 70h
 rept 4
 rrca
 endm
 cp l
 jr c,nextknown
 ld hl,(ax)

 ld e,(iy+0)
 ld a,(iy+1)
 and 3
 ld d,a
 or a
 sbc hl,de
 jr c,nextknown
 ld l,(iy+2)
 ld a,(iy+1)
 rrca
 rrca
 and 3
 ld h,a
 ld de,(ax)
 or a
 sbc hl,de
 jr c,nextknown
 add hl,de
 ld (ax),hl
 jr stepone
nextknown:
 ld de,4
 add iy,de
 jr lookupspan
newrun:
 call addspan
 jp c,adjacent
stepone:
 call stepwithin
 jr nc,findrun
 ret
initialspan: db 0,70h,0,0
rowcount equ best
newspan equ srcx
addspan:
 ld hl,(ax)
 push hl
extendleft:
 ld hl,(ax)
 dec hl
 ld (ax),hl
 call eligible
 jr z,extendleft
 ld hl,(ax)
 inc hl
 ex de,hl
 ld hl,newspan
 ld (hl),e
 inc hl
 ld a,(ay+1)
 rrca
 or d
 ld (hl),a
 inc hl
 pop de
 push hl
 ld (ax),de
extendright:
 ld hl,(ax)
 inc hl
 ld (ax),hl
 call eligible
 jr z,extendright
 ld hl,(ax)
 dec hl
 ld (ax),hl
 ex de,hl
 pop hl
 ld (hl),e
 inc hl
 ld (hl),d
 inc hl
 ld a,(ay)
 ld (hl),a
 ; Only identical runs may extend the current band.
 call bandheight
 cp 7
 jr nc,appendspan
 ld hl,(newspan)
 ld a,h
 and 3
 ld h,a
 ld e,(ix+0)
 ld a,(ix+1)
 and 3
 ld d,a
 or a
 sbc hl,de
 jr nz,appendspan
 call unpack
 push hl
 ld hl,(newspan+2)
 or a
 sbc hl,de
 pop hl
 jr nz,appendspan
 ld de,(ay)
 or a
 sbc hl,de
 jr c,mergebelow
 ld a,(ix+1)
 and 7fh
 bit 0,d
 jr z,toplow
 or 80h
toplow:
 ld (ix+1),a
 ld (ix+3),e
mergebelow:
 ld a,(ix+1)
 add a,10h
 ld (ix+1),a
 ; Continue exploring the newly exposed edge in the same direction.
 call unpack
 ld de,(ay)
 or a
 sbc hl,de
 ex de,hl
 jr z,moreabove
 inc hl
 jr moreedge
moreabove:
 dec hl
moreedge:
 ld (ay),hl
 scf
 ret
appendspan:
 ld hl,(tail)
 ld de,3
 add hl,de
 ld de,workbase+workbytes
 or a
 sbc hl,de
 jr c,spanfits
 jp error
spanfits:
 ld hl,newspan+1
 ld a,(newspan+3)
 rlca
 rlca
 or (hl)
 ld (hl),a
 ld a,(newspan+4)
 ld (newspan+3),a
 dec hl
 ld de,(tail)
 ld bc,4
 ldir
 ld (tail),de
 or a
 ret
eligible:

 ld hl,(ax)
 ld de,(ay)
 call checkxy
 jr c,outside
 call readpixel
borderfirst: cp 0
 jr z,outside
 ld hl,bordercount
 ld c,(hl)
 inc c
 dec c
 ret z
 ld b,0
 ld hl,(borderlist)
 cpir
 jr z,outside
 xor a
 ret
outside:
 ld a,1
 or a
 ret

; PATTR source and descriptor are copied before banking out page 3.
pattern03:
 ld a,(ix+1)
 cp 6
 jp nc,error
 ld (ptmode),a
 cp 4
 jr c,logicalpt
 xor a
logicalpt:
 ld (operation),a
 ld a,(ix+0)
 ld (ptfg),a
 ld (0cfdh),a
 ld a,(ix+2)
 ld (ptbg),a
 ld a,(ix+6)
 ld (ptdown),a
 ld a,(ix+7)
 or a
 jp z,error
 ld (ptheight),a
 ld c,(ix+3)
 ld b,0
 ld a,c
 ld (ptend),a
 or a
 jp z,ok
divpt:
 sub (ix+7)
 jp c,error
 jr nz,divpt
 ld l,(ix+4)
 ld h,(ix+5)
 push bc
 push hl
 ld hl,workbase
 ex de,hl
 pop hl
 pop bc
 ld iy,workbase
 call usercopy
 call initwrite
ptglyph:
 ld hl,(0d05h)
 ld (ay),hl
 ld a,(ptheight)
 ld b,a
ptline:
 push bc
 ld hl,(0d03h)
 ld (ax),hl
 ld c,(iy+0)
 inc iy
 call ptfast
 jr nc,ptadvanced
 ld b,8
ptdot:
 rlc c
 push bc
 ld a,(ptfg)
 jr c,ptset
 ld a,(ptmode)
 cp 4
 jr z,ptskip
 cp 5
 jr z,ptreset
 ld a,(ptbg)
ptset:
 ld (colour),a
 ld a,(ptmode)
 cp 5
 jr z,ptor
 call renderpx
 jr ptskip
ptor:
 ld a,1
 jr ptop
ptreset:
 ld a,(ptfg)
 cpl
 ld (colour),a
 ld a,3
ptop:
 ld (operation),a
 call renderpx
ptskip:
 ld hl,(ax)
 inc hl
 ld (ax),hl
 pop bc
 djnz ptdot
ptadvanced:
 ld hl,(ay)
 ld a,(ptdown)
 or a
 jr nz,ptforward
 dec hl
 dec hl
ptforward:
 inc hl
 ld (ay),hl
 pop bc
 dec b
 jp nz,ptline
 ld hl,(ax)
 ld (0d03h),hl
 push iy
 pop hl
 ld a,l
 or a
 jp z,ok
 ; Compare the cached source position, independent of the caller's page.
 ld a,(ptend)
 cp l
 jp nz,ptglyph
 jp ok
; ptdown is in work03.inc
; ptmode is in work03.inc
; ptheight is in work03.inc
; ptfg is in work03.inc
; ptbg is in work03.inc
; ptend is in work03.inc
angle:
 ld a,(hl)
 cp 84h
 jr nc,invalidangle
 cp 79h
 jr nc,nonzero
 ld hl,0
 or a
 ret
nonzero:
 ld b,a
 ld a,89h
 sub b
 ld b,a
 inc hl
 bit 7,(hl)
 jr nz,invalidangle
 ld a,(hl)
 or 80h
 inc hl
 ld l,(hl)
 ld h,a
angleshift:
 srl h
 rr l
 djnz angleshift
 jr nc,checkangle
 inc hl
checkangle:
 ld de,805
 or a
 sbc hl,de
 jr nc,invalidangle
 add hl,de
 or a
 ret
invalidangle:
 scf
 ret
sines:
 db 0,2,4,6,8,10,12,14,16,18,20,22,24,26,28,30
 db 32,34,36,38,40,42,44,46,48,50,52,54,56,58,59,61
 db 63,65,67,69,71,73,75,77,79,81,83,84,86,88,90,92
 db 94,96,98,99,101,103,105,107,108,110,112,114,116,117,119,121
 db 123,125,126,128,130,131,133,135,137,138,140,142,143,145,147,148
 db 150,151,153,155,156,158,159,161,163,164,166,167,169,170,172,173
 db 175,176,177,179,180,182,183,185,186,187,189,190,191,193,194,195
 db 197,198,199,200,202,203,204,205,206,208,209,210,211,212,213,214
 db 215,217,218,219,220,221,222,223,224,225,226,227,227,228,229,230
 db 231,232,233,234,234,235,236,237,237,238,239,240,240,241,242,242
 db 243,244,244,245,245,246,246,247,248,248,249,249,249,250,250,251
 db 251,252,252,252,253,253,253,253,254,254,254,254,255,255,255,255
 db 255,255,255,255,255,255,255,255,255,255
; 256-colour retains width16,height16 followed by one byte per pixel.
; 16-colour GGET is routed to bank 02. GPUT accepts its native five-byte header and B/R/G/I bytes.
; Zero table = logical address. Nonzero table indexes 8K RAM pages.
; trwrite is in work03.inc
; trptr is in work03.inc
; trhigh is in work03.inc
; trbase is in work03.inc
; trwidth is in work03.inc
; trheight is in work03.inc
; trsrcbit is in work03.inc
; trbits is in work03.inc
; IY points to four plane bytes following the arguments.
; trhalf is in work03.inc
; trbyte is in work03.inc
transfer03:
 ; IX already addresses a visible descriptor.
 ld hl,workbase
 ex de,hl
 push ix
 pop hl
 push de
 pop ix
 ld bc,17
 ldir
 push de
 pop iy
 ld a,(svc)
 cp 59h
 jr z,gget
 ld a,(ix+13)
 cp 6
 jr z,putmode
 cp 4
 jp nc,error
putmode:
 cp 6
 jr nz,putop
 xor a
putop:
 ld (operation),a
 ld a,1
 jr transfer
gget:
 xor a
transfer:

 ld (trwrite),a

 ld e,(ix+7)
 ld d,(ix+8)
 ld l,(ix+5)
 ld h,(ix+6)
 or a
 sbc hl,de
 jp c,error
 ld bc,4
 ld a,(mask)
 cp 255
 jr z,trlength
 ld a,(trwrite)
 or a
 jr z,trlength
 inc bc
trlength:
 or a
 sbc hl,bc
 jp c,error
 ld (trsize),hl
 ld l,(ix+2)
 ld h,(ix+3)
 add hl,de
 ld (trptr),hl
 ld a,(ix+4)
 adc a,0
 jp c,error
 ld (trhigh),a
 ld l,(ix+0)
 ld h,(ix+1)
 ld (trbase),hl
 ld a,h
 or l
 jr z,directarray
 ld a,6
 out (0b4h),a
 in a,(0b5h)
 ld (old6),a
 ld (arrbank),a
 ld a,1
 ld (arraymapped),a
directarray:
 call initwrite
 ld a,(trwrite)
 or a
 jr z,makeheader
 ld hl,trwidth
 ld b,4
loadheader:
 call trread
 ld (hl),a
 inc hl
 djnz loadheader
 ld a,(mask)
 cp 255
 jr z,trloaded
 call trread
 cp 8
 jp nc,error
 ld (trsrcbit),a
trloaded:
 jr checkrect

makeheader:
 ld l,(ix+13)
 ld h,(ix+14)
 ld e,(ix+9)
 ld d,(ix+10)
 or a
 sbc hl,de
 inc hl
 ld (trwidth),hl
 ld l,(ix+15)
 ld h,(ix+16)
 ld e,(ix+11)
 ld d,(ix+12)
 or a
 sbc hl,de
 inc hl
 ld (trheight),hl
checkrect:
 ld l,(ix+9)
 ld h,(ix+10)
 ld (px),hl
 ld l,(ix+11)
 ld h,(ix+12)
 ld (py),hl
 ld hl,(px)
 ld de,(py)
 call checkxy
 jp c,error
 ld hl,(trwidth)
 ld a,h
 or l
 jp z,error
 dec hl
 ld de,(px)
 add hl,de
 jp c,error
 ex de,hl
 ld hl,(right)
 or a
 sbc hl,de
 jp c,error
 ld hl,(trheight)
 ld a,h
 or l
 jp z,error
 dec hl
 ld de,(py)
 add hl,de
 jp c,error
 ex de,hl
 ld hl,(bottom)
 or a
 sbc hl,de
 jp c,error
 ld hl,(trwidth)
 ld a,(mask)
 cp 255
 jr z,wide
 ld a,(trwrite)
 or a
 jr z,trlegacy
 ld a,(trsrcbit)
 ld e,a
 ld d,0
 add hl,de
 ld de,7
 add hl,de
 rept 3
 srl h
 rr l
 endm
 add hl,hl
 add hl,hl
 jr wide
trlegacy:
 inc hl
 srl h
 rr l
wide:

 ex de,hl
 ld hl,(trsize)
 ld bc,(trheight)
 or a
sizerow:
 sbc hl,de
 jp c,error
 dec bc
 ld a,b
 or c
 jr nz,sizerow
 ld a,(trwrite)
 or a
 jr nz,trstart
 ld hl,trwidth
 ld b,4
saveheader:
 ld a,(hl)
 call trstore
 inc hl
 djnz saveheader
trstart:
 jp fast8
f8slow:
 ld hl,(py)
 ld (ay),hl
trrow:
 ld l,(ix+9)
 ld h,(ix+10)
 ld (ax),hl
 ld bc,(trwidth)
 xor a
 ld (trhalf),a
 ld a,(mask)
 cp 255
 jr z,trdot
 ld a,(trwrite)
 or a
 jr z,trdot
 ld a,(trsrcbit)
 or a
 ld b,a
 ld a,1
 jr z,trfirstbit
trshiftbit:
 rlca
 djnz trshiftbit
trfirstbit:
 ld (trbits),a
 call trloadraw
 ld bc,(trwidth)
trdot:

 push bc
 ld a,(trwrite)
 or a
 jr nz,putdot
 ld hl,(ax)
 ld (px),hl
 ld hl,(ay)
 ld (py),hl
 call readpixel
 call trstore
 jr donedot
putdot:
 ld a,(mask)
 cp 255
 jr z,readbyte
 push iy
 pop hl
 inc l
 inc l
 inc l
 ld a,(trbits)
 ld e,a
 ld d,0
 ld b,4
trplanedecode:
 ld a,(hl)
 and e
 jr z,trplanezero
 scf
 jr trplanebit
trplanezero:
 or a
trplanebit:
 rl d
 dec hl
 djnz trplanedecode
 ld a,(trbits)
 add a,a
 ld (trbits),a
 ld a,d
 jr writeit
readbyte:
 call trread
writeit:
 ld b,a
 ld a,(ix+13)
 cp 6
 ld a,b
 jr nz,storeit
 cpl
storeit:
 ld (colour),a
 call checkedpx
donedot:
 pop bc
 ld hl,(ax)
 inc hl
 ld (ax),hl
 dec bc
 ld a,b
 or c
 jr z,trrowdone
 ld a,(mask)
 cp 255
 jp z,trdot
 ld a,(trwrite)
 or a
 jp z,trdot
 ld a,(trbits)
 or a
 jp nz,trdot
 ld a,1
 ld (trbits),a
 push bc
 call trloadraw
 pop bc
 jp trdot
trrowdone:
 ld hl,(ay)

 inc hl
 ld (ay),hl
 ld hl,(trheight)
 dec hl
 ld (trheight),hl
 ld a,h
 or l
 jp nz,trrow
 jp ok
trloadraw:
 push iy
 pop hl
 ld b,4
trloadloop:
 call trread
 ld (hl),a
 inc hl
 djnz trloadloop
 ret
; trsize is in work03.inc
trread:
 scf
 jr traccess
trstore:
 or a
traccess:
 push hl
 push bc
 push de
 push af
 ld hl,(trptr)
 ld a,(trhigh)
 ld de,(trbase)
 ld b,a
 ld a,d
 or e
 jr nz,trmapped
 ld a,b
 or a
 jp nz,trfail
 ld a,h
 cp 10h
 jp c,trfail
 cp 40h
 jr c,trready
 cp 60h
 jp c,trfail
 cp 80h
 jr c,trslot
 cp 0a0h
 jr nc,trready
 call originalpage
 jr trready
trmapped:
 ld a,b
 cp 32
 jp nc,trfail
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
 sub 80h
 cp 60h
 jr c,trtablefail
trtable:
 call userread
 pop hl
 cp 32
 jr nc,trfail
 cp 2
 jr z,trfail
 cp 3
 jr z,trfail
 ; Array RAM in MMR6, both nibbles remain mapped in MMR4/5.
 ld c,a
 ld a,(arrbank)
 cp c
 jr z,arrready
 ld a,6
 out (0b4h),a
 ld a,c
 ld (arrbank),a
 out (0b5h),a
arrready:
 ld a,h
 and 31
 or 0c0h
 ld h,a
 jr trready
trslot:
 pop af
 call userio
 jr trnext
trready:

 pop af
 jr c,trfetch
 ld (hl),a
trfetch:
 ld a,(hl)
trnext:
 ld hl,(trptr)
 inc hl
trincdone:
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
 pop hl
trfail: jp error
originalpage:
 ld a,(oldbank)
 ld c,a
 jp selectpage
; old6 is in work03.inc
; arrbank is in work03.inc
; arraymapped is in work03.inc
 include "block256.inc"
 include "rows03.inc"
moreend:
 if $ > workbase
 .error Overlap
 endif
