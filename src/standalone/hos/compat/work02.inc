mode equ 5b20h+0
stride equ 5b20h+1
mask equ 5b20h+2
height equ 5b20h+3
maxx equ 5b20h+5
wrap equ 5b20h+7
page equ 5b20h+9
pagebase equ 5b20h+10

; Call-local work. Transfer, text and shape fields are mutually exclusive.
ink equ gtemp+0 ; draw.asm
oldbank equ gtemp+1 ; draw.asm
px equ gtemp+2 ; draw.asm
py equ gtemp+4 ; draw.asm
current equ gtemp+6 ; draw.asm
xorink equ gtemp+7 ; draw.asm
clrsave equ gtemp+8 ; draw.asm
xright equ gtemp+12 ; draw.asm
xend equ gtemp+13 ; draw.asm
dx equ gtemp+15 ; draw.asm
dy equ gtemp+17 ; draw.asm
sx equ gtemp+19 ; draw.asm
sy equ gtemp+21 ; draw.asm
err equ gtemp+23 ; draw.asm
boxfirst equ gtemp+25 ; shapes.asm
boxlast equ gtemp+27 ; shapes.asm
boxstop equ gtemp+29 ; shapes.asm
rx equ gtemp+31 ; shapes.asm
ry equ gtemp+33 ; shapes.asm
runs equ gtemp+35 ; shapes.asm
tailptr equ gtemp+37 ; shapes.asm
cx equ gtemp+39 ; fan.asm
cy equ gtemp+41 ; fan.asm
theta equ gtemp+43 ; fan.asm
lastangle equ gtemp+45 ; fan.asm
radius equ gtemp+47 ; fan.asm
target equ gtemp+48 ; fan.asm
source equ gtemp+52 ; extra.asm
grows equ gtemp+54 ; extra.asm
remain equ gtemp+55 ; extra.asm
kind equ gtemp+56 ; extra.asm
yscale equ gtemp+57 ; extra.asm
xscale equ gtemp+58 ; extra.asm
gangle equ gtemp+59 ; extra.asm
fontptr equ gtemp+60 ; extra.asm
firstscan equ gtemp+62 ; extra.asm
trwrite equ gtemp+43 ; transfer.asm
trptr equ gtemp+44 ; transfer.asm
trhigh equ gtemp+46 ; transfer.asm
trwidth equ gtemp+47 ; transfer.asm
trheight equ gtemp+49 ; transfer.asm
trhalf equ gtemp+51 ; transfer.asm
trbyte equ gtemp+52 ; transfer.asm
trfour equ gtemp+53 ; transfer.asm
ptbg equ gtemp+63 ; pattr8.asm
trleft equ gtemp+58 ; transfer.asm
ptmask equ gtemp+64 ; pattr8.asm
trright equ gtemp+59 ; transfer.asm
ptrotated equ gtemp+65 ; pattr8.asm
trrot equ gtemp+60 ; transfer.asm
ptbits equ gtemp+66 ; pattr8.asm
seedbuf equ gtemp+43 ; shapes.asm
penbits equ gtemp+113 ; extra.asm

; Published and caller-visible state at 0Dxxh is unchanged.
; penbits at +113 is retained across calls and must never share transient data.
left equ 5b20h+11
top equ 5b20h+13
right equ 5b20h+15
bottom equ 5b20h+17
