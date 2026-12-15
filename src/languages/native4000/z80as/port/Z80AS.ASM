ORG 4000H
JP N_ENTRY
; MZ-2500 IOCS / FNC definitions - shared Z80AS syntax
; Source: uploaded IOCS call list PDF and user-supplied IPL ROM
; Notes:
;   - Macro declarations: MACRO <name> <arguments> ... ENDM
;   - SVC uses RST 18H + 1-byte function number.
;   - FNC uses RST 28H + 1-byte function number.
;   - Some names in the source PDF are OCR-unclear; such items are marked.

; ----------------------------------------------------------------------
; Macros
; ----------------------------------------------------------------------
SVC MACRO n
    RST 18H
    DB  n
ENDM
FNC MACRO n
    RST 28H
    DB  n
ENDM

; ----------------------------------------------------------------------
; SVC (RST 18H)
; ----------------------------------------------------------------------
SVC_MONOP      EQU 00H
SVC_CR1        EQU 01H
SVC_CR2        EQU 02H
SVC_CRT1C      EQU 03H
SVC_CRT1X      EQU 04H
SVC_CRTMS      EQU 05H
SVC_LPTOT      EQU 06H
SVC_LPT1C      EQU 07H
SVC_DISP       EQU 08H
SVC_TERM       EQU 09H
SVC_UNUSED_0A  EQU 0AH
SVC_UNUSED_0B  EQU 0BH
SVC_GETL       EQU 0CH
SVC_INKEY      EQU 0DH
SVC_BREAK      EQU 0EH
SVC_HALT       EQU 0FH
SVC_DI         EQU 10H
SVC_EI         EQU 11H
SVC_NEWON      EQU 12H
SVC_DEASC      EQU 13H
SVC_DEHEX      EQU 14H
SVC_CKHEX      EQU 15H
SVC_ASCHL      EQU 16H
SVC_COUNT      EQU 17H
SVC_KKAN       EQU 18H
SVC_JISHO      EQU 19H
SVC_OIOCS      EQU 1AH
SVC_ERRX       EQU 1BH
SVC_KCONV      EQU 1CH
SVC_PTRA       EQU 1DH
SVC_QPOINT     EQU 1EH
SVC_KCALL      EQU 1FH
SVC_BELL       EQU 20H
SVC_PLAY       EQU 21H
SVC_SOUND      EQU 22H
SVC_MCTRL      EQU 23H
SVC_UNUSED_24  EQU 24H
SVC_UNUSED_25  EQU 25H
SVC_PRTIO      EQU 26H
SVC_INPIO      EQU 27H
SVC_CLRIO      EQU 28H
SVC_UNUSED_29  EQU 29H
SVC_PWDS       EQU 2AH
SVC_MKDIR      EQU 2BH
SVC_DEVNM      EQU 2CH
SVC_DEVFN      EQU 2DH
SVC_LUCHK      EQU 2EH
SVC_LOPEN      EQU 2FH
SVC_LOADF      EQU 30H
SVC_SAVEF      EQU 31H
SVC_UNUSED_32  EQU 32H
SVC_RWOPEN     EQU 33H
SVC_BGETL      EQU 34H
SVC_INMSG      EQU 35H
SVC_UNPUT      EQU 36H
SVC_PRSTR      EQU 37H
SVC_CLKL       EQU 38H
SVC_DIR        EQU 39H
SVC_CHDIR      EQU 3AH
SVC_UNUSED_3B  EQU 3BH
SVC_FINIT      EQU 3CH
SVC_DELET      EQU 3DH
SVC_RENAM      EQU 3EH
SVC_LOCK       EQU 3FH
SVC_BRD        EQU 40H
SVC_FFUNC      EQU 41H
SVC_DFUNC      EQU 42H
SVC_ERCVR      EQU 43H
SVC_SWAP       EQU 44H
SVC_CLS        EQU 45H
SVC_POSCK      EQU 46H
SVC_POSSV      EQU 47H
SVC_PSET       EQU 48H
SVC_LINE       EQU 49H
SVC_PATTR      EQU 4AH
SVC_BOX        EQU 4BH
SVC_PAINT      EQU 4CH
SVC_CIRCLE     EQU 4DH
SVC_POINT      EQU 4EH
SVC_HCPY       EQU 4FH
SVC_DFKEY      EQU 50H
SVC_GINIT      EQU 51H
SVC_VIEW       EQU 52H
SVC_SCREN      EQU 53H
SVC_COLOR      EQU 54H
SVC_SYMBL      EQU 55H
SVC_HVIEW      EQU 56H
SVC_CREP       EQU 57H
SVC_GPUT       EQU 58H
SVC_GGET       EQU 59H
SVC_PENSE      EQU 5AH
SVC_MOVE       EQU 5BH
SVC_PRI        EQU 5CH
SVC_CBLOC      EQU 5DH
SVC_CRTI       EQU 5EH
SVC_COCNV      EQU 5FH
SVC_HROLL      EQU 60H
SVC_UNUSED_61  EQU 61H
SVC_UNUSED_62  EQU 62H
SVC_GRINT      EQU 63H
SVC_TINIT      EQU 64H
SVC_MSGX       EQU 65H
SVC_TMOD       EQU 66H
SVC_GPCG       EQU 67H
SVC_SPCG       EQU 68H
SVC_TGET       EQU 69H
SVC_TSCRN      EQU 6AH
SVC_TATR       EQU 6BH
SVC_TWID       EQU 6CH
SVC_TWARE      EQU 6DH
SVC_TDARE      EQU 6EH
SVC_CMOV       EQU 6FH
SVC_TCLR       EQU 70H
SVC_TSCRL      EQU 71H
SVC_CRPUT      EQU 72H
SVC_CRGET      EQU 73H
SVC_SETCG      EQU 74H
SVC_QTEXT      EQU 75H
SVC_CURBL      EQU 76H
SVC_TSUB       EQU 77H
SVC_RS232      EQU 78H
SVC_RTC        EQU 79H
SVC_MOUSE      EQU 7AH
SVC_IOSUB      EQU 7BH
SVC_DVCAL      EQU 7CH
SVC_FDRES      EQU 7DH
SVC_CMT        EQU 7EH
SVC_VOICE      EQU 7FH

; helpful aliases
SVC_PRINTC     EQU SVC_CRT1C
SVC_PRINTX     EQU SVC_CRT1X
SVC_PRINTS     EQU SVC_CRTMS
SVC_GCLS       EQU SVC_CLS

; ----------------------------------------------------------------------
; FNC (RST 28H)
; ----------------------------------------------------------------------
FNC_INT        EQU 00H
FNC_ABS        EQU 01H
FNC_SIN        EQU 02H
FNC_COS        EQU 03H
FNC_TAN        EQU 04H
FNC_LN         EQU 05H
FNC_EXP        EQU 06H
FNC_SQR        EQU 07H
FNC_RND        EQU 08H
FNC_UNUSED_09  EQU 09H
FNC_ATN        EQU 0AH
FNC_SGN        EQU 0BH
FNC_LOG        EQU 0CH
FNC_FRAC       EQU 0DH
FNC_PAI        EQU 0EH
FNC_RAD        EQU 0FH
FNC_FAC        EQU 10H
FNC_DEG        EQU 11H
FNC_FIX        EQU 12H
FNC_CINT       EQU 13H
FNC_CSNG       EQU 14H
FNC_CDBL       EQU 15H
FNC_UNUSED_16  EQU 16H
FNC_UNUSED_17  EQU 17H
FNC_UNUSED_18  EQU 18H
FNC_UNUSED_19  EQU 19H
FNC_UNUSED_1A  EQU 1AH
FNC_UNUSED_1B  EQU 1BH
FNC_UNUSED_1C  EQU 1CH
FNC_UNUSED_1D  EQU 1DH
FNC_UNUSED_1E  EQU 1EH
FNC_UNUSED_1F  EQU 1FH
FNC_ADD        EQU 20H
FNC_SUB        EQU 21H
FNC_MUL        EQU 22H
FNC_DIV        EQU 23H
FNC_CMP        EQU 24H
FNC_MOD        EQU 25H
FNC_YEN        EQU 26H
FNC_POWER      EQU 27H
FNC_NEG        EQU 28H
FNC_RNDMIZ     EQU 29H
FNC_INT0       EQU 2AH
FNC_INT2       EQU 2BH
FNC_FLT0       EQU 2CH
FNC_UNUSED_2D  EQU 2DH
FNC_UNUSED_2E  EQU 2EH
FNC_UNUSED_2F  EQU 2FH
FNC_C_FLAS     EQU 30H
FNC_C_NMFL     EQU 31H
FNC_C_ASF      EQU 32H
FNC_USING      EQU 33H
FNC_C_FLHX     EQU 34H
FNC_CHXF       EQU 35H
FNC_C_NBF      EQU 36H
FNC_C_FXAS     EQU 37H

FALSE	equ	0		; fiction
TRUE	equ	1		; stranger than fiction

VER	equ	47		; version number

VER1	equ	'4'		; most significant version digit
VER2	equ	'8'		; least significant version digit

CR	equ	13
LF	equ	10
TAB	equ	9
EOF	equ	1Ah

DEFLNP	equ	60		; default lines per page, including
				;  header, title and subtitle lines

RECMAX	equ	160		; size of the input line buffer
IDMAX	equ	31		; max identifier length, must be < 32

LNGERR	equ	FALSE		; long error messages

;HDRSZ	equ	24
HDRSZ	equ	32		; min 24, must be a multiple of 8

OSTKSZ	equ	16		; size of operand and operator stacks
CSTKSZ	equ	10		; size of conditionals stack

; Symbol types (upper 3 bits of length field)

RNAME	equ	20h		; register name
RPNAME	equ	40h		; register pair name
RSNAME	equ	60h		; special register name
CONDD	equ	80h		; jump/return conditional name
K_EQUNAME	equ	0A0h		; EQUate label name
DFLNAME	equ	0C0h		; DEFL label name
;COMNAME equ	...		; COMMON name
MULTDEF	equ	0E0h		; multiple-defined label or equate

; Symbol modes (bit masks)

;ASGSYM = 0			; symbol in abs segment
DSGSYM	equ	080h		; symbol in data segment
CSGSYM	equ	040h		; symbol in code segment
BSGSYM	equ	0C0h		; symbol in bss segment
EXTSYM	equ	010h		; external reference (global not in local source)
GBLSYM	equ	020h		; global symbol
CUST3	equ	008h		; symbol in custom3 segment
CUST2	equ	004h		; symbol in custom2 segment
CUST1	equ	002h		; symbol in custom1 segment
UNDEF	equ	001h		; undefined symbol
;
ASG	equ	0
CSG	equ	40H
DSG	equ	80H
BSG	equ	0C0H
;
SEGMASK	equ	0CEh		; segments mask
;
; List options (bit numbers)
;
LISTFL	equ	0		; set if we want a listing
CONDFL	equ	1		; set if we want false conditionals
SYMBLS	equ	2		; set if we want a symbol table
SORTFL	equ	3		; set if we want sorted symbol table
MACRFL	equ	4		; set if we want full macro expansions
XMACFL	equ	5		; set if we want to list only macro lines
				;  that generate object code

; Opcode flags - CPU type

Z80	equ	00h
Z180	equ	10h
Z280	equ	20h

; Type of structures pushed on the dynamic storage stack

STINPF	equ	1		; include/input file state
STMDEF	equ	2		; macro definition
STMEXP	equ	3		; macro expansion/execution
STMBLD	equ	4		; macro build context (for nested macros)
STDEL	equ	0FFh		; deleted entry, awaiting garbage collection


;	Copyright 2022 Ladislau Szilagyi
;
;	Floating point routines for Z80AS assembler
;
;	Used by the DEFF pseudo operator
;
;	TITLE	Z80AS Macro-Assembler
;	SUBTTL	Floating point routines


;
;	atof
;
;	reads a float number
;	returns	the float in (DE,HL)
;	fperr = 1 : overflow
;		0 : no overflow
;	
atof:
	xor	a
	ld	(fperr),a		;erase overflow flag
	ld	(atof__sign_7369676e),a		;sign=0
	ld	(atof__expsign_6578707369676e),a		;expsign=0
	ld	l,a
	ld	h,a
	ld	(atof__float_666c6f6174),hl		;float=0
	ld	(atof__float_666c6f6174+2),hl
	ld	(atof__exp_657870),hl		;exp=0
	ld	(atof__eexp_65657870),hl		;eexp=0
	call	GNC			;get next char
	cp	45			;if -
	jr	nz,atof__seeplus_736565706c7573
	ld	a,1			;sign=1
	ld	(atof__sign_7369676e),a
	call	GNC			;get next char
	jr	atof__getints_676574696e7473
atof__seeplus_736565706c7573:
	cp	43			;if +
	jr	nz,atof__getints_676574696e7473
	call	GNC			;ignore and get next char
atof__getints_676574696e7473:
	call	ISDIG			;is digit?
	jr	c,atof__seedot_736565646f74
	call	atof__AddToFloat_416464546f466c6f6174		;yes
	call	GNC			;get next char
	jr	atof__getints_676574696e7473
atof__seedot_736565646f74:
	cp	46			;is 46
	jr	nz,atof__seeE_73656545
	call	GNC			;yes, get next char
atof__getfracts_676574667261637473:
	call	ISDIG			;is digit?
	jr	c,atof__seeE_73656545
	ld	hl,(atof__exp_657870)		;yes
	dec	hl			;exp=exp-1
	ld	(atof__exp_657870),hl
	call	atof__AddToFloat_416464546f466c6f6174
	call	GNC			;get next char
	jr	atof__getfracts_676574667261637473
atof__seeE_73656545:
	call	UCASE			;char to uppercase
	cp	69			;is 69?
	jr	nz,atof__final_66696e616c
	call	GNC			;yes, get next char
	cp	45			;is 45
	jr	nz,atof__seepluss_736565706c757373
	ld	a,1			;yes, set expsign=1
	ld	(atof__expsign_6578707369676e),a
	call	GNC			;get next char
	jr	atof__geteexp_67657465657870
atof__seepluss_736565706c757373:
	cp	43			;if +
	jr	nz,atof__geteexp_67657465657870
	call	GNC			;ignore and get next char
atof__geteexp_67657465657870:
	call	ISDIG			;is digit?
	jr	c,atof__setexpsign_7365746578707369676e
	call	atof__AddToExp_416464546f457870
	call	GNC			;get next char
	jr	atof__geteexp_67657465657870
atof__setexpsign_7365746578707369676e:
	ld	a,(atof__expsign_6578707369676e)
	or	a			;if expsign=1
	jr	z,atof__final_66696e616c
					;CARRY=0
	ld	de,(atof__eexp_65657870)		;eexp = -eexp
	ld	hl,0
	sbc	hl,de
	ld	(atof__eexp_65657870),hl
atof__final_66696e616c:
	ld	hl,(atof__exp_657870)		;exp += eexp
	ld	de,(atof__eexp_65657870)
	add	hl,de
	ld	(atof__exp_657870),hl
atof__loopdiv10_6c6f6f706469763130:
	ld	hl,(atof__exp_657870)		;while exp < 0
	bit	7,h
	jr	z,atof__loopmul10_6c6f6f706d756c3130
	ld	de,(atof__ten_74656e)		;float = float / ten
	ld	hl,(atof__ten_74656e+2)
	push	hl
	push	de
	ld	de,(atof__float_666c6f6174)
	ld	hl,(atof__float_666c6f6174+2)
	call	atof__fldiv_666c646976
	ld	(atof__float_666c6f6174),de
	ld	(atof__float_666c6f6174+2),hl
	ld	hl,(atof__exp_657870)		;exp++
	inc	hl
	ld	(atof__exp_657870),hl
	jr	atof__loopdiv10_6c6f6f706469763130
atof__loopmul10_6c6f6f706d756c3130:
	ld	hl,(atof__exp_657870)		;while exp > 0
	ld	a,l
	or	h
	jr	z,atof__finis_66696e6973
	ld	de,(atof__ten_74656e)		;float = float * ten
	ld	hl,(atof__ten_74656e+2)
	push	hl
	push	de
	ld	de,(atof__float_666c6f6174)
	ld	hl,(atof__float_666c6f6174+2)
	call	atof__flmul_666c6d756c
	ld	(atof__float_666c6f6174),de
	ld	(atof__float_666c6f6174+2),hl
	ld	hl,(atof__exp_657870)		;exp--
	dec	hl
	ld	(atof__exp_657870),hl
	jr	atof__loopmul10_6c6f6f706d756c3130
atof__finis_66696e6973:
	ld	de,(atof__float_666c6f6174)
	ld	hl,(atof__float_666c6f6174+2)
	ld	a,(atof__sign_7369676e)
	or	a			;if sign == 1
	ret	z
	ld	a,h			;float = - float
	xor	80H
	ld	h,a
	ret
;

atof__AddToFloat_416464546f466c6f6174:
	sub	48
	ld	h,0
	ld	l,a			;HL=digit value
	call	atof__aitof_6169746f66			;(HL,DE)=digit value in float
	push	hl			;(float)(digit value) on stack
	push	de
	ld	de,(atof__float_666c6f6174)
	ld	hl,(atof__float_666c6f6174+2)		;(HL,DE)=float
	push	hl
	push	de			;on stack
	ld	de,(atof__ten_74656e)
	ld	hl,(atof__ten_74656e+2)		;(HL,DE)=ten
	call	atof__flmul_666c6d756c			;ten*float
	call	atof__fladd_666c616464			;+(float)(digit value)
	ld	(atof__float_666c6f6174),de
	ld	(atof__float_666c6f6174+2),hl		;float = ten*float + (float)(digit value)
	ret
;
atof__AddToExp_416464546f457870:
	sub	48
	ld	b,0
	ld	c,a			;BC=digit value
	ld	hl,(atof__eexp_65657870)		;HL=eexp
	add	hl,hl			;HL=eexp*2
	ld	d,h
	ld	e,l			;DE=eexp*2
	add	hl,hl
	add	hl,hl			;HL=eexp*8
	add	hl,de			;HL=eexp*10
	add	hl,bc			;HL=eexp*10 + digit value
	ld	(atof__eexp_65657870),hl
	ret

;
;	This is a set of routines for floating point handling for C
;
;	The format of a floating point number is as follows:
;
;			------------
;			*   sign   *	1 bit
;			*----------*
;			* exponent *	7 bits
;			*----------*
;			* mantissa *	24 bits, normalized
;			------------
;
;		Note that the number is stored with the mantissa in the
;		low order bytes, i.e. the sign is the most significant
;		bit of the most significant byte.
;
;	fpnorm	- passed a floating point number in HLDE (sign and exponent
;		in H) - returns with it normalized.
;
;	Points to note:
;		Normalization consists of shifting the mantissa until there
;		is a 1 bit in the MSB of the mantissa.
;

atof__fpnorm_66706e6f726d:
	ld	a,l		;check for zero mantissa
	or	d
	or	e
	jp	z,atof__fpzero_66707a65726f	;make it a clean zero
	push	hl		;save exponent and sign
	pop	bc		;get the exponent into b
	ld	c,b		;copy into c
	res	7,c		;reset the sign bit
atof_N224:
	bit	7,l		;test the MSB of the mantissa
	jr	nz,atof_N235		;set, no more shifting required
	dec	c		;decrement exponent
	jp	m,atof__fpovrflw_66706f7672666c77	;underflow - set flag and return 0
	ex	de,hl		;get low word in hl
	add	hl,hl		;shift left
	ex	de,hl		;hi word back again
	adc	hl,hl		;shift bit in
	jr	atof_N224		;loop and test again

atof_N235:
	bit	7,b		;test sign
	jr	z,atof_N239		;skip if clear
	set	7,c		;set the new sign bit
atof_N239:
	ld	h,c		;put exponent and sign back where it belongs
	ret			;finished

;	Set the floating overflow flag and return zero. Floating execptions
;	may be caught in which case the appropriate routine will be called.

atof__fpovrflw_66706f7672666c77:
	ld	a,1
	ld	(fperr),a
atof__fpzero_66707a65726f:
	ld	hl,0
	ld	e,l
	ld	d,h
	ret

;	Negate the mantissa in LDE.

atof__negmant_6e65676d616e74:
	push	hl		;save hi byte and sign
	ld	hl,0
	ld	a,l		;zero a as well
	or	a		;reset carry
	sbc	hl,de		;negate low word
	ex	de,hl		;put back in de
	pop	hl		;restore hi byte
	sbc	a,l		;negate the hi byte
	ld	l,a		;put back
	ret			;and return

;	Floating subtraction. The value on the stack is subtracted from the
;	value in HLDE. To simplify matters, we do it thus:
;
;	A-B == A+-B

atof__flsub_666c737562:
	pop	bc		;return address
	exx			;get some other regs
	pop	de		;low word
	pop	hl		;hi word
	ld	a,h		;get sign/exponent
	xor	80h		;toggle sign
	ld	h,a		;put back
	push	hl		;put back on stack
	push	de
	exx			;get other operand back
	push	bc		;and return address

	;fall through to fladd


;	Floating addition:
;		Add the value in HLDE to the value on the stack (under the
;		return address, and return with the argument removed from
;		the stack.

atof__fladd_666c616464:
	ld	a,l		;check 1st operand for zero
	or	d
	or	e		;only need to check mantissa
	exx			;get some spare registers
	pop	bc		;return address
	pop	de		;low word of 2nd operand
	pop	hl		;hi word
	push	bc		;put return address back on stack
	ret	z		;if 1st operand 0, just return 2nd
	ld	a,l		;check for zero 2nd arg
	or	d
	or	e		;if zero, just return the 1st operand
	ld	a,h		;put exponent in a
	exx			;restore 1st operand
	ret	z
	res	7,a		;clear sign
	ld	c,h		;get exponent
	res	7,c		;and clear sign
	sub	c		;find difference
	jr	nc,atof_N318		;if negative,
	exx			; switch operands
	neg			;and make it positive
atof_N318:
	cp	24		;if less than 24 bits difference,
	jr	c,atof_N323		;we can do the add
	exx			;otherwise just return the larger value
	ret
atof_N323:
	or	a		;check for zero difference
	call	nz,atof__fpadjust_667061646a757374	;adjust till equal
	ld	c,h		;save exponent of result
	bit	7,h		;test sign, do we need to negate?
	ld	h,0		;zero fill in case +ve
	jr	z,atof_N332		;no
	call	atof__negmant_6e65676d616e74		;yes
	ld	h,0ffh		;1 fill top byte
atof_N332:
	push	de		;get low word
	exx			;select other bank
	bit	7,h		;test sign, do we need to negate?
	ld	h,0		;zero fill in case +ve
	jr	z,atof_N340		;no
	call	atof__negmant_6e65676d616e74		;yes
	ld	h,0ffh		;1 fill top byte
atof_N340:
	pop	bc		;get low word of other operand
	ex	de,hl		;exchange hi/low
	add	hl,bc
	ex	de,hl		;restore
	exx			;get other bank again
	push	hl		;and hi word
	ld	a,c		;and exponent
	exx
	pop	bc
	adc	hl,bc		;add it in
	sra	h		;now shift down 1 bit to compensate
	rr	l		;propogate the shift
	rr	d
	rr	e
	push	af		;save carry flag
	res	7,a		;clear sign from exponent
	inc	a		;increment to compensate for shift above
	ld	c,a		;save it
	ld	a,h
	and	80h		;mask off low bits
	or	c		;or in exponent
	ld	h,a		;now have it!
	call	m,atof__negmant_6e65676d616e74	;restore mantissa to positive if required
	pop	af		;restore carry flag
	call	c,atof__round_726f756e64		;round up if necessary
	jp	atof__fpnorm_66706e6f726d		;normalize and return!!

;	Round the number in HLDE up by one, because of a shift of bits out
;	earlier

atof__round_726f756e64:
	ld	bc,1		;add in 1 extra bit
	ex	de,hl
	add	hl,bc
	ex	de,hl
	push	hl		;save exponent/sign
	ld	h,0
	ld	c,h
	adc	hl,bc		;add in carry
	pop	bc		;get exponent/sign back
	bit	0,h		;did it cause carry out of l?
	jr	z,atof_N395
	srl	h
	rr	l
	rr	d
	rr	e
	ld	a,b		;get exponent/sign
	and	7fh		;get exponent only
	inc	a		;add one
	ld	c,a
	ld	a,b
	and	80h
	or	c		;now exponent and sign again
	ld	b,a
atof_N395:
	ld	h,b		;restore sign/exponent
	ret

;	Adjust the floating number in HLDE by increasing the exponent by the
;	contents of A. The mantissa must be shifted right to compensate.

atof__fpadjust_667061646a757374:
	and	31		;mask of hi bits - irrelevant
	ld	b,a		;put in a suitable register for loop count
atof_N405:
	srl	l
	rr	d
	rr	e
	inc	h		;increment exponent - it will not overflow
	djnz	atof_N405		;loop if more
	ret			;finito

;	Get the right operand into HLDE', leave the left operand
;	where it is in HLDE, but make both of them +ve. The original
;	exponents/signs are left in C and B, left and right operands
;	respectively.

atof__fsetup_667365747570:
	pop	bc		;top return address
	exx
	pop	bc		;outer return address
	pop	de		;low word
	pop	hl		;hi word of right operand
	push	bc		;put return address back
	ld	c,h		;get exponent
	res	7,h		;clear sign
	ld	a,c		;exponent again
	exx
	push	bc		;inner return address
	ld	b,a		;other exponent
	ld	c,h		;this exponent
	res	7,h		;make positive
	ret

;	Floating multiplication. The number in HLDE is multiplied by the
;	number on the stack under the return address. The stack is cleaned
;	up and the result returned in HLDE.

atof__flmul_666c6d756c:
	call	atof__fsetup_667365747570		;get operands, make them +ve.
	push	bc		;save exponents etc.
	ld	h,0		;zero top byte
	push	hl		;push hi word
	ld	hl,0		;zero product
	exx
	ld	h,0		;zero top byte
	push	hl		;push hi word
	pop	bc		;put it into bc
	pop	hl		;hi word of multplicand
	ex	de,hl		;get it into de
	push	hl		;low word of multiplier
	ld	hl,0		;zero product
	exx
	pop	bc		;low word of multiplier
	ld	a,c		;get low 8 bits of multiplier
	ld	c,b		;save next 8 bits
	call	atof__mult26_6d756c743236		;do 8 bits of multiply
	ld	a,c
	call	atof__mult8_6d756c7438		;next 8 bits
	exx
	ld	a,c		;next 8 bits
	exx
	call	atof__mult8_6d756c7438		;do next chunk
	exx			;get hi words
	push	hl		;product hi word
	exx
	pop	de
	ex	de,hl		;hi word in hl, lo in de
	ld	a,h		;get hi byte
	ld	h,0
	ld	c,h		;zero lower byte
	jr	atof_N480		;skip forward
atof_N473:
	srl	a
	rr	l
	rr	d
	rr	e
	rr	c		;save carry bit in c
	inc	h
atof_N480:
	or	a		;hi byte zero yet?
	jr	nz,atof_N473		;no, keep shifting down
	ex	af,af'
	ld	a,c		;copy shifted-out bits
	ex	af,af'
	pop	bc		;get exponents
	bit	7,l		;check for zero mantissa
	jp	z,atof__fpzero_66707a65726f	;return a clean zero if so
	ld	a,c
	res	7,a		;mask off sign
	sub	41h		;remove bias, allow one bit shift
	add	a,h		;add in shift count
	sub	6		;compensate for shift up earlier
	ld	h,b		;the other
	res	7,h		;mask off signs
	add	a,h		;add them together
	jp	m,atof__fpovrflw_66706f7672666c77	;overflow in exponent
	ld	h,a		;put exponent in
	ld	a,c		;now check signs
	xor	b
	ret	p		;return if +ve
	set	7,h		;set sign flag
	ex	af,af'
	rla			;shift top bit out
	ret	nc		;return if no carry
	jp	atof__round_726f756e64		;round it

atof__mult26_6d756c743236:
	ld	b,6
atof_N510:
	srl	a		;shift LSB of multiplier into carry
	jp	nc,atof_N517
	add	hl,de
	exx
	adc	hl,de
	exx
atof_N517:
	ex	de,hl
	add	hl,hl
	ex	de,hl
	exx
	ex	de,hl
	adc	hl,hl
	ex	de,hl
	exx			;shift multiplicand up one bit
	djnz	atof_N510		;more?
	ld	b,2		;do remaining two bits
	jr	atof_N539

atof__mult8_6d756c7438:
	ld	b,8
atof_N532:
	exx
	srl	h
	rr	l		;shift product down 1 bit
	exx
	rr	h
	rr	l
atof_N539:
	srl	a		;shift LSB into carry
	jp	nc,atof_N546
	add	hl,de
	exx
	adc	hl,de
	exx
atof_N546:
	djnz	atof_N532		;more?
	ret			;no, return as is


;	Floating division. The number in HLDE is divided by the
;	number on the stack under the return address. The stack is cleaned
;	up and the result returned in HLDE.

atof__fldiv_666c646976:
	call	atof__fsetup_667365747570		;get operands, make them +ve.
	push	bc		;save exponents etc.
	ld	h,0		;zero top byte of dividend
	push	de		;push lo word
	ld	bc,0		;zero quotient
	exx
	ld	h,0		;zero top byte of divisor
	ex	(sp),hl		;get lo word of dividend into hl
	ld	bc,0		;zero low word of quotient
	exx
	pop	de		;hi word of divisor
	ld	a,24+6		;number of bits in dividend and then some

atof_N569:
	push	hl		;save dividend
	exx
	push	hl		;low word
	or	a		;reset carry
	sbc	hl,de		;try a subtraction
	exx
	sbc	hl,de		;now the hi word
	exx
	jr	nc,atof_N585		;skip if no carry
	pop	hl		;restore dividend
	exx
	pop	hl
	exx
	jr	atof_N591

atof_N585:
	inc	sp		;unjunk stack
	inc	sp
	inc	sp
	inc	sp

atof_N591:
	ccf			;complement carry bit
	rl	c		;shift into quotient
	rl	b
	exx
	rl	c
	rl	b
	exx			;low words again
	add	hl,hl		;shift dividend left
	exx
	adc	hl,hl		;upper shift
	dec	a		;decrement loop count
	jr	nz,atof_N569

	exx
	push	bc		;get low word of quotient
	exx
	pop	de
	push	bc		;hi word
	pop	hl
	ld	a,h		;get hi byte
	ld	h,0
	ld	c,h		;zero lower byte
	jr	atof_N622		;skip forward
atof_N615:
	srl	a
	rr	l
	rr	d
	rr	e
	rr	c		;save carry bit in c
	inc	h
atof_N622:
	or	a		;hi byte zero yet?
	jr	nz,atof_N615		;no, keep shifting down
	ex	af,af'
	ld	a,c		;copy shifted-out bits
	ex	af,af'
	pop	bc		;restore exponents
	push	bc		;save signs
	ld	a,c
	res	7,a
	res	7,b
	sub	b
	add	a,41h-6		;compensate
	add	a,h
	ld	h,a
	pop	bc
	ld	a,c
	xor	b		;get sign
	jp	p,atof_N642
	set	7,h
atof_N642:	
	ex	af,af'		;get shifted out bit back again
	rla
	call	c,atof__round_726f756e64		;round if necessary
	jp	atof__fpnorm_66706e6f726d		;normalize it and return

;
;	Conversion of integer type things to floating. Uses routines out
;	of float.as.

atof__lbtof_6c62746f66:
	ld	e,a
	ld	d,0
atof__litof_6c69746f66:
	ex	de,hl		;put arg in de
	ld	l,0		;zero top byte
atof__b3tof_6233746f66:
	ld	h,64+24
	jp	atof__fpnorm_66706e6f726d

atof__abtof_6162746f66:
	ld	e,a
	rla
	sbc	a,a
	ld	d,a

atof__aitof_6169746f66:
	bit	7,h		;negative?
	jp	z,atof__litof_6c69746f66		;no, treat as unsigned
	ex	de,hl
	ld	hl,0
	or	a
	sbc	hl,de		;negate it
	call	atof__litof_6c69746f66
	set	7,h		;set sign flag
	ret

atof__lltof_6c6c746f66:
	ld	a,h		;anything in top byte?
	or	a
	jr	z,atof__b3tof_6233746f66		;no, just do 3 bytes
	ld	e,d		;shift down 8 bits
	ld	d,l
	ld	l,h
	ld	h,64+24+8	;the 8 compensates for the shift
	jp	atof__fpnorm_66706e6f726d		;and normalize it

atof__altof_616c746f66:
	bit	7,h		;negative?
	jr	z,atof__lltof_6c6c746f66		;no, treat as unsigned
	push	hl		;negate it now
	ld	hl,0
	or	a
	sbc	hl,de
	ex	de,hl
	pop	bc
	ld	hl,0
	sbc	hl,bc
	call	atof__lltof_6c6c746f66
	set	7,h		;set sign flag
	ret
;
;**********************************************************************;
;                                                                      ;
;   This file is part of ZSM4, a Z80/Z180/Z280 relocatable macro-      ;
;   assembler written in Z80 assembly.                                 ;
;   Copyright (C) 2017-2021, Hector Peraza.                            ;
;                                                                      ;
;   This work is derived from Z80ASM, originally written by Michael    ;
;   G. Lehman (1977) and with modifications by Ray Halls (1992) and    ;
;   Neil Harrison (1983). See history of changes below.                ;
;                                                                      ;
;   This program is free software; you can redistribute it and/or      ;
;   modify it under the terms of the GNU General Public License as     ;
;   published by the Free Software Foundation; either version 2 of     ;
;   the License, or (at your option) any later version.                ;
;                                                                      ;
;   This program is distributed in the hope that it will be useful,    ;
;   but WITHOUT ANY WARRANTY; without even the implied warranty of     ;
;   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the      ;
;   GNU General Public License for more details.                       ;
;                                                                      ;
;   You should have received a copy of the GNU General Public License  ;
;   along with this program; if not, write to the Free Software        ;
;   Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.          ;
;                                                                      ;
;**********************************************************************;

;	TITLE	Z80AS Macro-Assembler

;-----------------------------------------------------------------------
;
;	Z80ASM - Z80 RESIDENT ASSEMBLER
;
;	Originally written in 8080 assembly language for assembly
;	by the CP/M assembler. Now in Zilog mnemonics so that it can
;	assemble itself!
;
;-----------------------------------------------------------------------
;
;	Original - Michael G. Lehman, LEHMAN CONSULTING SERVICES
;	(C) COPYRIGHT 1977
;
;	US User Group, Vol 16
;
;-----------------------------------------------------------------------
;
;	Modified by Ray Halls
;	August 1982
;	for CP/M Users Group (UK)
;
;	   i) Correction to OP-CODE handling
;	  ii) Addition of Console Output and Print File for Listing pass
;	 iii) Additional error reporting
;	  iv) Expansion of DEFB facilities
;	   v) More comprehensive Relative displacement computation
;	  vi) Accurate assembly of Labels
;	 vii) Unsigned 16-bit by 8-bit divide added to expression handling
;
;	October 1982
;
;	Bugs in NEG and I/O Opcode Routines fixed.
;
;-----------------------------------------------------------------------
;
;	Modified even more by Neil Harrison
;	January 1983
;
;	   i) added DB,DW,DS as equivalent to DEFB,DEFW,DEFS
;	  ii) permitted full CP/M 2.x drive specification A: to P:,
;	      except for list option A: to O:, P being used to direct
;	      listing to printer
;	 iii) forced errors & error count to always display on console
;	  iv) Made divide into true 16 bit by 16 bit operation
;	   v) Added "modulo" function using 37
;	  vi) Added IF, ELSE, ENDIF conditional pseudo ops
;	 vii) Increased HEX file record size to 24 bytes to reduce
;	      disk usage.
;	viii) Added option to convert spaces to tabs in PRN and printer
;	      output. This greatly reduces PRN file size.
;	  ix) Added symbol table overflow check
;	   x) Added conditional assembly option for Z80 processor.
;	      Principally used in place of MOVE subroutine. Where
;	      convenient MOVE replaced by LDIR, an 8080 subroutine
;	      which has the same register usage as the Z80 instruction.
;	  xi) Added sorted symbol table
;	 xii) Added LIST pseudo-op
;	xiii) Added TITLE pseudo-op
;	 xiv) Moved all one time initialisation code into the input
;	      buffer to save space.
;	  xv) Expanded expression evaluation to include: .NOT.,.MOD.,
;	      .SHR.,.SHL.,.EQ.,.NE.,.GT.,.GE.,.LT.,.LE.,.LOW.,.HIGH.
;	      "." is no longer valid in labels! Use "_" instead, e.g. LAB_01
;	 xvi) Limited symbol table searches to avoid confusion with opcodes.
;	xvii) Fixed a bug in the end of file code.
;
;-----------------------------------------------------------------------
;
;	Modified even even more by Hector Peraza
;	September 2017 (on ZSM's 40th anniversary!)
;
;	   i) Fixed many bugs that used to crash the assembler when
;	      it encountered invalid syntax.
;	  ii) More strict syntax checking, but not perfect yet.
;	 iii) Optimized code, removed redundancies. Faster symbol
;	      table searches. The main assembly routine is no longer
;	      a monolithic piece of code with thousands of jumps around,
;	      but was restructured into a set of routines that are
;	      called from, and return to, the main thread. This not
;	      only saves a lot of bytes, but makes adding further
;	      features and enhancements much easier.
;	  iv) Source was split into different modules for easier port
;	      to other Z80 OSes.
;	   v) Abandoned 8080 executable compatibility in favor of the more
;	      efficient Z80 instructions.
;	  vi) Fixed processing of character expressions (e.g. statements
;	      like DW "'a" now work correctly).
;	 vii) Where single-quotes were allowed, double-quotes are now
;	      also allowed, e.g. DEFB "string".
;	viii) Labels are allowed to start with 36.
;	  ix) 63 and 64 also allowed in labels.
;	   x) The assembler now produces Microsoft REL object files
;             instead of Intel HEX files.
;         xi) "Expanded" operators are no longer delimited by 46, but
;	      by a space or TAB instead. This was done in order to allow
;	      dots in label names and pseudo-operators, and for compatibility
;	      with M80. Interestingly, this resulted in more compact code.
;	 xii) The expression evaluation routine is now smarter: symbol
;	      names, register names, opcodes and conditional codes no
;	      longer conflict with each other.
;	xiii) Added REL-related pseudo-operators: ASEG, CSEG, DSEG, PUBLIC,
;             GLOBAL, ENTRY, EXT and EXTRN (note that COMMON segments are
;	      not yet supported).
;	 xiv) Added support for the extra Z180 instructions. New .Z80 and
;	      .Z180 pseudo-operators allow selecting target processor type.
;	  xv) Replaced the simple but *very*slow* add-in-a-loop multiply
;	      routine by a faster one. Same for the division routine.
;	 xvi) Spaces and/or TABs are now allowed before/after commas,
;	      brackets, etc. Originally, the assembler would happily
;	      generate wrong object code in cases such as "ld a,( hl )"
;	      without complain
;	xvii) Listing output format is now more M80-like, with error
;	      code on first column. Since the source line section now
;	      starts at a tab boundary, TAB expansion and compression is
;	      no longer needed. The TABS and NOTABS LIST options were
;	      therefore removed.
;      xviii) Long error messages are now a compile-time option.
;
;-----------------------------------------------------------------------
;
;	More (rather heavy) modifications by Hector Peraza
;	October 2017 - November 2018
;
;	   i) Added .Z280 pseudo-operator, and support for the complete
;	      set of Z280 instructions. Z80 "undocumented" instructions
;	      that use half-index registers are now supported in .Z80
;	      mode.
;	  ii) Added support for COMMON segments.
;	 iii) Added a new pseudo-operator ".EVEN" to align code and/or
;	      data to word boundary (may become useful when writing
;	      programs for the Z280 CPU).
;	  iv) All generated code bytes are now shown on the assembly
;	      listing, instead of just the first 4 bytes.
;	   v) Added DC pseudo-operator that sets the hi-bit of the last
;	      character of a string.
;	  vi) Public labels can now be defined using double-colons "::",
;	      and external references with "##", again for compatibility
;	      with M80.
;	 vii) Expression evaluation now honors operator precedence and
;	      relocation rules. In addition, brackets are now allowed,
;	      e.g. "LD A,(IX+2*(k+8))", etc.
;	viii) Added support for INCLUDE files. Can be nested.
;	  ix) Opcode table restructured: entries are now grouped by
;	      number of characters and sorted alphabetically in order
;	      to allow for binary searches.
;	   x) Free-format is now allowed (i.e. labels do not have to
;	      start at column 1, and instructions do not have to be
;	      preceded by a blank).
;	  xi) Added support for MACROs, including REPT, IRP and IRPC.
;	 xii) Default source file extension is now MAC.
;	xiii) Added more flavors of IF conditionals: IFT, IFF, IF1,
;	      IF2, IFDEF, IFNDEF, IFB, IFNB, IFIDN, IFDIF, IFZ80, IFZ180,
;	      IFZ280.
;	 xiv) Added new LIST options: MACROS (list all lines of MACRO
;	      expansions), XMACROS (list only the lines that generate
;	      object code), NOMACROS (don't list MACRO expansions).
;	      The default is LIST XMACROS.
;	  xv) Added more pseudo-operators: ASET, DEFL (same as ASET),
;	      DEFM (same as DEFB), DEFC (same as DC), DEFZ, .PHASE,
;	      .DEPHASE, .RADIX, .PRINTX, .COMMENT, .REQUEST, .ODD,
;	      RQST, SUBTTL, NAME, IDENT, .LIST (for compatibility with
;	      M80, same as LIST ON), .XLIST (same as LIST OFF), .LALL
;	      (same as LIST MACROS), .SALL (same as LIST NOMACROS), .XALL
;	      (same as LIST XMACROS), .SFCOND (same as LIST NOCOND) and
;	      .LFCOND (same as LIST COND).
;	 xvi) Added LESS relational operator from ZSM 2.9.
;	xvii) Added NUL operator.
;      xviii) Date and time of assembly is now output to the listing,
;	      if the functionality is supported by the OS.
;	 xix) The PAGE pseudo-operator can be optionally followed by
;	      an expression that sets the page size.
;         xx) Changed the command line syntax. When called without a  
;             command, the assembler enters an interactive command mode 
;             where several files can be assembled without having to 
;             exit to CP/M.
;
;-----------------------------------------------------------------------
;	Modified by Ladislau Szilagyi
;	december 2021 - january 2022
;
;	i)	Command syntax & pseudo ops syntax compatible with ZAS (HiTech's Z80 assembler)
;	ii) 	Symbols up to 31 chars, case sensitive
;	iii)	Object code compatible with HiTech's LINK linker
;
;-----------------------------------------------------------------------




;
;       Init fields
;
Z80ASM: ld      hl,(MAXMEM)
;        ld      (hl),0          ; init dynamic storage
;        ld      (DSPTR),hl
        ld      hl,(SYMTBL)
        ld      (SYMPT),hl
        call    RESETP          ; reset variables
        ld      a,DEFLNP
        ld      (MAXLNE),a      ; set default lines per page
        ld      (CURLNE),a      ; set up for head of form on first print
        call    INIOBJ
        ld      hl,HOFPG
        ld      (hl),32
        ld      e,l
        ld      d,h
        inc     de
        ld      bc,3
        ldir                    ; clear page number
        ;continue below

;       SUBTTL  Main Assembler module
;-----------------------------------------------------------------------
;
;       MAIN ASSEMBLER MODULE
;
;-----------------------------------------------------------------------
;
;       Main Loop - Read a source record
;                   Process label and opcode
;                   Print line (unless option=N)
;                   Output object code (if necessary)
;                   Back to main loop for next record
;
z80as1__NEXT_4e455854:   xor     a
        ld      (UFLAG),a       ; undefined flag
        ld      (LEN),a         ; instruction length
        ld      (EFLG),a
        ld      (EQUFLG),a
        ld      (LBLFLG),a
        ld      (DSFLAG),a
        ld      (DBWFLG),a
        ld      (IFLIST),a
        ld      (NOLIST),a
        ld      h,a
        ld      l,a
        ld      (LENDS),hl      ; init length & flags
        ld      (ENDADR),hl
        ld      (ENDMOD),a
        ld      a,32
        ld      (ERRFLG),a      ; for this record
        ld      a,(PASSNO)
        or      a
        call    nz,LSTINI       ; init listing
;
;       Process statememt
;
        call    z80as1__ASSEMB_415353454d42          ; read and process record
;
;       End of statement processing
;
        ld      hl,(CONDSP)     ; point to conditional stack
        ld      a,(hl)          ; get current state
        rra                     ;  into carry
        jr      nc,z80as1__S401A_5334303141        ; don't check terminator if false
        call    GNC             ; check valid terminators
        or      a
        jr      z,z80as1__S401_53343031

        ld      a,(ERRFLG)
        cp      32
        jr      nz,z80as1__S401_53343031         ; error already, leave it
        ld      a,79
        ld      (ERRFLG),a
        jr      z80as1__S401_53343031

z80as1__S401A_5334303141:  ld      hl,ERRFLG
        ld      a,(hl)
        rla                     ; forced error?
        jr      c,z80as1__S401_53343031          ; don't change it
        ld      (hl),32        ; else clear it

z80as1__S401_53343031:   ld      a,(PASSNO)
        or      a
        call    nz,LSTOUT       ; output listing on pass 2

        ld      hl,(PC)
        ld      a,(LEN)
        ld      c,a
        ld      b,0
        add     hl,bc
        ld      de,(LENDS)
        add     hl,de
        ld      (PC),hl
        ld      a,(PASSNO)
        ld      e,a
        ld      a,(DSFLAG)      ; DEFS,DS and pass 2?
        and     e
        jr      z,z80as1__S402_53343032          ; branch if not
	call	SAVEPC
        ld      a,(CURSEG)
	and     SEGMASK
        ld      e,a
        call    WLOC            ; else update current loc
;        jr      S402
;S403:   xor     a
;        call    WOBJ            ; write zero bytes to initialize block
;        dec     hl
;        ld      a,h
;        or      l
;        jr      nz,S403
z80as1__S402_53343032:   ld      a,(EFLG)
        or      a
        jp      z,z80as1__NEXT_4e455854          ; go process next record
;
;       Pass 2
;
	call	CheckPSECTS
	jr	c,z80as1__onlyone_6f6e6c796f6e65
	xor	a		;if more than one from ASEG,CSEG,CUST1,CUST2,CUST3		
	ld	(JFLAG),a	;was used, disable -J option
z80as1__onlyone_6f6e6c796f6e65:
	ld	a,(JFLAG)	
	or	a		
	jr	z,z80as1__nojoption_6e6f6a6f7074696f6e	
	ld	a,(PASSNO)	;if J option active, we need an extra pass
	cp	0FFH		
	jp	z,z80as1__ENDIT_454e444954		
	ld	a,(JPASS)	
	cpl			
	ld	(JPASS),a	
	or	a		
	jr	nz,z80as1__keeppass0_6b6565707061737330	
z80as1__nojoption_6e6f6a6f7074696f6e:			
        ld      a,(PASSNO)
        cpl
        ld      (PASSNO),a
        or      a
        jp      z,z80as1__ENDIT_454e444954         ; exit if finished
z80as1__keeppass0_6b6565707061737330:			
        call    REWIND          ; rewind input file
        xor     a
        ld      (TITLEB),a      ; clean out title
        ld      (SBTTLB),a      ;  and subtitle buffers
        ld      a,DEFLNP
        ld      (MAXLNE),a      ; force header at beginning of listing
        ld      (CURLNE),a
                                ;convert undefined symbols to external
        ld      de,(SYMTBL)
z80as1__S418_53343138:   ld      a,(de)          ; get length
        or      a               ; end of table?
        jr      z,z80as1__S419_53343139          ; exit loop if yes
        and     1FH             ;0Fh
        ld      l,a
        ld      h,0
        inc     de              ;DE=name pointer
        add     hl,de
        inc     hl              ;skip value
        inc     hl              ; HL = address mode field
	ld	a,(de)		; temporary symbol?
	call	ISDIG
	jr	nc,z80as1__S418C_5334313843	; if yes, do not convert-it to External
        ld      a,(hl)
        ld      c,a
        and     UNDEF           ; undefined symbol?
        jr      z,z80as1__S418C_5334313843         ; branch if not
        ld      a,c
        and     SEGMASK         ; keep mode (text,data or bss)
        or      EXTSYM          ; and convert symbol to External
        ld      (hl),a
z80as1__S418C_5334313843:  inc     hl              ;HL=pointer of next symbol(or EOL)
        ex      de,hl
        jr      z80as1__S418_53343138
z80as1__S419_53343139:
        call    RESETP          ; reset variables
        jp      z80as1__NEXT_4e455854            ; process all records again
	
;
;       End of assembly
;
z80as1__ENDIT_454e444954:
        ld      de,(SYMTBL)
z80as1__S420_53343230:   ld      a,(de)          ; get length
        or      a               ; end of table?
        jr      z,z80as1__S421_53343231          ; exit loop if yes
        and     1FH             ;0Fh
        ld      b,a             ;B=name length
        ld      l,a
        ld      h,0
        inc     de              ;DE=name pointer
        push    de              ;on stack
        add     hl,de           ;HL= value pointer
        ld      e,(hl)
        inc     hl
        ld      d,(hl)          ; DE = val
        inc     hl              ; HL = address mode field
        ld      c,(hl)          ;C=seg type & mode
        inc     hl              ;HL=pointer of next symbol(or EOL)
        ex      (sp),hl         ;HL=name pointer, pointer of next symbol(or EOL) on stack
                                ;DE=val, B=name length, C=seg&mode
	ld	a,(XFLAG)
	or	a		;if only global/extern symbols must be stored in obj file
	jr	z,z80as1__S420S_5334323053
	ld	a,c		;then verify mode
	and	EXTSYM + GBLSYM
	jr	z,z80as1__S420NS_533432304e53	;and skip writing symbol if symbol is not global or extern
z80as1__S420S_5334323053:
        call    WDFENT          ;write symbol to OBJ
z80as1__S420NS_533432304e53:
        pop     de              ;DE=pointer of next symbol(or EOL)
        jr      z80as1__S420_53343230

z80as1__S421_53343231:
        call    CLSOBJ          ; output entry point record and close obj file

        ld      hl,z80as1__ERMSG_45524d5347        ; ptr to message
        ld      de,HDRBUF
        ld      bc,z80as1__ERMSGL_45524d53474c       ; message length
        ldir                    ; copy message
        ld      hl,10
        ld      (RADIX),hl      ; reset base to 10
        ld      hl,(ERRCNT)
        push    hl
        call    CVTNUM
        pop     hl
        xor     a
        ld      (de),a
        ld      a,h
        or      l
        jr      nz,z80as1__S422_53343232
        ld      a,(QFLAG)
        or      a
        jr      nz,z80as1__S423_53343233
z80as1__S422_53343232:   ld      a,1             ; set errors flag to force printing
        ld      (ERRFLG),a
z80as1__S423_53343233:   call    PLINE           ; print errors
        ld      hl,z80as1__OPTMSG_4f50544d5347        ; ptr to message
        ld      de,HDRBUF
        ld      bc,z80as1__OPTMSGL_4f50544d53474c       ; message length
        ldir                    ; copy message
        ld      hl,(JCOUNT)
        push    hl
        call    CVTNUM
        pop     hl
        xor     a
        ld      (de),a
        ld      a,h
        or      l
	jr	z,z80as1__S424_53343234
	ld	a,(QFLAG)
	or	a
	jr	nz,z80as1__S424_53343234
	call	PLINE
z80as1__S424_53343234:
        ld      a,32           ; clear error flag
        ld      (ERRFLG),a

        ld      a,(LFLAG)       ; do we need to print any symbols?
        cp      90
        jp      z,z80as1__ENDIT4_454e44495434        ; don't print if user asked us not to

        ld      a,(LSTOPT)
        bit     SYMBLS,a        ; are symbols to be generated?
        jp      z,z80as1__ENDIT4_454e44495434        ; skip if not

        xor     a
        ld      (TITLEB),a      ; clean out title
        ld      (SBTTLB),a      ;  and subtitle buffers
        ld      a,(MAXLNE)
        inc     a               ; force new page
        ld      (CURLNE),a

        ld      c,STMDEF
        call    FNDREC          ; were any macros in the program?
        call    nc,MACROS       ; do it if so

        ld      hl,(SYMTBL)
        ld      de,(SYMPTR)
        call    CMPHD           ; were any symbols in the program?
        call    nz,SYMBOL       ; do it if so

z80as1__ENDIT4_454e44495434: ld      a,(LFLAG)
        cp      79             ; file asked for?
        call    c,CLOSE1        ; yes, close it
        call    CLSINP          ; close input file
	ld	hl,(ERRCNT)
	ld	a,l
	or	h
	ret	nz
	ld	(N_SUCCESS),hl	; mark Z80AS success
        ret                     ; exit

;
;       RESETP - Reset variables in preparation for next pass
;
RESETP: xor     a
        ld      (COMNTC),a
        ld      (CLEVEL),a      ; reset conditionals stack
        ld      hl,CNDSTK
        ld      (CONDSP),hl
        dec     a
        ld      (hl),a          ; we always start true
        ld      (LOCFLG),a      ; set loc counter pending flag (L80 quirk fix)
	and	0F7H		
        ld      (LSTOPT),a      ; set all list option bits, except sorting symbols
        ld      hl,10
        ld      (RADIX),hl      ; reset radix
        ld      hl,0
	ld	(TempCnt),hl	; init temporary symbols table
        ld      (PC),hl         ; reset PC
        ld      (ASEGPC),hl     ;  for all segments
        ld      (CSEGPC),hl
        ld      (DSEGPC),hl
        ld      (BSEGPC),hl
	ld	(CUST1SEGPC),hl
	ld	(CUST2SEGPC),hl
	ld	(CUST3SEGPC),hl
        ld      (ERRCNT),hl
        ld      (LCLNUM),hl
        ld      a,(DEFCPU)
        ld      (CPU),a         ; reset CPU type
        ld      a,40h           ; CSEG
        ld      (CURSEG),a      ; reset current segment
        ret
;
;       GNR - Get next record - Fill REC until LF or EOF is found
;       Truncate source line if longer than RECMAX-1 characters
;
GNR:    ld      hl,REC
        ld      (PTR1),hl       ; reset pointer

        ld      a,43
        ld      (MACFLG),a

        ld      a,(MACLVL)
        or      a               ; reading from macro?
        jp      nz,GNRMAC       ; switch to GNRMAC if yes

        ld      a,32
        ld      (MACFLG),a

        ld      c,RECMAX-2      ; load buffer count
z80as1__GNR1_474e5231:   call    GNB
        cp      EOF
        jr      z,z80as1__GNR3_474e5233          ; return if EOF marker is found
        cp      CR
        jr      z,z80as1__GNR1_474e5231          ; skip CR
        cp      LF
        jr      z,z80as1__GNR2_474e5232          ; LF terminates line
        inc     c
        dec     c
        jr      z,z80as1__GNR1_474e5231          ; if buffer full, truncate line
        ld      (hl),a
        inc     hl
        dec     c               ; decr buffer count
        jr      z80as1__GNR1_474e5231
z80as1__GNR3_474e5233:   push    hl
        push    bc
        call    CLSLIB
        pop     bc
        pop     hl
        ld      a,EOF
        jr      z,z80as1__GNR2_474e5232          ; if at root level, return EOF
        ld      a,c
        cp      RECMAX-2
        jr      z,GNR
z80as1__GNR2_474e5232:   ld      (hl),0          ; terminate buffer
        ret
;
;       GNC - Get next non-blank character
;       Use PTR1 to index into REC, skip blanks
;
GNC:    push    hl
        ld      hl,(PTR1)
z80as1__GNC1_474e4331:   ld      a,(hl)          ; get character
        or      a
        jr      z,z80as1__GNC2_474e4332          ; return if end of line
        cp      59
        jr      z,z80as1__GNC3_474e4333
        inc     hl
        cp      32
        jr      z,z80as1__GNC1_474e4331          ; skip blanks
        cp      TAB
        jr      z,z80as1__GNC1_474e4331
;       call    UCASE           ; do NOT convert L/C to U/C
z80as1__GNC2_474e4332:   ld      (PTR1),hl
        pop     hl
        ret
z80as1__GNC3_474e4333:   xor     a
        jr      z80as1__GNC2_474e4332            ; treat begin of comment as end of line
;
;       BACKUP - Backup PTR1
;
BACKUP: push    hl
        ld      hl,(PTR1)
        dec     hl
        ld      (PTR1),hl
        pop     hl
        ret
;
;       Read next record and process it
;
z80as1__ASSEMB_415353454d42: call    GNR             ; get next record
        cp      EOF
        jp      z,S321          ; branch if EOF

        ld      a,(COMNTC)
        or      a               ; in .COMMENT block?
        jp      nz,S662

        ld      a,(MDFLVL)
        or      a               ; defining a MACRO?
        jp      nz,MSTORE

        call    GNC             ; skip blanks, get first char
        or      a
        ret     z               ; ignore null line
        ld      hl,0
        ld      (IDADR),hl
        call    BACKUP
	call	ID_OR_NUMBER
;       call    ID              ; get identifier
        cp      58
        jr      z,z80as1__S7_5337            ; branch if label

        ; an identifier found that is not followed by a colon:
        ; may be label, macro or opcode - can get a bit tricky

        cp      32             ; test op-code separator
        jr      z,z80as1__S6_5336
        cp      TAB
        jr      z,z80as1__S6_5336
        or      a
        jp      nz,z80as1__NERROR_4e4552524f52
z80as1__S6_5336:     ld      a,(IDLEN)
        or      a
        jp      z,z80as1__NERROR_4e4552524f52        ; error exit
        call    ID              ; get next identifier, if any
        call    FNDOPC          ; is it an opcode?
        push    af
        push    hl
        ld      a,32
        ld      (ERRFLG),a      ; clear possible 76 error
        ld      a,(IDLEN)
        ld      c,a             ; remember if 2nd identifier present
        ld      hl,REC
        ld      (PTR1),hl       ; reset text pointer to start of record
        call    ID              ; and rescan first identifier
        pop     hl
        pop     af
        jr      c,z80as1__S6A_533641           ; branch if no 2nd ident or not an opcode
        ld      e,(hl)          ; get opcode value
        inc     hl
        ld      d,(hl)
        inc     hl
        ld      a,(hl)
        cp      27              ; pseudo-op?
        jr      nz,z80as1__S6A_533641          ; branch if not
        ld      a,e
        cp      1               ; EQU/DEFL?
        jr      z,z80as1__S6B_533642           ; branch if yes
        cp      24              ; MACRO/REPT/IRP/IRPC?
        jr      nz,z80as1__S6A_533641          ; branch if not
        ld      a,d
        or      a               ; MACRO?
        jr      z,z80as1__S7A_533741           ; branch if yes - MACRO defs have priority
z80as1__S6A_533641:    push    bc
        call    FNDMAC          ; lookup macro name
        pop     bc
        jr      c,z80as1__S6C_533643           ; branch if not found
        ld      bc,(CONDSP)     ; point to conditional stack
        ld      a,(bc)          ; get current state
        rra                     ;  into carry
        jp      c,EXPMAC        ; if true, expand macro (switch context)
        ret                     ; else just return

z80as1__S6C_533643:    push    bc
        call    FNDOPC          ; lookup opcode
        pop     bc
        jp      nc,z80as1__S16_533136          ; branch if found
        ld      a,c
        or      a
        jp      z,OERROR
        jr      z80as1__S7B_533742             ; else process as label ONLY IF 2nd ID present

z80as1__S6B_533642:    ld      (EQUFLG),a
        jr      z80as1__S7A_533741
;
;       Process label
;
z80as1__S7_5337:     call    GNC             ; skip over label delimiter
z80as1__S7B_533742:    ld      a,1
        ld      (LBLFLG),a      ; set Label flag for listing
z80as1__S7A_533741:    xor     a
        ld      (SYMMOD),a      ; clear mode bits
        ld      hl,(PTR1)
        ld      a,(hl)
        cp      58             ; double-colon means global label
        jr      nz,z80as1__S8_5338
        call    GNC             ; skip over separator
        ld      a,GBLSYM
        ld      (SYMMOD),a      ; set mode to PUBLIC
z80as1__S8_5338:     ld      hl,(CONDSP)     ; get conditional state
        ld      a,(hl)          ; get state
        rra
        jp      nc,z80as1__S12_533132          ; don't enter symbol if false
        ld      a,(ERRFLG)      ; any error
        cp      32
        ret     nz              ; exit
        call    GETPPC          ; get effective PC value
        ld      (VAL),hl
        ld      hl,SYMMOD
        ld      a,(CURSEG)
        or      UNDEF           ; set Undefined bit
        or      (hl)            ; add current segment type to mode bits
        ld      (hl),a
        call    ADDSYM          ; enter symbol
        ret     c               ; on error return
        jp      nz,z80as1__S11_533131          ; jump if new symbol

        ld      a,(EVFLGS)      ; symbol exists, fetch identity char
        ld      c,a
        ld      a,(EQUFLG)      ; EQU or DEFL statement?
        or      a
        jp      nz,z80as1__S12_533132          ; skip checks if yes (done in EQU code)

        ld      a,(PASSNO)
        or      a
        jr      z,z80as1__S9_5339            ; branch if pass 1

        ld      a,c             ; pass 2, check type
        cp      MULTDEF         ; multiple defined?
        jr      z,z80as1__S10_533130           ; multi defined error if yes

        ld      a,(SYMMOD)
        ld      (EVMODE),a
        call    GETPPC          ; get effective PC value
        ld      (VAL),hl
        call    CMPSYM          ; same?
	jp	nc,z80as1__S12_533132
	ld	a,(JFLAG)	; if JP optimization active
	or	a
	jr	z,z80as1__PHER_50484552
	ld	hl,(VAL)	; just store PC as symbol value
	ex	de,hl
	ld	hl,(SYMADR)
	ld	(hl),e
	inc	hl
	ld	(hl),d
	jr	z80as1__S12_533132
z80as1__PHER_50484552:   call    z80as1__PERROR_504552524f52          ; phase error if not
        jr      z80as1__S12_533132

z80as1__S9_5339:     inc     hl              ; pass 1, check mode bits
        inc     hl
        ld      a,(hl)
        and     UNDEF           ; undefined?
        dec     hl
        dec     hl
        jr      nz,z80as1__S9A_533941          ; branch if yes to set value

        ld      a,(SYMMOD)
        ld      (EVMODE),a
        call    GETPPC          ; get effective PC value
        ld      (VAL),hl
        call    CMPSYM          ; same?
        call    c,SETMDF        ; else set multi defined flag
        jr      z80as1__S12_533132

z80as1__S9A_533941:    ex      de,hl
        call    GETPPC
        ex      de,hl
        ld      (hl),e          ; set value
        inc     hl
        ld      (hl),d
        inc     hl
        ld      a,(CURSEG)
        ld      c,a
        ld      a,(hl)
        and     20h             ; keep old GLOBAL bit
        or      c
        ld      c,a
        ld      a,(SYMMOD)
        and     20h             ; merge with new GLOBAL bit, if set
        or      c
        ld      (hl),a          ; set new address mode
        jr      z80as1__S11_533131

z80as1__S10_533130:    call    MERROR          ; else multi defined error
        jr      z80as1__S12_533132
;
SETMDF: push    hl
        ld      hl,(IDADR)
        ld      a,(hl)
        and     1FH             ;0Fh
        or      MULTDEF         ; tag symbol as multiple-defined
        ld      (hl),a
        pop     hl
MERROR: ld      a,77
        ld      (ERRFLG),a
        scf
        ret
;
z80as1__PERROR_504552524f52: ld      a,80           ; phase error
        ld      (ERRFLG),a
        scf
        ret
;
;       New symbol
;
z80as1__S11_533131:    ld      hl,(SYMADR)
        inc     hl
        inc     hl
        ld      a,(hl)
        and     ~ UNDEF     ; clear UNDEF bit
        ld      (hl),a          ; define label
;
;       Now process opcode
;
z80as1__S12_533132:    call    GNC             ; fetch char after tab or space
        or      a
        ret     z               ; ignore blank line
        call    BACKUP          ; restore ptrs
        call    ID
        cp      32             ; test op-code separator
        jr      z,z80as1__S12C_53313243
        cp      TAB
        jr      z,z80as1__S12C_53313243
        or      a
        jr      z,z80as1__S12C_53313243
        jr      z80as1__NERROR_4e4552524f52
;
z80as1__S12C_53313243:   ld      a,(IDLEN)
        or      a
        jr      z,z80as1__NERROR_4e4552524f52        ; error exit

        call    FNDMAC          ; lookup macro
        jp      nc,EXPMAC       ; if found, expand it (switch context)

        call    FNDOPC          ; lookup opcode
        jr      nc,z80as1__S16_533136          ; branch if found
z80as1__NERROR_4e4552524f52: ld      a,78
        ld      (ERRFLG),a
        ret                     ; error if undefined opcode
;
z80as1__S16_533136:    ld      a,(EVFLGS)      ; check if CPU-specific instruction
        ld      c,a
        and     Z180
        jr      z,z80as1__S16A_53313641
        ld      a,(CPU)
        cp      1
        jr      nz,z80as1__NERROR_4e4552524f52       ; error if wrong CPU - undefined opcode
        jr      z80as1__S16B_53313642

z80as1__S16A_53313641:   ld      a,c
        and     Z280
        jr      z,z80as1__S16B_53313642
        ld      a,(CPU)
        cp      2
        jr      nz,z80as1__NERROR_4e4552524f52       ; error if wrong CPU - undefined opcode

z80as1__S16B_53313642:   ld      e,(hl)
        inc     hl
        ld      d,(hl)
        ld      (OPCODE),de     ; save opcode
        inc     hl
        ld      a,(hl)          ; get type byte
        or      a
        jp      z,z80as1__NERROR_4e4552524f52        ; error if out of range
        cp      27+1
        jp      nc,z80as1__NERROR_4e4552524f52
        cp      27              ; if pseudo-op
        jr      nz,z80as1__S17_533137          ; just test state if not
        ld      a,(OPCODE)      ; get opcode
        ld      c,a
        cp      8               ; is it IF?
        jr      z,z80as1__S17A_53313741          ; let through always
        cp      9               ; is it ELSE?
        jr      z,z80as1__S17A_53313741          ; let through always
        cp      10              ; is it ENDIF?
        jr      z,z80as1__S17A_53313741          ; let through always
z80as1__S17_533137:    ld      de,(CONDSP)     ; get conditional state
        ld      a,(de)          ; get state
        rra                     ;  into carry: C=true, NC=false
        jr      c,z80as1__S17A_53313741          ; if true, process the opcode
        jp      GNC             ; go past separator and finish if false
;
z80as1__S17A_53313741:   call    z80as1__SETLOC_5345544c4f43          ; output pending loc counter
        ld      a,(hl)          ; get type byte
        dec     a               ; -1
        ld      hl,TYPTBL
SWITCH: add     a,a             ; double for table index
        ld      e,a
        ld      d,0
        add     hl,de
        ld      a,(hl)
        inc     hl
        ld      h,(hl)
        ld      l,a
        jp      (hl)            ; dispatch to proper instruction type
;
z80as1__SETLOC_5345544c4f43: ld      a,(hl)          ; get type byte
        cp      27              ; pseudo-op?
        jr      nz,z80as1__STLOC_53544c4f43        ; output pending loc counter if not
        ld      a,c
        cp      2               ; check for DB, DW, DS opcode
        ret     c               ; return if anything else
        cp      4+1
        ret     nc
z80as1__STLOC_53544c4f43:  ld      a,(LOCFLG)
        or      a               ; loc counter is pending output?
        ret     z               ; return if not
        xor     a
        ld      (LOCFLG),a      ; clear flag
        ld      a,(PASSNO)
        or      a
        ret     z               ; return if pass 1
        push    hl
        ld      a,(CURSEG)
z80as1__STLC_53544c43:   and     SEGMASK
        ld      a,(CURSEG)
        ld      e,a
        ld      hl,(PC)
        call    WLOC            ; else output current loc counter
        pop     hl
        ret




;       SUBTTL  Instruction Class 1 - Opcode only
;
;       Class 1 - Opcode only
;
CL1:    ld      hl,(OPCODE)
        ld      a,l
        call    EMITB
        ld      a,h
        cp      0FFh            ; IM set?
        jr      z,z80as2__S18_533138
        or      a
        call    nz,EMITB        ; emit second byte, if any
        ret
;
z80as2__S18_533138:    call    GNC
        sub     48
        ld      b,46h           ; IM 0
        jr      z,z80as2__S19_533139
        dec     a
        ld      b,56h           ; IM 1
        jr      z,z80as2__S19_533139
        dec     a
        ld      b,5Eh           ; IM 2
;        jr      z,S19
;        ld      c,a
;        ld      a,(CPU)
;        cp      2               ; Z280?
;        jp      nz,OERROR
;        dec     c
;        ld      b,4Eh           ; IM 3
        jp      nz,OERROR
z80as2__S19_533139:    ld      a,b
        jp      EMITB

;       SUBTTL  Instruction Class 2 - Rotates
;
;       Class 2 - Rotates
;
z80as2__CL2_434c32:    call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jr      z,z80as2__S30_533330           ; branch if () form
        call    BACKUP
        call    EVALREG         ; must be a single register
        cp      RNAME
        jp      nz,OERROR
        ld      a,0CBh
        call    EMITB
        ld      a,(OPCODE)
        ld      b,a
        ld      a,(VAL)
        or      b
        jp      EMITB
;
z80as2__S30_533330:    call    EVALREG
        cp      RPNAME
        jp      nz,OERROR       ; must be rpair
        ld      a,l
        cp      4               ; only HL,IX,IY allowed
        jp      nz,OERROR
        ld      a,h
        or      a
        jp      z,z80as2__S40_533430           ; branch if (HL)
        call    EMITB           ; do IX and IY similarly
        ld      a,0CBh
        call    EMITB
        call    EVALNEW         ; evaluate index
        call    REQCHR          ; bypass )
        defb    41
        ld      a,(EVMODE)
        call    REQ8U           ; ensure 8-bit index (REQ8S?)
        ld      a,l
        call    EMITB
        ld      a,(OPCODE)
        add     a,6
        jp      EMITB
;
z80as2__S40_533430:    call    REQCHR
        defb    41
        ld      a,0CBh
        call    EMITB
        ld      a,(OPCODE)
        add     a,6
        jp      EMITB

;       SUBTTL  Instruction Class 3 - Absolute Jumps & Calls
;
;       Class 3 - Jumps - Calls
;
;	CheckRange - checks if an optimization can be made
;
;	if (VAL < PC and PC-VAL <= 126) or (VAL >= PC and VAL-PC <= 129)
;	return CARRY=1, else CARRY=0
;	B not affected
;
z80as2__CheckRange_436865636b52616e6765:
	ld	de,(PC)		;DE=PC
	ld	hl,(VAL)	;HL=VAL
	or	a
	sbc	hl,de		;HL=VAL-PC
	jr	nc,z80as2__VALGEPC_56414c47455043
				;VAL < PC
	ex	de,hl		;HL=PC
	ld	de,(VAL)
	or	a
	sbc	hl,de		;HL=PC-VAL
	ld	c,127
	jr	z80as2__compare_636f6d70617265	
z80as2__VALGEPC_56414c47455043:			;VAL >= PC, HL=VAL-PC
	ld	c,130
z80as2__compare_636f6d70617265:
	ld	a,h
	or	a
	ret	nz
	ld	a,l
	cp	c
	ret


z80as2__CL3_434c33:    ld	hl,(PTR1)	;save PTR1
	ld	(z80as2__PTR_505452),hl
	call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jp      z,z80as2__S53_533533           ; branch if () form
        cp      60
        jp      z,z80as2__S57_533537           ; branch if <> form
        call    BACKUP
        call    EVALCND         ; try conditional
        cp      CONDD
        jp      nz,z80as2__SimpleJP_53696d706c654a50     ; jump if not conditional
        call    REQCHR
        defb    44
        ld      a,l
	ld	(z80as2__JPCOND_4a50434f4e44),a
        rlca
        rlca
        rlca
        ld      b,a
        ld      a,(OPCODE)
        and     0C6h
        or      b
        ld      b,a
        call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jp      z,z80as2__S56_533536
        cp      60
        jp      z,z80as2__S58_533538
        ld      a,b
	ld	(z80as2__CODE_434f4445),a	; save opcode
        call    BACKUP
        call    EVALNEW

	ld	a,(CURSEG)	; if not in ASEG
	or	a
	ld	a,(OPMODE)
	jr	z,z80as2_N337
	or	a		; do not optimize jp to abs addr
	jr	z,z80as2__EMITCodeAddr_454d4954436f646541646472
z80as2_N337:
	and	EXTSYM		;if jp addr is external, do not optimize
	jr	nz,z80as2__EMITCodeAddr_454d4954436f646541646472
	ld	a,(OPCODE)
	cp	0C3H
	jr	nz,z80as2__EMITCodeAddr_454d4954436f646541646472
	ld	a,(z80as2__JPCOND_4a50434f4e44)
	cp	4
	jr	nc,z80as2__EMITCodeAddr_454d4954436f646541646472
				; if cond = Z,NZ,C,NC
z80as2__seeoptdis_7365656f7074646973:
	ld	hl,JOPTDIS
	ld	a,(hl)		; 0FFH if enabled
	inc	hl		; JFLAG 0FFH if check requested
	and	(hl)		; if not both == 0FFH
	jr	z,z80as2__EMITCodeAddr_454d4954436f646541646472	; skip range checking
	inc	hl
	ld	a,(hl)		; A = JPASS
	inc	hl
	ld	b,(hl)		; B = PASSNO
	cp 	0FFH		; JPASS == 0FFH ?
	jr	nz,z80as2__checkpass2_636865636b7061737332	; if not, see if we are in PASS 2
	call	z80as2__CheckRange_436865636b52616e6765	; if JPASS = 0FFH, check range
	jr	nc,z80as2__EMITCodeAddr_454d4954436f646541646472	; out range, stay with JP
	call	AddToJRtab	; in range, add PC to JR table, then...
	jr	z,z80as2__EMITCodeAddr_454d4954436f646541646472	; if table full, stay with JP
z80as2__jpopt_6a706f7074:				; else, do JP optimization
	ld	a,(PASSNO)
	or	a
	jr	z,z80as2__notnow_6e6f746e6f77
	ld	hl,(JCOUNT)	;increment count on PASSNO=FFH
	inc	hl
	ld	(JCOUNT),hl
z80as2__notnow_6e6f746e6f77:	
	ld	a,(JPASS)	;if in extra pass
	or	a
	call	nz,AdjustLabels	;decrement all following labels in the same seg 
	ld	hl,(z80as2__PTR_505452)	;restore source line pointer
	ld	(PTR1),hl
	ld	hl,0018H	;set opcode
	ld	(OPCODE),hl
	jp	z80as2__CL4_434c34		;go to JR
;
z80as2__checkpass2_636865636b7061737332:
	ld	a,b
	or	a		
	jr	z,z80as2__EMITCodeAddr_454d4954436f646541646472	;if in PASS 0, continue JP handling
				;we are in PASS2, after JR optimizations were made...
	call	SearchJRtab	;is PC in the table?
	jr	nc,z80as2__jpopt_6a706f7074	;yes, apply optimization
				;else, continue JP handling
;
z80as2__EMITCodeAddr_454d4954436f646541646472:
	ld	a,(z80as2__CODE_434f4445)
	call	EMITB		; emit code
        jp      EMITV           ; emit address
;
z80as2__SimpleJP_53696d706c654a50:
	ld	a,(OPCODE)
	ld	(z80as2__CODE_434f4445),a    
	ld	a,(CURSEG)	; if not in ASEG
	or	a
	ld	a,(OPMODE)
	jr	z,z80as2_N403
	or	a		; do not optimize jp to abs addr
	jr	z,z80as2__EMITCodeAddr_454d4954436f646541646472
z80as2_N403:
	and	EXTSYM		;if jp addr is external, do not optimize
	jr	nz,z80as2__EMITCodeAddr_454d4954436f646541646472
	ld	a,(OPCODE)
	cp	0C3H
	jr	nz,z80as2__EMITCodeAddr_454d4954436f646541646472
	jp	z80as2__seeoptdis_7365656f7074646973	;continue JP processing
;
;       JP      (HL/IX/IY)
;
z80as2__S53_533533:	;     equ     $               ; process () form
        call    EVALSRG
        cp      RSNAME
        jr      z,z80as2__S57A_53353741          ; branch if special reg (Z280)
        cp      RPNAME          ; else must be rpair
        jp      nz,OERROR
        ld      a,l
        cp      4
        jp      nz,OERROR       ; must be HL,IX,IY
        ld      a,(OPCODE)
        cp      0CDh            ; branch if "CALL (HL)" (Z280)
        ld      b,a
        jr      z,z80as2__S54_533534
        ld      a,h
        or      a
        call    nz,EMITB        ; emit prefix if index register
        ld      a,0E9h
        jr      z80as2__S55_533535
;
;       CALL/JP cond,(HL)       ; Z280
;
z80as2__S56_533536:    
;	push    bc
;       call    EVALSRG
;        pop     bc
;        cp      RSNAME
;        jr      z,S58A          ; branch if special reg
;        cp      RPNAME          ; else must be rpair
;        jp      nz,OERROR
;        ld      a,l
;        cp      4
;        jp      nz,OERROR
z80as2__S54_533534:    
	jp	OERROR
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,h
;        or      a
;        jp      nz,OERROR       ; IX/IY not allowed
;        ld      a,0DDh
;        call    EMITB
;        ld      a,b
z80as2__S55_533535:    call    EMITB
        call    REQCHR
        defb    41
        ret
;
;       CALL/JP cond,(PC+addr)  ; Z280
;
z80as2__S57A_53353741:   
	jp	OERROR
;	ld      a,(OPCODE)
;        ld      b,a
;S58A:   push    bc
;        call    EVALNEW
;        pop     bc
;        ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,0FDh
;        call    EMITB
;        ld      a,b
;        call    EMITB
;        call    EMITV           ; emit relative address
;        call    REQCHR
;        defb    41
;        ret
;
;       CALL/JP cond,<addr>     ; Z280
;
z80as2__S57_533537:    
;	ld      a,(OPCODE)
;        ld      b,a
z80as2__S58_533538:    
	jp	OERROR
;	push    bc
;        call    EVALNEW
;        pop     bc
;        ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,0FDh
;        call    EMITB
;        ld      a,b
;        call    EMITB
;        ld      de,0
;        call    EMITVR          ; emit relative address
;        call    REQCHR
;        defb    62
;        ret

;       SUBTTL  Instruction Class 4 - Relative Jumps
;
;       Class 4 - Relative jumps (JR and DJNZ, also Z280's JAF and JAR)
;
z80as2__CL4_434c34:    
;	ld      a,(OPCODE+1)
;        or      a
;        jr      nz,S67          ; branch if JAF or JAR
        call    EVALCND         ; try conditional
        cp      CONDD
        jp      nz,z80as2__S68_533638          ; jump if not conditional
        ld      a,l
        cp      4               ; only Z, NZ, C and NC are legal
        jp      nc,OERROR
        rlca
        rlca
        rlca
        add     a,20h
        call    EMITB
        call    REQCHR
        defb    44
        call    EVALNEW         ; get target address
        jr      z80as2__S68A_53363841            ; now go process like non-conditional
;
;S67:    call    EMITB           ; emit prefix for JAF/JAR
;        call    EVALNEW         ; get target address
z80as2__S68_533638:    ld      a,(OPCODE)
        call    EMITB           ; emit opcode
z80as2__S68A_53363841:   ld      hl,(VAL)
        ld      a,(PCFLAG)      ; fetch PC relative flag
        or      a               ; PC relative value?
        jr      z,z80as2__S68B_53363842          ; skip PC relative
        ex      de,hl
        call    GETPPC          ; get effective PC value
        ex      de,hl
        or      a
        sbc     hl,de           ; subtract effective PC
z80as2__S68B_53363842:   dec     hl
        dec     hl              ; -2
;        ld      a,(OPCODE+1)
;        or      a
;        jr      z,S68C
;        dec     hl              ; -3 if JAF/JAR
z80as2__S68C_53363843:   ld      a,l
        call    EMITB
        ld      a,(EVMODE)
        and     SEGMASK+EXTSYM
        ld      c,a
        ld      a,(CURSEG)
        cp      c
        jp      nz,RELERR       ; inter-segment/external not allowed as dest
        ld      a,h             ; else check if within range
        or      a
        jr      z,z80as2__POSTST_504f53545354
        inc     a
        jr      nz,z80as2__DERROR_444552524f52
z80as2__NEGTST_4e4547545354: ld      a,l
        or      a
        ret     m
        jr      z80as2__DERROR_444552524f52
z80as2__POSTST_504f53545354: ld      a,l
        or      a
        ret     p
z80as2__DERROR_444552524f52: ld      a,68           ; range error
        ld      (ERRFLG),a
        ret

;       SUBTTL  Instruction Class 5 - Restarts
;
;       Class 5 - Restarts
;
z80as2__CL5_434c35:    call    EVALNEW
        ld      a,(VAL)         ; fetch op-code value
        ld      c,a
        and     0C7h            ; mask RST bits out
        jp      nz,OERROR       ; out of value error
        ld      a,c             ; fetch op-code value
        and     38h             ; mask to RST bits
        or      0C7h            ; make RST code
        jp      EMITB

;       SUBTTL  Instruction Class 6 - Arithmetic & Logical
;
;       Class 6 - Arithmetic opcodes
;
;       ADD, SUB, ADC, SBC, AND, OR, XOR, CP
;
z80as2__CL6_434c36:    call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jp      z,z80as2__S85_533835           ; branch if () form
        cp      60
        jp      z,z80as2__S85_533835           ; branch if <> form (Z280)
        call    BACKUP
        call    EVALREG
        cp      RNAME           ; single reg
        jr      z,z80as2__S84_533834
        cp      RPNAME          ; double reg
        jp      z,z80as2__S96B_53393642
;
;       Immediate value - ADD nn
;
z80as2__S82_533832:    ld      a,(OPCODE)
        add     a,0C6h
        call    EMITB
        ld      hl,(VAL)
        ld      a,(EVMODE)
        call    REQ8U
        ld      a,l
        jp      EMITB
;
;       Single-register name - ADD A,...
;
z80as2__S84_533834:    call    GNC
        cp      44             ; check for A,xx form
        jr      nz,z80as2__S84A_53383441
        ld      a,(VAL)
        cp      7
        jp      nz,OERROR       ; first operand can be only A
        call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jr      z,z80as2__S85_533835           ; jump if A,(rp)
        cp      60
        jp      z,z80as2__S85_533835           ; jump if A,<nnnn> (Z280)
        call    BACKUP
        call    EVALREG
        cp      RPNAME
        jp      z,OERROR        ; rpair illegal here
        cp      RNAME
        jr      nz,z80as2__S82_533832          ; process immediate value
z80as2__S84A_53383441:   ld      a,(VAL+1)
        ld      c,a
        or      a               ; check for index register
        jr      z,z80as2__S84B_53383442
        ld      a,(CPU)
        dec     a
        jp      z,OERROR        ; IXH/IXL/IYH/IYL not supported by Z180
        ld      a,c
        call    EMITB           ; emit prefix
z80as2__S84B_53383442:   ld      a,(OPCODE)
        add     a,80h
        ld      b,a
        ld      a,(VAL)         ; get register value
        add     a,b
        jp      EMITB
;
;       ADD     (xx)
;
z80as2__S85_533835:    call    EVBRKT          ; evaluate expression in ()
        ld      hl,z80as2__ADTBL_414454424c
        jp      SWITCH


;
;       ADD     (addr)
;
z80as2__S92_533932:    
	jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      c,87h
;        jr      S93A
;
;       ADD     (rp)
;
z80as2__S87_533837:    ld      a,(REGVAL)
        cp      6
        jr      z,z80as2__S93_533933           ; branch if (SP) (Z280)
        cp      4
        jp      nz,OERROR       ; error if not (HL)
        ld      a,(OPCODE)
        add     a,86h
        jp      EMITB
;
;       ADD     (IX/IY+d8)
;
z80as2__S91_533931:    ld      a,(REGVAL+1)
        call    EMITB           ; emit index register prefix
        ld      a,(OPCODE)
        add     a,86h
        call    EMITB
        ld      a,(VAL)         ; index type/mode already checked
        jp      EMITB           ; emit index
;
;       ADD     (rp+d16)        ; Z280
;
z80as2__S87A_53383741:   
	ret			;
;	ld      hl,(REGVAL)
;        ld      a,l
;        cp      6
;        jr      z,S93           ; branch if SP (Z280)
;        ld      a,h
;        or      a
;        ld      c,83h           ; HL
;        jr      z,S90
;        cp      0DDh
;        ld      c,81h           ; IX
;        jr      z,S90
;        inc     c               ; IY
;S90:    ld      a,0FDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,c
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       ADD     (SP+d16)
;
z80as2__S93_533933:
	jp	OERROR		;
;	ld      a,(CPU)
;        cp      2               ; Z280 only
;        jp      nz,OERROR
;        ld      c,80h
;S93A:   ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,c
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       ADD     (x+y)           ; Z280
;
z80as2__S88_533838:	jp	OERROR		;
;	ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,b
;        add     a,80h
;        jp      EMITB
;
;       ADD     <nnnn>          ; Z280
;       ADD     (PC+nnnn)       ; Z280
;
z80as2__S86_533836:	jp	OERROR		;
;	ld      a,0FDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,80h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITV         ; emit index if (PC+nnnn)
;        ld      de,0
;        jp      EMITVR          ; else emit relative address
;
;       Process register pair ADD,SUB,ADC,SBC
;
z80as2__S96B_53393642:   ld      a,l
        cp      4
        jp      nz,OERROR       ; 1st operand can be only HL, IX or IY
        call    REQCHR
        defb    44             ; check for legal delimiter
        ld      a,(OPCODE+1)
        or      a
        jp      z,OERROR        ; error if AND, OR, XOR, CP, etc.
        ld      a,h
        or      a
        call    nz,EMITB        ; emit prefix if index register
        ld      a,(OPCODE+1)
        cp      9
        jr      z,z80as2__S96C_53393643          ; branch if ADD
        ld      a,h
        or      a
        jr      z,z80as2__S96D_53393644          ; branch if not an index register
        ld      a,(CPU)
        cp      2
        jp      nz,OERROR       ; ADC/SBC IX/IY supported only by Z280
z80as2__S96D_53393644:   ld      a,0EDh          ; prefix for ADC and SBC
        call    EMITB
z80as2__S96C_53393643:   push    hl
        call    EVALREG
        pop     de
        cp      RNAME           ; jump if single register
        jr      z,z80as2__S96F_53393646
        cp      RPNAME          ; ensure register pair
        jp      nz,OERROR
        ld      a,l
        cp      4
        jr      nz,z80as2__S96E_53393645
        ld      a,h
        cp      d               ; can"t be "IX,IY" or "IY,IX'
        jp      nz,OERROR       ;       or "IX,HL" or "IY,HL"
z80as2__S96E_53393645:   ld      a,l
        rlca
        rlca
        rlca
        ld      b,a
        ld      a,(OPCODE+1)
        add     a,b
        jp      EMITB
;
;       ADD     HL/IX/IY,A      ; Z280
;
z80as2__S96F_53393646:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,(VAL)
;        cp      7
;        jp      nz,OERROR       ; only reg A allowed
;        ld      a,(OPCODE+1)
;        cp      9
;        jp      nz,OERROR       ; error if not ADD
;        ld      a,0EDh
;        call    EMITB
;        ld      a,6Dh
;        jp      EMITB

;       SUBTTL  Instruction Class 7 - I/O instructions
;
;       Class 7 - I/O Instructions
;
z80as2__CL7_434c37:    ld      a,(OPCODE)
        ld      hl,z80as2__IOTBL_494f54424c
        jp      SWITCH


;
;       IN instruction
;
z80as2__ZIN_5a494e:    call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jr      z,z80as2__S100_53313030          ; branch if () form (Z280)
        cp      60
        jp      z,z80as2__S100_53313030          ; branch if <> form (Z280)
        call    BACKUP
        call    EVALREG
        cp      RPNAME
        jp      z,z80as2__S102_53313032          ; branch if rpair (Z280)
        cp      RNAME
        jp      nz,OERROR
        push    hl
        call    REQCHR
        defb    44
        call    GNC
        cp      40
        jp      nz,OERROR
        call    EVBRKT          ; get second operand
        pop     bc
        or      a
        jr      z,z80as2__S98_533938           ; branch if (addr)
        dec     a
        jp      nz,OERROR       ; else only reg C allowed
;
;       IN      r,(C)
;
z80as2__S97_533937:    ld      a,b
        or      a
        jr      z,z80as2__S97B_53393742
        ld      a,(CPU)
        dec     a
        jp      z,OERROR        ; IXH/IXL/IYH/IYL not supported by Z180
        ld      a,b
        call    EMITB           ; emit prefix
z80as2__S97B_53393742:   ld      a,0EDh
        call    EMITB
        ld      a,c
        rlca
        rlca
        rlca
        ld      c,a
        ld      a,(OPCODE+1)
        add     a,c
        jp      EMITB
;
;       IN      A,(nn)
;
z80as2__S98_533938:    ld      a,c
        cp      7
        jp      nz,OERROR       ; only reg A allowed
        ld      a,0DBh
        call    EMITB
        ld      hl,(VAL)
        ld      a,(EVMODE)
        call    REQ8U
        ld      a,l
        jp      EMITB
;
;       IN      (...),(C)       ; Z280
;
z80as2__S100_53313030:   jp	OERROR		;
;	ld      c,a
;        ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,c
;        call    EVBRKT
;        push    af
;        call    CHKIOC
;        pop     af
;        ld      hl,IOTBL1
;        jp      SWITCH

;	psect	data

;
;IOTBL1: defw    S103            ; (addr)
;        defw    OERROR          ; (r)
;        defw    S100A           ; (rp)
;        defw    S100A           ; (rp+d8)
;        defw    S100A           ; (rp+d16)  Z280
;        defw    S100B           ; (x+y)     Z280
;        defw    S101            ; (PC+d16)  Z280
;        defw    S101            ; <addr>    Z280

;	psect	text

;
;S100A:  ld      a,(REGVAL)
;        cp      6
;        jr      z,S104          ; branch if SP
;        cp      4
;        jp      nz,OERROR       ; else only HL/IX/IY allowed
;        jr      S105            ; branch if no match
;
;S100B:  ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        ld      c,a
;        ld      a,(OPCODE+1)
;        add     a,c
;        jp      EMITB
;
;S103:   ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE+1)
;        add     a,38h
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       IN      (SP+nnn),(C)    ; Z280
;
;S104:   ld      c,0
;        ld      a,0DDh
;        jr      S107
;
;S105:   ld      a,(REGVAL+1)
;        cp      0DDh
;        ld      c,08h
;        jr      z,S106
;        cp      0FDh
;        ld      c,10h
;        jr      z,S106
;        ld      c,18h
;S106:   ld      a,0FDh
;S107:   call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE+1)
;        add     a,c
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       IN      <addr>,(C)      ; Z280
;       IN      (PC+addr),(C)   ; Z280
;
;S101:   ld      a,0FDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE+1)
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITV         ; emit index if (PC+addr)
;        ld      de,0
;        jp      EMITVR          ; else emit relative address
;
;       IN      HL,(C)          ; Z280
;
z80as2__S102_53313032:	jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      hl,(VAL)
;        ld      de,4
;        call    CMPHD           ; only HL allowed
;        jp      nz,OERROR
;        call    CHKIOC
;        ld      a,0EDh
;        call    EMITB
;        ld      a,0B7h
;        jp      EMITB
;
;       Test for ",(C)" operand
;
;CHKIOC: call    REQCHR
;        defb    44
;CHKCC:  call    REQCHR
;        defb    40
;        call    REQCHR
;        defb    67
;        call    REQCHR
;        defb    41
;        ret
;
;       OUT instruction
;
z80as2__ZOUT_5a4f5554:   call    GNC
        cp      40
        jp      nz,OERROR
        call    EVBRKT          ; evaluate expression in brackets
        or      a
        jr      z,z80as2__S109_53313039          ; branch if (addr)
        dec     a
        jp      nz,OERROR       ; else must be (C)
;
;       OUT     (C),r
;
        call    REQCHR
        defb    44
        call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jr      z,z80as2__S108_53313038          ; branch if () form (Z280)
        cp      60
        jr      z,z80as2__S108_53313038          ; branch if <> form (Z280)
        call    BACKUP
        call    EVALREG
        cp      RPNAME
        jr      z,z80as2__S109A_5331303941         ; branch if rpair (Z280)
        cp      RNAME
        jp      nz,OERROR       ; ensure single register
        ld      bc,(VAL)
        jp      z80as2__S97_533937
;
;       OUT     (C),HL          ; Z280
;
z80as2__S109A_5331303941:	jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      de,4
;        call    CMPHD
;        jp      nz,OERROR       ; only HL is valid
;        ld      a,0EDh
;        call    EMITB
;        ld      a,0BFh
;        jp      EMITB
;
;       OUT     (nn),A
;
z80as2__S109_53313039:   call    REQCHR
        defb    44
        call    REQCHR
        defb    65
        ld      a,0D3h
        call    EMITB
        ld      hl,(VAL)
        ld      a,(EVMODE)
        call    REQ8U
        ld      a,l
        jp      EMITB
;
;       OUT     (C),(...)       ; Z280
;
z80as2__S108_53313038:	jp	OERROR		;
;	ld      c,a
;        ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR
;        ld      a,c
;        call    EVBRKT          ; evaluate expression in brackets
;        ld      hl,IOTBL1       ; process via common code
;        jp      SWITCH
;
;       IN0     r,(p)           ; Z180
;
z80as2__ZIN0_5a494e30:   jp	OERROR		;
;	call    EVALREG
;        cp      RNAME           ; ensure single register
;        jp      nz,OERROR
;        ld      hl,(VAL)
;        ld      a,h
;        or      a
;        jp      nz,OERROR       ; IXH,IXL,IYH,IYL not permitted
;        ld      a,0EDh
;        call    EMITB
;        ld      a,l
;        rlca
;        rlca
;        rlca
;        call    EMITB
;        call    REQCHR
;        defb    44
;        call    REQCHR
;        defb    40
;        call    EVALNEW         ; get port number
;        ld      a,l
;        call    EMITB
;        call    REQCHR
;        defb    41
;        ret
;
;       OUT0    (p),r           ; Z180
;
z80as2__ZOUT0_5a4f555430:	jp	OERROR		;
;	call    REQCHR
;        defb    40
;        call    EVALNEW         ; get port number
;        push    hl
;        call    REQCHR
;        defb    41
;        call    REQCHR
;        defb    44
;        call    EVALREG
;        cp      RNAME           ; ensure single register
;        jp      nz,OERROR
;        ld      hl,(VAL)
;        ld      a,h
;        or      a
;        jp      nz,OERROR       ; IXH,IXL,IYH,IYL not permitted
;        ld      a,0EDh
;        call    EMITB
;        ld      a,l
;        rlca
;        rlca
;        rlca
;        or      01h
;        call    EMITB
;        pop     hl
;        ld      a,l
;        jp      EMITB
;
;       TSTIO   p               ; Z180
;
z80as2__ZTSTIO_5a545354494f: jp	OERROR		;
;	call    EVALNEW         ; get port number
;        ld      a,0EDh
;        call    EMITB
;        ld      a,74h
;        call    EMITB
;        ld      hl,(VAL)
;        ld      a,(EVMODE)
;        call    REQ8U
;        ld      a,l
;        jp      EMITB
;
;       TSTI    (C)             ; Z280
;
z80as2__ZTSTI_5a54535449:  jp	OERROR		;
;	call    CHKCC           ; test for (C) oerand
;        ld      a,0EDh
;        call    EMITB
;        ld      a,70h
;        jp      EMITB
;
;       INW     HL,(C)          ; Z280
;
z80as2__ZINW_5a494e57:   jp	OERROR		;
;	call    EVALREG
;        cp      RPNAME
;        jp      nz,OERROR
;        jp      S102            ; continue via common IN code
;
;       OUTW    (C),HL
;
z80as2__ZOUTW_5a4f555457:  jp	OERROR		;
;	call    CHKCC           ; syntax requires (C)
;        call    REQCHR
;        defb    44
;        call    EVALREG
;        cp      RPNAME
;        jp      nz,OERROR
;        jp      S109A           ; continue via common OUT code
;


;
;       SUBTTL  Instruction Class 8 - LD Instructions
;
;       Class 8 - LD instructions
;
CL8:    call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jp      z,z80as3__S186_53313836          ; branch if () first operand
        cp      60
        jp      z,z80as3__S186_53313836          ; or <>
        call    BACKUP
        call    z80as3__S117_53313137            ; try special I,A and R,A cases first
        jp      nc,z80as3__S120_53313230         ; branch to process I and R
        call    EVALREG         ; else get first operand
        call    REQCHR
        defb    44
        ld      a,(EVFLGS)
        cp      RPNAME
        jp      z,z80as3__S147_53313437          ; branch if rpair name
        cp      RNAME
        jp      nz,OERROR       ; error if not a reg
;
;       LD      r,...
;
        call    z80as3__NOLDW_4e4f4c4457           ; can't be LDW
        ld      (SAVVAL),hl     ; save reg value
        call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jp      z,z80as3__S130_53313330          ; branch if () or <> second operand
        cp      60
        jp      z,z80as3__S130_53313330
        call    BACKUP
        ld      a,(SAVVAL)
        cp      7               ; register A?
        jr      nz,z80as3__S116A_5331313641        ; branch if not
        call    z80as3__S117_53313137            ; else check for special cases
        jr      c,z80as3__S116A_5331313641
        dec     c
        ld      c,57h           ; LD A,I
        jp      z,z80as3__S171_53313731
        ld      c,5Fh           ; LD A,R
        jp      z80as3__S171_53313731

z80as3__S116A_5331313641:  call    EVALREG         ; get second operand
        cp      RNAME
        jp      z,z80as3__S128_53313238          ; branch if single reg
        cp      RPNAME
        jp      z,OERROR        ; register pair is illegal here
z80as3__S116B_5331313642:  ld      hl,(SAVVAL)
        ld      a,h
        or      a
        jr      z,z80as3__S116C_5331313643
        ld      a,(CPU)
        dec     a
        jp      z,OERROR        ; IXH,IXL,IYH,IYL not supported by Z180
        ld      a,h
        call    EMITB
z80as3__S116C_5331313643:  ld      a,l
        rlca
        rlca
        rlca
        add     a,6
        call    EMITB
        ld      hl,(VAL)
        ld      a,(EVMODE)
        call    REQ8U
        ld      a,l
        jp      EMITB           ; immed operand
;
z80as3__S117_53313137:   ld      de,(PTR1)       ; save record pointer
        ld      hl,ERRFLG
        ld      c,(hl)          ; and old error flag
        call    ID              ; get identifier
        ld      (hl),c          ; ignore errors from ID
        ld      a,(IDLEN)
        dec     a               ; one char?
        jr      nz,z80as3__S118_53313138         ; return with carry set if not
        ld      a,(IDBUF)
	call	UCASE
        ld      c,1
        cp      73
        ret     z
        inc     c
        cp      82
        ret     z
z80as3__S118_53313138:   ld      (PTR1),de       ; restore record pointer
        scf
        ret
;
;       LD      I,A
;       LD      R,A
;
z80as3__S120_53313230:   push    bc
        call    z80as3__NOLDW_4e4f4c4457           ; can't be LDW
        call    REQCHR
        defb    44
        call    EVALREG
        pop     bc
        cp      RNAME
        jp      nz,OERROR
        ld      a,l
        cp      7               ; only A allowed
        jp      nz,OERROR
        dec     c
        ld      c,47h           ; ld I,A
        jr      z,z80as3__S171_53313731
        ld      c,4Fh           ; ld R,A
z80as3__S171_53313731:   ld      a,0EDh
        call    EMITB
        ld      a,c
        jp      EMITB
;
;       LD      r,r
;
z80as3__S128_53313238:	;    equ     $               ; process rname
        ld      bc,(SAVVAL)     ; get 1st operand
        ld      a,b
        or      a
        jp      z,z80as3__S128A_5331323841
        ld      a,(CPU)
        dec     a
        jp      z,OERROR        ; IXH,IXL,IYH,IYL not supported by Z180
z80as3__S128A_5331323841:  ld      hl,(VAL)        ; get 2nd operand
        ld      a,h
        or      a
        jp      z,z80as3__S128B_5331323842
        ld      a,(CPU)
        dec     a
        jp      z,OERROR        ; IXH,IXL,IYH,IYL not supported by Z180
z80as3__S128B_5331323842:  ld      a,c
        and     6
        xor     4               ; 0 if H or L
        ld      e,a
        ld      a,l
        and     6
        xor     4
        or      e               ; 0 if both H or L
        jp      nz,z80as3__S128C_5331323843
        ld      a,b
        cp      h
        jp      nz,OERROR       ; can't mix HL/IX/IY in the same instruction
z80as3__S128C_5331323843:  ld      a,b
        or      h
        call    nz,EMITB        ; emit prefix
        ld      a,c
        rlca
        rlca
        rlca
        add     a,l
        add     a,40h           ; for r-r type inst
        jp      EMITB           ; reg-reg operand
;
;       LD      r,(...)
;
z80as3__S130_53313330:   call    EVBRKT          ; evaluate ()
        ld      hl,z80as3__LDTBL1_4c4454424c31
        jp      SWITCH


;
;       LD      A,(addr)
;
z80as3__S134_53313334:   ld      a,(SAVVAL)
        cp      07h             ; only A allowed as first operand
        jp      nz,OERROR
        ld      a,3Ah
        call    EMITB
        jp      EMITV           ; emit address
;
;       LD      r,(rp)
;
z80as3__S135_53313335:   ld      a,(REGVAL)
        cp      4
        jr      z,z80as3__S138_53313338          ; branch if (HL)
        cp      6
        jr      z,z80as3__S142_53313432          ; branch if (SP) (Z280)
        ld      b,a
        ld      a,(SAVVAL)
        cp      7               ; else 2nd operand is (BC) or (DE)
        jp      nz,OERROR       ;  and only A is legal 1st operand
        ld      a,b
        rlca
        rlca
        rlca
        add     a,0Ah
        jp      EMITB
;
;       LD      r,(HL)
;
z80as3__S138_53313338:   ld      hl,(SAVVAL)
        ld      a,h
        or      a
        jp      nz,OERROR       ; IXH,IXL,IYH,IYL not allowed
        ld      a,l
        rlca
        rlca
        rlca
        add     a,46h
        jp      EMITB
;
;       LD      r,(IX/IY+d8)
;
z80as3__S140_53313430:   ld      a,(REGVAL+1)
        call    EMITB           ; emit prefix
        ld      hl,(SAVVAL)
        ld      a,h
        or      a
        jp      nz,OERROR       ; IXH,IXL,IYH,IYL not allowed
        ld      a,l
        rlca
        rlca
        rlca
        add     a,46h
        call    EMITB
        ld      a,(VAL)         ; emit displ (type/mode already checked)
        jp      EMITB
;
;       LD      r,(rp+d16)      ; Z280
;
z80as3__S136_53313336:   jp	OERROR		;
;	ld      hl,(REGVAL)
;        ld      a,l
;        cp      6
;        jr      z,S142          ; jump if SP (Z280)
;        ld      a,(SAVVAL)
;        cp      7
;        jp      nz,OERROR       ; only A legal 1st operand
;        ld      a,h
;        ld      c,79h           ; IX
;        cp      0DDh
;        jr      z,S143
;        inc     c               ; IY
;        cp      0FDh
;        jr      z,S143
;        inc     c               ; HL
;S143:   ld      a,0FDh
;        call    EMITB
;        ld      a,c
;        call    EMITB
;        jp      EMITV
;
;       LD      A,(SP+dd)       ; Z280
;
z80as3__S142_53313432:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,(SAVVAL)
;        cp      7
;        jp      nz,OERROR       ; only A legal 1st operand
;        ld      a,0DDh
;        call    EMITB
;        ld      a,78h
;        call    EMITB
;        jp      EMITV
;
;       LD      A,(x+y)         ; Z280
;
z80as3__S144_53313434:   jp	OERROR		;
;	ld      a,(SAVVAL)
;        cp      7
;        jp      nz,OERROR       ; only A legal 1st operand
;        ld      a,0DDh
;        call    EMITB
;        ld      a,b
;        add     a,78h
;        jp      EMITB
;
;       LD      A,<addr>        ; Z280
;       LD      A,(PC+addr)     ; Z280
;
z80as3__S150_53313530:   jp	OERROR		;
;	call    NOLDW           ; LDW not allowed
;        ld      a,(SAVVAL)
;        cp      07h             ; only A allowed as first operand
;        jp      nz,OERROR
;        ld      a,0FDh
;        call    EMITB
;        ld      a,78h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITV         ; emit address if (PC+addr)
;        ld      de,0
;        jp      EMITVR          ; else emit relative address
;
;       LD      rp,...
;
z80as3__S147_53313437:   call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jp      z,z80as3__S159_53313539          ; branch if () or <> second operand
        cp      60
        jp      z,z80as3__S159_53313539
        ld      hl,(VAL)
        ld      (SAVVAL),hl     ; save register value
        call    BACKUP
        call    EVALREG
        cp      RPNAME
        jr      z,z80as3__S170_53313730          ; branch if second operand is rpair
        cp      RNAME
        jp      z,OERROR        ; single register is illegal
        ld      a,(SAVVAL+1)
        or      a
        call    nz,EMITB        ; emit prefix if first operand is index reg
        ld      a,(SAVVAL)
        rlca
        rlca
        rlca
        inc     a
        call    EMITB
        jp      EMITV           ; emit address
;
;       LD      SP,HL/IX/IY
;
z80as3__S170_53313730:   ld      a,(SAVVAL)
        cp      6               ; first operand can only be SP
        jp      nz,OERROR
        ld      a,l
        cp      4               ; second can only be HL/IX/IY
        jp      nz,OERROR
        ld      a,h
        or      a
        call    nz,EMITB
        ld      a,0F9h
        jp      EMITB
;
;       LD      rp,(...)
;
z80as3__S159_53313539:   ld      hl,(VAL)
        ld      (SAVVAL),hl     ; save 1st operand (rpair name)
        call    EVBRKT          ; evaluate ()
        ld      hl,z80as3__LDTBL2_4c4454424c32
        jp      SWITCH

;
;       LD      rp,(addr)
;
z80as3__S160_53313630:   ld      hl,(SAVVAL)     ; test 1st operand
        ld      a,l
        cp      4               ; HL,IX,IY
        jr      nz,z80as3__S165_53313635         ; branch if BC,DE,SP
        ld      a,h
        or      a
        call    nz,EMITB        ; emit prefix if IX or IY
        ld      a,2Ah
        call    EMITB
        jp      EMITV           ; emit address
;
z80as3__S165_53313635:   ld      a,0EDh
        call    EMITB
        ld      a,(SAVVAL)
        rlca
        rlca
        rlca
        add     a,4Bh
        call    EMITB
        jp      EMITV           ; emit address
;
;       LD      rp,(rp)         ; Z280
;
z80as3__S161_53313631:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,(REGVAL)
;        cp      6
;        ld      c,04h
;        jr      z,S163A         ; branch if (SP)
;        cp      4
;        jp      nz,OERROR       ; else must be (HL)
;
;       LD      rp,(HL)         ; Z280
;
;        ld      hl,(SAVVAL)     ; get first operand
;        ld      a,h
;        or      a
;        jp      nz,OERROR       ; can't be index register
;S161A:  ld      a,0EDh
;        call    EMITB
;        ld      a,l
;        rlca
;        rlca
;        rlca
;        add     a,06h
;        jp      EMITB
;
;       LD      rp,(IX/IY+d8)   ; Z280
;
z80as3__S162_53313632:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      hl,(SAVVAL)     ; get first operand
;        ld      a,h
;        or      a
;        jr      nz,S163         ; argument is d16 for index register
;        ld      a,(REGVAL+1)
;        call    EMITB           ; emit prefix
;        call    S161A           ; emit instruction bytes
;        ld      a,(VAL)
;        jp      EMITB           ; emit displacement
;
;       LD      rp,(rp+d16)     ; Z280
;
z80as3__S163_53313633:   jp	OERROR		;
;	ld      hl,(REGVAL)
;        ld      a,l
;        cp      6
;        ld      c,04h
;        jr      z,S163A         ; branch if (SP)
;        ld      a,h
;        ld      c,2Ch           ; IX
;        cp      0DDh
;        jr      z,S163A
;        ld      c,34h           ; IY
;        cp      0FDh
;        jr      z,S163A
;        ld      c,3Ch           ; HL
;S163A:  ld      de,(SAVVAL)
;        ld      a,e
;        cp      4
;        jp      nz,OERROR       ; 1st operand can be only HL/IX/IY
;        ld      a,d
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        ld      a,0EDh
;        call    EMITB
;        ld      a,c
;        call    EMITB
;        jp      EMITV
;
;       LD      rp,(x+y)        ; Z280
;
z80as3__S164_53313634:   jp	OERROR		;
;	ld      de,(SAVVAL)
;        ld      a,e
;        cp      4
;        jp      nz,OERROR       ; 1st operand can be only HL/IX/IY
;        ld      a,d
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        ld      a,0EDh
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        add     a,04h
;        jp      EMITB
;
;       LD      rp,<addr>       ; Z280
;       LD      rp,(PC+addr)    ; Z280
;
z80as3__S166_53313636:   jp	OERROR		;
;	ld      hl,(SAVVAL)     ; test 1st operand
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL/IX/IY allowed
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if IX or IY
;        ld      a,0EDh
;        call    EMITB
;        ld      a,24h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITV         ; emit address if (PC+addr)
;        ld      de,0
;        jp      EMITVR          ; else emit relative address
;
;       LD      (...)
;
z80as3__S186_53313836:   call    EVBRKT          ; evaluate ()
        call    SAVVARS         ; SAVVAL,SAVMOD,SAVCHN <- VAL,EVMODE,EXTCHN
        ld      hl,z80as3__LDTBL3_4c4454424c33
        ld      a,c
        jp      SWITCH


;
;       LD      (addr),...
;
z80as3__S187_53313837:   call    REQCHR
        defb    44
        call    EVALREG
        cp      RPNAME
        jr      z,z80as3__S190_53313930          ; branch if second operand rpair
        cp      RNAME
        jr      nz,z80as3__S187A_5331383741        ; branch if not single reg
;
;       LD      (addr),A
;
        call    z80as3__NOLDW_4e4f4c4457           ; can't be LDW
        ld      a,l
        cp      07h             ; only A allowed
        jp      nz,OERROR
        ld      a,32h
        call    EMITB
        jp      EMITSV          ; emit address
;
;       LD      (addr),val      ; Z280
;
z80as3__S187A_5331383741:  jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,(OPCODE)
;        or      a
;        jr      nz,S188         ; LDW specified, use long form
;        ld      a,(EVMODE)
;        call    CHK8U
;        jr      nz,S188
;        ld      a,0DDh
;        call    EMITB
;        ld      a,03Eh
;        call    EMITB
;        call    EMITSV          ; emit address
;        ld      a,(VAL)
;        jp      EMITB           ; emit value
;
;S188:   ld      a,0DDh
;        call    EMITB
;        ld      a,11h
;        call    EMITB
;        call    EMITSV          ; emit address
;        jp      EMITV           ; emit value
;
;       LD      (addr),rp
;
z80as3__S190_53313930:   ld      a,l
        cp      4               ; test for HL
        jr      nz,z80as3__S196_53313936         ; branch if BC,DE,SP
        ld      a,h
        or      a
        call    nz,EMITB        ; emit prefix if IX or IY
        ld      a,22h
        call    EMITB
        jp      EMITSV          ; emit address
;
z80as3__S196_53313936:   ld      a,0EDh
        call    EMITB
        ld      a,(VAL)
        rlca
        rlca
        rlca
        add     a,43h
        call    EMITB
        jp      EMITSV          ; emit address
;
;       LD      (x+y),...       ; Z280
;
z80as3__S197_53313937:   jp	OERROR		;
;	call    REQCHR
;        defb    44
;        push    bc
;        call    EVALREG
;        pop     bc
;        cp      RPNAME
;        jr      z,S198          ; branch if second operand rpair
;        cp      RNAME
;        jr      nz,S199         ; branch if not single reg
;
;       LD      (x+y),A         ; Z280
;
;        call    NOLDW           ; can't be LDW
;        ld      a,l
;        cp      07h             ; only A allowed
;        jp      nz,OERROR
;        ld      a,0EDh
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        add     a,03h
;        jp      EMITB
;
;       LD      (x+y),rp        ; Z280
;
z80as3__S198_53313938:   jp	OERROR		;
;	ld      a,l
;        cp      4
;        jp      nz,OERROR       ; must be HL/IX/IY
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        ld      a,0EDh
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        add     a,05h
;        jp      EMITB
;
;       LD      (x+y),n         ; Z280
;
z80as3__S199_53313939:   jp	OERROR		;
;	call    NOLDW           ; can't be LDW
;        ld      a,0DDh
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        add     a,06h
;        call    EMITB
;        ld      hl,(VAL)
;        ld      a,(EVMODE)
;        call    CHK8U
;        call    nz,VALERR       ; must be 8-bit value
;        ld      a,l
;        jp      EMITB
;
;       LD      (rp),...
;
z80as3__S200_53323030:   call    SAVVARS         ; SAVVAL,SAVMOD,SAVCHN <- VAL,EVMODE,EXTCHN
        call    REQCHR
        defb    44
        call    EVALREG         ; evaluate second operand
        ld      a,(REGVAL)
        cp      4
        jp      z,z80as3__S204_53323034          ; branch if first operand is (HL)
        cp      6
        jp      z,z80as3__S201_53323031          ; branch if (SP) (Z280)
;
;       LD      (rp),A
;
        call    z80as3__NOLDW_4e4f4c4457           ; LDW not allowed
        ld      a,(EVFLGS)
        cp      RNAME
        jp      nz,OERROR
        ld      a,(VAL)
        cp      7               ; only reg A allowed as 2nd operand
        jp      nz,OERROR
        ld      a,(REGVAL)
        cp      2+1
        jp      nc,OERROR       ; only BC and DE allowed as 1st operand
        rlca
        rlca
        rlca
        add     a,2
        jp      EMITB
;
;       LD      (rp+d16),...    ; Z280
;
z80as3__S202_53323032:   jp	OERROR		;
;	call    SAVVARS         ; SAVVAL,SAVMOD,SAVCHN <- VAL,EVMODE,EXTCHN
;        call    REQCHR
;        defb    44
;        call    EVALREG         ; evaluate second operand
;        ld      hl,(REGVAL)
;        ld      a,l
;        cp      6
;        jp      z,S201          ; branch if 1st operand (SP) (Z280)
;        ld      a,(EVFLGS)      ; test 2nd operand
;        cp      RNAME
;        jr      z,S203A         ; branch if single reg
;        cp      RPNAME
;        jr      z,S203B         ; branch if rpair
;
;       LD      (rp+d16),n8
;
;        call    NOLDW           ; 8-bit immediate value, LDW not allowed
;        ld      a,(REGVAL+1)
;        cp      0DDh
;        ld      c,0Eh           ; IX
;        jr      z,S203C
;        cp      0FDh
;        ld      c,16h           ; IY
;        jr      z,S203C
;        ld      c,1Eh           ; HL
;S203C:  ld      a,0FDh
;S213C:  call    EMITB
;        ld      a,c
;        call    EMITB
;        call    EMITSV          ; emit displacement
;        ld      hl,(VAL)
;        ld      a,(EVMODE)
;        call    REQ8U
;        ld      a,l
;        jp      EMITB
;
;       LD      (rp+d16),A      ; Z280
;
z80as3__S203A_5332303341:  jp	OERROR		;
;	call    NOLDW           ; LDW not allowed
;        ld      a,(VAL)
;        cp      7
;        jp      nz,OERROR       ; only A is legal
;        ld      a,(REGVAL+1)
;        cp      0DDh
;        ld      c,2Bh           ; IX
;        jr      z,S203D
;        cp      0FDh
;        ld      c,33h           ; IY
;        jr      z,S203D
;        ld      c,3Bh           ; HL
;S203D:  ld      a,0EDh
;        call    EMITB
;        ld      a,c
;        call    EMITB
;        jp      EMITSV
;
;       LD      (rp+d16),rp     ; Z280
;
;S203B:  ld      hl,(VAL)
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL/IX/IY allowed
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;S203F:  ld      a,(REGVAL+1)
;        cp      0DDh
;        ld      c,2Dh           ; IX
;        jr      z,S203E
;        cp      0FDh
;        ld      c,35h           ; IY
;        jr      z,S203E
;        ld      c,3Dh           ; HL
;S203E:  ld      a,0EDh
;        call    EMITB
;        ld      a,c
;        call    EMITB
;        jp      EMITSV
;
;       LD      (SP+d16),...    ; Z280 only
;
z80as3__S201_53323031:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,(EVFLGS)      ; test 2nd operand
;        cp      RNAME
;        jr      z,S201A         ; branch if single reg
;        cp      RPNAME
;        jr      z,S201B         ; branch if rpair
;
;       LD      (SP+d16),n8
;
;        call    NOLDW           ; 8-bit immediate value, LDW not allowed
;        ld      c,06h
;        ld      a,0DDh
;        jp      S213C
;
;       LD      (SP+d16),A      ; Z280
;
;S201A:  call    NOLDW           ; LDW not allowed
;        ld      a,(VAL)
;        cp      7
;        jp      nz,OERROR       ; only A is legal
;        ld      c,03h
;        jp      S203E
;
;       LD      (SP+d16),rp     ; Z280
;
;S201B:  ld      hl,(VAL)
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL/IX/IY allowed
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        ld      c,05h
;        ld      a,0EDh
;        jp      S203E
;
;       LD      (HL),...
;
z80as3__S204_53323034:   ld      a,(EVFLGS)
        cp      RNAME
        jr      z,z80as3__S209_53323039          ; branch if single register
        cp      RPNAME
        jr      z,z80as3__S208_53323038          ; branch if rpair (Z280)
;
;       LD      (HL),n
;
        ld      a,(OPCODE)
        or      a
        jr      nz,z80as3__S206_53323036         ; LDW specified, use long form
        ld      a,(CPU)
        cp      2
        jr      nz,z80as3__S205_53323035         ; branch if Z80/Z180 mode
        ld      a,(EVMODE)
        ld      hl,(VAL)
        call    CHK8U           ; test for short/long form
        jr      z,z80as3__S205_53323035          ; branch if short
;
;       LD      (HL),n16        ; Z280
;
z80as3__S206_53323036:   ld      a,0DDh
        call    EMITB
        ld      a,01h
        call    EMITB
        jp      EMITV
;
;       LD      (HL),n8
;
z80as3__S205_53323035:   ld      a,36h
        call    EMITB
        ld      hl,(VAL)
        ld      a,(EVMODE)
        call    REQ8U
        ld      a,l
        jp      EMITB
;
;       LD      (HL),rp         ; Z280
;
z80as3__S208_53323038:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,h
;        or      a
;        jp      nz,OERROR       ; index register not allowed
;S208A:  ld      a,0EDh
;        call    EMITB
;        ld      a,l
;        rlca
;        rlca
;        rlca
;        add     a,0Eh
;        jp      EMITB
;
;       LD      (HL),r
;
z80as3__S209_53323039:   call    z80as3__NOLDW_4e4f4c4457           ; LDW not allowed
        ld      hl,(VAL)
        ld      a,h
        or      a
        jp      nz,OERROR       ; IXH,IXL,IYH,IYL not allowed
        ld      a,l
        add     a,70h
        jp      EMITB
;
;       LD      (IX/IY+d8),...
;
z80as3__S210_53323130:   ld      hl,(VAL)
        ld      (SAVVAL),hl     ; save index
        call    REQCHR
        defb    44
        call    EVALREG         ; evaluate second operand
        cp      RPNAME
        jr      z,z80as3__S215_53323135          ; branch if rpair (Z280)
        cp      RNAME
        jr      z,z80as3__S218_53323138          ; branch if single register
        call    z80as3__NOLDW_4e4f4c4457           ; LDW not allowed (8-bit operand)
        ld      a,(REGVAL+1)
        call    EMITB           ; emit prefix
        ld      a,36h
        call    EMITB
        ld      a,(SAVVAL)
        call    EMITB           ; output index (type/mode already checked)
        ld      hl,(VAL)
        ld      a,(EVMODE)
        call    REQ8U
        ld      a,l
        jp      EMITB           ; output byte value
;
;       LD      (IX/IY+d8),rp   ; Z280
;
z80as3__S215_53323135:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      a,h
;        or      a
;        jp      nz,S203B        ; use d16 form if 2nd operand is index register
;        ld      a,(REGVAL+1)
;        call    EMITB           ; emit prefix
;        call    S208A
;        jr      S218A
;
;       LD      (IX/IY+d8),r
;
z80as3__S218_53323138:   call    z80as3__NOLDW_4e4f4c4457           ; LDW not allowed
        ld      a,(REGVAL+1)
        call    EMITB           ; emit prefix
        ld      hl,(VAL)
        ld      a,h
        or      a
        jp      nz,OERROR       ; IXH,IXL,IYH,IYL not allowed
        ld      a,l
        add     a,70h
        call    EMITB
z80as3__S218A_5332313841:  ld      a,(SAVVAL)
        jp      EMITB           ; output index (type/mode already checked)
;
;       LD      <addr>,...      ; Z280
;       LD      (PC+addr),...   ; Z280
;
z80as3__S219_53323139:   jp	OERROR		;
;	push    bc              ; remember <addr> or (PC+addr) code
;        call    REQCHR
;        defb    44
;        call    EVALREG
;        pop     bc
;        cp      RPNAME
;        jr      z,S219A         ; branch if second operand rpair
;        cp      RNAME
;        jr      nz,S219B        ; branch if not single reg
;
;       LD      <addr>,A        ; Z280
;       LD      (PC+addr),A     ; Z280
;
;        call    NOLDW           ; can't be LDW
;        ld      a,l
;        cp      07h             ; only A allowed
;        jp      nz,OERROR
;        ld      a,0EDh
;        call    EMITB
;        ld      a,23h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITSV        ; emit address if (PC+addr)
;        ld      de,0
;        jp      EMITSR          ; else emit relative address
;
;       LD      <addr>,val      ; Z280
;       LD      (PC+addr),val   ; Z280
;
;S219B:  ld      a,(OPCODE)
;        or      a
;        jr      nz,S219E        ; LDW specified, use long form
;        ld      a,(EVMODE)
;        call    CHK8U           ; else check operand size
;        jr      nz,S219E        ; branch if long
;        ld      a,0FDh          ; else use short form
;        call    EMITB
;        ld      a,06h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jr      z,S219C         ; branch if (PC+addr)
;        ld      de,-1
;        call    EMITSR          ; emit relative address if <addr>
;        jr      S219D
;S219C:  call    EMITSV          ; else emit unmodified address
;S219D:  ld      a,(VAL)
;        jp      EMITB
;
;S219E:  ld      a,0DDh
;        call    EMITB
;        ld      a,31h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jr      z,S219F         ; branch if (PC+addr)
;        ld      de,-2
;        call    EMITSR          ; emit relative address if <addr>
;        jp      EMITV
;S219F:  call    EMITSV          ; else emit unmodified address
;        jp      EMITV
;
;       LD      <addr>,rp       ; Z280
;       LD      (PC+addr),rp    ; Z280
;
;S219A:  ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL/IX/IY allowed
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        ld      a,0EDh
;        call    EMITB
;        ld      a,25h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITSV        ; emit address if (PC+addr)
;        ld      de,0
;        jp      EMITSR          ; else emit relative address
;
;       Set syntax error flag if the instruction is LDW
;
z80as3__NOLDW_4e4f4c4457:  ld      a,(OPCODE)
        or      a
        ret     z
        jp      OERROR
;
;       SUBTTL  Instruction Class 9 - PUSH & POP
;
;       Class 9 - PUSH, POP
;
CL9:    call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jr      z,z80as3__S225_53323235          ; branch if () form (Z280)
        cp      60
        jp      z,z80as3__S227_53323237          ; branch if <> form (Z280)
        call    BACKUP
        call    EVALSRG         ; include special regs
        cp      RSNAME
        jr      nz,z80as3__S221_53323231
        ld      a,l
        cp      6
        jp      nz,OERROR       ; must be AF
        jr      z80as3__S222_53323232
z80as3__S221_53323231:   cp      RPNAME
        jp      nz,z80as3__S223_53323233         ; branch if not rpair (Z280)
        ld      a,l
        cp      6
        jp      z,OERROR        ; can't be SP
        ld      a,h
        or      a
        call    nz,EMITB        ; emit prefix if index register
z80as3__S222_53323232:   ld      a,l
        rlca
        rlca
        rlca
        ld      b,a
        ld      a,(OPCODE)
        add     a,b
        jp      EMITB
;
z80as3__S223_53323233:   cp      RNAME
        jp      z,OERROR        ; can't be single reg
        ld      a,(CPU)
        cp      2
        jp      nz,OERROR       ; Z280 only
        ld      a,(OPCODE)
        cp      0C1h
        jp      z,OERROR        ; PUSH only
        ld      a,0FDh
        call    EMITB
        ld      a,0F5h
        call    EMITB
        jp      EMITV
;
;       PUSH    (rp)            ; Z280
;
z80as3__S225_53323235:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        call    EVALSRG
;        cp      RSNAME
;        jr      z,S228          ; branch if special reg
;        cp      RNAME
;        jp      z,OERROR        ; can't be single reg
;        cp      RPNAME
;        jr      nz,S226
;        ld      de,4
;        call    CMPHD           ; only (HL) allowed
;        jp      nz,OERROR
;        ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE)
;        call    EMITB
;        call    REQCHR
;        defb    41
;        ret
;
;       PUSH    (addr)          ; Z280
;
;S226:   ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,10h
;        call    EMITB
;        call    EMITV
;        call    REQCHR
;        defb    41
;        ret
;
;       PUSH    <addr>          ; Z280
;
z80as3__S227_53323237:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR
;        call    EVALNEW
;        ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        call    EMITB
;        ld      de,0
;        call    EMITVR          ; emit relative address
;        call    REQCHR
;        defb    62
;        ret
;
;       PUSH    (PC+addr)       ; Z280
;
;S228:   ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR
;        ld      a,l
;        cp      3
;        jp      nz,OERROR       ; only PC allowed
;        call    EVALNEW
;        ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        call    EMITB
;        call    EMITV           ; emit address
;        call    REQCHR
;        defb    41
;        ret

;       SUBTTL  Instruction Class 10 - Exchange Instructions
;
;       Class 10 - Exchange (EX)
;
CL10:   call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jp      z,z80as3__S235_53323335          ; branch if () form
        call    BACKUP
        call    EVALSRG         ; get first operand, include special regs
        cp      RPNAME
        jr      nz,z80as3__S230_53323330         ; branch if not rpair
        ld      a,h
        or      a
        jr      z,z80as3__S231_53323331
        ld      a,(CPU)         ; index register allowed only for Z280
        cp      2
        jp      nz,OERROR
        ld      a,h
        call    EMITB
        jr      z80as3__S232_53323332
z80as3__S231_53323331:   ld      a,l
        cp      2               ; else must be DE
        jp      nz,OERROR
z80as3__S232_53323332:   call    REQCHR
        defb    44
        call    EVALREG         ; get second operand
        cp      RPNAME
        jp      nz,OERROR       ; must be rpair
        ld      a,l
        cp      4               ; must be HL
        jp      nz,OERROR
        ld      a,h
        or      a
        jp      nz,OERROR
        ld      a,0EBh
        jp      EMITB
;
z80as3__S230_53323330:   cp      RNAME
        jr      z,z80as3__S236_53323336          ; branch if single register (Z280)
        call    z80as3__S233_53323333            ; must be AF
        jp      nz,OERROR
        call    REQCHR
        defb    44
        call    EVALSRG
        call    z80as3__S233_53323333            ; second operand must be AF'
        jp      nz,OERROR
        ld      hl,(PTR1)
        ld      a,(hl)
        cp      27H             ;'
        jp      nz,OERROR
        inc     hl
        ld      (PTR1),hl
        ld      a,8
        jp      EMITB
;
z80as3__S233_53323333:   cp      RSNAME
        ret     nz
        ld      a,l
        cp      6               ; if AF, return Z=1
        ret
;
z80as3__S235_53323335:   call    EVALREG
        cp      RPNAME
        jp      nz,OERROR       ; must be rpair
        ld      a,l
        cp      6
        jp      nz,OERROR       ; only (SP) allowed
        call    REQCHR
        defb    41
        call    REQCHR
        defb    44
        call    EVALREG
        cp      RPNAME
        jp      nz,OERROR
        ld      a,l
        cp      4               ; only HL,IX,IY allowed
        jp      nz,OERROR
        ld      a,h
        or      a
        call    nz,EMITB        ; emit prefix if index register
        ld      a,0E3h
        jp      EMITB
;
z80as3__S236_53323336:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        call    REQCHR
;        defb    44
;        ld      hl,(VAL)
;        ld      a,l
;        cp      7
;        jr      z,S237          ; branch if A
;        cp      4
;        jp      nz,OERROR
;        ld      a,h
;        or      a
;        jp      nz,OERROR       ; else only H allowed
;        call    EVALREG
;        cp      RNAME
;        jp      nz,OERROR
;        ld      a,l
;        cp      5
;        jp      nz,OERROR
;        ld      a,h
;        or      a
;        jp      nz,OERROR       ; second operand must be L
;        ld      a,0EDh
;        call    EMITB
;        ld      a,0EFh
;        jp      EMITB
;
;       EX      A,...           ; Z280
;
;S237:   call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jr      z,S238          ; branch if () form
;        cp      60
;        jp      z,S238          ; branch if <> form
;        call    BACKUP
;        call    EVALREG
;        cp      RNAME
;        jp      nz,OERROR       ; error if not single register
;        ld      a,h
;        or      a
;        call    nz,EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(VAL)
;        rlca
;        rlca
;        rlca
;        add     a,07h
;        jp      EMITB
;
;       EX      A,(...)
;
;S238:   call    EVBRKT          ; evaluate ()
;        ld      hl,EXTBL
;        jp      SWITCH

;	psect	data

;
;EXTBL:  defw    S238M           ; (addr)
;        defw    OERROR          ; (r)
;        defw    S238A           ; (rp)
;        defw    S238B           ; (rp+d8)
;        defw    S238E           ; (rp+d16)
;        defw    S238D           ; (x+y)
;        defw    S239            ; (PC+d16)
;        defw    S239            ; <addr>

;	psect	text

;
;       EX      A,(addr)        ; Z280
;
;S238M:  ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,3Fh
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       EX      A,(rp)          ; Z280
;
;S238A:  ld      a,(REGVAL)
;        cp      6
;        jp      z,S238C         ; branch if SP
;        cp      4
;        jp      nz,OERROR       ; else must be HL/IX/IY
;
;       EX      A,(HL)          ; Z280
;
;        ld      a,0EDh          ; else use short form
;        call    EMITB
;        ld      a,37h
;        jp      EMITB
;
;       EX      A,(IX/IY+d8)
;
;S238B:  ld      a,(REGVAL+1)
;        call    EMITB           ; emit prefix
;        ld      a,0EDh
;        call    EMITB
;        ld      a,37h
;        call    EMITB
;        ld      a,(VAL)
;        jp      EMITB           ; output index (type/mode already checked)
;
;       EX      A,(rp+d16)
;
;S238E:  ld      hl,(REGVAL)
;        ld      a,l
;        cp      6
;        jr      z,S238C         ; branch if (SP)
;        ld      a,h
;        cp      0DDh
;        ld      c,08h           ; IX
;        jr      z,S238H
;        cp      0FDh
;        ld      c,10h           ; IY
;        jr      z,S238H
;        ld      c,18h           ; HL
;S238H:  ld      a,0FDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,c
;        add     a,07h
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       EX      A,(SP+d16)      ; Z280
;
;S238C:  ld      b,00h
;        call    S238D
;        jp      EMITV           ; emit address
;
;       EX      A,(x+y)         ; Z280
;
;S238D:  ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        add     a,07h
;        jp      EMITB
;
;       EX      A,<addr>        ; Z280
;       EX      A,(PC+addr)     ; Z280
;
;S239:   ld      a,0FDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,07h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITV         ; emit address if (PC+addr)
;        ld      de,0
;        jp      EMITVR          ; else emit relative address

;       SUBTTL  Instruction Class 11 - Returns
;
;       Class 11 - RETURNS
;
CL11:   call    GNC
        or      a
        jr      z,z80as3__S248_53323438          ; branch if no operand
        call    BACKUP
        call    EVALCND
        cp      CONDD
        jp      nz,OERROR
        ld      a,(VAL)
        rlca
        rlca
        rlca
        and     38h
        add     a,0C0h
        jp      EMITB
;
z80as3__S248_53323438:   ld      a,(OPCODE)
        jp      EMITB

;       SUBTTL  Instruction Class 12 - Bit Manipulation
;
;       Class 12 - BIT, SET, RES
;
CL12:   call    EVALNEW         ; get bit no
        ld      de,7            ; max bit number is 7
        call    CMPHD
        jp      c,OERROR
        ld      a,(EVMODE)
        or      a
        jp      nz,RELERR
        ld      (SAVVAL),hl     ; save bit number
        call    REQCHR
        defb    44             ; ensure legal separator
        call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jp      z,z80as3__S257_53323537          ; jump if () form
        call    BACKUP
        call    EVALREG         ; get register
        cp      RNAME           ; must be single register
        jp      nz,OERROR
        ld      a,0CBh
        call    EMITB
        ld      a,(SAVVAL)
        rlca
        rlca
        rlca
        ld      b,a
        ld      a,(OPCODE)
        add     a,b
        ld      b,a
        ld      a,(VAL)
        add     a,b
        jp      EMITB
;
z80as3__S257_53323537:   call    EVALREG
        cp      RPNAME
        jp      nz,OERROR       ; must be register pair
        ld      a,l
        cp      4
        jp      nz,OERROR       ; only HL,IX,DE allowed
        ld      a,h
        or      a
        jr      nz,z80as3__S260_53323630         ; branch if index register
        ld      a,0CBh
        call    EMITB
        ld      a,(SAVVAL)
        rlca
        rlca
        rlca
        add     a,6
        ld      b,a
        ld      a,(OPCODE)
        add     a,b
        call    EMITB
        call    REQCHR
        defb    41             ; bypass )
        ret

z80as3__S260_53323630:   call    EMITB
        call    EVALNEW         ; get index
        call    REQCHR
        defb    41             ; bypass )
        ld      a,0CBh
        call    EMITB
        ld      a,(EVMODE)
        call    REQ8U           ; ensure 8-bit index (REQ8S?)
        ld      a,l
        call    EMITB
        ld      a,(SAVVAL)
        rlca
        rlca
        rlca
        add     a,6
        ld      b,a
        ld      a,(OPCODE)
        add     a,b
        jp      EMITB
;
;       SUBTTL  Instruction Class 13 - INC & DEC
;
;       Class 13 - INC, DEC
;
CL13:   call    GNC
        or      a
        jp      z,OERROR
        cp      40
        jp      z,z80as3__S290_53323930          ; branch if () form
        cp      60
        jp      z,z80as3__S290_53323930          ; branch if <> form
        call    BACKUP
        call    EVALREG
        cp      RNAME
        jr      z,z80as3__S280_53323830          ; branch if single register
        cp      RPNAME
        jp      nz,OERROR
z80as3__S270_53323730:   ld      a,h
        or      a
        jr      nz,z80as3__S276_53323736         ; branch if index register
        ld      a,l
        rlca
        rlca
        rlca
        ld      b,a
        ld      a,(OPCODE+1)
        add     a,b
        jp      EMITB
;
;       INC     IX/IY
;
z80as3__S276_53323736:   call    EMITB           ; emit prefix
        ld      a,(OPCODE+1)
        add     a,20h
        jp      EMITB
;
;       INC     r
;
z80as3__S280_53323830:   ld      hl,(VAL)
        ld      a,h
        or      a
        jr      z,z80as3__S280B_5332383042
        ld      a,(CPU)
        dec     a
        jp      z,OERROR        ; IXH,IXL,IYH,IYL not supported by Z180
        ld      a,h
        call    EMITB           ; emit prefix
z80as3__S280B_5332383042:  ld      a,l
        rlca
        rlca
        rlca
        ld      b,a
        ld      a,(OPCODE)
        add     a,b
        jp      EMITB
;
;       INC     (...)
;
z80as3__S290_53323930:   call    EVBRKT          ; evaluate ()
        ld      hl,z80as3__INCTBL_494e4354424c
        jp      SWITCH


;
;       INC     (addr)          ; Z280
;
z80as3__S295_53323935:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      c,38h
;        jp      S296A
;
;       INC     (rp)
;
z80as3__S291_53323931:   ld      a,(REGVAL)
        cp      6
        jr      z,z80as3__S296_53323936          ; branch if (SP) (Z280)
        cp      4
        jp      nz,OERROR       ; error if not (HL)
;
;       INC     (HL)
;
        ld      a,(OPCODE)
        add     a,30h
        jp      EMITB
;
;       INC     (IX/IY+d8)
;
z80as3__S294_53323934:   ld      a,(REGVAL+1)
        call    EMITB           ; emit index register prefix
        ld      a,(OPCODE)
        add     a,30h
        call    EMITB
        ld      a,(VAL)
        jp      EMITB
;
;       INC     (rp+d16)
;
z80as3__S297_53323937:   ld      hl,(REGVAL)
        ld      a,l
        cp      6
        jr      z,z80as3__S296_53323936          ; branch if (SP)
        ld      a,0FDh
        call    EMITB
        ld      a,(REGVAL+1)
        ld      c,01h           ; IX
        cp      0DDh
        jr      z,z80as3__S293_53323933
        inc     c               ; IY
        cp      0FDh
        jr      z,z80as3__S293_53323933
        inc     c               ; HL
z80as3__S293_53323933:   ld      a,c
        rlca
        rlca
        rlca
        ld      c,a
        ld      a,(OPCODE)
        add     a,c
        call    EMITB
        jp      EMITV           ; emit address
;
;       INC     (SP+nnnn)       ; Z280
;
z80as3__S296_53323936:   jp	OERROR		;
;	ld      a,(CPU)
;        cp      2
;        jp      nz,OERROR       ; Z280 only
;        ld      c,00h
;S296A:  ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,c
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       INC     (x+y)           ; Z280
;
z80as3__S292_53323932:   ld      a,0DDh
        call    EMITB
        ld      a,b
        rlca
        rlca
        rlca
        ld      c,a
        ld      a,(OPCODE)
        add     a,c
        jp      EMITB
;
;       INC     <addr>          ; Z280
;       INC     (PC+addr)       ; Z280
;
z80as3__S271_53323731:   ld      a,0FDh
        call    EMITB
        ld      a,(OPCODE)
        call    EMITB
        ld      a,c
        cp      6
        jp      z,EMITV         ; emit address if (PC+addr)
        ld      de,0
        jp      EMITVR          ; else emit relative address

;       SUBTTL  Instruction Class 14 - MLT, TST
;
;       Class 14 - Extra Z180 instructions: MLT, TST
;
CL14:   
;	ld      a,(OPCODE)
;        or      a
;        jr      nz,S452         ; branch if TST
;        call    EVALREG
;        cp      RPNAME          ; ensure rpair
;        jp      nz,OERROR
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(VAL)
;        rlca
;        rlca
;        rlca
;        and     30h
;        add     a,4Ch
;        jp      EMITB
;
;       TST
;
;S452:   ld      a,0EDh
;        call    EMITB
;        call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jr      z,S454          ; branch if 40 form
;        call    BACKUP
;        call    EVALREG
;        cp      RNAME
;        jr      z,S453          ; branch if single register
;        cp      RPNAME          ; register pair is illegal
;        jp      z,OERROR
;
;       TST     nn
;
;        ld      a,64h
;        call    EMITB
;        ld      hl,(VAL)
;        ld      a,(EVMODE)
;        call    REQ8U
;        ld      a,l
;        jp      EMITB
;
;       TST     r
;
;S453:   ld      a,(VAL)
;        rlca
;        rlca
;        rlca
;        add     a,04h
;        jp      EMITB
;
;       TST     (HL)
;
;S454:   call    EVALREG
;        cp      RPNAME
;        jp      nz,OERROR       ; must be rpair
;        ld      de,4
;        call    CMPHD           ; only HL allowed
;        jp      nz,OERROR
;        call    REQCHR
;        defb    41
;        ld      a,34h
;        jp      EMITB
;
;       SUBTTL  Instruction Class 15 - ADDW, CPW, SUBW, MULTW
;
;       Class 15 - ADDW, CPW, SUBW, MULTW, MULTUW (Z280)
;
CL15:   
;	call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jr      z,S461          ; branch if () form
;        cp      60
;        jp      z,S464          ; branch if <> form
;        call    BACKUP
;        call    EVALREG
;        cp      RPNAME
;        jp      nz,S460A        ; branch if not rpair
;        ld      c,a
;        ld      de,4
;        call    CMPHD
;        ld      a,c
;        jp      nz,S460A        ; branch if not HL
;        call    GNC
;        cp      44
;        jr      z,S460B         ; branch if it was the optional HL
;        or      a
;        jr      z,S462          ; else branch to process HL as 2nd operand
;        jp      OERROR
;S460B:  call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jr      z,S461          ; branch if () form
;        cp      60
;        jp      z,S464          ; branch if <> form
;        call    BACKUP
;        call    EVALREG         ; get second operand
;S460A:  cp      RNAME
;        jp      z,OERROR        ; can't be single register
;        cp      RPNAME
;        jr      z,S462          ; branch if rpair
;        ld      a,0FDh
;        ld      b,30h
;S460:   call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,b
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       ADDW    HL,rpair
;
;S462:   ld      a,h
;        or      a
;        call    nz,EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        ld      b,a
;        ld      a,(VAL)
;        rlca
;        rlca
;        rlca
;        add     a,b
;        jp      EMITB
;
;       ADDW    HL,(...)
;
;S461:   call    EVALSRG
;        cp      RSNAME
;        jr      z,S466          ; branch if special reg
;        cp      RNAME
;        jp      z,OERROR
;        cp      RPNAME
;        jr      nz,S463         ; branch if not rpair
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL, IX and IY allowed
;        ld      a,h
;        or      a
;        jr      z,S465          ; branch if HL
;        rrca
;        and     10h             ; DD -> 00, FD -> 10
;        ld      b,a
;        push    bc
;        call    EVALNEW
;        call    REQCHR
;        defb    41
;        pop     bc
;        ld      a,0FDh
;        jr      S460
;
;       ADDW    HL,(HL)
;
;S465:   call    REQCHR
;        defb    41
;        ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        jp      EMITB
;
;S463:   call    REQCHR
;        defb    41
;        ld      a,0DDh
;        ld      b,10h
;        jr      S460
;
;       ADDW    HL,<addr>
;
;S464:   call    EVALNEW
;        call    REQCHR
;        defb    62
;        ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        call    EMITB
;        ld      de,0
;        jp      EMITVR          ; emit relative address
;
;       ADDW    HL,(PC+addr)
;
;S466:   ld      a,l
;        cp      3
;        jp      nz,OERROR       ; special reg can only be PC
;        call    EVALNEW         ; get index
;        call    REQCHR
;        defb    41
;        ld      a,0DDh
;        ld      b,30h
;        jp      S460


;
;       SUBTTL  Instruction Class 16 - INCW, DECW
;
;       Class 16 - INCW, DECW (Z280)
;
CL16:   
;	call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jp      z,S471          ; branch if () form
;        cp      60
;        jp      z,S475          ; branch if <> form
;        call    BACKUP
;        call    EVALREG
;        cp      RPNAME
;        jp      nz,OERROR       ; must be rpair
;        jp      S270            ; handle like INC, DEC
;
;S471:   call    EVALSRG
;        cp      RSNAME
;        jr      z,S476          ; branch if special reg
;        cp      RNAME
;        jp      z,OERROR
;        cp      RPNAME
;        jr      nz,S472
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL,IX,IY allowed
;        ld      a,h
;        or      a
;        jr      z,S473          ; branch if HL
;        ld      c,a
;        ld      a,0FDh
;        call    EMITB
;        ld      a,c
;        rrca
;        and     10h             ; DD becomes 00h, FD becomes 10h
;        ld      c,a
;        ld      a,(OPCODE+1)
;        add     a,c
;        call    EMITB
;        call    EVALNEW
;        call    EMITV           ; emit address
;        call    REQCHR
;        defb    41
;        ret
;
;       INCW    (addr)
;
;S472:
;	ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE+1)
;        add     a,10h
;        call    EMITB
;        call    EMITV           ; emit address
;        call    REQCHR
;        defb    41
;        ret
;
;       INCW    (HL)
;
;S473:   ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE+1)
;        call    EMITB
;        call    REQCHR
;        defb    41
;        ret
;
;       INCW    <addr>
;
;S475:   call    EVALNEW
;        ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE+1)
;        add     a,30h
;        call    EMITB
;        ld      de,0
;        call    EMITVR          ; emit relative address
;        call    REQCHR
;        defb    62
;        ret
;
;       INCW    (PC+addr)
;
;S476:   ld      a,l
;        cp      3
;        jp      nz,OERROR       ; only PC allowed
;        call    EVALNEW         ; get index
;        ld      a,0DDh
;        call    EMITB
;        ld      a,(OPCODE+1)
;        add     a,30h
;        call    EMITB
;        call    EMITV           ; emit address
;        call    REQCHR
;        defb    41
;        ret
;
;       SUBTTL  Instruction Class 17 - DIV, DIVU
;
;       Class 17 - DIV, DIVU (Z280)
;
CL17:   
;	call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jp      z,S1003         ; branch if () form
;        cp      60
;        jp      z,S1003         ; branch if <> form
;        call    BACKUP
;        call    EVALREG
;        cp      RNAME
;        jr      z,S1002         ; branch if single register
;        cp      RPNAME
;        jp      nz,S1001        ; branch if not register
;        ld      de,4
;        call    CMPHD           ; if rpair, only HL is legal
;        jp      nz,OERROR
;        call    GNC
;        cp      44
;        jp      nz,OERROR       ; and must be the form HL,...
;        call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jr      z,S1003         ; branch if () form
;        cp      60
;        jp      z,S1003         ; branch if <> form
;        call    BACKUP
;        call    EVALREG
;        cp      RNAME
;        jr      z,S1002         ; branch if single register
;        cp      RPNAME
;        jp      z,OERROR
;S1001:  ld      a,0FDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,38h
;        call    EMITB
;        ld      hl,(VAL)
;        ld      a,(EVMODE)
;        call    REQ8U           ; ensure 8-bit value
;        ld      a,l
;        jp      EMITB
;
;S1002:  ld      a,(VAL+1)
;        or      a
;        call    nz,EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(VAL)
;        rlca
;        rlca
;        rlca
;        ld      c,a
;        ld      a,(OPCODE)
;        add     a,c
;        jp      EMITB
;
;       DIV     (...)
;
;S1003:  call    EVBRKT          ; evaluate ()
;        ld      hl,DVTBL
;        jp      SWITCH
;
;DVTBL:  defw    S1012           ; (addr)
;        defw    OERROR          ; (r)
;        defw    S1004           ; (rp)
;        defw    S1016           ; (rp+d8)
;        defw    S1018           ; (rp+d16)
;        defw    S1014           ; (x+y)
;        defw    S1010           ; (PC+d16)
;        defw    S1010           ; <addr>
;
;       DIV     (addr)
;
;S1012:  ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,038h
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       DIV     (rp)
;
;S1004:  ld      a,(REGVAL)
;        cp      6
;        jr      z,S1008         ; branch if (SP)
;        cp      4
;        jp      nz,OERROR       ; else must be (HL)
;
;       DIV     (HL)
;
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        jp      EMITB
;
;       DIV     (IX/IY+d8)
;
;S1016:  ld      a,(REGVAL+1)
;        call    EMITB           ; emit prefix
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        call    EMITB
;        ld      a,(VAL)
;        jp      EMITB
;
;       DIV     (rp+d16)
;
;S1018:  ld      hl,(REGVAL)
;        ld      a,l
;        cp      6
;        jr      z,S1008         ; branch if (SP)
;        ld      e,0FDh
;        ld      a,h
;        cp      0DDh
;        ld      c,08h           ; IX
;        jr      z,S1005
;        cp      0FDh
;        ld      c,10h           ; IY
;        jr      z,S1005
;        ld      c,18h           ; HL
;S1005:  ld      a,e
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,c
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       DIV     (SP+d16)
;
;S1008:  ld      c,00h
;        ld      e,0DDh
;        jr      S1005
;
;       DIV     (x+y)
;
;S1014:  ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        ld      c,a
;        ld      a,(OPCODE)
;        add     a,c
;        jp      EMITB
;
;       DIV     <addr>
;       DIV     (PC+addr)
;
;S1010:  ld      a,0FDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITV         ; emit address if (PC+addr)
;        ld      de,0
;        jp      EMITVR          ; else emit relative address
;
;       SUBTTL  Instruction Class 18 - DIVW, DIVUW
;
;       Class 18 - DIVW, DIVUW (Z280)
;
CL18:   
;	call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jr      z,S1140         ; branch if () form
;        cp      60
;        jp      z,S1150         ; branch if <> form
;        call    BACKUP
;        call    EVALSRG         ; include special registers
;        cp      RSNAME
;        jr      nz,S1101        ; jump if not special reg
;        ld      a,l
;        dec     a
;        jp      nz,OERROR       ; else must be DEHL
;        call    REQCHR
;        defb    44
;        call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jr      z,S1140         ; branch if () form
;        cp      60
;        jp      z,S1150         ; branch if <> form
;        call    BACKUP
;        call    EVALREG
;S1101:  cp      RNAME
;        jp      z,OERROR        ; can't be single reg
;        cp      RPNAME
;        jr      z,S1102         ; branch if rpair
;
;       DIVW    nnn
;
;        ld      a,0FDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       DIVW    rpair
;
;S1102:  ld      hl,(VAL)
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix for index register
;        ld      a,0EDh
;        call    EMITB
;        ld      a,l
;        rlca
;        rlca
;        rlca
;        ld      l,a
;        ld      a,(OPCODE)
;        add     a,l
;        jp      EMITB
;
;       DIVW    (...)
;
;S1140:  call    EVALSRG
;        cp      RSNAME
;        jr      z,S1151         ; branch if special reg
;        cp      RNAME
;        jp      z,OERROR        ; can't be single reg
;        cp      RPNAME
;        jr      z,S1142         ; branch if rpair
;        ld      a,0DDh
;        ld      c,10h
;S1141:  call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,c
;        call    EMITB
;        call    EMITV           ; emit address
;        call    REQCHR
;        defb    41
;        ret
;
;       DIVW    (rpair)
;
;S1142:  ld      hl,(VAL)
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; must be HL/IX/IY
;        ld      a,h
;        or      a
;        jr      z,S1143         ; branch if HL
;        push    hl
;        call    EVALNEW
;        pop     bc
;        ld      a,b
;        cp      0DDh
;        ld      c,0
;        jr      z,S1142A
;        ld      c,10h
;S1142A: ld      a,0FDh
;        jr      S1141
;
;       DIVW    (HL)
;
;S1143:  ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        call    EMITB
;        call    REQCHR
;        defb    41
;        ret
;
;       DIVW    <...>
;
;S1150:  call    EVALNEW
;        ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        call    EMITB
;        ld      de,0
;        call    EMITVR          ; emit relative address
;        call    REQCHR
;        defb    62
;        ret
;
;       DIVW    (PC+addr)
;
;S1151:  ld      a,l
;        cp      3
;        jp      nz,OERROR       ; only PC allowed
;        call    EVALNEW
;        ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        call    EMITB
;        call    EMITV           ; emit address
;        call    REQCHR
;        defb    41
;        ret
;
;       SUBTTL  Instruction Class 19 - LDA (Z280)
;
;       Class 19 - LDA (Z280)
;
CL19:   
;	call    EVALREG
;        cp      RPNAME
;        jp      nz,OERROR
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; must be HL/IX/IY
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        call    REQCHR
;        defb    44
;        call    GNC
;        cp      60
;        jr      z,S1203         ; branch if <> form
;        cp      40
;        jp      nz,OERROR       ; else must be () form
;S1203:  call    EVBRKT          ; evaluate ()
;        ld      hl,LDATBL
;        jp      SWITCH
;
;LDATBL: defw    S1201           ; (addr)
;        defw    OERROR          ; (r)
;        defw    S1212           ; (rp)
;        defw    S1212           ; (rp+d8)
;        defw    S1212           ; (rp+d16)
;        defw    S1210           ; (x+y)
;        defw    S1200           ; (PC+d16)
;        defw    S1200           ; <addr>
;
;       LDA     rp,(addr)
;
;S1201:  ld      a,21h
;        call    EMITB
;        jp      EMITV
;
;       LDA     rp,(rp[+d16])
;
;S1212:  ld      hl,(REGVAL)
;        ld      a,l
;        cp      6
;        ld      c,02h
;        jr      z,S1204         ; branch if SP
;        cp      4
;        jp      nz,OERROR       ; else must be HL/IX/IY
;        ld      a,h
;        cp      0DDh            ; IX
;        ld      c,2Ah
;        jr      z,S1204
;        cp      0FDh            ; IY
;        ld      c,32h
;        jr      z,S1204
;        ld      c,3Ah           ; else is HL
;S1204:  ld      a,0EDh
;        call    EMITB
;        ld      a,c
;        call    EMITB
;        jp      EMITV
;
;       LDA     rp,(x+y)
;
;S1210:  ld      a,0EDh
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        add     a,02h
;        jp      EMITB
;
;       LDA     rp,<addr>
;       LDA     rp,(PC+addr)
;
;S1200:  ld      a,0EDh
;        call    EMITB
;        ld      a,22h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITV         ; emit address if (PC+addr)
;        ld      de,0
;        jp      EMITVR          ; else emit relative address
;
;       SUBTTL  Instruction Class 20 - LDCTL (Z280)
;
;       Class 20 - LDCTL (Z280)
;
CL20:
;	call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jp      z,S1301         ; branch if () form
;        call    BACKUP
;        call    EVALSRG         ; include special regs
;        cp      RSNAME
;        jr      z,S1310         ; branch if special register
;        cp      RPNAME
;        jp      nz,OERROR       ; else must be rpair
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL/IX/IY allowed
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        call    REQCHR
;        defb    44
;        call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jr      z,S1320         ; branch if () form
;        call    BACKUP
;        call    EVALSRG
;        cp      RSNAME
;        jp      nz,OERROR       ; must be special reg
;        ld      a,l
;        cp      2
;        jp      nz,OERROR       ; only USP allowed
;        ld      a,0EDh
;        call    EMITB
;        ld      a,87h
;        jp      EMITB
;
;       LDCTL   rp,(C)
;
;S1320:  call    EVALREG
;        cp      RNAME
;        jp      nz,OERROR
;        ld      a,l
;        dec     a
;        jp      nz,OERROR       ; only C reg allowed
;        call    REQCHR
;        defb    41
;        ld      a,0EDh
;        call    EMITB
;        ld      a,66h
;        jp      EMITB
;
;       LDCTL   USP,rp
;
;S1310:  ld      a,(VAL)
;        cp      2
;        jp      nz,OERROR       ; only USP allowed
;        call    REQCHR
;        defb    44
;        call    EVALREG
;        cp      RPNAME
;        jp      nz,OERROR       ; must be rpair
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL/IX/IY allowed
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        ld      a,0EDh
;        call    EMITB
;        ld      a,8Fh
;        jp      EMITB
;
;       LDCTL   (C),rp
;
;S1301:  call    EVALREG
;        cp      RNAME
;        jp      nz,OERROR
;        ld      a,l
;        dec     a
;        jp      nz,OERROR       ; only C reg allowed
;        call    REQCHR
;        defb    41
;        call    REQCHR
;        defb    44
;        call    EVALREG         ; get second operand
;        cp      RPNAME
;        jp      nz,OERROR
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL/IX/IY allowed
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        ld      a,0EDh
;        call    EMITB
;        ld      a,6Eh
;        jp      EMITB
;
;       SUBTTL  Instruction Class 21 - LDUD, LDUP (Z280)
;
;       Class 21 - LDUD, LDUP (Z280)
;
CL21:
;	call    GNC
;        cp      40
;        jr      z,S1401         ; jump if ()
;        cp      65
;        jp      nz,OERROR       ; else first op must be reg A
;        call    REQCHR
;        defb    44
;        call    REQCHR
;        defb    40
;        ld      c,0
;S1400:  push    bc
;        call    EVALREG
;        pop     bc
;        cp      RPNAME
;        jp      nz,OERROR       ; second op must be rpair
;        ld      a,l
;        cp      4
;        jp      nz,OERROR       ; only HL/IX/IY allowed
;        ld      a,h
;        or      a
;        call    nz,EMITB        ; emit prefix if index register
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,c
;        call    EMITB
;        ld      a,h
;        or      a
;        jr      z,S1402         ; finish if HL
;        call    EVALNEW         ; else get displacement
;        ld      a,(EVMODE)
;        call    REQ8U           ; ensure 8-bit value (REQ8S?)
;        ld      a,l
;        call    EMITB
;S1402:  call    REQCHR
;        defb    41
;        ret
;
;S1401:  ld      c,08h
;        call    S1400           ; process () via common code
;        call    REQCHR
;        defb    44
;        call    REQCHR
;        defb    65
;        ret
;
;       SUBTTL  Instruction Class 22 - MULT, MULTU (Z280)
;
;       Class 22 - MULT, MULTU (Z280)
;
CL22:
;   	call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jp      z,S1505         ; branch if () form
;        cp      60
;        jp      z,S1505         ; branch if <> form
;        call    BACKUP
;        call    EVALREG
;        cp      RPNAME
;        jp      z,OERROR        ; rpair illegal here
;        cp      RNAME
;        jp      nz,S1502        ; process immediate value
;
;       MULT A,...
;
;        call    GNC
;        cp      44             ; check for A,xx form
;        jr      nz,S1504
;        ld      a,(VAL)
;        cp      7
;        jp      nz,OERROR       ; first operand can be only A
;        call    GNC
;        or      a
;        jp      z,OERROR
;        cp      40
;        jr      z,S1505         ; jump if A,(rp)
;        cp      60
;        jp      z,S1505         ; jump if A,<nnnn>
;        call    BACKUP
;        call    EVALREG
;        cp      RPNAME
;        jp      z,OERROR        ; rpair illegal here
;        cp      RNAME
;        jr      nz,S1502        ; process immediate value
;S1504:  ld      a,(VAL+1)
;        or      a               ; check for index register
;        call    nz,EMITB        ; emit prefix
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(VAL)
;        rlca
;        rlca
;        rlca
;        ld      c,a
;        ld      a,(OPCODE)
;        add     a,c
;        jp      EMITB
;
;       Immediate value - MULT nn
;
;S1502:  ld      a,0FDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,38h
;        call    EMITB
;        ld      hl,(VAL)
;        ld      a,(EVMODE)
;        call    REQ8U
;        ld      a,l
;        jp      EMITB
;
;       MULT    (xx)
;
;S1505:  call    EVBRKT          ; evaluate expression in brackets
;        ld      hl,MULTBL
;        jp      SWITCH
;
;MULTBL: defw    S1512           ; (addr)
;        defw    OERROR          ; (r)
;        defw    S1501           ; (rp)
;        defw    S1511           ; (rp+d8)
;        defw    S1503           ; (rp+d16)
;        defw    S1507           ; (x+y)
;        defw    S1516           ; (PC+d16)
;        defw    S1516           ; <addr>
;
;       MULT    (addr)
;
;S1512:  ld      c,38h
;        jr      S1514
;
;       MULT    (rp)
;
;S1501:  ld      a,(REGVAL)
;        cp      6
;        jr      z,S1513         ; branch if (SP)
;        cp      4
;        jp      nz,OERROR       ; else only (HL) allowed
;
;       MULT    (HL)
;
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        jp      EMITB
;
;       MULT    (IX/IY+d8)
;
;S1511:  ld      a,(REGVAL+1)
;        call    EMITB           ; emit prefix for index register
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        add     a,30h
;        call    EMITB
;        ld      a,(VAL)
;        jp      EMITB
;
;       MULT    (rp+d16)
;
;S1503:  ld      hl,(REGVAL)
;        ld      a,l
;        cp      6
;        jr      z,S1513         ; branch if (SP)
;        ld      a,0FDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,h
;        ld      c,08h           ; IX
;        cp      0DDh
;        jr      z,S1510
;        ld      c,10h           ; IY
;        cp      0FDh
;        jr      z,S1510
;        ld      c,18h
;        jp      S1510
;
;       MULT    (SP+nnnn)
;
;S1513:  ld      c,00h
;S1514:  ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;S1510:  ld      a,(OPCODE)
;        add     a,c
;        call    EMITB
;        jp      EMITV           ; emit address
;
;       MULT    (x+y)
;
;S1507:  ld      a,0DDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        ld      c,a
;        ld      a,(OPCODE)
;        add     a,c
;        jp      EMITB
;
;       MULT    <nnnn>
;       MULT    (PC+nnnn)
;
;S1516:  ld      a,0FDh
;        call    EMITB
;        ld      a,0EDh
;        call    EMITB
;        ld      a,(OPCODE)
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITV         ; emit address if (PC+addr)
;        ld      de,0
;        jp      EMITVR          ; else emit relative address
;
;       SUBTTL  Instruction Class 23 - CPL, NEG, EXTS
;
;       Class 23 - CPL, NEG, EXTS
;
CL23:   call    GNC
        or      a               ; any operand?
        jp      z,CL1           ; handle like Class 1 (simple opcode)
                                ;  if not (assume reg A)
        call    BACKUP
        call    EVALREG         ; get operand
        cp      RNAME
        jp      z,z80as4__S1601_5331363031         ; branch if single reg
        cp      RPNAME
        jp      nz,OERROR       ; else must be rpair
        ld      a,(CPU)
        cp      2
        jp      nz,OERROR       ; Z280 only
        ld      de,4
        call    CMPHD
        jp      nz,OERROR       ; only HL is valid here
        ld      de,(OPCODE)
        ld      a,e
        cp      2Fh
        jp      z,OERROR        ; instruction can't be CPL
        call    EMITB
        ld      a,d
        add     a,08h
        jp      EMITB
;
z80as4__S1601_5331363031:  ld      a,l
        cp      7
        jp      nz,OERROR       ; only A is valid here
        jp      CL1             ; emit opcode via Class 1 code

;       SUBTTL  Instruction Class 24 - DI, EI
;
;       Class 24 - DI, EI
;
CL24:   ld      a,(CPU)
        cp      2               ; Z280 mode?
        jp      nz,CL1          ; emit opcode via Class 1 code if not
        call    GNC
        or      a               ; any operand?
        jp      z,CL1           ; emit opcode via Class 1 code if not
        call    BACKUP
        call    EVALNEW         ; get argument
        ld      a,0EDh
        call    EMITB
        ld      a,(OPCODE)
        cp      0F3h            ; DI?
        ld      a,77h
        jr      z,z80as4__S1701_5331373031
        ld      a,7Fh
z80as4__S1701_5331373031:  call    EMITB
        ld      hl,(VAL)
        ld      a,(EVMODE)
        call    REQ8U
        ld      a,l
        jp      EMITB

;       SUBTTL  Instruction Class 25 - SC (Z280)
;
;       Class 25 - SC (Z280)
;
CL25:
;	call    EVALNEW
;        ld      hl,(OPCODE)
;        call    EMITW
;        jp      EMITV
;
;       SUBTTL  Instruction Class 26 - EPUM, MEPU (Z280)
;
;       Class 26 - EPUM, MEPU (Z280)
;
CL26:   
;	call    GNC
;        cp      40
;        jr      z,S1801
;        cp      60
;        jp      nz,OERROR
;S1801:  call    EVBRKT          ; evaluate ()
;        ld      hl,EPTBL
;        jp      SWITCH
;
;EPTBL:  defw    S1810           ; (addr)
;        defw    OERROR          ; (r)
;        defw    S1815           ; (rp)
;        defw    S1820           ; (rp+d8)
;        defw    S1820           ; (rp+d16)
;        defw    S1830           ; (x+y)
;        defw    S1840           ; (PC+d16)
;        defw    S1840           ; <addr>
;
;       EPUM    (addr)
;
;S1810:  ld      hl,(OPCODE)
;        ld      a,h
;        cp      84h
;        ld      h,0A7h
;        jr      z,S1811         ; the Z280 is inconsistent here
;        ld      h,0AFh
;S1811:  call    EMITW
;        jp      EMITV
;
;       EPUM    (rp)
;
;S1815:  ld      a,(REGVAL)
;        cp      6
;        jr      z,S1820         ; branch if (SP)
;        cp      4
;        jp      nz,OERROR       ; else must be (HL)
;
;       EPUM    (HL)
;
;        ld      hl,(OPCODE)
;        ld      a,l
;        call    EMITB
;        ld      a,h
;        cp      84h
;        ld      a,0A6h
;        jp      z,EMITB
;        ld      a,0AEh
;        jp      EMITB
;
;       EPUM    (rp+d16)
;
;S1820:  ld      hl,(REGVAL)
;        ld      a,l
;        cp      6
;        ld      c,00h
;        jr      z,S1821         ; branch if SP
;        cp      4
;        jp      nz,OERROR       ; else must be HL/IX/IY
;        ld      a,h
;        cp      0DDh
;        ld      c,28h           ; IX
;        jr      z,S1821
;        cp      0FDh
;        ld      c,30h           ; IY
;        jr      z,S1821
;        ld      c,38h           ; HL
;S1821:  ld      hl,(OPCODE)
;        ld      a,l
;        call    EMITB
;        ld      a,h
;        add     a,c
;        call    EMITB
;        jp      EMITV
;
;       EPUM    (x+y)
;
;S1830:  ld      hl,(OPCODE)
;        ld      a,l
;        call    EMITB
;        ld      a,b
;        rlca
;        rlca
;        rlca
;        add     a,h
;        jp      EMITB
;
;       EPUM    <addr>
;       EPUM    (PC+addr)
;
;S1840:  ld      hl,(OPCODE)
;        ld      a,l
;        call    EMITB
;        ld      a,h
;        add     a,20h
;        call    EMITB
;        ld      a,c
;        cp      6
;        jp      z,EMITV         ; emit address if (PC+addr)
;        ld      de,0
;        jp      EMITVR          ; else emit relative address
;
;       SUBTTL  Instruction Class 27 - Pseudo-operators
;
;       Class 27 - Pseudo operators
;
CL27:   ld      a,(OPCODE)
        dec     a
        ld      hl,z80as4__PSDTAB_505344544142
        jp      SWITCH


;
;	JOPT ON / OFF
;
z80as4__SJOPT_534a4f5054:
	call	GNC		;if line ends here
	or	a
	jp	z,OERROR	;signal error & return
	call	UCASE
	cp	79
	jp	nz,OERROR
	ld	hl,(PTR1)		; pointer to next char
	ld	a,(hl)
	call	UCASE
	cp	78
	jp	nz,z80as4__off_Q_6f66663f
	ld	a,0FFH
z80as4__setjopt_7365746a6f7074:ld	(JOPTDIS),a	;enable
	inc	hl
	ld	(PTR1),hl
	ret
z80as4__off_Q_6f66663f:	cp	70
	jp	nz,OERROR
	inc	hl
	ld	a,(hl)
	call	UCASE
	cp	70
	jp	nz,OERROR
	xor	a		;disable
	jr	z80as4__setjopt_7365746a6f7074
;
;       EQU, ASET, DEFL
;
z80as4__S300_53333030:   ld      hl,(IDADR)      ; check for preceding symbol
        ld      a,h
        or      l
        jp      z,OERROR        ; error if not present
        ld      c,(hl)          ; save identity char
        push    bc
        call    EVALNEW         ; get value
        pop     bc

        ld      a,(OPCODE+1)
        or      a               ; ASET/DEFL?
        ld      b,DFLNAME
        jr      nz,z80as4__S301_53333031         ; branch if yes
        ld      b,K_EQUNAME       ; else type is EQU

z80as4__S301_53333031:   ld      a,(NEWSYM)
        or      a               ; new symbol?
        jr      nz,z80as4__S305_53333035         ; branch if yes

        ld      a,c             ; fetch identity char
        and     0E0h
        cp      MULTDEF         ; multiple defined?
        jr      z,z80as4__S304_53333034          ; multi defined error if yes

        ld      hl,(SYMADR)
        inc     hl
        inc     hl
        ld      a,(hl)
        and     UNDEF           ; UNDEF bit set?
        jr      nz,z80as4__S305_53333035         ; handle like new symbol if yes

        ld      a,(hl)
        and     EXTSYM          ; External bit set?
        jr      nz,z80as4__S304_53333034         ; multi-defined error if yes

        ld      a,c
        and     0E0h
        cp      b               ; same type? (EQU or DEFL)
        jr      nz,z80as4__S304_53333034         ; multi defined error if not
        cp      DFLNAME         ; DEFL?
        jr      z,z80as4__S305_53333035          ; set/modify value if yes

        call    CMPSYM          ; same value and mode?
        jr      nc,z80as4__S306_53333036         ; return if yes, else is multi def error

z80as4__S304_53333034:   ld	a,(JFLAG)	;if J option ON
	or	a
	jr	z,z80as4__S304A_5333303441
	ld	bc,(VAL)	;just store the value
	ld	hl,(SYMADR)
	ld	(hl),c
	inc	hl
	ld	(hl),b
	jr	z80as4__S306_53333036
z80as4__S304A_5333303441:
	ld      a,(PASSNO)
        or      a
        jr      z,z80as4__S303_53333033          ; branch if pass 1
        call    MERROR          ; else output multi defined error
        jr      z80as4__S306_53333036
z80as4__S303_53333033:   call    SETMDF          ; set multi defined flag
        jr      z80as4__S306_53333036
;
;       New symbol
;
z80as4__S305_53333035:   ld      a,(OPCODE+1)
        or      a               ; ASET/DEFL?
        ld      b,DFLNAME
        jr      nz,z80as4__S305A_5333303541        ; branch if yes
        ld      b,K_EQUNAME       ; else type is EQU
z80as4__S305A_5333303541:  ld      hl,(SYMADR)
        ld      de,(VAL)
        ld      (hl),e          ; store value
        inc     hl
        ld      (hl),d
        inc     hl
        ld      a,(EVMODE)
        ld      (hl),a          ; set mode

        ld      hl,(IDADR)
        ld      a,(hl)
        and     1Fh             ;0Fh
        or      b               ; set type to EQUNAME or DFLNAME
        ld      (hl),a

        ld      c,a
        ld      a,(UFLAG)
        or      a
        ld      a,c
        jr      z,z80as4__S306_53333036          ; branch if UFLAG not set

        ld      hl,(SYMADR)
        inc     hl
        inc     hl
        ld      a,(hl)
        or      UNDEF           ; else set UNDEF bit (if UFLAG is set
        ld      (hl),a          ;  on pass 2, 85 error will be automatically
                                ;   generated by LSTOUT.)

z80as4__S306_53333036:   ld      a,1
        ld      (EQUFLG),a
        ret
;
;       Check if symbol matches expected value. Used by EQU, DEFL and label
;       definition routines.
;
CMPSYM: ld      hl,(SYMADR)
        ld      e,(hl)
        inc     hl
        ld      d,(hl)
        push    hl
        ld      hl,(VAL)
        call    CMPHD
        pop     hl
        scf
        ret     nz              ; values differ
        inc     hl
        ld      a,(EVMODE)
        xor     (hl)
        and     SEGMASK | EXTSYM        ; ignore PUBLIC and UNDEF bits
        scf
        ret     nz              ; mode differs
        or      a               ; CARRY=0
        ret
;
;	DEFF
;
z80as4__SDEFF_5344454646:
	call	GNC		;if line ends here
	or	a
	jp	z,OERROR	;signal error & return
	call	BACKUP		;we are after DEFF
z80as4__loopd_6c6f6f7064:
	call	GNC		;test first char
	cp	43		;must be a +
	jr	z,z80as4__okff_6f6b6666
	cp	45		;or -
	jr	z,z80as4__okff_6f6b6666
	call	ISDIG		;or a digit
	jp	c,z80as4__DEBEND_444542454e44	;else error
z80as4__okff_6f6b6666:	call	BACKUP		;we are back to the first char
	call	atof		;(DE,HL) = float
	ld	a,(fperr)
	or	a
	jr	z,z80as4__no_overflow_6e6f5f6f766572666c6f77
	ld	a,70		;mark underflow/overflow
	ld	(ERRFLG),a
z80as4__no_overflow_6e6f5f6f766572666c6f77:
				;check AM9511 flag
	ld	a,(AM9511F)
	or	a		;if AM9511 flag was set...
	jr	z,z80as4__noAM9511_6e6f414d39353131
				;convert to AM9511 format
;HI --> AM
;
;E=byte_0 = m_l_l
;D=byte_1 = m_l_h
;L=byte_2 = m_h
;H=byte_3 = s(1bit)e(7bits)
;
;C=reg_s = H=byte_3 & 80H;
;
	ld	a,h
	and	80H
	ld	c,a
;
;B=reg_e = H=byte_3 & 7FH;
;
	ld	b,h
	res	7,b
;
;    /* If bit 23 is zero, must be zero (or not normalized).
;     */
;    if (byte_2 & 0x80) == 0)
;        return FP_OK;
;
	bit	7,l
	jp	z,z80as4__noAM9511_6e6f414d39353131
;
;    /* Unbias the exponent.
;     */
;    A=reg_e -= 65;
;
	ld	a,b
	sub	65
;
;    /* Range check on exponent.
;     */
;    if (A=reg_e < -64)
;        return FP_ERR;
;
;    if (A=reg_e > 63)
;        return FP_ERR;
;
	bit	7,a		;negative?
	jr	z,z80as4_N1467
				;yes
	cp	-64		; A < -64 ?
	jp	c,z80as4__AM9511_ERR_414d393531315f455252
	jr	z80as4_N1471
z80as4_N1467:
				;positive
	cp	64		;A > 63 ?
	jp	nc,z80as4__AM9511_ERR_414d393531315f455252
z80as4_N1471:
;
;    A=reg_e += 1;
;
	inc	a
;
;    /* Exponent to 7 bit (assumes 2's complement machine)
;     */
;    A=reg_e &= 0x7f;
;
	and	7FH
;
;    /* Merge in sign to exponent.
;     */
;H=byte_3 = C=reg_s | A=reg_e;
;
	or	c
	ld	h,a
;
z80as4__noAM9511_6e6f414d39353131:
	push	hl		;emit the 4 bytes
	push	de
	ld	a,e
	call	EMITB
	pop	de
	ld	a,d
	call	EMITB
	pop	hl
	push	hl
	ld	a,l
	call	EMITB
	pop	hl
	ld	a,h
	call	EMITB
	ld	hl,(PTR1)	;see what's next
	ld	a,(hl)
	or	a
	ret	z		;if 59 or EOL,return
	cp	59
	ret	z
	call	BACKUP		;we are at the separator
	call	GNC		;get-it
	cp	44		;if not 44
	jp	nz,z80as4__DEBEND_444542454e44	;signal error
	jr	z80as4__loopd_6c6f6f7064		;else process the next item
;
z80as4__AM9511_ERR_414d393531315f455252:
	ld	a,70		;mark underflow/overflow
	ld	(ERRFLG),a
	jr	z80as4__noAM9511_6e6f414d39353131
;
z80as4__SetAM9511_536574414d39353131:
	ld	a,0FFH		;set AM9511 flag
	ld	(AM9511F),a
	ret
;
;       DEFS, DS
;
z80as4__S307_53333037:   ld      a,1
        ld      (DSFLAG),a
	call    EVALNEW
        ld      (LENDS),hl
        ld      a,(EVMODE)
        or      a
        jp      nz,RELERR
        ret
;
;       DEFB, DEFC, DEFM, DEFZ, DB, DC
;
z80as4__S308_53333038:   ld      a,1
        ld      (DBWFLG),a
        ld      a,(OPCODE+1)
        dec     a
        jp      z,z80as4__S310_53333130          ; branch if DC
z80as4__S308A_5333303841:  call    GNC             ; get next non-blank char
        or      a
        jp      z,OERROR
        ld      hl,(PTR1)
        ld      c,a             ; save possible quote char in reg C
        cp      27H             ;' quote?
        jr      z,z80as4__S308Q_5333303851
        cp      34             ; both single and double allowed
        jr      nz,z80as4__S308C_5333303843
z80as4__S308Q_5333303851:  push    hl
        call    CCONST          ; character constant?
        pop     hl
        jr      c,z80as4__S314_53333134          ; branch if not to process string
        ld      a,d
        or      a
        jr      nz,z80as4__S314_53333134
z80as4__S308C_5333303843:  dec     hl              ; point to prev char
        ld      (PTR1),hl
        call    EVALNEW         ; evaluate expression
        ld      a,(EVMODE)
        call    REQ8U           ; require 8-bit value
        ld      a,l
        call    EMITB           ; output value
z80as4__S308B_5333303842:  call    GNC             ; fetch next non-blank char from record
        or      a               ; end of record?
        jr      z,z80as4__S308D_5333303844         ; done
        cp      44             ; separator?
        jp      z,z80as4__S308A_5333303841         ; process next item if yes
        jp      z80as4__DEBEND_444542454e44          ; else expression error
z80as4__S308D_5333303844:  ld      a,(OPCODE+1)
        or      a               ; test for DEFZ
        ret     z
        xor     a
        jp      EMITB           ; if DEFZ, emit an extra zero byte
;
z80as4__S313_53333133:   call    EMITB           ; output char
        inc     hl
z80as4__S314_53333134:   ld      a,(hl)
        or      a
        jr      z,ERRQ          ; end without another quote?
        cp      c               ; quote?
        jr      nz,z80as4__S313_53333133         ; loop until found
        inc     hl              ; incr record ptr
        ld      a,(hl)
        cp      c
        jr      z,z80as4__S313_53333133          ; double quotes
        ld      (PTR1),hl
        jr      z80as4__S308B_5333303842           ; process terminator/separators
;
z80as4__DEBEND_444542454e44: ld      a,69           ; load expression error
        ld      (ERRFLG),a      ; set flag
        ret                     ; done
;
ERRQ:   ld      a,81
        ld      (ERRFLG),a
        ret
;
;       DC, DEFC
;
z80as4__S310_53333130:   call    GNC             ; get next non-blank char
        or      a
        jp      z,OERROR
        ld      hl,(PTR1)
        ld      c,0
        ld      b,a             ; save possible quote char in reg B
        cp      27H             ;' quote?
        jr      z,z80as4__S312_53333132
        cp      34             ; both single and double allowed
        jr      z,z80as4__S312_53333132
        jp      OERROR          ; error if no quote
z80as4__S311_53333131:   ld      e,a
        ld      a,c
        ld      c,e
        or      a
        call    nz,EMITB        ; output char
        inc     hl
z80as4__S312_53333132:   ld      a,(hl)
        or      a
        jr      z,ERRQ          ; end without another quote?
        cp      b               ; quote?
        jr      nz,z80as4__S311_53333131         ; loop until found
        inc     hl              ; incr record ptr
        ld      a,(hl)
        cp      b
        jr      z,z80as4__S311_53333131          ; double quotes
        ld      a,c
        or      80h
        cp      80h
        call    nz,EMITB
        ld      (PTR1),hl
        call    GNC             ; fetch next non-blank char from record
        or      a               ; end of record?
        ret     z               ; done
        cp      44             ; separator?
        jr      z,z80as4__S310_53333130          ; process next item if yes
        jp      z80as4__DEBEND_444542454e44          ; else expression error
;
;       DW, DEFW
;
z80as4__S317_53333137:   ld      a,1
        ld      (DBWFLG),a
z80as4__S317A_5333313741:  call    GNC
        or      a
        jp      z,OERROR
        ld      hl,(PTR1)
        ld      c,a             ; save possible quote in reg C
        ld      b,0             ; char counter
        cp      27H             ;' quote?
        jr      z,z80as4__S317Q_5333313751
        cp      34             ; both single and double allowed
        jr      nz,z80as4__S317C_5333313743
z80as4__S317Q_5333313751:  push    hl
        call    CCONST          ; test for character constant
        pop     hl
        jr      c,z80as4__S318_53333138
z80as4__S317C_5333313743:  dec     hl              ; point to prev char
        ld      (PTR1),hl       ; restore new ptr
        call    EVALNEW
        call    EMITV           ; output value
z80as4__S317B_5333313742:  call    GNC             ; fetch next non-blank char from record
        or      a               ; end of record?
        ret     z               ; done
        cp      44             ; separator?
        jp      z,z80as4__S317A_5333313741         ; process next item if yes
        jp      z80as4__DEBEND_444542454e44          ; else expression error
;
z80as4__S318A_5333313841:  call    EMITB
        inc     hl
        inc     b               ; chars in this string
z80as4__S318_53333138:   ld      a,(hl)
        or      a
        jp      z,ERRQ          ; end without another quote?
        cp      c
        jr      nz,z80as4__S318A_5333313841
        inc     hl              ; incr record ptr
        ld      a,(hl)
        cp      c
        jr      z,z80as4__S318A_5333313841         ; double quotes
        ld      (PTR1),hl
        ld      a,b             ; get length of string
        rra                     ; is it even?
        jr      nc,z80as4__S317B_5333313742        ; finished if so
        xor     a               ; else load upper byte with 0
        call    EMITB           ;  to make a word
        jr      z80as4__S317B_5333313742           ; process terminator/separators
;
;       END
;
z80as4__S320_53333230:   call    GNC             ; argument present (program start address)?
        or      a
        ld      hl,0
        ld      a,0
        jr      z,z80as4__S320A_5333323041         ; branch if not
        call    BACKUP
        call    EVALNEW         ; else get argument
	ld	a,0FFH
	ld	(ENDMARK),a	;mark END START
        ld      a,(EVMODE)
z80as4__S320A_5333323041:  ld      (ENDADR),hl
        ld      (VAL),hl
        ld      (ENDMOD),a
        ld      (EVMODE),a
        ld      a,1
        ld      (EQUFLG),a
S321:   ld      a,1
        ld      (EFLG),a
        ld      a,(CLEVEL)      ; check conditionals stack level
        or      a               ; at zero?
        call    nz,z80as4__S322_53333232         ; error if not
        ld      a,(MDFLVL)      ; check MACRO def level
        or      a               ; at zero?
        ret     z               ; return if yes
        xor     a               ; else an ENDM is missing somewhere
        ld      (MDFLVL),a      ; reset level
        ld      hl,(SYMPTR)
        ld      (hl),a          ; restore end of symbol table marker
z80as4__S322_53333232:   ld      a,84+80h       ; and force error output
        ld      (ERRFLG),a
        ret
;
;       ORG	= ASEG + set PC
;
z80as4__S323_53333233:
	ld	hl,(PC)
	ld	a,h
	or	l
	jr	z,z80as4__S323A_5333323341
	xor	a		;an ORG, if not the first pseudo-op
	ld	(JFLAG),a	;disables jump optimization
z80as4__S323A_5333323341:
        call    SAVEPC          ; save PC for current segment
	xor	a		
        ld      (CURSEG),a      ; set current segment type to Absolute
        call    EVALNEW
        ld      (PC),hl
        call    N_ORG
        ld      a,(PASSNO)
        or      a
        ld      e,0		; crt seg
        call    nz,WLOC
        xor     a
        ld      (LOCFLG),a
        inc     a
        ld      (EQUFLG),a
        ret
;
;       FORM, PAGE, EJECT
;
z80as4__S324_53333234:   ld      a,(OPCODE+1)
        or      a               ; PAGE?
        jr      z,z80as4__S325_53333235          ; branch if not
        call    GNC
        or      a               ; argument follows?
        jr      z,z80as4__S325_53333235          ; branch if not
        call    BACKUP
        call    EVALNEW         ; else evaluate expression
        ld      a,(EVMODE)
        call    REQ8U           ; result must be 8-bit unsigned, non-reloc
        ld      a,h
        or      a
        jr      nz,z80as4__S325_53333235
        ld      a,l
        cp      10              ; in the range 10..255
        call    c,VALERR
        ld      (MAXLNE),a      ; set new page length
z80as4__S325_53333235:   ld      a,(MAXLNE)
        ld      (CURLNE),a      ; cause hof on record after FORM/PAGE/EJECT
        ld      (NOLIST),a      ; suppress listing of FORM, PAGE, EJECT
        ret
;
;       IFxxx
;
z80as4__S330_53333330:   ld      hl,(CONDSP)
        ld      a,(hl)          ; check current state
        rra
        jr      nc,z80as4__S333_53333333         ; if false, simply inc depth level and return
        ld      a,(OPCODE+1)
        ld      hl,z80as4__IFTBL_494654424c
        jp      SWITCH

;
;       IF, IFT
;
z80as4__ZIF_5a4946:    ld      c,0
        jr      z80as4__S331_53333331
;
;       IFF
;
z80as4__ZIFF_5a494646:   ld      c,0FFh
z80as4__S331_53333331:   push    bc
        call    EVALNEW         ; evaluate the expression
        pop     bc
        ld      a,(ERRFLG)
        cp      32
        jr      nz,z80as4__S332_53333332         ; on error, force true state
        ld      a,l             ; test for zero
        or      h               ; zero = false, non zero = true
z80as4__S332_53333332:   add     a,0FFh
        sbc     a,a             ; make value 0FFh or 00h
        xor     c               ; complement result if IFF
z80as4__S333_53333333:   ld      hl,(CONDSP)     ; get conditional stack pointer
        and     (hl)            ; include current state
        and     7Fh             ; clear ELSE bit
        ld      c,a             ; and save for later as new state
        ld      a,(CLEVEL)      ; get the stack depth
        cp      CSTKSZ          ; test for maximum level
        jr      nc,z80as4__S334_53333334         ; error if already at max depth
        inc     a               ; inc to next depth
        ld      (CLEVEL),a      ; and store
        dec     hl              ; push stack
        ld      (CONDSP),hl     ; save new SP
        ld      (hl),c          ; put new state in stack
        ld      a,0FFh          ; suppress IF, ELSE, ENDIF
        ld      (IFLIST),a      ;  if "NOCOND"
        ret                     ;   & finish off
;
z80as4__S334_53333334:   ld      a,65           ; stack ov'flow
z80as4__S335_53333335:   ld      (ERRFLG),a
        ret                     ; finish off
;
;       IF1
;
z80as4__ZIF1_5a494631:   ld      a,(PASSNO)      ; 00h = pass 1, 0FFh = pass 2
        cpl
        jr      z80as4__S333_53333333
;
;       IF2
;
z80as4__ZIF2_5a494632:   ld      a,(PASSNO)      ; 00h = pass 1, 0FFh = pass 2
        jr      z80as4__S333_53333333
;
;       IFZ80
;
z80as4__ZIF80_5a49463830:  ld      c,0
        jr      z80as4__S341_53333431
;
;       IFZ180
;
z80as4__ZIF180_5a4946313830: ld      c,1
        jr      z80as4__S341_53333431
;
;       IFZ280
;
z80as4__ZIF280_5a4946323830: ld      c,2
z80as4__S341_53333431:   ld      a,(CPU)
        sub     c               ; 00h if CPU matches
        ld      c,0FFh
        jr      z80as4__S332_53333332
;
;       IFDEF
;
z80as4__ZIFDEF_5a4946444546: ld      c,0
        jr      z80as4__S336_53333336
;
;       IFNDEF
;
z80as4__ZIFNDF_5a49464e4446: ld      c,0FFh
z80as4__S336_53333336:   push    bc
        call    ID              ; get symbol name
        ld      de,(SYMTBL)     ; start of symbol table
        ld      c,3             ;5
        call    SYMLUK          ; lookup symbol
        pop     bc
        ld      a,0
        jr      c,z80as4__S332_53333332
        inc     hl
        inc     hl
        ld      a,(hl)          ; get mode bits
        cpl
        and     EXTSYM
        jr      z80as4__S332_53333332
;
;       IFB
;
z80as4__ZIFB_5a494642:   ld      c,0FFh
z80as4__S337_53333337:   push    bc
        ld      bc,RECMAX
        call    MCHECK          ; ensure enough memory for the string
        pop     bc
        jp      c,WERROR
        call    GNC
        cp      60             ; angle brackets are required
        jp      nz,OERROR
        call    BACKUP
        ld      de,(SYMPTR)
        inc     de              ; leave the end marker intact
        push    de
        push    bc
        call    GETSTR          ; get the string
        pop     bc
        ex      de,hl
        pop     de
        or      a
        sbc     hl,de           ; compute string length
        ld      a,h
        or      l
        jp      z80as4__S332_53333332            ; length zero means TRUE
;
;       IFNB
;
z80as4__ZIFNB_5a49464e42:  ld      c,0
        jr      z80as4__S337_53333337
;
;       IFIDN
;
z80as4__ZIFIDN_5a494649444e: ld      c,0FFh
z80as4__S338_53333338:   push    bc
        ld      bc,RECMAX
        call    MCHECK          ; ensure enough memory for the strings
        pop     bc
        jp      c,WERROR
        call    GNC
        cp      60             ; angle brackets are required
        jp      nz,OERROR
        call    BACKUP
        ld      de,(SYMPTR)
        inc     de              ; leave the end marker intact
        push    de
        push    bc
        call    GETSTR          ; get the string
        pop     bc
        xor     a
        ld      (de),a
        inc     de
        pop     hl
        call    GNC
        cp      44
        jp      nz,OERROR
        call    GNC
        cp      60
        jp      nz,OERROR
        push    bc
        push    de
        push    hl
        call    BACKUP
        call    GETSTR
        xor     a
        ld      (de),a
        pop     hl
        pop     de
        pop     bc
z80as4__S339_53333339:   ld      a,(de)
        ld      b,a
        sub     (hl)
        jp      nz,z80as4__S332_53333332
        ld      a,b
        or      a
        jp      z,z80as4__S332_53333332
        inc     hl
        inc     de
        jr      z80as4__S339_53333339
;
;       IFDIF
;
z80as4__ZIFDIF_5a4946444946: ld      c,0
        jr      z80as4__S338_53333338
;
;       ELSE
;
z80as4__S340_53333430:   ld      a,(CLEVEL)      ; get stack depth
        or      a               ; test if empty
        jr      z,z80as4__S342_53333432
        ld      hl,(CONDSP)     ; get stack pointer
        ld      a,(hl)          ; get current state
        or      a               ; test ELSE bit
        jp      m,z80as4__S343_53333433          ; error if set
        cpl                     ; flip state
        inc     hl              ; point to previous state
        and     (hl)            ; include in test
        dec     hl              ; point to current state again
        or      80h             ; set ELSE bit
        ld      (hl),a          ; and save new state
        ld      a,0FFh          ; suppress IF, ELSE, ENDIF
        ld      (IFLIST),a      ;  if "NOCOND"
        ret
;
z80as4__S343_53333433:   inc     hl
        ld      a,(hl)
        rrca
        and     80h             ; force error if prev cond state is true
z80as4__S342_53333432:   or      67             ; misplaced ELSE error
        jp      z80as4__S335_53333335
;
;       ENDIF
;
z80as4__S350_53333530:   ld      a,(CLEVEL)      ; get stack depth
        or      a               ; test if empty
        jr      z,z80as4__S352_53333532
        dec     a               ; reduce depth
        ld      (CLEVEL),a      ; save new depth
        ld      hl,(CONDSP)     ; get conditional stack pointer
        inc     hl              ; pop a state
        ld      (CONDSP),hl     ; and put back
        ld      a,0FFh          ; suppress IF, ELSE, ENDIF
        ld      (IFLIST),a      ;  if "NOCOND"
        ret                     ; finish off
;
z80as4__S352_53333532:   ld      a,66           ; stack underflow
        jp      z80as4__S335_53333335
;



;
;       LIST control operator
;
;       ON       Enable listing
;       OFF      Disable listing
;       COND     Display FALSE conditional code
;       NOCOND   Don't display FALSE conditional code
;       SYMBOL   Produce symbols in output
;       NOSYMBOL Don't produce symbols in output
;       SORT     Sort symbols in output
;       NOSORT   Don't sort symbols in output
;       MACROS   Display full MACRO expansions
;       XMACROS  Display only MACRO lines that generate code
;       NOMACROS Don't display MACRO expansions
;
S360:   ld      ix,LSTOPT       ; IX points to LIST options byte
        ld      a,(OPCODE+1)    ; test for shortcuts
        dec     a
        jp      p,z80as5__S362_53333632
z80as5__S361_53333631:   call    ID              ; else get operand
	call	IDTOUP
        ld      a,(IDLEN)
        or      a               ; valid?
        jp      z,OERROR        ; early error exit
        ld      de,z80as5__LSTOPS_4c53544f5053       ; LIST operands
        ld      c,1
        call    SYMLUK          ; lookup name
        jp      c,OERROR        ; error if not found
        ld      a,(hl)          ; get value
        ld      hl,z80as5__S363_53333633
        push    hl              ; push return address
z80as5__S362_53333632:   ld      hl,z80as5__LSTTAB_4c5354544142
        jp      SWITCH
z80as5__S363_53333633:   call    GNC
        cp      44             ; more options?
        jr      z,z80as5__S361_53333631          ; loop if yes
        ret


;
;       ON
;
z80as5__LST10_4c53543130:  set     LISTFL,(ix)
        ret
;
;       OFF
;
z80as5__LST20_4c53543230:  res     LISTFL,(ix)
        ret
;
;       COND
;
z80as5__LST30_4c53543330:  set     CONDFL,(ix)
        ret
;
;       NOCOND
;
z80as5__LST40_4c53543430:  res     CONDFL,(ix)
        ret
;
;       SYMBOL
;
z80as5__LST50_4c53543530:  set     SYMBLS,(ix)
        ret
;
;       NOSYMBOL
;
z80as5__LST60_4c53543630:  res     SYMBLS,(ix)
        ret
;
;       SORT
;
z80as5__LST70_4c53543730:  set     SORTFL,(ix)
        ret
;
;       NOSORT
;
z80as5__LST80_4c53543830:  res     SORTFL,(ix)
        ret
;
;       MACROS
;
z80as5__LST90_4c53543930:  set     MACRFL,(ix)
        res     XMACFL,(ix)
        ret
;
;       XMACROS
;
z80as5__LST91_4c53543931:  set     MACRFL,(ix)
        set     XMACFL,(ix)
        ret
;
;       NOMACROS
;
z80as5__LST92_4c53543932:  res     MACRFL,(ix)
        ret
;
;       TITLE, SUBTTL
;
S370:   ld      a,(OPCODE+1)
        or      a
        ld      hl,TITLEB       ; point to title buffer
        ld      b,80            ; maximum count
        jr      z,z80as5__S371_53333731          ; branch if TITLE
        ld      hl,SBTTLB       ; else is SUBTTL
        ld      b,60            ; maximum count
z80as5__S371_53333731:   call    GNC             ; get next non blank
        ld      de,(PTR1)       ; get REC pointer into DE
        or      a               ; null title?
        jr      z,z80as5__S374_53333734          ; finish if so
        ld      c,a
        cp      34
        jr      z,z80as5__S372_53333732          ; quotes are optional,
        cp      27H             ;' and removed if present
        jr      z,z80as5__S372_53333732
        ld      c,0
        dec     de
z80as5__S372_53333732:   ld      a,(de)          ; get a char
        or      a               ; end of line
        jr      z,z80as5__S374_53333734          ; exit if so
        inc     de              ; update REC pointer
        cp      c
        jr      z,z80as5__S374_53333734
        ld      (hl),a          ; store character
        inc     hl              ; update buffer pointer
        djnz    z80as5__S372_53333732            ; count down chars
z80as5__S374_53333734:   cp      c
        call    nz,ERRQ
        ld      (hl),0          ; end with a null
        ld      (PTR1),de       ; update REC pointer
        ld      a,(OPCODE+1)
        or      a
        ret     nz              ; return if SUBTTL
        ld      a,(MAXLNE)      ; else cause hof on record after title
        ld      (CURLNE),a
        ld      (NOLIST),a      ; suppress listing of "TITLE"
        ret
;
;       PSECT
;

;
;	Mark syntax error
;
z80as5__perr_70657272:
        ld      a,76
        ld      (ERRFLG),a
        ret
;
;	Get PSECT flags
;
;	A=delimiter
;
;	returns CARRY=0, B = flags
;			ABS 	= 80H (bit 7)
;			OVRLD 	= 40H (bit 6)
;			PURE 	= 20H (bit 5)
;			GLOBAL 	= 10H (bit 4)
;		else CARRY=1 : wrong flag
;
z80as5__GetPsectFlags_4765745073656374466c616773:
	ld	b,10H		;init B=flags (default=global)
z80as5__looppf_6c6f6f707066:
	cp	44
	scf
	ret	nz		;not the right delimiter
	ld	hl,(PTR1)	;skip delimiter
	inc	hl
	ld	(PTR1),hl
	push	bc		;save B
	call	ID		;get next id
	pop	bc		;restore B
	ld	c,a		;C=delimiter
        ld      a,(ERRFLG)
        cp      32
	scf
	ret	nz		;return if err
	push	bc		;save delimiter
	ld	de,z80as5__PSECT_TAB_50534543545f544142
	ld	c,1
	call	SYMLUK
	pop	bc		;C=delimiter
	ret	c		;return if ID not found
	ld	a,(hl)		;get value
	cp	6		;global?
	jr	z,z80as5__nextflag_6e657874666c6167	;ignore (global is default, already set)
	cp	5		;local?
	jr	nz,z80as5__seepure_73656570757265
				;is local
	res	4,b		;erase global flag
	jr	z80as5__nextflag_6e657874666c6167
z80as5__seepure_73656570757265:
	cp	4		;pure?
	jr	nz,z80as5__seeovrld_7365656f76726c64
				;is pure
	set	5,b		;set pure flag
	jr	z80as5__nextflag_6e657874666c6167
z80as5__seeovrld_7365656f76726c64:
	cp	7		;ovrld?
	jr	nz,z80as5__seeabs_736565616273
				;is ovrld
	set	6,b		;set ovrld flag
	jr	z80as5__nextflag_6e657874666c6167
z80as5__seeabs_736565616273:
	cp	3		;abs?
	scf
	ret	nz		;return CARRY=1 if not
				;is abs
	set	7,b		;set abs flag
z80as5__nextflag_6e657874666c6167:			;try to process next
	ld	a,c		;check delimiter
	or	a		;EOL?
	ret	z		;return CARRY=0 if yes, B=flags
	jr	z80as5__looppf_6c6f6f707066
;
;	PSECT ENTRY
;
S670:
        call    ID              ;get psect name
	ld	c,a		;C=delimiter
        ld      a,(ERRFLG)
        cp      32
        ret     nz              ;on error, return
	push	bc		;save C=delimiter
	ld	a,(IDLEN)	;force seg name to 4 chars (pad with blanks)
	cp	4
	jr	z,z80as5__is4_697334
	jp	nc,z80as5__perr_70657272		;accept only up to 4 chars as psect name
	ld	b,a		;B=len
	ld	hl,IDBUF	;adjust pointer to IDBUF
	ld	e,a
	ld	d,0
	add	hl,de
	ld	a,4
	sub	b
	ld	b,a		;remaining space to be filled with blanks
	ld	a,32
z80as5__loopf_6c6f6f7066:	ld	(hl),a		;fill with 32
	inc	hl
	djnz	z80as5__loopf_6c6f6f7066
	ld	a,4
	ld	(IDLEN),a
z80as5__is4_697334:				;search system seg names
	ld	de,z80as5__PSECT_TAB_50534543545f544142
	ld	c,1
	call	SYMLUK
	pop	bc		;C=delimiter
	jp	c,z80as5__custom_637573746f6d
				;found,see which one it is
	ld	a,(hl)
	or	a
	jp	z,z80as5__ptext_7074657874		;TEXT(,ABS)
	cp	1
	jp	z,z80as5__pdata_7064617461		;DSEG
	cp	2
	jp	z,z80as5__SBSS_53425353		;BSS
	cp	3		;"abs" not allowed as seg name
	jp	z,z80as5__perr_70657272
	cp	4		;"pure" not allowed as seg name
	jp	z,z80as5__perr_70657272
	cp	5		;"local" not allowed as seg name 
	jp	z,z80as5__perr_70657272
	cp	6		;"global" not allowed as seg name 
	jp	z,z80as5__perr_70657272
	cp	7		;"ovrld" not allowed as seg name 
	jp	z,z80as5__perr_70657272
	cp	8
	jp	z,z80as5__CST1_43535431
	cp	9
	jp	z,z80as5__CST2_43535432
;				else is custom3
;	PSECT custom3
z80as5__CST3_43535433:
	ld	a,1
	ld	(z80as5__CUST3SEGUSED_435553543353454755534544),a
	ld	a,c		;check delimiter
	or	a
	jp	z,z80as5__CST3A_4353543341		;CUST3
	call	z80as5__GetPsectFlags_4765745073656374466c616773	;identify psect flags
	jp	c,z80as5__perr_70657272
	ld	a,b
	ld	(FLAG_C3),a	;save PSECT flags
z80as5__CST3A_4353543341:
        ld      a,(LOCFLG)
        or      a
        ld      a,(CURSEG)
        jr      nz,z80as5__CST31_4353543331
        cp      CUST3
        ret     z               ; current segment is CUST3, ignore
z80as5__CST31_4353543331:
        call    SAVEPC          ; save PC for current segment
        ld      hl,(CUST3SEGPC)
        ld      (PC),hl         ; and load PC with latest Data PC
        ld      e,CUST3         ; segment type = CUST3
        jp      z80as5__S396_53333936            ; set segment type and loc counter
;
;	PSECT custom2
z80as5__CST2_43535432:
	ld	a,1
	ld	(z80as5__CUST2SEGUSED_435553543253454755534544),a
	ld	a,c		;check delimiter
	or	a
	jp	z,z80as5__CST2A_4353543241		;CUST2
	call	z80as5__GetPsectFlags_4765745073656374466c616773	;identify psect flags
	jp	c,z80as5__perr_70657272
	ld	a,b
	ld	(FLAG_C2),a	;save PSECT flags
z80as5__CST2A_4353543241:
        ld      a,(LOCFLG)
        or      a
        ld      a,(CURSEG)
        jr      nz,z80as5__CST21_4353543231
        cp      CUST2
        ret     z               ; current segment is CUST2, ignore
z80as5__CST21_4353543231:
        call    SAVEPC          ; save PC for current segment
        ld      hl,(CUST2SEGPC)
        ld      (PC),hl         ; and load PC with latest Data PC
        ld      e,CUST2         ; segment type = CUST2
        jp      z80as5__S396_53333936            ; set segment type and loc counter
;
;	PSECT custom1
z80as5__CST1_43535431:
	ld	a,1
	ld	(z80as5__CUST1SEGUSED_435553543153454755534544),a
	ld	a,c		;check delimiter
	or	a
	jp	z,z80as5__CST1A_4353543141		;CUST1
	call	z80as5__GetPsectFlags_4765745073656374466c616773	;identify psect flags
	jp	c,z80as5__perr_70657272
	ld	a,b
	ld	(FLAG_C1),a	;save PSECT flags
z80as5__CST1A_4353543141:
        ld      a,(LOCFLG)
        or      a
        ld      a,(CURSEG)
        jr      nz,z80as5__CST11_4353543131
        cp      CUST1
        ret     z               ; current segment is CUST1, ignore
z80as5__CST11_4353543131:
        call    SAVEPC          ; save PC for current segment
        ld      hl,(CUST1SEGPC)
        ld      (PC),hl         ; and load PC with latest Data PC
        ld      e,CUST1         ; segment type = CUST1
        jp      z80as5__S396_53333936            ; set segment type and loc counter
;
;	Process new custom segment request
;
z80as5__custom_637573746f6d:
	ld	a,(z80as5__CUST_CNT_435553545f434e54)
	cp	3
	jp	z,z80as5__perr_70657272		;only 3 custom segs allowed
	push	bc		;save C=delimiter
	inc	a		;increment custom segs counter
	ld	(z80as5__CUST_CNT_435553545f434e54),a
				;place the length=4 and move the name to PSECT_TAB
	cp	1
	jr	nz,z80as5__c2_6332
				;CUST1
	ld	a,4		;set length
	ld	(C1N-1),a
	ld	hl,IDBUF	;move custom1 name
	ld	de,C1N
	ld	bc,4
	ldir
	pop	bc		;restore C=delimiter
	jp	z80as5__CST1_43535431
z80as5__c2_6332:
	cp	2
	jr	nz,z80as5__c3_6333
				;CUST2
	ld	a,4		;set length
	ld	(C2N-1),a
	ld	hl,IDBUF	;move custom1 name
	ld	de,C2N
	ld	bc,4
	ldir
	pop	bc		;restore C=delimiter
	jp	z80as5__CST2_43535432
z80as5__c3_6333:
				;CUST3
	ld	a,4		;set length
	ld	(C3N-1),a
	ld	hl,IDBUF	;move custom1 name
	ld	de,C3N
	ld	bc,4
	ldir
	pop	bc		;restore C=delimiter
	jp	z80as5__CST3_43535433
;
;	TEXT	- must check for abs flag
;
z80as5__ptext_7074657874:
	ld	a,c		;check delimiter
	or	a
	jp	z,S390		;CSEG
	call	z80as5__GetPsectFlags_4765745073656374466c616773	;identify psect flags
	jp	c,z80as5__perr_70657272
	bit	7,b		;abs == 80H
	jp	nz,S380		;if "abs" was used, we have an ASEG
	ld	a,b
	ld	(FLAG_T),a	;save PSECT flags
;
;       CSEG
;
S390:
	ld	a,1
	ld	(z80as5__CSEGUSED_4353454755534544),a
        ld      a,(LOCFLG)
        or      a
        ld      a,(CURSEG)
        jr      nz,z80as5__S390A_5333393041
        cp      40h
        ret     z               ; current segment is Code, ignore
z80as5__S390A_5333393041:
        call    SAVEPC          ; save PC for current segment
        ld      hl,(CSEGPC)
        ld      (PC),hl         ; and load PC with latest Code PC
        ld      e,40h           ; segment type = Code
        jp      z80as5__S396_53333936            ; set segment type and loc counter
;
;       ASEG			;PSECT TEXT,ABS == ASEG
;
S380:
	ld	a,1
	ld	(z80as5__ASEGUSED_4153454755534544),a
        xor     a
        dec     a
        ld      (LOCFLG),a      ; set loc pending flag
        ld      a,(CURSEG)
        or      a
        ret     z               ; current segment is Absolute, ignore
        call    SAVEPC          ; save PC for current segment
        ld      hl,(ASEGPC)
        ld      (PC),hl         ; and load PC with latest Absolute PC
        ld      a,00h
        ld      (CURSEG),a      ; set current segment type to Absolute
				;FLAG_A is already set as a constant = 0D0H
        ret
;
;	BSS
;
z80as5__SBSS_53425353:
	ld	a,c		;check delimiter
	or	a
	jp	z,z80as5__SBSSA_5342535341		;BSS
	call	z80as5__GetPsectFlags_4765745073656374466c616773	;identify psect flags
	jp	c,z80as5__perr_70657272
	ld	a,b
	ld	(FLAG_B),a	;save PSECT flags
z80as5__SBSSA_5342535341:
        ld      a,(LOCFLG)
        or      a
        ld      a,(CURSEG)
        jr      nz,z80as5__S672_53363732
        cp      0C0h
        ret     z               ; current segment is BSS, ignore
z80as5__S672_53363732:
        call    SAVEPC          ; save PC for current segment
        ld      hl,(BSEGPC)
        ld      (PC),hl         ; and load PC with latest BSS PC
        ld      e,0C0h          ; segment type = BSS
        jp      z80as5__S396_53333936            ; set segment type and loc counter
;
;       DATA
;
z80as5__pdata_7064617461:
	ld	a,c		;check delimiter
	or	a
	jp	z,S391		;DSEG
	call	z80as5__GetPsectFlags_4765745073656374466c616773	;identify psect flags
	jp	c,z80as5__perr_70657272
	ld	a,b
	ld	(FLAG_D),a	;save PSECT flags
;
;	DSEG
;
S391:
        ld      a,(LOCFLG)
        or      a
        ld      a,(CURSEG)
        jr      nz,z80as5__S391A_5333393141
        cp      80h
        ret     z               ; current segment is Data, ignore
z80as5__S391A_5333393141:
        call    SAVEPC          ; save PC for current segment
        ld      hl,(DSEGPC)
        ld      (PC),hl         ; and load PC with latest Data PC
        ld      e,80h           ; segment type = Data

z80as5__S396_53333936:   ld      a,e
        ld      (CURSEG),a      ; set current segment type
        ld      a,(PASSNO)
        or      a
        call    nz,WLOC         ; if Pass 2, write loc counter 
        xor     a
        ld      (LOCFLG),a
        ret
;
;       COMMON
;
S392:   
;
;       GLOBAL                  ;ENTRY, GLOBAL, PUBLIC
;
S500:   
	call    ID              ; get label name
        ld      a,(ERRFLG)
        cp      32
        ret     nz              ; on error, return
        ld      hl,0
        ld      (VAL),hl
        ld      a,GBLSYM | UNDEF
        ld      (SYMMOD),a
        call    ADDSYM          ; enter symbol as Undefined PUBLIC label
        ret     c               ; on error, return
        inc     hl              ; skip over value
        inc     hl
        ld      a,(hl)          ; get mode bits
        jr      nz,z80as5__S501_53353031         ; branch if new symbol
                                ; ... symbol already defined
        or      GBLSYM          ; set GLOBAL bit
        ld      (hl),a
        and     UNDEF           ; UNDEF bit set?
        jr      z,z80as5__S502_53353032          ; branch if not
z80as5__S501_53353031:                           ; symbol is new or has UNDEF flag set
        or      EXTSYM          ; ...so mark-it as external
        ld      (hl),a
;
        ld      a,1
        ld      (UFLAG),a       ; else set flag for LSTOUT
z80as5__S502_53353032:   call    GNC
        cp      44
        jr      z,S500          ; loop for more
        ret
;
;       EXT, EXTRN
;
S520:   ret
;
;       Add external symbol reference. Also called by CHKEXT from the
;       expression evaluation routine when a symbol of type LABEL## is
;       encountered.
;
ADDEXT: ld      hl,0
        ld      (VAL),hl
        ld      a,EXTSYM        ; set mode to External
        ld      (SYMMOD),a
        call    ADDSYM          ; enter symbol as External label
        ret     c               ; on error, return
        ret     nz              ; return if new symbol

        ld      a,(EVFLGS)      ; symbol exists, check flags
        and     0E0h
        cp      MULTDEF
        jp      z,MERROR        ; error if multiple defined

        cp      K_EQUNAME
        jp      z,SETMDF        ; type can't be EQU or DEFL
        cp      DFLNAME
        jp      z,SETMDF

        inc     hl              ; skip over value
        inc     hl
        ld      a,(hl)          ; get mode bits
        ld      c,a
        and     EXTSYM          ; External?
        ret     nz              ; return if yes
        ld      a,c
        and     GBLSYM | UNDEF
        cp      UNDEF           ; undefined?
        jp      nz,SETMDF       ; error if not
        or      EXTSYM          ; else set mode to External
        ld      (hl),a
        ret
;
;       .Z80, .Z180, .Z280
;
S530:   
;
;       .EVEN, .ODD
;
S540:   
;
;       NAME
;
S550:
;S552:   push    hl
;        inc     hl              ; point to name buffer
;        ld      c,0             ; init char count
;S553:   ld      a,(de)
;        call    UCASE
;        cp      32
;        jr      z,S554
;        ld      (hl),a          ; store name
;        inc     hl
;        inc     de
;        inc     c
;        ld      a,(NAMLEN)
;        cp      c
;        jr      nz,S553
;S554:   pop     hl
;        ld      (hl),c          ; store length of name
;        ret
;
;       IDENT
;
S560:   ret
;
;       INCLUDE, MACLIB
;
S570:   call    GNC             ; skip blanks
        ld      hl,(PTR1)
        dec     hl
        call    OPNLIB          ; open include file
        ld      (PTR1),hl
        ret
;
;       MACRO, REPT, IRP, IRPC
;
S580:   ld      hl,z80as5__MTBL_4d54424c
        ld      a,(OPCODE+1)
        jp      SWITCH


;
;       ENDM
;
S590:   jp      OERROR          ; ENDM without MACRO/REPT/IRP/IRPC
;
;       EXITM
;
S600:   ld      a,(MACLVL)
        or      a
        jp      nz,ENDMAC
        jp      OERROR          ; EXITM outside MACRO
;
;       LOCAL
;
S610:   jp      OERROR          ; LOCAL outside MACRO
;
;       RQST, .REQUEST
;
S620:  
;
;       .PHASE, .DEPHASE
;
S630:   
;
;       Get effective (.PHASE'd) PC value.
;
GETPPC:
        ld      hl,(PC)
	ret
;
;       .RADIX
;
S640:   ld      hl,10           ; argument to .RADIX is always in decimal,
        ld      (RADIX),hl      ;  regardless of the previous radix
        call    EVALNEW         ; get value
        ld      a,(EVMODE)
        call    CHK8U
        jp      nz,VALERR
        ld      a,l
        cp      2               ; only 2, 8, 10 and 16 allowed
        jr      z,z80as5__S641_53363431
        cp      8
        jr      z,z80as5__S641_53363431
        cp      10
        jr      z,z80as5__S641_53363431
        cp      16
        jp      nz,VALERR
z80as5__S641_53363431:   ld      (RADIX),hl
        ret
;
;       .PRINTX
;
S650:   ld      bc,RECMAX
        call    MCHECK          ; ensure there is enough memory for string
        jp      c,WERROR
        ld      de,(SYMPTR)
        inc     de              ; don't touch end of symbol table marker
        push    de
        call    z80as5__S561_53353631            ; get string
        xor     a
        ld      (de),a
        pop     hl
        jp      CLINE           ; display line on console
;
z80as5__S561_53353631:   call    GNC
        or      a
        ret     z
        cp      40
        jr      nz,z80as5__S563_53353633
        call    GNC
        cp      27H             ;' quote?
        jr      z,z80as5__S562_53353632
        cp      34
        jp      nz,ERRQ
z80as5__S562_53353632:   call    z80as5__S563_53353633
        call    GNC
        cp      41
        jp      nz,ERRQ
        ret
;
z80as5__S563_53353633:   ld      c,a             ; C = quote char
        ld      hl,(PTR1)
z80as5__S564_53353634:   ld      a,(hl)
        or      a
        jr      z,z80as5__S565_53353635
        inc     hl
        cp      c
        jr      z,z80as5__S566_53353636
        ld      (de),a
        inc     de
        jr      z80as5__S564_53353634
z80as5__S565_53353635:   call    ERRQ            ; string not properly closed
z80as5__S566_53353636:   ld      (PTR1),hl
        ret
;
;       .COMMENT
;
S660:   
;
S662:   ld      c,a
        ld      hl,(PTR1)
z80as5__S663_53363633:   ld      a,(hl)          ; get char
        or      a               ; end of line?
        jr      z,z80as5__S664_53363634          ; exit loop if yes
        inc     hl
        sub     c               ; delimiter found?
        jr      nz,z80as5__S663_53363633         ; loop if not
        ld      (COMNTC),a      ; else clear flag/delimiter
z80as5__S664_53363634:   ld      (PTR1),hl
        ret
;
;       Require char following call.
;       Set error flag otherwise and return with CY flag set.
;
REQCHR: call    GNC
        call    UCASE
        ex      (sp),hl
        cp      (hl)
        inc     hl
        ex      (sp),hl
        ret     z
OERROR: ld      a,79
        ld      (ERRFLG),a
        scf
        ret
;
;       Require signed 8-bit value in HL, A = mode.
;
z80as5__REQ8S_5245513853:  call    z80as5__CHK8S_43484b3853
        ret     z
        jp      c,RELERR
VALERR: ld      a,86
        ld      (ERRFLG),a
        ret
;
;       Check if value in HL is signed 8-bit, A = mode.
;
z80as5__CHK8S_43484b3853:  or      a
        scf
        ret     nz
        ld      a,l             ; check low byte
        or      a
        ld      a,h
        jp      m,z80as5__CHKM_43484b4d
        or      a               ; if positive, high byte must be zero
        ret                     ; NZ means error
z80as5__CHKM_43484b4d:   inc     a               ; if negative, high byte must be 0FFh
        ret                     ; NZ means error
;
;       Require unsigned 8-bit value in HL, A = mode.
;
REQ8U:  call    CHK8U
        ret     z
        jp      c,RELERR
        jr      VALERR
;
;       Check if value in HL is unsigned 8-bit, A = mode.
;
CHK8U:  or      a
        scf                     ; return with CY set if reloc value
        ret     nz
        ld      a,h             ; check high byte
        or      a
        ret     z               ; can be either 00h or 0FFh
        inc     a
        ret                     ; NZ means error
;
;       Save variables VAL, EVMODE, EXTCHN and CMNPTR to
;       SAVVAL, SAVMOD, SAVCHN and SAVCMN.
;
SAVVARS:push    bc
        push    de
        ld      hl,VAL
        ld      de,SAVVAL
        ld      bc,7
        ldir
        pop     de
        pop     bc
        ret
;
;       Save current segment PC
;
SAVEPC: ld      hl,(PC)
        ld      a,(CURSEG)
        cp      40h             ; Code segment?
        jr      z,z80as5__SAVC_53415643
        cp      80h             ; Data segment?
        jr      z,z80as5__SAVD_53415644
        cp      0C0h            ; BSS segment? ;COMMON
        jr      z,z80as5__SAVB_53415642        
	cp	CUST1		; custom1?
	jr	z,z80as5__SAVC1_5341564331
	cp	CUST2		; custom2?
	jr	z,z80as5__SAVC2_5341564332
	cp	CUST3		; custom3?
	jr	z,z80as5__SAVC3_5341564333
	ld      (ASEGPC),hl     ; else is ASEG
        ret
z80as5__SAVC1_5341564331:	ld	(CUST1SEGPC),hl
	ret
z80as5__SAVC2_5341564332:	ld	(CUST2SEGPC),hl
	ret
z80as5__SAVC3_5341564333:	ld	(CUST3SEGPC),hl
	ret
z80as5__SAVB_53415642: 	ld      (BSEGPC),hl
        ret
z80as5__SAVD_53415644: 	ld      (DSEGPC),hl
        ret
z80as5__SAVC_53415643:	ld      (CSEGPC),hl
        ret
;
;       Emit absolute byte in A to object file
;
EMITB:  push    hl
        ld      hl,PASSNO
        bit     0,(hl)
        jr      z,z80as5__EMTB1_454d544231         ; return if pass 1
        push    bc
        push    af
        call    LSTB            ; output to listing
        pop     af
        call    WOBJ            ; output to object file
        pop     bc
z80as5__EMTB1_454d544231:  pop     hl
        ld      a,(LEN)
        inc     a
        ld      (LEN),a
        ret
;
;       Emit absolute word in HL to object file
;
z80as5__EMITW_454d495457:  ld      a,l
        call    EMITB
        ld      a,h
        jp      EMITB
;
;       Emit word value in SAVVAL with segment type in SAVMOD to object file
;
EMITSV: ld      ix,SAVVAL       ; point to SAVVAL, SAVMOD, SAVCHN
        jr      z80as5__EMTV0_454d545630           ; continue below
;
;       Emit word value in VAL with segment type in EVMODE to object file
;
EMITV:  ld      ix,VAL          ; point to VAL, EVMODE, EXTCHN
z80as5__EMTV0_454d545630:  ld      a,(PASSNO)
        or      a
        jp      z,z80as5__EMTV2_454d545632         ; return if pass 1
z80as5__EMTV1_454d545631:  ld      a,(ix+2)        ; get mode
        bit     4,a             ; External?
        jr      z,z80as5__EMTV3_454d545633         ; branch if not
        push    bc
        ld      c,EXTSYM
        jr      z80as5__EMTV6_454d545636
z80as5__EMTV3_454d545633:  push    bc
        and     SEGMASK         ; mask segment bits
        ld      c,a
z80as5__EMTV6_454d545636:  ld      l,(ix+0)        ; get value into HL
        ld      h,(ix+1)
        push    hl
        call    WOBJ16          ; output relocatable value
        pop     hl
z80as5__EMTV4_454d545634:  ld      a,(ix+2)        ; get mode
        and     0E0H            ;0F0h           ; mask segment bits
        ld      c,a
        call    LSTW            ; output to listing
        pop     bc
z80as5__EMTV2_454d545632:  ld      a,(LEN)         ; update instr length
        inc     a
        inc     a
        ld      (LEN),a
        ret
;
;       Emit displacement SAVVAL-PC with segment type to object file.
;       Used by Z280 <addr> operands. On entry, DE contains an
;       additional offset to add to the displacement, as required
;       by some commands.
;
z80as5__EMITSR_454d49545352:
       ld      ix,SAVVAL
       jr      z80as5__EMTVR0_454d54565230
;
;       Emit displacement VAL-PC with segment type to object file.
;       Used by Z280 <addr> operands. On entry, DE contains an
;       additional offset to add to the displacement, as required
;       by some commands.
;
EMITVR:
       ld      ix,VAL
z80as5__EMTVR0_454d54565230:
       ld      a,(PASSNO)
       or      a
       jr      z,z80as5__EMTV2_454d545632
       ld      l,(ix+0)        ; get value
       ld      h,(ix+1)
       dec     de              ; account for word length
       dec     de
       add     hl,de           ; add additional offset
       ld      de,(LEN)
       or      a
       sbc     hl,de
       ex      de,hl
       call    GETPPC          ; get effective PC value
       ex      de,hl           ;  into DE
       or      a
       sbc     hl,de           ; obtain relative displacement
       ld      (ix+0),l
       ld      (ix+1),h
       call    z80as5__SUBVM_535542564d           ; apply subtraction reloc rules
       jp      z80as5__EMTV1_454d545631
;
z80as5__SUBVM_535542564d:
       ld      a,(CURSEG)      ; check GETPPC
       and     11000000B       ; check current PC mode (2nd op)
       ret     z               ; return if Absolute
       ld      c,a
       ld      a,(ix+2)
       and     11000000B       ; else check VAL mode (1st op)
       cp      c
       jp      nz,RELERR       ; error if not same mode
       xor     a
       ld      (ix+2),a        ; else result just became Absolute
       ret
;
;	Check if more than one PSECT ASEG,CSEG,CUST1,CUST2,CUST3 type was used
;
;	return CARRY=1 if only one was used
;		else CARRY=0
;
CheckPSECTS:
	xor	a		;psect counter
	ld	b,5		;5 psects: ASEG,CSEG,CUST1,CUST2,CUST3
	ld	hl,z80as5__ASEGUSED_4153454755534544
z80as5__ckps_636b7073:	add	a,(hl)
	inc	hl
	djnz	z80as5__ckps_636b7073
	cp	2
	ret
;
;	Init JR pointers table
;	HL not affected
;
;
InitJRtab:
	push	hl
	ld	hl,z80as5__JRTAB_4a52544142
	ld	(z80as5__JRTABPS_4a525441425053),hl	;init search pointer
	ld	(z80as5__JRTABPA_4a525441425041),hl	;init add pointer
	pop	hl
	ret
;
;	Add PC to JR pointers table
;
;	returns Z=1 if table full
;
AddToJRtab:
	ld	hl,(z80as5__JRTABPA_4a525441425041)
	ld	a,(hl)		;check for EOL (0FFFFH)
	inc	hl
	and	(hl)
	cp	0FFH
	ret	z		;full, quit
	dec	hl
	ld	de,(PC)
	ld	(hl),e		;store PC
	inc	hl
	ld	(hl),d
	inc	hl
	ld	(z80as5__JRTABPA_4a525441425041),hl	;save incremented add pointer
	ret
;
;	Search PC in JR pointers table
;
;	returns CARRY=0 if found, else CARRY=1
;
SearchJRtab:
	ld	bc,(PC)		;BC=PC
	ld	de,(z80as5__JRTABPS_4a525441425053)	;DE=search pointer
	ld	hl,(z80as5__JRTABPA_4a525441425041)	;HL=add pointer
	or	a
	sbc	hl,de		;if search pointer == add pointer...
	jr	z,z80as5__notfound_6e6f74666f756e64	;there are no more records
	ex	de,hl		;HL=search pointer
	ld	e,(hl)
	inc	hl
	ld	d,(hl)
	dec	hl		;DE=record,HL=search pointer
	ex	de,hl		;HL=record,DE=search pointer
	or	a
	sbc	hl,bc		;record == PC ?
	jr	z,z80as5__found_666f756e64
z80as5__notfound_6e6f74666f756e64:
	scf
	ret			;return NOT FOUND
;
z80as5__found_666f756e64:	inc	de		;increment seach pointer
	inc	de
	ld	(z80as5__JRTABPS_4a525441425053),de	;save search pointer
	or	a		;CARRY=0
	ret			;return FOUND
	
;	
;**********************************************************************;
;                                                                      ;
;   This file is part of ZSM4, a Z80/Z180/Z280 relocatable macro-      ;
;   assembler written in Z80 assembly.                                 ;
;   Copyright (C) 2017-2020, Hector Peraza.                            ;
;   Modified by Ladislau Szilagyi ( dec 2021 - jan 2022 )              ;
;                                                                      ;
;   This program is free software; you can redistribute it and/or      ;
;   modify it under the terms of the GNU General Public License as     ;
;   published by the Free Software Foundation; either version 2 of     ;
;   the License, or (at your option) any later version.                ;
;                                                                      ;
;   This program is distributed in the hope that it will be useful,    ;
;   but WITHOUT ANY WARRANTY; without even the implied warranty of     ;
;   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the      ;
;   GNU General Public License for more details.                       ;
;                                                                      ;
;   You should have received a copy of the GNU General Public License  ;
;   along with this program; if not, write to the Free Software        ;
;   Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.          ;
;                                                                      ;
;**********************************************************************;

;	TITLE	Z80AS Macro-Assembler
;	SUBTTL	Dynamic memory management routines


;public
;extern


;	MCHECK - Check for available memory
;	BC = size in bytes
;	Returns CY flag set if not enough memory

MCHECK:	push	hl
	ld	hl,(SYMPTR)
alloc__MCHK1_4d43484b31:	add	hl,bc
	push	de
	ex	de,hl
	ld	hl,(DSPTR)
	call	CMPHD
	ccf
	call	c,INCMEM
	pop	de
	pop	hl
	ret

;	MACCHK - Check for available memory, this one is used when
;	building a MACRO.
;	BC = size in bytes
;	Returns CY flag set if not enough memory

MACCHK:	push	hl
	ld	hl,(MACPTR)
	jr	alloc__MCHK1_4d43484b31		; continue via common code

;	MALLOC - Allocate a block of memory
;	BC = size in bytes, not including overhead
;	E = record type
;	Returns HL pointing to data area of allocated block
;	CY flag set if not enough memory

MALLOC:	inc	bc
	inc	bc
	inc	bc		; overhead = 3 bytes (type + size)
	call	MCHECK
	jr	nc,alloc__M1_4d31		; branch if OK
	ld	a,87		; else error
	ld	(ERRFLG),a
	ret
	
alloc__M1_4d31:	ld	hl,(DSPTR)	; get updated top of available memory
	or	a
	sbc	hl,bc		; alloc block
	ld	(DSPTR),hl	; set new top of available memory
	ld	(hl),e		; store record type
	inc	hl
	dec	bc
	dec	bc
	dec	bc
	ld	(hl),c		; store size, not including overhead
	inc	hl
	ld	(hl),b
	inc	hl
	ret

;	MFREE - Release allocated memory
;	HL = start of block to free

MFREE:	push	hl
	ld	de,(DSPTR)
	or	a
	sbc	hl,de		; get length of storage under current block
	ld	c,l		; BC = len
	ld	b,h
	pop	hl
	push	hl
	inc	hl
	ld	e,(hl)		; get record length
	inc	hl
	ld	d,(hl)
	add	hl,de		; point to last byte
	ex	de,hl		; DE = dst
	pop	hl
	dec	hl		; HL = src
	ld	a,b
	or	c
	jr	z,alloc__M2_4d32		; branch if nothing to move
	lddr			; move lower blocks to free space
alloc__M2_4d32:	ex	de,hl
	inc	hl
	ld	(DSPTR),hl	; set new top of memory
	ret

;	CMPHD - Compare HL:DE
;	Returns Z flag set if HL == DE, CY flag set if HL > DE

CMPHD:	ld	a,d
	cp	h
	ret	nz
	ld	a,e
	cp	l
	ret

;	FNDREC - Find record of specified type in high memory storage
;	C has record type

FNDREC:	ld	hl,(DSPTR)
alloc__FNDR1_464e445231:	ld	a,(hl)		; get type
	or	a		; null?
	scf
	ret	z		; return error - not found
	cp	c		; found?
	ret	z		; return success
FNDNXT:	inc	hl
	ld	e,(hl)		; else get length
	inc	hl
	ld	d,(hl)
	inc	hl
	add	hl,de		; point to next record
	jr	alloc__FNDR1_464e445231

;	GBCOL - Perform garbage collection, remove all deleted entries.

GBCOL:	ld	c,STDEL
	call	FNDREC
	ret	c
	call	MFREE
	jr	GBCOL

;	end
;**********************************************************************;
;                                                                      ;
;   This file is part of ZSM4, a Z80/Z180/Z280 relocatable macro-      ;
;   assembler written in Z80 assembly.                                 ;
;   Copyright (C) 2017-2020, Hector Peraza.                            ;
;   Modified by Ladislau Szilagyi ( dec 2021 - jan 2022 )              ;
;                                                                      ;
;   This program is free software; you can redistribute it and/or      ;
;   modify it under the terms of the GNU General Public License as     ;
;   published by the Free Software Foundation; either version 2 of     ;
;   the License, or (at your option) any later version.                ;
;                                                                      ;
;   This program is distributed in the hope that it will be useful,    ;
;   but WITHOUT ANY WARRANTY; without even the implied warranty of     ;
;   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the      ;
;   GNU General Public License for more details.                       ;
;                                                                      ;
;   You should have received a copy of the GNU General Public License  ;
;   along with this program; if not, write to the Free Software        ;
;   Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.          ;
;                                                                      ;
;**********************************************************************;

;	TITLE	Z80AS Macro-Assembler
;	SUBTTL	Expression Evaluation


;public
;extern
;
;	Evaluate expression in () or <> brackets, assumes the opening
;	bracket has been already scanned, and is passed to the routine
;	in reg A.
;
;	Returns a code in regs A and C indicating the type of operand:
;
;	Code	Operand		Notes
;	----	-------		-----
;	 0	(addr)		address stored in variable VAL,
;				mode in EVMODE
;	 1	(r)		r can only be reg C
;	 2	(rp)		rp can be BC, DE, HL or SP
;				register value stored in REGVAL
;	 3	(rp+d8)		rp is either IX or IY
;				displacement stored in VAL,
;				mode in EVMODE
;				* in Z80 and Z180 modes a 86 error is
;				  automatically generated if displacement
;				  is not a signed 8-bit value.
;				* in Z280 mode code 4 is returned if
;				  displacement is a 16-bit quantity.
;	 4	(rp+d16)	Z280 mode only, rp can be HL, IX, IY or SP
;				displacement stored in VAL,
;				mode stored in EVMODE
;	 5	(x+y)		Z280 mode only, returns B = 0 for (HL+IX),
;				1 for (HL+IY) or 2 for (IX+IY)
;	 6	(PC+d16)	Z280 mode only
;				displacement stored in VAL,
;				mode in EVMODE
;	 7	<addr>		Z280 mode only
;				address stored in VAL, mode in EVMODE
;
EVBRKT:	cp	60
	jr	z,eval__EVREL_455652454c
	call	EVALSRG		; include special regs in search
	ld	(REGVAL),hl
	cp	RPNAME
	jr	z,eval__EVRP_45565250		; branch if rpair
	cp	RNAME
	jr	z,eval__EVSG_45565347		; branch if single reg
	cp	RSNAME
	jr	z,eval__EVRS_45565253		; branch if special reg (Z280)
	ld	c,0		; code 0 = (addr), value already in VAL
eval__EVRET_4556524554:	call	REQCHR
	defb	41
	ld	a,c
	ret
;
eval__EVREL_455652454c:	ld	c,7		; code 7 = <addr>
	ld	a,(CPU)
	cp	2
	jr	nz,eval__EVERR_4556455252	; Z280 only
	push	bc
	call	EVALNEW		; get address
	pop	bc
	call	REQCHR
	defb	62
	ld	a,c
	ret
;
eval__EVERR_4556455252:	call	OERROR		; set error flag
	ld	a,c
	ret
;
eval__EVSG_45565347:	ld	a,l
	dec	a
	ld	c,1		; code 1 = (C)
	jr	nz,eval__EVERR_4556455252	; single register can only be C
	jr	eval__EVRET_4556524554
;
eval__EVRS_45565253:	ld	bc,eval__EVRET_4556524554
	push	bc		; push return address
	ld	a,l
	cp	3
	jr	nz,eval__EVERR_4556455252	; special register can only be PC
	ld	c,6		; code 6 = (PC+d16)
	ld	a,(CPU)
	cp	2
	jr	nz,eval__EVERR_4556455252	; Z280 only
	push	bc
	call	EVALNEW		; get index
	pop	bc
	ret
;
eval__EVRP_45565250:	ld	bc,eval__EVRET_4556524554
	push	bc		; push return address
	ld	a,l
	cp	4
	jr	nz,eval__EVRP2_4556525032	; branch if not HL/IX/IY
	ld	a,(CPU)
	cp	2		; Z280 mode?
	jr	nz,eval__EVRP2_4556525032	; skip if not
	ld	hl,(PTR1)	; else check for X+Y modes
	push	hl		; save record pointer
	call	GNC
	cp	43
	jr	nz,eval__EVRP1_4556525031	; branch if (HL), (IX) or (IY)
	call	EVALREG		; else get second register
	cp	RPNAME
	jr	nz,eval__EVRP1_4556525031	; branch if not (x+y)
	ld	a,l
	cp	4		; must be HL, IX or IY
	jr	nz,eval__EVRP1_4556525031
	ld	c,5		; code 5 = (x+y)
	ld	a,(REGVAL+1)
	xor	h
	pop	hl
	cp	0DDh		; HL+IX
	ld	b,1
	ret	z
	inc	b
	cp	0FDh		; HL+IY
	ret	z
	inc	b		; else is IX+IY
	ret
;
eval__EVRP1_4556525031:	pop	hl
	ld	(PTR1),hl	; restore record pointer
eval__EVRP2_4556525032:	ld	hl,0
	ld	(VAL),hl	; default index is 0
	xor	a
	ld	(EVMODE),a
	ld	c,2		; code 2 = (rp)
	ld	hl,(REGVAL)
	ld	a,l
	or	a
	ret	z		; return if (BC)
	cp	2
	ret	z		; return if (DE)
	ld	a,h
	or	a
	jr	nz,eval__EVRP3_4556525033	; skip next test if (IX) or (IY)
	call	GNC
	cp	41
	pop	de
	ld	a,c
	ret	z		; return if no expression follows
	push	de
	call	BACKUP
	ld	a,(CPU)
	cp	2		; neither (SP) nor (HL) can have index
	ret	nz		;  in Z80/Z180 mode
eval__EVRP3_4556525033:	call	EVALNEW		; get index
	ld	c,4		; code 4 = (rp+d16)
	ld	de,(REGVAL)
	ld	a,e
	cp	6
	ret	z		; SP requires 16-bit index
	ld	a,d
	or	a
	jr	nz,eval__EVRP4_4556525034	; index is always returned for index register
	ld	a,(EVMODE)
	or	a
	ld	c,4		; code 4 = (rp+d16)
	ret	nz
	ld	a,h
	or	l
	ret	nz
	ld	c,2		; code 2 = (rp)
	ret			; return code 2 if HL displacement is zero
eval__EVRP4_4556525034:	ld	c,3		; code 3 = (rp+d8)
	ld	a,(EVMODE)
	ld	b,a
	call	CHK8U		; CHK8S? depends... I've seen code with
	ret	z		;          (IX+0FFh) in place of (IX-1)
	inc	c		; code 4 = (rp+d16)
	ld	a,(CPU)
	cp	2		; Z280 only
	ret	z
	dec	c		; back to code 3 = (rp+d8)
	ld	a,b
	or	a
	jp	nz,RELERR
	jp	VALERR		; no 16-bit IX/IY index in Z80/Z180 mode
;
;	Evaluate a register expression. If no valid register
;	is found, evaluate the expression as usual.
;
EVALREG:ld	de,eval__REGS_52454753		; register names
eval__EVAL0_4556414c30:	call	GNC		; skip blanks and get next char
	push	af
	call	BACKUP		; backup to start of word
	pop	af
	call	VALID1
	jp	c,EVALNEW
	xor	a
	ld	(PCFLAG),a	; reset PC relative flag
	ld	(EVFLGS),a	; reset flags from last search
	ld	(EVMODE),a
	ld	hl,0
	ld	(VAL),hl	; set val to 0
	ld	hl,(PTR1)
	push	hl
	call	ID		; get name
	call	IDTOUP		; ...to UPPERCASE
	ld	c,2
	call	SYMLUK		; lookup in table
	ld	a,(hl)		; fetch value
	inc	hl
	ld	h,(hl)
	ld	l,a
	ld	(INTBUF),hl
	ld	(VAL),hl
	pop	bc
	ld	a,(EVFLGS)
	ret	nc		; return if found with HL=(VAL) and A=(EVFLGS)
	ld	(PTR1),bc
	jp	EVALNEW
;
;	Like EVALREG, but also searches for special register names.
;
EVALSRG:ld	a,(CPU)
	ld	de,eval__SREGS_5352454753
	cp	2
	jr	z,eval__EVAL0_4556414c30		; full table for Z280 special registers
	ld	de,eval__SRGZ80_5352475a3830
	jr	eval__EVAL0_4556414c30		; reduced for Z80/Z180
;
eval__SREGS_5352454753:	defb	2+RSNAME
	DB	"PC"
	defb	3,0
	defb	4+RSNAME
	DB	"DEHL"
	defb	1,0
	defb	3+RSNAME
	DB	"USP"
	defb	2,0
eval__SRGZ80_5352475a3830:	defb	2+RSNAME
	DB	"AF"
	defb	6,0
eval__REGS_52454753:	defb	1+RNAME
	DB	65
	defb	7,0
	defb	1+RNAME
	DB	66
	defb	0,0
	defb	1+RNAME
	DB	67
	defb	1,0
	defb	1+RNAME
	DB	68
	defb	2,0
	defb	1+RNAME
	DB	69
	defb	3,0
	defb	1+RNAME
	DB	72
	defb	4,0
	defb	1+RNAME
	DB	76
	defb	5,0
	defb	3+RNAME
	DB	"IXH"
	defb	4,0DDh
	defb	3+RNAME
	DB	"IXL"
	defb	5,0DDh
	defb	3+RNAME
	DB	"IYH"
	defb	4,0FDh
	defb	3+RNAME
	DB	"IYL"
	defb	5,0FDh
	defb	2+RPNAME
	DB	"HL"
	defb	4,0
	defb	2+RPNAME
	DB	"BC"
	defb	0,0
	defb	2+RPNAME
	DB	"DE"
	defb	2,0
	defb	2+RPNAME
	DB	"SP"
	defb	6,0
	defb	2+RPNAME
	DB	"IX"
	defb	4,0DDh
	defb	2+RPNAME
	DB	"IY"
	defb	4,0FDh
	defb	0
;
;	Evaluate a jump/call/return conditional expression.
;	If no conditional is found, evaluate a label expression.
;
EVALCND:ld	de,eval__CONDS_434f4e4453	; conditionals table
	jp	eval__EVAL0_4556414c30
;
eval__CONDS_434f4e4453:	
	defb	1+CONDD
	DB	90
	defb	1,0
	defb	2+CONDD
	DB	"AZ"
	defb	1,0
	defb	2+CONDD
	DB	"FZ"
	defb	1,0
	defb	2+CONDD
	DB	"LZ"
	defb	1,0
	defb	2+CONDD
	DB	"NZ"
	defb	0,0
	defb	3+CONDD
	DB	"ANZ"
	defb	0,0
	defb	3+CONDD
	DB	"FNZ"
	defb	0,0
	defb	3+CONDD
	DB	"LNZ"
	defb	0,0
	defb	1+CONDD
	DB	67
	defb	3,0
	defb	3+CONDD
	DB	"LLT"
	defb	3,0
	defb	2+CONDD
	DB	"NC"
	defb	2,0
	defb	3+CONDD
	DB	"LGE"
	defb	2,0
	defb	2+CONDD
	DB	"PO"
	defb	4,0
	defb	2+CONDD
	DB	"PE"
	defb	5,0
	defb	2+CONDD
	DB	"NV"
	defb	4,0
	defb	1+CONDD
	DB	86
	defb	5,0
	defb	1+CONDD
	DB	80
	defb	6,0
	defb	3+CONDD
	DB	"AGE"
	defb	6,0
	defb	3+CONDD
	DB	"FGE"
	defb	6,0
	defb	1+CONDD
	DB	77
	defb	7,0
	defb	3+CONDD
	DB	"ALT"
	defb	7,0
	defb	3+CONDD
	DB	"FLT"
	defb	7,0
	defb	2+CONDD
	DB	"NS"
	defb	6,0
	defb	1+CONDD
	DB	83
	defb	7,0
	defb	0
;
;	Evaluate an expression. If a symbol is found, search
;	symbol table only.
;
EVALNEW:ld	hl,(SYMTBL)	; start of symbol table
	ld	(SYMPT),hl
	; continue below
;
;	Evaluate an expression. If a symbol is found, search
;	using default symbol table pointer in (SYMPT).
;
;	Valid operators are: +, -, *, /, %, brackets and
;	extended ops (see table further below)
;
;	Valid elements are: ID's, numbers, string constants
;	and 36 for PC.
;
EVAL:	xor	a
	ld	(PCFLAG),a	; reset PC relative flag
	ld	(EVFLGS),a	; reset flags from last search
	ld	(EVMODE),a	; reset mode bits
	ld	(OPMODE),a
	ld	(eval__VOID_564f4944),a
	ld	(eval__OPSTK_4f5053544b),a	; initialize operator
	ld	(eval__VALSTK_56414c53544b),a	;  and operand stacks
	inc	a
	ld	(eval__UNARY_554e415259),a	; set unary flag
	ld	hl,0
	ld	(VAL),hl	; init val to 0
;	ld	(OPCOMN),hl
eval__EVAL1_4556414c31:	call	GNC		; get next element or operator
	or	a
	jr	z,eval__EVAL5_4556414c35		; end of line
	cp	44		;  or comma
	jr	z,eval__EVAL4_4556414c34		;   terminates expression
	ld	(eval__VOID_564f4944),a
	cp	48
	jr	c,eval__EVAL3_4556414c33
	cp	57+1
	jp	c,eval__NUMBER_4e554d424552	; branch if number
eval__EVAL3_4556414c33:	call	VALID1
	jp	nc,eval__EVAL13_4556414c3133	; branch if ID or PC ref
	cp	40
	jp	z,eval__LPAR_4c504152
	cp	41
	jp	z,eval__RPAR_52504152
	cp	43
	jp	z,eval__PLUS_504c5553
	cp	45
	jp	z,eval__MINUS_4d494e5553
	cp	42
	jp	z,eval__MULTPLY_4d554c54504c59
	cp	47
	jp	z,eval__DIVIDE_444956494445
	cp	37		; modulo
	jp	z,eval__MODULO_4d4f44554c4f
	cp	38		;& == AND
	jr	nz,eval__EVAL3A_4556414c3341
eval__SPEXOPS_535045584f5053:			;"special" operator
	ld	(IDBUF),a	;store-it as ID
	ld	a,1
	ld	(IDLEN),a
	jp	eval__EXOPS_45584f5053		
eval__EVAL3A_4556414c3341:	cp	60		;< == LT
	jr	z,eval__SPEXOPS_535045584f5053
	cp	62		;> == GT
	jr	z,eval__SPEXOPS_535045584f5053
	cp	61		;= == EQU
	jr	z,eval__SPEXOPS_535045584f5053
	cp	94		;^ == OR
	jr	z,eval__SPEXOPS_535045584f5053
	cp	46
	jr	z,eval__DOTSPEC_444f5453504543
	cp	27H		;'
	jp	z,eval__QCONST_51434f4e5354	; process quoted char constant
	cp	34
	jp	z,eval__QCONST_51434f4e5354	; process quoted char constant
eval__EVAL4_4556414c34:	call	BACKUP
eval__EVAL5_4556414c35:	ld	a,(eval__VOID_564f4944)
	or	a
	jp	z,OERROR
eval__EVAL6_4556414c36:	ld	hl,eval__OPSTK_4f5053544b
	call	eval__STKPOP_53544b504f50
	jr	c,eval__EVAL7_4556414c37		; exit loop if operator stack empty
	ld	a,e
	cp	eval__OPLPAR_4f504c504152
	jp	z,eval__EXPERR_455850455252	; error if operator is left bracket
	ld	b,c
	ld	c,e
	call	eval__APPLY_4150504c59		; apply operator
	jr	eval__EVAL6_4556414c36		; loop to process next
eval__EVAL7_4556414c37:	ld	hl,eval__VALSTK_56414c53544b
	call	eval__STKPOP_53544b504f50		; pop result from value stack
	jr	nc,eval__EVAL7A_4556414c3741
	ld	de,0		; if stack was empty, result is zero
	ld	c,0
eval__EVAL7A_4556414c3741:	ld	a,(eval__VALSTK_56414c53544b)
	or	a		; stack must be empty
	jp	nz,eval__EXPERR_455850455252	; else we have an unbalanced expression
;	ld	hl,(OPCOMN)
;	ld	(CMNPTR),hl
	ex	de,hl
	ld	a,c
	ld	(EVMODE),a
	ld	a,(EVFLGS)
	ld	(VAL),hl
	ret			; get out of here, we're done (note CY clear)
;
eval__DOTSPEC_444f5453504543:			;store chars into IDBUF until next 46
	push	af
	xor	a
	ld	(IDLEN),a
	ld	hl,IDBUF
	pop	af
eval__STRC_53545243:	ld	(hl),a
	inc	hl
	ld	a,(IDLEN)
	inc	a
	ld	(IDLEN),a
	call	GNC
	or	a
	jp	z,OERROR
	cp	46
	jr	nz,eval__STRC_53545243
	ld	(hl),a		;store final 46
	inc	hl
	ld	a,(IDLEN)
	inc	a
	ld	(IDLEN),a	
eval__SRCH_53524348:				;then search possible special operators
	ld	de,eval__DOTOPS_444f544f5053	; dot ops table
	ld	c,0
	call	SYMLUK		; search in table
	jp	c,OERROR
	jp	eval__EXOPS_45584f5053
;
eval__DOTOPS_444f544f5053:
	defb	5
	DB	".and."
	defb	4
	DB	".eq."
	defb	4
	DB	".gt."
	defb	6
	DB	".high."
	defb	5
	DB	".low."
	defb	4
	DB	".lt."
	defb	5
	DB	".mod."
	defb	5
	DB	".not."
	defb	4
	DB	".or."
	defb	5
	DB	".shl."
	defb	5
	DB	".shr."
	defb	5
	DB	".ult."
	defb	5
	DB	".ugt."
	defb	5
	DB	".xor."
	defb	0
;
;	Process number
;
eval__NUMBER_4e554d424552:	call	NUMfb		;check if it is an ID type "dddddf" or "dddddb"
	jr	nc,eval__ISID_49534944		;if yes, process the ID
	call	BACKUP
	call	INT		; convert to binary using the current base
eval__ASTORE_4153544f5245:	xor	a
	ld	(OPMODE),a	; mode = Absolute
eval__STORE_53544f5245:	ld	hl,eval__VALSTK_56414c53544b
	ld	de,(INTBUF)
	ld	a,(OPMODE)
	ld	c,a
	call	eval__STKPUSH_53544b50555348		; push value and mode
	jp	c,eval__EXPERR_455850455252	; test for stack overflow
	xor	a
	ld	(eval__UNARY_554e415259),a	; clear unary flag
	jp	eval__EVAL1_4556414c31
;
;	Process 36 ref
;
eval__PCREF_5043524546:	ld	a,(DSFLAG)
	or	a
	jr	z,eval__nodefs_6e6f64656673
	xor	a		; if DEFS ... $ ... is used
	ld	(JFLAG),a	; disable jump optimization
eval__nodefs_6e6f64656673:
	call	GETPPC		; get effective PC value
	ld	a,(DBWFLG)	; are we processing DB/DW statement?
	or	a
	jr	z,eval__NODB_4e4f4442		; branch if not
	ld	a,(LEN)		; get length so far
	ld	e,a
	ld	d,0
	add	hl,de		; adjust PC value accordingly
eval__NODB_4e4f4442:	ld	(INTBUF),hl
	ld	a,(CURSEG)
	ld	(OPMODE),a
;	cp	0C0h
;	ld	de,(CURCMN)
;	call	z,COMNM
	ld	a,(PCFLAG)	; fetch PC relative value flag
	inc	a
	ld	(PCFLAG),a	; set flag
	jr	eval__STORE_53544f5245
;
;	Process ID
;
eval__EVAL13_4556414c3133:	call	BACKUP
	call	ID		; get identifier name
eval__ISID_49534944:
	ld	a,(IDLEN)	; check length
	dec	a		; single char?
	jr	nz,eval__EVAL14_4556414c3134	; branch if not
	ld	a,(IDBUF)
	cp	36
	jr	z,eval__PCREF_5043524546		; branch if PC ref
eval__EVAL14_4556414c3134:	call	eval__CHKEXT_43484b455854		; check for external##
	jr	z,eval__EVAL15_4556414c3135
	ld	de,(SYMPT)
	ld	c,3		;5
	call	SYMLUK		; lookup identifier
	jr	c,eval__EXOPS_45584f5053		; try extended ops if undefined
	push	hl
	inc	hl		;skip val
	inc	hl
	ld	a,(hl)		;mode
	and	EXTSYM		;external?
	jr	z,eval__notext_6e6f74657874
	ld	(LASTEXTSYM),de	;yes, save external symbol address
eval__notext_6e6f74657874:	pop	hl
eval__EVAL15_4556414c3135:	ld	a,(PCFLAG)	; fetch PC relative flag
	inc	a
	ld	(PCFLAG),a	; set flag to mark as PC-relative
	ld	c,l
	ld	b,h
	ld	e,(hl)		; get value
	inc	hl
	ld	d,(hl)
	inc	hl
	ld	a,(hl)		; and mode
	ld	(OPMODE),a
eval__EVAL16_4556414c3136:	ld	(INTBUF),de
	ld	a,(OPMODE)
	and	UNDEF		; undefined bit set?
	jp	z,eval__STORE_53544f5245		; store value if not
eval__EUNDEF_45554e444546:	ld	hl,0		; else the respression result is undefined
	ld	(INTBUF),hl	; set value to 0
	ld	a,UNDEF
	ld	(OPMODE),a
	ld	a,(UFLAG)
	or	1
	ld	(UFLAG),a	; set undefined flag
	jp	eval__STORE_53544f5245
;
;	Check for External declaration of type "label##"
;
eval__CHKEXT_43484b455854:	ld	hl,(PTR1)
	ld	a,(hl)
	cp	35
	ret	nz
	inc	hl
	ld	a,(hl)
	cp	35
	ret	nz
	inc	hl
	ld	(PTR1),hl
	call	ADDEXT		; add new external reference
	ld	hl,(SYMADR)	; TODO: handle error? ADDEXT may fail!
	xor	a
	ret			; return with Z flag set if found
;
;	Decode extended operators
;
eval__EXOPS_45584f5053:	ld	de,eval__EXTOPS_4558544f5053	; extended operands
	ld	c,3
	call	SYMLUK		; search in table
	jr	c,eval__EXOPER_45584f504552	; branch if not found
	ld	e,(hl)		; get op number
	inc	hl
	ld	d,(hl)		; get precedence
	inc	hl
	ld	b,(hl)		; get unary flag
	ld	a,e
	cp	21		; NUL is special
	jr	z,eval__BNUL_424e554c
	ex	de,hl
	ld	a,b
	or	a
	jp	z,eval__EVAL27_4556414c3237	; jump if not unary (binary)
	ld	a,(eval__UNARY_554e415259)
	or	a		; if unary, see if allowed by syntax rules
	jp	nz,eval__EVL27B_45564c323742	; go process it if yes
	jp	eval__EXPERR_455850455252		; else error
;
eval__BNUL_424e554c:	ld	hl,-1		; preset true
eval__BN1_424e31:	call	GNC
	or	a
	jr	z,eval__BN2_424e32
	ld	hl,0		; false
	jr	eval__BN1_424e31		; NUL consumes everything up to end of line
eval__BN2_424e32:	ld	(INTBUF),hl
	jp	eval__ASTORE_4153544f5245
;
eval__EXOPER_45584f504552:	ld	a,(UMODE)	; treat undefined labels as External?
	or	a
	jr	z,eval__EUNDEF_45554e444546	; branch if not, leave undefined
	ld	hl,0
	ld	(VAL),hl
	ld	a,UNDEF		; else enter symbol as undefined label
	ld	(SYMMOD),a	;  (will be converted to External later)
	call	ADDSYM		; TODO: handle error?
	ld	hl,(SYMADR)
	jp	eval__EVAL15_4556414c3135
;
;	Extended operators
;
;	defb	length,name,value,precedence,unary_flag
;
eval__EXTOPS_4558544f5053:	defb	3		;#1
	DB	"NOT"
	defb	6,3,1
	defb	5		;#2
	DB	".not."		;.not. == NOT
	defb	6,3,1
	defb	3		;#3
	DB	"MOD"
	defb	5,7,0
	defb	5		;#4
	DB	".mod."		;.mod. == MOD
	defb	5,7,0
	defb	3		;#5
	DB	"SHR"
	defb	7,7,0
	defb	5		;#6
	DB	".shr."		;.shr. == SHR
	defb	7,7,0
	defb	3		;#7
	DB	"SHL"
	defb	8,7,0
	defb	5		;#8
	DB	".shl."		;.shl. == SHL
	defb	8,7,0
	defb	3		;#9
	DB	"AND"
	defb	9,2,0
	defb	5		;#10
	DB	".and."		;.and. == AND
	defb	9,2,0
	defb	1		;#11
	DB	38		;& == AND
	defb	9,2,0
	defb	2		;#12
	DB	"OR"
	defb	10,1,0
	defb	4		;#13
	DB	".or."		;.or. == OR
	defb	10,1,0
	defb	1		;#14
	DB	94		;^ == OR
	defb	10,1,0
	defb	3		;#15
	DB	"XOR"
	defb	11,1,0
	defb	5		;#16
	DB	".xor."		;.xor. == XOR
	defb	11,1,0
	defb	2		;#17
	DB	"EQ"
	defb	12,4,0
	defb	4		;#18
	DB	".eq."		;.eq. == EQ
	defb	12,4,0
	defb	1		;#19
	DB	61		;= == EQ
	defb	12,4,0
	defb	2		;#20
	DB	"NE"
	defb	13,4,0
	defb	2		;#21
	DB	"LT"
	defb	14,4,0
	defb	5		;#22
	DB	".ult."		;.ult. == LT
	defb	14,4,0
	defb	2		;#23
	DB	"LE"
	defb	15,4,0
	defb	2		;#24
	DB	"GT"
	defb	16,4,0
	defb	5		;#25
	DB	".ugt."		;.ugt. == GT
	defb	16,4,0
	defb	4		;#26
	DB	".gt."		;.gt. == GT
	defb	16,4,0
	defb	1		;#27
	DB	62		;> == GT
	defb	16,4,0
	defb	2		;#28
	DB	"GE"
	defb	17,4,0
	defb	3		;#29
	DB	"LOW"
	defb	18,8,1
	defb	5		;#30
	DB	".low."		;.low. == LOW
	defb	18,8,1
	defb	4		;#31
	DB	"HIGH"
	defb	19,8,1
	defb	6		;#32
	DB	".high."	;.high. == HIGH
	defb	19,8,1
	defb	4		;#33
	DB	"LESS"
	defb	20,4,0
	defb	1		;#34
	DB	60		;< == LESS
	defb	20,4,0
	defb	4		;#35
	DB	".lt."		;.lt. == LESS
	defb	20,4,0
	defb	3		;#36
	DB	"NUL"
	defb	21,9,0
	defb	0		
eval__OPLPAR_4f504c504152	equ	36		;22
;
;	Process operators
;
eval__PLUS_504c5553:	ld	a,(eval__UNARY_554e415259)
	or	a
	jp	nz,eval__EVAL1_4556414c31	; unary +, ignore
	ld	hl,5*256+1	; +
	ld	b,0
	jr	eval__EVAL27_4556414c3237
;
eval__MINUS_4d494e5553:	ld	a,(eval__UNARY_554e415259)
	or	a
	ld	hl,6*256+0	; unary -
	ld	b,1
	jr	nz,eval__EVL27B_45564c323742
	ld	hl,5*256+2	; -
	ld	b,0
	jr	eval__EVAL27_4556414c3237
;
eval__MULTPLY_4d554c54504c59:ld	hl,7*256+3	; *
	ld	b,0
	jr	eval__EVAL27_4556414c3237
;
eval__DIVIDE_444956494445:	ld	hl,7*256+4	; /
	ld	b,0
	jr	eval__EVAL27_4556414c3237
;
eval__MODULO_4d4f44554c4f:	ld	hl,7*256+5	; % or MOD
	ld	b,0
	jr	eval__EVAL27_4556414c3237
;
;	Here with:
;	H = operator precedence
;	L = operator code
;	B = unary flag
;
eval__EVAL27_4556414c3237:	push	hl
	ld	hl,eval__OPSTK_4f5053544b
	call	eval__STKPOP_53544b504f50		; pop operator
	pop	hl
	jr	c,eval__EVL27B_45564c323742	; exit loop if stack empty
	ld	a,e
	cp	eval__OPLPAR_4f504c504152		; left bracket?
	jr	z,eval__EVL27A_45564c323741	; exit loop if yes
	ld	a,d		; get precedence
	cp	h		; compare with current operator
	jr	c,eval__EVL27A_45564c323741	; exit loop if lower
	push	hl
	push	bc
	ld	b,c
	ld	c,e
	call	eval__APPLY_4150504c59		; else apply current operator
	pop	bc
	pop	hl
	jr	eval__EVAL27_4556414c3237		; and loop to test another one
eval__EVL27A_45564c323741:	push	hl
	ld	hl,eval__OPSTK_4f5053544b
	call	eval__STKPUSH_53544b50555348		; push operator back
	pop	hl
eval__EVL27B_45564c323742:	ex	de,hl
	ld	c,b
	ld	hl,eval__OPSTK_4f5053544b
	call	eval__STKPUSH_53544b50555348		; push new operator
	ld	a,1
	ld	(eval__UNARY_554e415259),a	; next +/- is unary
	jp	eval__EVAL1_4556414c31
;
;	Process left bracket
;
eval__LPAR_4c504152:	ld	de,eval__OPLPAR_4f504c504152	; (
	ld	c,1
	ld	hl,eval__OPSTK_4f5053544b
	call	eval__STKPUSH_53544b50555348
	ld	a,1
	ld	(eval__UNARY_554e415259),a	; next +/- is unary
	jp	eval__EVAL1_4556414c31
;
;	Process right bracket
;
eval__RPAR_52504152:	ld	hl,eval__OPSTK_4f5053544b
	call	eval__STKPOP_53544b504f50		; pop operator
	jp	c,eval__EVAL4_4556414c34		; exit EVAL if one ) too many (probably OK!)
	ld	a,e
	cp	eval__OPLPAR_4f504c504152		; left bracket?
	jr	z,eval__RP1_525031		; exit loop if yes
	ld	b,c
	ld	c,e
	call	eval__APPLY_4150504c59		; apply operator
	jr	eval__RPAR_52504152		; loop until left bracket found
eval__RP1_525031:	xor	a
	ld	(eval__UNARY_554e415259),a	; next +/- is binary
	jp	eval__EVAL1_4556414c31
;
;	INT - Convert characters to binary
;
;	Allow trailing 72 for hex, 79 or 81 for octal, 68 for decimal
;	and 66 for binary. Default base is the current .RADIX setting.
;
INT:	ld	hl,(RADIX)
	ld	(eval__BASE_42415345),hl	; set up default base
	ld	b,0		; set up length counter
	call	GNC		; skip blanks
	ld	hl,(PTR1)
	dec	hl		; HL = begin of string
	push	hl		; save pointer
eval__INT1_494e5431:	cp	48
	jr	c,eval__INT3_494e5433		; exit loop if terminator
	cp	57+1
	jr	c,eval__INT2_494e5432
	cp	65
	jr	c,eval__INT3_494e5433
	cp	90+1
	jr	nc,eval__INT3_494e5433
eval__INT2_494e5432:	inc	hl
	ld	a,(hl)		; get next character
	call	UCASE
	inc	b
	jr	eval__INT1_494e5431		; increment counter and continue loop
;
eval__INT3_494e5433:	ld	(PTR1),hl
	dec	hl
	ld	a,(hl)
	call	UCASE
	cp	72
	ld	hl,16		; base 16
	jr	z,eval__INT4_494e5434		; branch if hex
	cp	68
	ld	hl,10		; base 10
	jr	z,eval__INT4_494e5434		; branch if decimal
	cp	81
	ld	hl,8		; base 8
	jr	z,eval__INT4_494e5434		; branch if octal
	cp	79
	jr	z,eval__INT4_494e5434		; branch if octal
	cp	66
	ld	hl,2		; base 2
	jr	nz,eval__INT5_494e5435		; branch if not binary
eval__INT4_494e5434:	dec	b		; decrement counter
	ld	(eval__BASE_42415345),hl	; set up base
eval__INT5_494e5435:	ld	de,0		; set up accumulator
eval__INT6_494e5436:	pop	hl		; get saved pointer to string
	ld	a,(hl)
	inc	hl
	push	hl
	call	UCASE
	cp	65
	jr	c,eval__INT7_494e5437
	sub	7		; for A-F
eval__INT7_494e5437:	sub	48
	push	af		; get binary value of this digit
	ld	hl,(eval__BASE_42415345)
	cp 	l		; ensure that digit value is < BASE
	call	nc,VALERR	; else set error flag, but continue anyway
	call	eval__MULT_4d554c54
	pop	af
	ld	e,a
	ld	d,0
	add	hl,de		; add in new digit
	ex	de,hl
	djnz	eval__INT6_494e5436		; go back if more to do
	pop	hl		; drop pointer to string
	ex	de,hl
	ld	(INTBUF),hl	; save value
	ret
;
;	Apply operator to value(s) from stack
;	On entry, C contains operator code and B the unary flag
;
eval__APPLY_4150504c59:	xor	a
	ld	(EVMODE),a
	ld	hl,eval__VALSTK_56414c53544b
	push	hl
	push	bc
	call	eval__STKPOP_53544b504f50
	ld	a,c
	pop	bc
	pop	hl
	jp	c,eval__EXPERR_455850455252
	ld	(INTBUF),de	; INTBUF = second operand
	ld	(OPMODE),a
	ld	a,b
	or	a
	jr	nz,eval__BSKIP_42534b4950	; jump if unary (only one operand)
	push	bc
	call	eval__STKPOP_53544b504f50
	ld	a,c
	pop	bc
	jp	c,eval__EXPERR_455850455252
	ld	(VAL),de	; VAL = first operand
	ld	(EVMODE),a
eval__BSKIP_42534b4950:	ld	hl,eval__OPRET_4f50524554	; where to return to after function
	push	hl		; put return address on stack
	ld	a,c		; get operator number
	add	a,a		; double for word index
	ld	e,a		; index into table with it
	ld	d,0
	ld	hl,eval__OPTAB_4f50544142	; table of operation addreses
	add	hl,de
	ld	e,(hl)
	inc	hl
	ld	d,(hl)
	push	de		; we are going there via a return
				;  so push address on stack
	ld	de,(VAL)	; now get the operands
	ld	hl,(INTBUF)
	ret			; and go to it!
;
eval__OPRET_4f50524554:	ex	de,hl
	ld	hl,eval__VALSTK_56414c53544b
	ld	a,(EVMODE)
	ld	c,a
	; fall thru - push result value and mode
;
;	Push word value onto stack
;	On entry, HL points to stack structure (OPSTK or VALSTK),
;	DE contains value to push, C contains mode
;	Preserves BC
;
eval__STKPUSH_53544b50555348:ld	a,(hl)		; get index
	cp	OSTKSZ		; test for stack overflow
	scf
	ret	z		; on error, return with CY set
	push	bc
	ld	c,a
	ld	b,0
	inc	a
	ld	(hl),a
	inc	hl		; point to stack area
	add	hl,bc		; index into stack
	add	hl,bc
	add	hl,bc
	ld	(hl),e		; push value
	inc	hl
	ld	(hl),d
	pop	bc
	inc	hl
	ld	(hl),c		; push mode
	xor	a
	ret
;
;	Pop word value from stack
;	On entry, HL points to stack structure (OPSTK or VALSTK)
;	Upon return, DE and C contains value and mode respectively
;	Preserves B
;
eval__STKPOP_53544b504f50:	ld	a,(hl)		; get index
	or	a		; test for stack underflow 
	scf
	ret	z		; on error, return with CY set
	push	bc
	dec	a
	ld	(hl),a
	inc	hl		; point to stack area
	ld	c,a
	ld	b,0
	add	hl,bc		; index into stack
	add	hl,bc
	add	hl,bc
	ld	e,(hl)		; pop value
	inc	hl
	ld	d,(hl)
	inc	hl
	pop	bc
	ld	c,(hl)
	xor	a
	ret
;
;	Operator dispatch table
;
eval__OPTAB_4f50544142:	defw	eval__UMIN_554d494e		;  0: unary minus
	defw	eval__BADD_42414444		;  1: add
	defw	eval__BSUB_42535542		;  2: subtract
	defw	eval__BMULT_424d554c54		;  3: multiply
	defw	eval__BDIV_42444956		;  4: divide
	defw	eval__BMOD_424d4f44		;  5: modulo
	defw	eval__UNOT_554e4f54		;  6: unary NOT
	defw	eval__BSHR_42534852		;  7: shift right
	defw	eval__BSHL_4253484c		;  8: shift left
	defw	eval__BAND_42414e44		;  9: logical AND
	defw	eval__BOR_424f52		; 10: logical OR
	defw	eval__BXOR_42584f52		; 11: logical exclusive OR
	defw	eval__BEQ_424551		; 12: equal
	defw	eval__BNE_424e45		; 13: not equal
	defw	eval__BLT_424c54		; 14: less than
	defw	eval__BLE_424c45		; 15: less than or equal
	defw	eval__BGT_424754		; 16: greater than
	defw	eval__BGE_424745		; 17: greater than or equal to
	defw	eval__ULOW_554c4f57		; 18: unary low byte (MOD 256)
	defw	eval__UHIGH_5548494748		; 19: unary high byte (SHR 8)
	defw	eval__BLESS_424c455353		; 20: signed less than
;
;	Unary minus
;
eval__UMIN_554d494e:	call	eval__UNOT_554e4f54
	inc	hl
	ret
;
;	Add
;
eval__BADD_42414444:	call	eval__ADDM_4144444d
	add	hl,de
	ret
;
;	Subtract
;
eval__BSUB_42535542:	call	eval__SUBM_5355424d
	ex	de,hl
	or	a
	sbc	hl,de		; HL = DE-HL
	ret
;
;	Multiply:  HL <= HL * DE (16 bits only)
;
eval__BMULT_424d554c54:	call	eval__MIXM_4d49584d
eval__MULT_4d554c54:	push	bc
	ld	c,l
	ld	b,h
	ld	hl,0
	ld	a,16
eval__MU1_4d5531:	add	hl,hl
	rl	e
	rl	d
	jr	nc,eval__MU2_4d5532
	add	hl,bc
	jr	nc,eval__MU2_4d5532
	inc	de
eval__MU2_4d5532:	dec	a
	jr	nz,eval__MU1_4d5531
	pop	bc
	ret
;
;	Divide
;
;	Divides 16-bit dividend by 16-bit divisor
;	On entry:  DE = dividend, HL = divisor
;	On return: HL = quotient, DE = remainder
;
eval__BDIV_42444956:	call	eval__MIXM_4d49584d
	ld	a,h		; test for 0 divisor
	or	l
	jr	nz,eval__BDIV0_4244495630	; jp if not /0
	ld	a,90
	ld	(ERRFLG),a	; flag divide by 0 error
	scf			; mark 0 divisor as error
	ret			; ...and exit
;
eval__BDIV0_4244495630:	push	bc
	ld	c,l
	ld	b,h
	ld	hl,0
	ld	a,16
eval__DIV1_44495631:	rl	e
	rl	d
	adc	hl,hl
	sbc	hl,bc
	jr	nc,eval__DIV2_44495632
	add	hl,bc
eval__DIV2_44495632:	ccf
	dec	a
	jr	nz,eval__DIV1_44495631
	rl	e
	rl	d
	ex	de,hl
	pop	bc
	ret
;
eval__EXPERR_455850455252:	ld	a,69
	ld	(ERRFLG),a	; flag expression error
	scf
	ret			; exit this line
;
;	Modulo
;
eval__BMOD_424d4f44:	call	eval__BDIV_42444956
	ex	de,hl		; DE has modulo
	ret
;
;	Process single/double byte in quotes
;
eval__QCONST_51434f4e5354:	ld	c,a		; save quote char in C
	ld	hl,(PTR1)
	call	CCONST		; get character constant
	jr	c,eval__EXPERR_455850455252
	ld	(PTR1),hl
	ld	(INTBUF),de	; store result
	jp	eval__STORE_53544f5245		; and go process value normally
;
;	Get single/double byte character constant
;
CCONST:	ld	de,0		; init result
	ld	a,(hl)		; get character
	or	a
	scf
	ret	z
	inc	hl
	cp	c
	jr	nz,eval__CC1_434331		; not double quotes
	ld	a,(hl)		; fetch next char
	cp	c
	jr	nz,eval__CC3_434333		; not double quotes
	inc	hl
eval__CC1_434331:	ld	e,a
	ld	a,(hl)		; fetch second byte
	or	a
	scf
	ret	z
	inc	hl
	cp	c
	jr	nz,eval__CC2_434332
	ld	a,(hl)		; fetch next char
	cp	c
	jr	nz,eval__CC3_434333		; not double quotes -> 1 byte value
	inc	hl
eval__CC2_434332:	ld	d,a		; make 2 byte value
	ld	a,(hl)
	or	a
	scf
	ret	z
	inc	hl
	cp	c		; check for closing quote
	scf
	ret	nz
eval__CC3_434333:	xor	a		; return success
	ret
;
;	UNOT - Logical complement
;
eval__UNOT_554e4f54:	call	eval__UNARYM_554e4152594d
	ld	a,h		; complement result
	cpl
	ld	h,a
	ld	a,l
	cpl
	ld	l,a
	ret
;
;	BLESS - Signed less than
;
eval__BLESS_424c455353:	call	eval__BSUB_42535542
	ld	hl,-1
	jp	pe,eval__B1_4231		; branch on overflow
	ret	m		; if left LESS right
	inc	hl
	ret
eval__B1_4231:	ret	p
	inc	hl
	ret
;
;	BLE - Less than or equal
;
eval__BLE_424c45:	call	eval__BSUB_42535542
	jr	c,eval__BLE1_424c4531		; if left LT right
	ld	a,h
	or	l
	ld	hl,-1
	ret	z		; if left EQ right
	inc	hl
	ret
eval__BLE1_424c4531:	ld	hl,-1
	ret
;
;	BLT - Less than
;
eval__BLT_424c54:	call	eval__BSUB_42535542
	ld	hl,-1		; preset true
	ret	c		; if left LT right
	inc	hl
	ret
;
;	BEQ - Equal
;
eval__BEQ_424551:	call	eval__BSUB_42535542
	ld	a,h
	or	l
	ld	hl,-1
	ret	z		; if left EQ right
	inc	hl
	ret
;
;	BGT - Greater than
;
eval__BGT_424754:	call	eval__BSUB_42535542
	jr	c,eval__BGT1_42475431		; if left LT right
	ld	a,h
	or	l
	ret	z		; if left EQ right
	ld	hl,-1
	ret
eval__BGT1_42475431:	ld	hl,0
	ret
;
;	BGE - Greater than or equal
;
eval__BGE_424745:	call	eval__BSUB_42535542
	ld	hl,0		; preset false
	ret	c		; if left LT right
	dec	hl		; true
	ret
;
;	BNE - Not equal
;
eval__BNE_424e45:	call	eval__BEQ_424551		; compare args
	ld	a,l		; complement result
	cpl
	ld	l,a
	ld	a,h		; complement result
	cpl
	ld	h,a
	ret
;
;	BAND - Logical product
;
eval__BAND_42414e44:	call	eval__MIXM_4d49584d
	ld	a,e
	and	l
	ld	l,a
	ld	a,d
	and	h
	ld	h,a
	ret
;
;	BOR - Logical sum
;
eval__BOR_424f52:	call	eval__MIXM_4d49584d
	ld	a,e
	or	l
	ld	l,a
	ld	a,d
	or	h
	ld	h,a
	ret
;
;	BXOR - Logical difference
;
eval__BXOR_42584f52:	call	eval__MIXM_4d49584d
	ld	a,e
	xor	l
	ld	l,a
	ld	a,d
	xor	h
	ld	h,a
	ret
;
;	BSHR - Shift right
;
eval__BSHR_42534852:	call	eval__UNARYM_554e4152594d
	ex	de,hl
eval__BSHR1_4253485231:	ld	a,d
	or	e
	ret	z
	srl	h
	rr	l
	dec	de
	jr	eval__BSHR1_4253485231
;
;	BSHL - Shift left
;
eval__BSHL_4253484c:	call	eval__UNARYM_554e4152594d
	ex	de,hl
eval__BSHL1_4253484c31:	ld	a,d
	or	e
	ret	z
	add	hl,hl
	dec	de
	jr	eval__BSHL1_4253484c31
;
;	ULOW - Low byte
;
eval__ULOW_554c4f57:	call	eval__UNARYM_554e4152594d
	ld	h,0
	ret
;
;	UHIGH - High byte
;
eval__UHIGH_5548494748:	call	eval__UNARYM_554e4152594d
	ld	l,h
	ld	h,0
	ret

;	SUBTTL	"Relocation rules"
;
; All symbols are in one of the following modes, depending on the
; segment under which they are defined:
;   * Absolute
;   * Code relative
;   * Data relative
;   * COMMON
;   * External (segment unknown, resolved only at link phase)
;
; In addition, two COMMON symbols are not in the same mode unless they
; are in the same COMMON block.
;
; Mode rules:
;
; 1. If the operation is addition:
;    a) at least one of the operands must be Absolute
;    b) Absolute + <mode> = <mode>
;
; 2. If the operation is subtraction:
;    a) <mode> - Absolute = <mode>
;    b) <mode> - <mode> = Absolute, where the two <mode>s are the same
;
; 3. In any operation other than addition or subtraction, the mode of
;    both operands must be Absolute.
;
; External rules:
;
; 1. External values are assembled always to a word field.
;
; 2. Externals are legal only in addition and subtraction.
;
; 3. If an External symbol is used in an expression, the result is
;    always External.
;
; 4. If the operation is addition:
;    a) either operand (but not both) may be External.
;
; 5. If the operation is subtraction:
;    a) only the first operand may be External.

;
;	Check addition relocation mode
;
eval__ADDM_4144444d:	call	eval__ADDEX_4144444558		; check External bits
	ld	a,(OPMODE)
	and	SEGMASK		; check operator mode
	ret	z		; return if Absolute
	ld	c,a
	ld	a,(EVMODE)
	ld	b,a
	and	SEGMASK		; else check current evaluation mode
	jr	nz,RELERR	; error if not Absolute (rel+rel not allowed)
	ld	a,b
	or	c
	ld	(EVMODE),a	; set result mode
	ret
;
eval__ADDEX_4144444558:	ld	a,(OPMODE)
	and	EXTSYM		; check if operator is External
	ret	z		; return if not
	ld	c,a
	ld	a,(EVMODE)
	ld	b,a
	and	EXTSYM		; else check current evaluation
	jr	nz,RELERR	; error if External (ext+ext not allowed)
	ld	a,b
	or	c
	ld	(EVMODE),a	; result mode is External
	ret
;
;	Check subtraction relocation mode
;
eval__SUBM_5355424d:	call	eval__SUBEX_5355424558		; check External bits
	ld	a,(OPMODE)
	and	SEGMASK		; check operator mode
	ret	z		; return if Absolute
	ld	c,a
	ld	a,(EVMODE)
	and	SEGMASK		; else check current evaluation mode
	cp	c
	jr	nz,RELERR	; error if not same mode
	xor	a
	ld	(EVMODE),a	; else result just became Absolute
	ret
;
eval__SUBEX_5355424558:	ld	a,(OPMODE)
	and	EXTSYM		; check if operator is External
	ret	z		; return if not
	jr	RELERR		; else error (only 1st operand can be External)
;
;	Check unary relocation mode
;
eval__UNARYM_554e4152594d:	ld	a,(OPMODE)
	and	SEGMASK | EXTSYM	; 11x1xxxx - seg type and External bit
	ret	z
	jr	RELERR		; operand must be Absolute
;
;	Check relocation mode for other operations
;
eval__MIXM_4d49584d:	ld	a,(OPMODE)
	and	SEGMASK | EXTSYM	; 11x1xxxx - seg type and External bit
	ld	c,a
	ld	a,(EVMODE)
	and	SEGMASK | EXTSYM
	or	c
	ret	z		; both operands must be Absolute
RELERR:	ld	a,82
	ld	(ERRFLG),a
	ret
;
;	Strictly speaking, we need to push the COMMON block address
;	together with the symbol value and segment type onto the value
;	stack, as it is part of the expression mode.
;	However, since inter-segment operations are not allowed anyway,
;	we can get away with that by simply keeping a single pointer.
;	Every time we find a reference to a COMMON block we compare the
;	corresponding COMMON block address to the one saved earlier,
;	and if they differ we set an error flag.
;
;	There are a few cases when this will result in a false error
;	condition, but there are ways to get around the problem, e.g.:
;
;		common	/c1/
;	aa:	defb	1,2,3
;	bb	equ	$
;		common	/c2/
;	cc	equ	$+(bb-aa)	; an error will be generated
;					;  even when the expr is legal
;	Workaround:
;
;		common	/c1/
;	aa:	defb	1,2,3
;	bb	equ	$
;	sz	equ	bb-aa		; expression computed before
;					;  switching to another COMMON
;		common	/c2/
;	cc	equ	$+sz		; OK.
;
;	Since COMMONs are not that common anyway, they are probably
;	not worth the effort of complicating (and making slower) the
;	code any further.
;
;COMNM:	ld	a,(OPMODE)
;	and	11000000B
;	cp	CMNSYM		; COMMON reference?
;	ret	nz		; return if not
;	ld	a,d
;	or	e		; valid COMMON block pointer?
;	ret	z		; return if not
;	ld	hl,(OPCOMN)
;	ld	a,h		; test saved pointer
;	or	l		; valid?
;	jr	z,CM1		; branch if not
;	call	CMPHD		; same?
;	ret	z		; return success
;	jr	RELERR		; else set error flag
;CM1:	ld	(OPCOMN),de	; set new pointer
;	ret

;**********************************************************************;
;                                                                      ;
;   This file is part of ZSM4, a Z80/Z180/Z280 relocatable macro-      ;
;   assembler written in Z80 assembly.                                 ;
;   Copyright (C) 2017-2020, Hector Peraza.                            ;
;   Modified by Ladislau Szilagyi ( dec 2021 - jan 2022 )              ;
;                                                                      ;
;   This program is free software; you can redistribute it and/or      ;
;   modify it under the terms of the GNU General Public License as     ;
;   published by the Free Software Foundation; either version 2 of     ;
;   the License, or (at your option) any later version.                ;
;                                                                      ;
;   This program is distributed in the hope that it will be useful,    ;
;   but WITHOUT ANY WARRANTY; without even the implied warranty of     ;
;   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the      ;
;   GNU General Public License for more details.                       ;
;                                                                      ;
;   You should have received a copy of the GNU General Public License  ;
;   along with this program; if not, write to the Free Software        ;
;   Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.          ;
;                                                                      ;
;**********************************************************************;

;	TITLE	Z80AS Macro-Assembler'
;	SUBTTL	Listing generation routines


;public
;extern


;
;	Clear line header (error, address and object code fields)
;
LSTINI:	ld	hl,HDRBUF
	ld	e,l
	ld	d,h
	inc	de
	ld	bc,HDRSZ-1
	ld	(hl),32
	ldir
	xor	a
	ld	(de),a
	ld	(listing__LSTCNT_4c5354434e54),a	; clear character count
	call	GETPPC		; get effective PC
	ld	a,(LEN)
	ld	e,a
	ld	d,0
	add	hl,de
	ld	(listing__PCLINE_50434c494e45),hl
	ret
;
;	Prepare line for listing
;
listing__LSTPRE_4c5354505245:	ld	a,(ERRFLG)
	cp	32		; test for error
	jr	z,listing__S403_53343033
	ld	hl,(ERRCNT)
	inc	hl		; incr count
	ld	(ERRCNT),hl
listing__S403_53343033:	ld	hl,HDRBUF+HDRSZ-3
	ld	a,(INCLVL)	; test for INCLUDE file
	or	a
	jr	z,listing__S406_53343036
	ld	(hl),67	; 67 indicates this line is from an INCLUDE file
listing__S406_53343036:	ld	a,(MACFLG)
	inc	hl
	ld	(hl),a		; 43 indicates this line is part of a MACRO expansion

	ld	de,HDRBUF
	ld	a,(ERRFLG)
	or	a
	res	7,a
	ld	(de),a		; store error code
	jp	m,listing__S407_53343037		; skip conditional test if forced error output
	
	ld	hl,(CONDSP)
	ld	a,(hl)		; else get conditional state
	rra			;  into carry, set = true
	ret	nc		; return if not true, no code generated

listing__S407_53343037:	ex	de,hl		; pointer to HDRBUF now in HL
	inc	hl
	inc	hl
	ld	a,(EQUFLG)
	or	a
	ld	de,(VAL)
	jr	nz,listing__S405_53343035		; branch if to use VAL (EQU, ORG, END)

	ld	a,(LEN)
	ld	c,a
	ld	a,(DSFLAG)
	or	c
	ld	c,a
	ld	a,(LBLFLG)
	or	c
	ret	z		; do not output address if no code generated
	xor	a
	ld	de,(listing__PCLINE_50434c494e45)	; get effective PC value for this line

listing__S405_53343035:	push	af		; remember EQUFLG value
	ld	a,d
	call	CNV2HX		; store address
	ld	a,e
	call	CNV2HX
	call	listing__SEGCHR_534547434852
	ld	(hl),c		; add segment type char
	inc	hl
	inc	hl
	pop	af		; pop EQUFLG value
	jr	nz,listing__S410_53343130		; jump if EQU
	ld	a,(DSFLAG)
	or	a
	jr	nz,listing__S411_53343131		; branch if to use LENDS

	ret

listing__S410_53343130:	ld	(hl),61
	ret

listing__S411_53343131:	ld	(hl),40
	inc	hl
	inc	hl
	ld	de,(LENDS)
	ld	a,d
	call	CNV2HX		; output DEFS/DS size
	ld	a,e
	call	CNV2HX
	inc	hl
	ld	(hl),41
	ret
;
;	Process the listing output if required
;
LSTOUT:	ld	a,(UFLAG)	; undefined symbol
	or	a
	jr	z,listing__S401B_5334303142		; skip if not
	ld	a,85		; set up undefined error
	ld	(ERRFLG),a
	xor	a
	ld	(UFLAG),a
listing__S401B_5334303142:	ld	a,(ERRFLG)	; have we an error on this line?
	cp	32
	jr	nz,listing__S402_53343032		; always print errors
;
;	LFLAG:	Copy of list option from command line
;
	ld	a,(LFLAG)	; do we need to print this line?
	cp	90
	ret	z		; don't print if user asked us not to
;
;	LISTFL: True if we want a listing
;
	ld	a,(LSTOPT)	; has the listing been turned off?
	bit	LISTFL,a	; Z = yes
	ret	z		; skip if listing turned off
;
;	NOLIST: True to avoid listing TITLE, FORM, PAGE, EJECT
;
	ld	a,(NOLIST)	; is this a TITLE, FORM,
	or	a		;  PAGE or EJECT pseudo-op?
	ret	nz		; we don't print those
;
	ld	a,(MACFLG)	; get MACRO state
	cp	32		; 32 = false
	jr	z,listing__S401D_5334303144		; skip if false
;
;	MACRFL: False to suppress listing of MACRO expansions
;
	ld	a,(LSTOPT)
	bit	MACRFL,a	; bit set = print MACRO expansions
	ret	z		; bit clear = don't
;
;	XMACFL: True to list only MACRO lines that generate object code
;
	bit	XMACFL,a	; bit set = print only lines that generate code
	jr	z,listing__S401D_5334303144		; bit clear = print all lines
;
	ld	a,(LEN)		; list line if object code is generated
	ld	c,a
	ld	a,(DSFLAG)
	or	c		; also if it contains DEFS statements
	ld	c,a
	ld	a,(LBLFLG)	; or if a label is defined on that line
	or	c
	ret	z
;
listing__S401D_5334303144:	ld	hl,(CONDSP)	; get conditional state
	ld	a,(hl)		; get state
	rra			;  into carry, set = true
	jr	nc,listing__S401C_5334303143	; skip if not true
;
;	IFLIST:	True to suppress listing on IF, ELSE, ENDIF
;		when "LIST NOCOND" is current.
;
	ld	a,(IFLIST)	; IF, ELSE, ENDIF pseudo-op?
	or	a		; NZ => IF, ELSE or ENDIF
	jr	z,listing__S402_53343032		; don't print these if "LIST NOCOND"
;
;	OK, the conditional state is false, do we want to list
;	the false instructions?
;	CONDFL: True if we want to list false conditionals
;
listing__S401C_5334303143:	ld	a,(LSTOPT)	; bit set = print conds
	bit	CONDFL,a	; bit clear = don't print conds
	ret	z		; don"t print if "LIST NOCOND'
				;  also means IF, ELSE, ENDIF too
	ld	c,a
	ld	a,(MACFLG)
	cp	32
	jr	z,listing__S402_53343032
	bit	XMACFL,c	; don"t print if "LIST XMACROS' either,
	ret	nz		;  as no code was generated (this cancels the
				;   effect of the LBLFLG test above)
;
;	Print the line
;
listing__S402_53343032:	call	listing__LSTPRE_4c5354505245		; prepare the line
	call	PLINE		; write and page

;-----------------------------------------------------------------
;-----------------------------------------------------------------


	ld	a,32
	ld	(ERRFLG),a	; don't report the same error twice


	ret
;
;	Get ASCII character representing mode or segment type
;
listing__SEGCHR_534547434852:	ld	a,(EQUFLG)
	or	a
	ld	a,(EVMODE)
	jr	nz,listing__SEGCH_5345474348
	ld	a,(CURSEG)
listing__SEGCH_5345474348:	and	~ GBLSYM	; strip PUBLIC bit
	cp	40h		; TEXT
	ld	c,27H	;'
	ret	z
	cp	80h		; DATA
	ld	c,34
	ret	z
	cp	0C0h		; BSS
	ld	c,33
	ret	z
	and	EXTSYM
	ld	c,35
	ret	nz
	ld	c,32
	ret
;
;	Output byte value to listing, A = value
;
LSTB:	ld	e,a
	ld	a,(listing__LSTCNT_4c5354434e54)
	ld	c,a
	add	a,3
	cp	HDRSZ-12+1	; value fits in field?
	jr	c,listing__LB1_4c4231		; branch if yes
	push	de		; else overflow to next line
	call	LSTOUT		; print the line
	call	LSTINI		; prepare for next
	pop	de
	ld	a,3
	ld	c,0
listing__LB1_4c4231:	ld	(listing__LSTCNT_4c5354434e54),a
	ld	b,0
	ld	hl,HDRBUF+8
	add	hl,bc
	ld	a,e
	jp	CNV2HX		; convert and store byte value
;
;	Output word value to listing, HL = value, C = mode
;
LSTW:	ld	a,(listing__LSTCNT_4c5354434e54)
	ld	b,a
	add	a,6
	cp	HDRSZ-12+1	; word fits in field?
	jr	c,listing__LW1_4c5731		; branch if yes
	push	hl		; else overflow to next line
	push	bc
	call	LSTOUT		; print the line
	call	LSTINI		; prepare for next
	pop	bc
	pop	hl
	ld	a,6
	ld	b,0
listing__LW1_4c5731:	ld	(listing__LSTCNT_4c5354434e54),a
	ld	a,c
	ld	c,b
	ld	b,0
	ex	de,hl
	ld	hl,HDRBUF+8
	add	hl,bc
	ld	c,a
	ld	a,d
	call	CNV2HX		; convert and store word value
	ld	a,e
	call	CNV2HX
	ld	a,c
	call	listing__SEGCH_5345474348
	ld	(hl),c		; store mode indicator
	ret
;
;	PLINE routine - Write and Page
;
PLINE:	ld	hl,MAXLNE
	ld	a,(CURLNE)
	cp	(hl)		; page full?
	jr	c,listing__PLINE1_504c494e4531	; branch if not
;
;	Headers are required if we generate a listing
;	to any destination. Suppressed if 90 option.
;
	xor	a
	ld	(CURLNE),a

	ld	a,(LFLAG)	; get list flag
	cp	90		; Z = no print
	jr	z,listing__PLINE1_504c494e4531	; skip heading

	ld	a,(ERRFLG)
	push	af
	ld	a,32
	ld	(ERRFLG),a
	ld	hl,HOFPG+3	; increment page number
	call	listing__INCNUM_494e434e554d
	ld	hl,HOFMSG	; print it
	call	listing__PLINE2_504c494e4532		; (don't inc line no)
	ld	hl,TITLEB	; print title
	ld	a,(hl)
	or	a
	call	nz,listing__PLINE2_504c494e4532
	ld	hl,SBTTLB	; print subtitle
	ld	a,(hl)
	or	a
	call	nz,listing__PLINE2_504c494e4532
	ld	hl,HOFEND
	call	listing__PLINE2_504c494e4532		; newline
	pop	af
	ld	(ERRFLG),a

listing__PLINE1_504c494e4531:	ld	hl,HDRBUF	; point to buffer

listing__PLINE2_504c494e4532:	ld	a,(CURLNE)
	inc	a		; increase page line counter
	ld	(CURLNE),a

	ld	a,(LFLAG)	; get list flag
	cp	90		; Z = no print, errors to console
	jr	z,listing__PLINE3_504c494e4533	; skip print, but send errors
	cp	88		; list to console only
	jp	z,CLINE
	cp	89		; errors to printer?
	jr	nz,listing__PLINE3_504c494e4533
	push	af		; save list flag
	push	hl		; save ptr line buffer
	call	CLINE		; listing to console
	pop	hl		; recover line buff ptr
	pop	af		; get list flag
	ld	a,(ERRFLG)	; fetch error flag
	cp	32		; blank?
	jp	nz,WLINE	; errors to printer
	ret			; else done
;
listing__PLINE3_504c494e4533:	ld	a,(ERRFLG)	; fetch error flag
	cp	32		; blank?
	push	hl		; save ptr line buffer
	call	nz,CLINE	; listing to console
	pop	hl		; recover line buff ptr
	ld	a,(LFLAG)	; get list flag
	cp	80		; listing to printer?
	jp	z,WLINE		; listing to printer
	cp	90		; listing supressed?
	ret	z		; done if yes
				; else listing to disk .PRN file
	push	hl		; save line buffer ptr
listing__PRNOPT_50524e4f5054:	ld	a,(hl)		; fetch char from line buffer
	or	a		; is char terminator?
	jr	z,listing__PRCRLF_505243524c46	; exit loop if yes
	call	WNB		; write char to print buffer
	inc	hl		; incr line ptr
	jr	listing__PRNOPT_50524e4f5054		; loop, more on line
listing__PRCRLF_505243524c46:	ld	a,CR		; end with a newline
	call	WNB
	ld	a,LF
	call	WNB
	pop	hl		; recover buffer ptr
	ret			; done
;
;	CNV2HX - Convert contents of A reg to hex characters
;	and place in buffer pointed to by HL
;
CNV2HX:	push	af
	rrca
	rrca
	rrca
	rrca
	call	listing__CNV2H_434e563248
	pop	af
listing__CNV2H_434e563248:	and	0Fh
	add	a,90h
	daa
	adc	a,40h
	daa
	ld	(hl),a
	inc	hl
	ret
;
;	INCNUM - Increment ASCII number
;
listing__INCNUM_494e434e554d:	ld	a,(hl)
	cp	32
	jr	nz,listing__INCNU1_494e434e5531
	ld	a,48
listing__INCNU1_494e434e5531:	inc	a
	ld	(hl),a
	cp	57+1
	ret	nz
	ld	(hl),48
	dec	hl
	jr	listing__INCNUM_494e434e554d

;	SUBTTL	"Macro Table sort and list"
;
;	Sort macro table and list it. The routine is called only
;	if at least one macro has been defined.
;
;	Build macro pointer table, a list of addresses
;	pointing to the start of each macro definition entry
;
MACROS:	ld	hl,listing__HDRMAC_4844524d4143
	ld	bc,listing__HMSIZE_484d53495a45
	call	PMSG		; output header

	ld	hl,(SYMPTR)	; get address of next free memory space
	inc	hl		; point to byte after
	ld	(listing__SYMREF_53594d524546),hl	; start of macro ref table
	ld	(MACPTR),hl	; reuse MACPTR as ref table pointer

	ld	c,STMDEF
	call	FNDREC
	ld	bc,0		; BC = symbol counter
listing__LMAC1_4c4d414331:	inc	bc
	push	bc
	push	hl
	inc	hl
	inc	hl
	inc	hl
	ex	de,hl
	ld	bc,2
	call	MACCHK		; check memory
	jr	c,listing__LMAC5_4c4d414335		; jp if overflow
	ld	hl,(MACPTR)	; pointer into reference table
	ld	(hl),e		; store macro start address
	inc	hl		; bump pointer
	ld	(hl),d		; high byte of address
	inc	hl		; bump pointer
	ld	(MACPTR),hl	; and save for later
	pop	hl
	ld	c,STMDEF
	call	FNDNXT
	pop	bc
	jr	nc,listing__LMAC1_4c4d414331

listing__LMAC2_4c4d414332:	push	bc
	ld	a,(LSTOPT)
	bit	SORTFL,a	; do we want sorted symbol table?
	call	nz,listing__SORT_534f5254		; sort pointers if yes
	pop	bc

	ld	hl,(listing__SYMREF_53594d524546)	; start of macro table pointers
	ld	(MACPTR),hl	; save pointer
listing__LMAC3_4c4d414333:	ld	a,32
	ld	hl,HDRBUF
	ld	de,HDRBUF+1
	ld	(hl),a
	push	bc
	ld	bc,HDRSZ+RECMAX-1
	ldir
	pop	bc
	xor	a		; set up symbols-per-line counter
	ld	(listing__SYMCNT_53594d434e54),a

listing__LMAC4_4c4d414334:	ld	hl,(MACPTR)	; get macro pointer back
	ld	e,(hl)		; get pointer
	inc	hl
	ld	d,(hl)		; hi byte
	inc	hl
	ld	(MACPTR),hl	; save reference pointer
	push	de		; save macro pointer

	ld	hl,HDRBUF	; point to output buffer
	ld	a,(listing__SYMCNT_53594d434e54)	; which symbol?
;	ld	e,a		; multiply by 42 (IDMAX+11) ;26
				; 42 = 32 + 8 + 2
	add	a,a		; *2
	ld	e,a		; E=*2
	add	a,a		; *4
	add	a,a		; *8
	ld	d,a		; D=*8
	add	a,a		; *16
	add	a,a		; *32
	add	a,d
	add	a,e		; *(32+8+2)

;	add	a,a		; *2
;	ld	d,a
;	add	a,e		; *3
;	add	a,a		; *6
;	add	a,a		; *12
;	add	a,a		; *24
;	add	a,d		; *26

	ld	e,a
	ld	d,0
	add	hl,de		; index into line
	ex	de,hl		; put output record pointer in DE
	pop	hl		; get macro pointer back
	ld	a,b
	or	c		; test for end of table
	jr	z,listing__MACXIT_4d4143584954
	dec	bc
	push	bc
	ld	c,(hl)		; length in BC
	ld	b,0
	inc	hl		; point to start of macro name
	ldir			; copy name
	ld	a,(listing__SYMCNT_53594d434e54)
	inc	a
	ld	(listing__SYMCNT_53594d434e54),a
	cp	3		; 4 for wide listing
	pop	bc
	jr	c,listing__LMAC4_4c4d414334

	push	bc
	ex	de,hl
	ld	(hl),0		; terminate the line
	call	PLINE
	pop	bc
	jr	listing__LMAC3_4c4d414333

listing__LMAC5_4c4d414335:	pop	hl
	pop	bc
	jp	WERROR

listing__MACXIT_4d4143584954:	ex	de,hl		; HL = buffer pointer
	ld	(hl),0		; terminate the line
	call	PLINE		; print it
	ld	hl,HDRBUF
	ld	(hl),0
	jp	PLINE		; print an extra blank line and return

listing__HDRMAC_4844524d4143:	DB	"Macros:"
	defb	0
listing__HMSIZE_484d53495a45	equ	$-listing__HDRMAC_4844524d4143

PMSG:	ld	de,HDRBUF
	ldir
	jp	PLINE

;	SUBTTL	"Symbol Table sort and list"
;
;	Sort symbol table and list it
;
;	Build symbol pointer table, a list of addresses
;	pointing to the start of each symbol table entry
;
SYMBOL:	ld	hl,listing__HDRSYM_48445253594d
	ld	bc,listing__HSSIZE_485353495a45
	call	PMSG		; output header
	ld	hl,(SYMPTR)	; get address of next free memory space
	inc	hl		; point to byte after
	ld	(listing__SYMREF_53594d524546),hl	; start of symbol ref table
	ld	(MACPTR),hl	; ref table pointer

	ld	de,(SYMTBL)	; start of symbols
	ld	bc,0		; BC = symbol counter
listing__SYMB5_53594d4235:	ld	a,(de)		; get length of this symbol
	or	a
	jr	z,listing__SYMB6_53594d4236		; finish if done
	inc	bc
	push	bc
	ld	bc,2
	call	MACCHK		; check memory
	pop	bc
	jp	c,WERROR	; jp if overflow
	ld	hl,(MACPTR)	; pointer into reference table
	ld	(hl),e		; store symbol start address
	inc	hl		; bump pointer
	ld	(hl),d		; high byte of address
	inc	hl		; bump pointer
	ld	(MACPTR),hl	; and save for later
	ld	a,(de)		; get length of this symbol
	and	1Fh		; in bottom 5 bits ; 0Fh
	add	a,4		; 4 for overhead ;6
	ld	l,a		; add to start address
	ld	h,0		; to find start of next symbol
	add	hl,de		; HL = start of next symbol
	ex	de,hl		; DE = start of next symbol
	jr	listing__SYMB5_53594d4235		; round again

listing__SYMB6_53594d4236:	push	bc
	ld	a,(LSTOPT)
	bit	SORTFL,a	; do we want sorted symbol table?
	call	nz,listing__SORT_534f5254		; sort pointers if yes
	pop	bc

	ld	hl,(listing__SYMREF_53594d524546)	; start of symbol table pointers
	ld	(MACPTR),hl	; save pointer
listing__SYMB65_53594d423635:	ld	a,32
	ld	hl,HDRBUF
	ld	de,HDRBUF+1
	ld	(hl),a
	push	bc
	ld	bc,HDRSZ+RECMAX-1
	ldir
	pop	bc
	xor	a		; set up symbols-per-line counter
	ld	(listing__SYMCNT_53594d434e54),a

listing__SYMB70_53594d423730:	ld	hl,(MACPTR)	; get symbol pointer back
	ld	e,(hl)		; get pointer
	inc	hl
	ld	d,(hl)		; hi byte
	inc	hl
	ld	(MACPTR),hl	; save reference pointer
	push	de		; save symbol pointer

	ld	hl,HDRBUF	; point to output buffer
	ld	a,(listing__SYMCNT_53594d434e54)	; which symbol?
;	ld	e,a		; multiply by 42 (IDMAX+11) ;26
				; 42 = 32 + 8 + 2
	add	a,a		; *2
	ld	e,a		; E=*2
	add	a,a		; *4
	add	a,a		; *8
	ld	d,a		; D=*8
	add	a,a		; *16
	add	a,a		; *32
	add	a,d
	add	a,e		; *(32+8+2)

;	add	a,a		; *2
;	ld	d,a
;	add	a,e		; *3
;	add	a,a		; *6
;	add	a,a		; *12
;	add	a,a		; *24
;	add	a,d		; *26

	ld	e,a
	ld	d,0
	add	hl,de		; index into line
	ex	de,hl		; put output record pointer in DE
	pop	hl		; get symbol pointer back
	ld	a,b
	or	c		; test for end of table
	jr	z,listing__SYMXIT_53594d584954
	dec	bc
	push	bc
;  IF 0
;	push	de		; save record pointer
;	ld	a,(hl)		; get length
;	and	0Fh
;	ld	c,a		; length in BC
;	ld	b,0
;	inc	hl		; point to start of symbol
;	ldir			; copy name
;	ld	c,(hl)		; BC = value
;	inc	hl
;	ld	b,(hl)
;	inc	hl
;	ld	a,(hl)		; A = type
;	pop	hl		; get record pointer
;	ld	de,17		; move over to value (IDMAX+2)
;	add	hl,de
;	ld	(hl),61
;	inc	hl
; ELSE
	ld	a,(hl)		; get length
	and	1Fh		; 0Fh
	ld	c,a		; length in BC
	ld	b,0
	inc	hl		; point to start of symbol
	ldir			; copy name
	ld	c,(hl)		; BC = value
	inc	hl
	ld	b,(hl)
	inc	hl
	ld	l,(hl)		; A = type
	ex	de,hl
	inc	hl
	sub	33		; IDMAX(31) + 2	;17
listing__SYMB73_53594d423733:	ld	(hl),46
	inc	hl
	inc	a
	jr	nz,listing__SYMB73_53594d423733
	ld	a,e
;  ENDIF
	inc	hl
	ld	e,a		; save type
	and	EXTSYM		; External?
	jr	z,listing__SYMB71_53594d423731	; branch if not
	ld	bc,0		; else display value as 0000
listing__SYMB71_53594d423731:	ld	a,b
	call	CNV2HX
	ld	a,c
	call	CNV2HX

	ld	a,e		; get type
	and	0C0h+EXTSYM	; mask segment type and External bits
	call	listing__SEGCH_5345474348
	ld	(hl),c
	inc	hl

	ld	a,e		; get type
	and	GBLSYM		; Public?
	jr	z,listing__SYMB72_53594d423732
	ld	(hl),80
	inc	hl

listing__SYMB72_53594d423732:	ld	a,(listing__SYMCNT_53594d434e54)
	inc	a
	ld	(listing__SYMCNT_53594d434e54),a
	cp	3		; 4 for wide listing
	pop	bc
	jr	c,listing__SYMB70_53594d423730

	push	bc
	ld	(hl),0		; terminate the line
	call	PLINE
	pop	bc
	jp	listing__SYMB65_53594d423635

listing__SYMXIT_53594d584954:	ex	de,hl		; HL = buffer pointer
	ld	(hl),0		; terminate the line
	jp	PLINE		; print it and return

listing__HDRSYM_48445253594d:	DB	"Symbols:"
	defb	0
listing__HSSIZE_485353495a45	equ	$-listing__HDRSYM_48445253594d

;
;	Sort the pointers using a simple bubble sort comparing the
;	symbols.
;
listing__SORT_534f5254:	ld	a,b
	or	c
	ret	z		; no symbols to sort, return
listing__SORT1_534f525431:	dec	bc
	ld	a,b
	or	c
	ret	z		; only one symbol, return
	push	bc
	inc	bc
	xor	a		; cheap zero
	ld	(listing__SWPFLG_535750464c47),a	; initialise the swap flag
	ld	hl,(listing__SYMREF_53594d524546)	; start of symbol table pointers
listing__SORT2_534f525432:	ld	e,(hl)		; get first pointer
	inc	hl
	ld	d,(hl)		; hi byte
	inc	hl
	push	hl		; save pointer
	ld	a,(hl)		; get 2nd pointer
	inc	hl
	ld	h,(hl)		; hi byte
	ld	l,a		; HL = 2nd pointer
	dec	bc
	ld	a,b
	or	c
	jr	z,listing__SORT7_534f525437		; end of this pass
	push	bc
	ld	a,(de)		; get length of first symbol
	and	1Fh		; 5 bits only ;4
	ld	b,a		; save in B
	ld	a,(hl)		; get length of 2nd symbol
	and	1Fh		; 5 bits only ;4
	ld	c,a		; save in C for later
	push	hl		; save all pointers
	push	de		; and lengths
	push	bc
	cp	b		; compare to length of first
	jr	nc,listing__SORT3_534f525433	; skip if 1st shorter
	ld	b,a		; 2nd is shorter
listing__SORT3_534f525433:	inc	de		; point into
	inc	hl		;  actual label
	ld	a,(de)		; get char from 1st
	cp	(hl)		; compare to 2nd
	jr	c,listing__SORT5_534f525435		; 2nd > 1st so no swap
	jr	nz,listing__SORT4_534f525434	; 1st > 2nd so swap immediate
	djnz	listing__SORT3_534f525433		; dec character count and loop for next char
;
;	By now the symbols are the same (as far as we have checked.)
;	Now swap pointers only if 2nd is longer than 1st.
;
	pop	bc		; get lengths back
	ld	a,c		; get 2nd length
	cp	b		; is 1st longer?
	jr	nc,listing__SORT6_534f525436	; don't swap if not
	dec	sp		; clean up stack
	dec	sp		; to just drop through
;
;	1st > 2nd, swap pointers
;
listing__SORT4_534f525434:	pop	bc		; get counts back & ignore
	pop	de		; pop first pointer into BE
	pop	bc		; pop second pointer into BC
	pop	hl
	ex	(sp),hl		; get reference pointer
	dec	hl		; drop back to first pointer
	dec	hl
	ld	(hl),c		; and store 2nd pointer there
	inc	hl
	ld	(hl),b
	inc	hl
	ld	(hl),e		; store first pointer
	inc	hl
	ld	(hl),d
	dec	hl		; restore ref pointer
	ld	a,0FFh		; set the swap flag
	ld	(listing__SWPFLG_535750464c47),a	;  to say we have swapped
	pop	bc
	jr	listing__SORT2_534f525432		; and round again
;
;	2nd > 1st, no swap required
;
listing__SORT5_534f525435:	pop	bc		; get counts back
listing__SORT6_534f525436:	pop	de		; pop first pointer
	pop	hl		; pop second pointer
	pop	bc		; get symbol counter
	pop	hl		; get ref pointer
	jr	listing__SORT2_534f525432		; and round again
;
listing__SORT7_534f525437:	pop	hl
	pop	bc
	ld	a,(listing__SWPFLG_535750464c47)
	or	a
	jr	nz,listing__SORT1_534f525431	; round again
	ret			; sort complete, return

;	IF	LNGERR
;
;	SUBTTL	"Error Messages"
;
;ERRH1:	db	"*****  "
;ERRH1L	equ	$-ERRH1
;ERRH2:	db	"  *****",0
;ERRH2L	equ	$-ERRH2
;
;	Error message storage
;
;	Index table
;
;ERRTAB:	dw	ERRMA
;	dw	ERRMB
;	dw	ERRMC
;	dw	ERRMD
;	dw	ERRME
;	dw	ERRMF
;	dw	ERRMG
;	dw	ERRMH
;	dw	ERRMI
;	dw	ERRMJ
;	dw	ERRMK
;	dw	ERRML
;	dw	ERRMM
;	dw	ERRMN
;	dw	ERRMO
;	dw	ERRMP
;	dw	ERRMQ
;	dw	ERRMR
;	dw	ERRMS
;	dw	ERRMT
;	dw	ERRMU
;	dw	ERRMV
;	dw	ERRMW
;	dw	ERRMX
;	dw	ERRMY
;	dw	ERRMZ
;
;	Actual error messages
;
;ERRMA:	db	"Too many IF statements",0
;ERRMB:	db	"ENDIF without matching IF statement",0
;ERRMC:	db	"ELSE without matching IF statement",0
;ERRMD:	db	"Relative jump range error",0
;ERRME:	db	"Expression error",0
;ERRMF:	db	0
;ERRMG:	db	0
;ERRMH:	db	0
;ERRMI:	db	0
;ERRMJ:	db	0
;ERRMK:	db	0
;ERRML:	db	"Invalid identifier",0
;ERRMM:	db	"Multiple definition",0
;ERRMN:	db	"Illegal opcode",0
;ERRMO:	db	"Syntax error",0
;ERRMP:	db	"Phase error",0
;ERRMQ:	db	"Missing closing quote",0
;ERRMR:	db	"Relocation error",0
;ERRMS:	db	0
;ERRMT:	db	"Missing ENDM or ENDIF",0
;ERRMU:	db	"Undefined symbol",0
;ERRMV:	db	"Value error",0
;ERRMW:	db	"Symbol table overflow",0
;ERRMX:	db	"Unknown error",0
;ERRMY:	db	0
;ERRMZ:	db	"Divide by Zero",0

;	ENDIF

;**********************************************************************;
;                                                                      ;
;   This file is part of ZSM4, a Z80/Z180/Z280 relocatable macro-      ;
;   assembler written in Z80 assembly.                                 ;
;   Copyright (C) 2017-2020, Hector Peraza.                            ;
;   Modified by Ladislau Szilagyi ( dec 2021 - jan 2022 )              ;
;                                                                      ;
;   This program is free software; you can redistribute it and/or      ;
;   modify it under the terms of the GNU General Public License as     ;
;   published by the Free Software Foundation; either version 2 of     ;
;   the License, or (at your option) any later version.                ;
;                                                                      ;
;   This program is distributed in the hope that it will be useful,    ;
;   but WITHOUT ANY WARRANTY; without even the implied warranty of     ;
;   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the      ;
;   GNU General Public License for more details.                       ;
;                                                                      ;
;   You should have received a copy of the GNU General Public License  ;
;   along with this program; if not, write to the Free Software        ;
;   Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.          ;
;                                                                      ;
;**********************************************************************;

;	TITLE	Z80AS Macro-Assembler
;	SUBTTL	MACROS support



; Macro types

macros__DOLLAR_MACRO_244d4143524f	equ	1
macros__DOLLAR_REPT_2452455054	equ	2
macros__DOLLAR_IRP_24495250	equ	3
macros__DOLLAR_IRPC_2449525043	equ	4

;public
;extern


;	SUBTTL	"MACRO pseudo-operator"
;
;	Macro structure as saved in high memory:
;
;  DSPTR:
;	db	STMDEF		; type = MACRO def
;	dw	len		; length of following block:
;	db	len,"name"	;  macro name
;	db	nlocal		;  number of local variables
;	db	"body line 1",0	;  macro body, dummy params replaced by
;	db	"body line 2",0	;   80h + param number, local vars by
;	db	"body line 3",0	;    0C0h + var number
;	db	...		;
;	db	EOF		;  end of macro marker
;
;	Macros are built first on low memory (following symbol table)
;	and moved to upper memory when the final size is known.
;
;  SYMPTR:
;	db	len,"name"	; macro name (old var name)
;	db	len,"arg1"	; dummy param list, needed only for scanning
;	db	len,"arg2"	;  of macro definition body and will not be
;	db	len,"arg3"	;   copied to high mem, len has the hi-bit
;	db	len,"arg4"	;    set if it corresponds to a local var
;	db	...		;
;	db	0FFh		; end of args
;	db	nlocal		; number of local variables
;	db	"body line 1",0	; params and local variables replaced by
;	db	"body line 2",0	;  single-byte code as explained above
;	db	"body line 3",0	;
;	db	...		;
;	db	EOF		; end of macro marker
;
; Nested macros are allowed. However, nesting happens at execution time and
; not at definition time (i.e. an inner macro becomes defined only when the
; outer macro is executed). The macro generation code has to track the
; nesting level nevertheless to prevent exiting prematurely the macro
; definition mode when the ENDM of an inner macro is encountered.
;

DEFMAC:	call	ID		;get macro name (ZAS type syntax)
	call	ADDSYM		;add-it as symbol
	ld	hl,(IDADR)	; get pointer to identifier (MACRO name)
	ld	a,h
	or	l
	jp	z,OERROR	; ensure is present

	ld	a,(NEWSYM)
	or	a
	jr	nz,macros__NEWMAC_4e45574d4143	; branch if new symbol

	; M80 allows macros to have the same name as existing symbols,
	; or even existing macros. Here we do the same.

	; Macros have priority over instruction mnemonics.

	ld	a,(hl)		; get identity char
	and	1Fh		;0Fh
	jp	z,OERROR	; error if name is invalid
	ld	c,a
	ld	b,0
	inc	bc
	ld	de,(SYMPTR)	; for code @NEWMAC
	ld	(IDADR),de
	ldir			; copy length + name

macros__NEWMAC_4e45574d4143:	ld	hl,(IDADR)
	ld	(SYMPTR),hl	; remove new symbol from symbol table

	ld	a,(hl)		; get length+flags
	and	1Fh		;0Fh ; remove flags, leave length
	ld	(hl),a

	push	hl
	ld	(IDLEN),a
	inc	hl
	ld	de,IDBUF
	ld	c,a
	ld	b,0
	ldir
	call	FNDMAC		; is this a macro re-definition?
	jr	c,macros__NM1_4e4d31		; branch if not
	ld	a,STDEL
	ld	(de),a		; else delete old macro
	ld	a,(MACLVL)
	or	a
	call	z,GBCOL		; if at safe level, call garbage collector
macros__NM1_4e4d31:	ld	a,(IDLEN)
	pop	hl

	ld	c,a
	ld	b,0
	inc	bc
	inc	bc
	call	MCHECK		; make sure we have enough memory
	dec	bc
	jp	c,WERROR
	add	hl,bc
	ld	(MACPTR),hl	; set macro build pointer
	ld	(macros__PARAMS_504152414d53),hl	; set pointer to parameters

	xor	a
	ld	(macros__LCLFLG_4c434c464c47),a	; clear LOCAL flag for GETPRM

	call	GNC		; get next character
	or	a		; end of line?
	call	nz,macros__GETPRM_47455450524d	; get parameters if not

	xor	a
	ld	(macros__LCOUNT_4c434f554e54),a	; reset LOCAL variable count

	ld	hl,(MACPTR)
	ld	(hl),0FFh	; set end of args marker
	inc	hl
	ld	(MACPTR),hl

	ld	a,macros__DOLLAR_MACRO_244d4143524f
	ld	(macros__MACTYP_4d4143545950),a	; remember type is MACRO

macros__INCDFL_494e4344464c:	ld	hl,MDFLVL
	inc	(hl)		; increase macro def level
	ret	nz
	dec	(hl)
macros__VERROR_564552524f52:	ld	a,86		; on overflow, set error flag
	ld	(ERRFLG),a
	ret
;
;	Get MACRO dummy parameters or LOCAL variables
;
macros__GETPRM_47455450524d:	ld	bc,RECMAX	; ensure enough available memory
	call	MACCHK		;  (RECMAX is a bit more than enough here,
	jp	c,WERROR	;   but that will save time and some bytes)
	call	BACKUP
macros__GP0_475030:	call	ID		; get identifier
	ld	a,(IDLEN)
	or	a		; valid identifier?
	jr	nz,macros__GP1_475031		; yes -> branch
	call	OERROR		; no -> argument error
	jr	macros__GP2_475032
macros__GP1_475031:	ld	c,a
	ld	b,0
	ld	hl,IDBUF
	ld	de,(MACPTR)
	ld	a,(macros__LCLFLG_4c434c464c47)
	or	c		; set MSB of length if LOCAL variable name
	ld	(de),a		; store length
	inc	de
	ldir
	ld	(MACPTR),de
	ld	hl,macros__LCOUNT_4c434f554e54
	inc	(hl)		; increase LOCAL variable count
macros__GP2_475032:	call	GNC
	cp	44		; more params?
	jr	z,macros__GP0_475030		; loop if yes
	or	a		; end of line?
	ret	z		; return Z if yes
	jp	BACKUP		; else backup to scanned char and return
;
;	Store macro, called from the main thread while in macro def mode.
;
MSTORE:	ld	hl,(PTR1)
	push	hl		; save current PTR1
	call	ID		; get first identifier
	cp	58
	jr	z,macros__MST1_4d535431		; skip if label
	cp	38		; test for possible param substitution
	jr	nz,macros__MST0_4d535430
	ld	hl,(PTR1)
macros__MSKIP_4d534b4950:	ld	a,(hl)		; if yes, ignore everything
	or	a		;  up to the next delimiter
	jr	z,macros__MSKP1_4d534b5031
	cp	32
	jr	z,macros__MSKP1_4d534b5031
	cp	TAB
	jr	z,macros__MSKP1_4d534b5031
	inc	hl
	cp	58
	jr	z,macros__MSKP1_4d534b5031
	jr	macros__MSKIP_4d534b4950
macros__MSKP1_4d534b5031:	ld	(PTR1),hl
	jr	macros__MST2_4d535432
macros__MST0_4d535430:	call	FNDOPC		; lookup opcode
	jr	nc,macros__MST3_4d535433		; branch if found
	jr	macros__MST2_4d535432
macros__MST1_4d535431:	call	GNC		; skip over delimiter
macros__MST2_4d535432:	call	ID		; try second identifier
	call	FNDOPC		; lookup opcode
	jp	c,macros__MST8_4d535438		; branch if not found
macros__MST3_4d535433:	ld	e,(hl)
	inc	hl
	ld	d,(hl)
	inc	hl
	ld	a,(hl)
	cp	27		; class 27? (pseudo-ops)
	jp	nz,macros__MST8_4d535438		; branch if not
	ld	a,e
	cp	24		; MACRO/REPT/IRP/IRPC?
	jp	z,macros__MST7_4d535437		; branch if yes - nested macro definition
	cp	25		; ENDM?
	jr	z,macros__MST4_4d535434		; branch if yes
	cp	27		; LOCAL?
	jp	nz,macros__MST8_4d535438		; branch if not

	; LOCAL

	ld	a,(macros__MACTYP_4d4143545950)
	cp	macros__DOLLAR_MACRO_244d4143524f
	jp	nz,macros__MST8_4d535438		; only MACROs can have LOCALs

	ld	a,(MDFLVL)
	dec	a
	jp	nz,macros__MST8_4d535438		; don't process it if inside a nested macro

	pop	hl		; drop saved PTR1
	ld	hl,(MACPTR)
	dec	hl
	ld	a,(hl)
	inc	a		; test for 0FFh
	ret	nz		; too late, LOCAL not allowed here

	ld	a,80h
	ld	(macros__LCLFLG_4c434c464c47),a	; set LOCAL flag for GETPRM

	ld	(MACPTR),hl
	call	GNC		; get next character
	or	a		; end of line?
	jp	z,OERROR	; error if yes
	call	macros__GETPRM_47455450524d		; else get parameter list

	ld	hl,(MACPTR)
	ld	(hl),0FFh	; set new end of args
	inc	hl
	ld	(MACPTR),hl
	ret

macros__MST4_4d535434:	ld	hl,MDFLVL
	dec	(hl)		; decrement macro level
	jp	nz,macros__MST8_4d535438

	; ENDM

	ld	a,(MACLVL)
	or	a
	call	z,GBCOL		; if at safe level, call garbage collector

	pop	hl		; drop saved PTR1
	ld	hl,(MACPTR)
	ld	(hl),EOF	; set end of macro marker
	inc	hl
	ld	(MACPTR),hl

	ld	a,(macros__MACTYP_4d4143545950)	; check macro type
	cp	macros__DOLLAR_MACRO_244d4143524f
	jr	nz,macros__MST6_4d535436		; branch if REPT/IRP/IRPC - execute immediately

	; end MACRO definition

	ld	de,(SYMPTR)	; begin of macro build area
macros__MST5_4d535435:	ld	a,(de)
	inc	de
	inc	a		; 0FFh marks end of param list
	jr	nz,macros__MST5_4d535435		; find begin of macro body (use CPIR?)

	ld	hl,(MACPTR)
	push	hl
	or	a
	sbc	hl,de		; obtain length
	ld	c,l
	ld	b,h
	ld	de,(DSPTR)
	pop	hl
	push	bc
	dec	hl
	dec	de
	lddr			; copy to high memory

	ld	a,(macros__LCOUNT_4c434f554e54)
	ld	(de),a		; save number of LOCAL variables
	dec	de

	ld	hl,(SYMPTR)
	ld	a,(hl)		; get length
	ld	c,a
	ld	b,0
	inc	bc
	push	bc
	add	hl,bc
	dec	hl
	lddr			; copy name + len

	pop	hl
	pop	bc
	add	hl,bc
	inc	hl		; account for LOCAL variable count field

	ex	de,hl
	ld	(hl),d
	dec	hl
	ld	(hl),e		; set length
	dec	hl
	ld	(hl),STMDEF	; struct type = macro def
	ld	(DSPTR),hl
	ld	hl,(SYMPTR)
	ld	(hl),0		; restore end of symbol table marker
	ret

macros__MST6_4d535436:	; REPT/IRP/IRPC execution

	ld	de,(macros__MACBGN_4d414342474e)
	ld	hl,(MACPTR)
	push	hl
	or	a
	sbc	hl,de		; obtain length
	ld	c,l
	ld	b,h
	ld	de,(DSPTR)
	pop	hl
	push	bc
	dec	hl
	dec	de
	lddr			; copy to high memory

	pop	bc
	ex	de,hl
	xor	a
	ld	(hl),a		; clear text index
	dec	hl
	ld	(hl),a
	dec	hl
	ld	a,(CLEVEL)
	ld	(hl),a		; store current conditional level
	dec	hl
	ld	a,(macros__MACTYP_4d4143545950)
	ld	(hl),a		; set macro type
	dec	hl
	inc	bc
	inc	bc
	inc	bc
	inc	bc
	ld	(hl),b
	dec	hl
	ld	(hl),c		; set length
	dec	hl
	ld	(hl),STMEXP	; struct type = macro expansion
	ld	(DSPTR),hl
	ld	hl,(SYMPTR)
	ld	(hl),0		; restore end of symbol table marker
	ld	hl,MACLVL
	inc	(hl)		; start macro execution
	ret	nz
	dec	(hl)
	jp	macros__VERROR_564552524f52

macros__MST7_4d535437:	call	macros__INCDFL_494e4344464c
macros__MST8_4d535438:	ld	a,32
	ld	(ERRFLG),a
	pop	hl
	ld	(PTR1),hl	; restore old PTR1

	ld	bc,0
macros__MST9_4d535439:	ld	a,(hl)
	inc	hl
	inc	bc		; compute length, including trailing null
	or	a
	jr	nz,macros__MST9_4d535439

	call	MACCHK		; check for enough space
	jp	c,WERROR	; error if out of memory

	ld	hl,(PTR1)
	ld	de,(MACPTR)
	push	de
	ldir			; copy line to macro body
	ld	(MACPTR),de
	dec	hl		; point back to trailing null
	ex	(sp),hl
	ld	(PTR1),hl
	ld	a,(ERRFLG)	; save ERRFLG, as MSCAN may generate spurious
	push	af		;  errors when testing for valid identifiers
	call	macros__MSCAN_4d5343414e		; scan line and encode params
	pop	af
	ld	(ERRFLG),a	; restore original ERRFLG
	xor	a
	ld	(de),a		; end line with a null
	inc	de
	ld	(MACPTR),de
	pop	hl
	ld	(PTR1),hl	; restore old record pointer
	ret
;
;	MSCAN - Scan line for dummy parameters and local variables,
;	and replace them with one-byte codes.
;
;	Code for dummy parameter = 80h + param ordinal
;	Code for local variable  = C0h + label ordinal
;
macros__MSCAN_4d5343414e:	ld	e,l		; get dest address in DE
	ld	d,h		;  (will overwrite src contents)
macros__S0_5330:	ld	a,(hl)		; get char from line
	or	a
	ret	z		; if end of line, return
	cp	59
	jr	z,macros__S14_533134		; branch if start of comment
	cp	27H		;'
	jr	z,macros__S9_5339		; branch if start of quoted string
	cp	34		;  (inside a string any parameters
	jr	z,macros__S9_5339		;   must be preceded by an ampersand)
	cp	32
	jr	z,macros__S1_5331		; store blanks directly
	cp	TAB
	jr	z,macros__S1_5331
macros__S1A_533141:	call	macros__SUBST_5355425354		; test for parameter and substitute if found
	jr	macros__S0_5330		; loop

macros__S1_5331:	ld	(de),a		; store char
	inc	hl		; advance pointers
	inc	de
	jr	macros__S0_5330		; loop

macros__S9_5339:	; quoted string

	ld	(de),a		; store quote char
	inc	de
	ld	c,a
macros__S10_533130:	inc	hl
macros__S11_533131:	ld	a,(hl)		; get next char
	or	a
	ret	z		; if end of line, return 
	cp	c		; quote?
	jr	z,macros__S1_5331		; exit this loop if yes
	cp	38		; ampersand?
	jr	nz,macros__S12_533132		; branch if not
	push	bc
	call	macros__SUBST_5355425354		; else match parameter
	pop	bc
	jr	macros__S11_533131		; loop

macros__S12_533132:	ld	(de),a		; store char
	inc	de		; advance pointer
	jr	macros__S10_533130		;  and loop

macros__S14_533134:	; comment

	inc	hl
	cp	(hl)		; do not store comments that begin with
	ret	z		;  two semicolons
	dec	hl
macros__S15_533135:	ld	(de),a		; store comment, but do not perform any
	or	a		;  parameter substitutions
	ret	z
	inc	de
	inc	hl
	ld	a,(hl)
	jr	macros__S15_533135
;
;	SUBST - Test for dummy parameter or local variable name
;	and substitute with the corresponding value if found.
;
macros__SUBST_5355425354:	push	af
	cp	38		; ampersand?
	jr	nz,macros__S5A_533541
	inc	hl		; skip it if yes (but remember it)
macros__S5A_533541:	push	hl
	ld	(PTR1),hl	; remember start of possible identifier
	call	ID
	ld	a,(IDLEN)
	or	a		; valid identifier?
	jr	z,macros__S2_5332		; branch if not

	push	de
	ld	c,a		; C = identifier length
	ld	b,80h		; B = parameter code
	ld	hl,(macros__PARAMS_504152414d53)	; HL = dummy parameter list
macros__S5_5335:	ld	a,(hl)		; get dummy parameter length
	inc	a		; test for 0FFh
	jr	z,macros__S3_5333		; parameter not found, exit loop
	dec	a
	bit	7,a		; hi-bit set?
	jr	z,macros__S8_5338		; branch if not
	bit	6,b		; first time?
	jr	nz,macros__S8_5338		; branch if not
	ld	b,0C0h		; else make B = LOCAL label code
macros__S8_5338:	and	7Fh		; kill hi-bit
	cp	c
	jr	nz,macros__S4_5334		; not same length
	push	hl
	push	bc
	inc	hl
	ld	b,a
	ld	de,IDBUF
macros__S6_5336:	ld	a,(de)
	cp	(hl)		; compare strings (both already in uppercase)
	jr	nz,macros__S7_5337		; not same
	inc	hl
	inc	de
	djnz	macros__S6_5336
	pop	bc
	pop	hl		; matches
	pop	de
	ld	a,b
	ld	(de),a		; store parameter code
	inc	de
	pop	hl
	pop	af
	ld	hl,(PTR1)	; point past identifier
	ret

macros__S7_5337:	pop	bc
	pop	hl
	ld	a,(hl)
	and	7Fh		; get length
macros__S4_5334:	ld	e,a
	ld	d,0
	add	hl,de
	inc	hl		; point to next parameter
	inc	b
	jr	macros__S5_5335		; loop to match next

macros__S3_5333:	pop	de		; parameter not found, restore registers
	pop	hl
	pop	af
	cp	38		; first char was ampersand?
	jr	nz,macros__S3A_533341		; branch if not
	ld	(de),a		; else restore it
	inc	de
macros__S3A_533341:	ld	b,0
	ldir			; copy identifier name
macros__S3B_533342:	ld	a,(hl)
	call	G_VALID		;  and any other following VALID chars
	ret	c
	ld	(de),a
	inc	hl
	inc	de
	jr	macros__S3B_533342

macros__S2_5332:	pop	hl		; not an identifier, restore registers
	pop	af
	cp	38		; first char was ampersand?
	jr	nz,macros__S2A_533241		; branch if not
	ld	(de),a		; else restore it
	inc	de
macros__S2A_533241:	ld	a,(hl)		; copy char
	ld	(de),a
	inc	hl
	inc	de
	ret

;	SUBTTL	"MACRO processing"
;
;	EXPMAC - Expand MACRO.
;	Called with HL pointing to macro body in dynamic area
;	(e.g. as returned by FNDMAC).
;
;	Macro expansion structure as saved in high memory:
;
;	db	STMEXP		; type = MACRO expansion
;	dw	len		; length of the following block:
;	db	$MACRO		;  macro type
;	db	clevel		;  saved conditional level
;	dw	index		;  text index
;	dw	local		;  first/base number for LOCAL variables
;	dw	macptr		;  pointer to macro def
;	db	len,"arg1"	;  arg 1
;	db	len,"arg2"	;  arg 2
;	db	...		;
;	db	0FFh		;  end of args
;
EXPMAC:	ld	bc,6
	call	MCHECK
	jp	c,WERROR
	ld	a,(hl)		; get number of LOCAL variables
	inc	hl		; point to start of macro text
	push	hl
	ld	bc,(LCLNUM)	; get LOCAL base number into BC
	ld	l,a
	ld	h,0
	add	hl,bc
	ld	(LCLNUM),hl	; save number of next LOCAL variable
	pop	de
	ld	hl,(SYMPTR)
	ld	(macros__MACBGN_4d414342474e),hl
	ld	(hl),c		; store base number of LOCAL labels
	inc	hl
	ld	(hl),b
	inc	hl
	ld	(hl),e		; store pointer to macro def
	inc	hl
	ld	(hl),d
	inc	hl
	ld	(MACPTR),hl
	call	GNC
	or	a
	call	nz,macros__GETARG_474554415247	; get arguments
	ld	(hl),0FFh	; end of args
	inc	hl
	ld	(MACPTR),hl
	ld	a,macros__DOLLAR_MACRO_244d4143524f
	ld	(macros__MACTYP_4d4143545950),a
	jp	macros__MST6_4d535436		; exit via common code
;
;	Get comma-separated list of arguments
;
macros__GETARG_474554415247:	ld	bc,RECMAX	; ensure enough available memory
	call	MACCHK		;  (RECMAX is a bit more than enough here,
	jp	c,WERROR	;   but will save some bytes and time)
	call	BACKUP
macros__GT0_475430:	ld	de,(MACPTR)
	push	de
	inc	de		; placeholder for length
	call	GETSTR		; get next argument
	ex	de,hl
	ld	(MACPTR),hl
	pop	de
	push	af
	or	a
	sbc	hl,de
	dec	hl
	ld	a,l
	ld	(de),a		; store length
	pop	af
	jr	c,macros__GT1_475431
	call	GNC
	or	a
	jr	z,macros__GT1_475431
	cp	44
	jr	z,macros__GT0_475430
macros__GT1_475431:	ld	hl,(MACPTR)
	ret
;
;	FNDMAC - Find MACRO
;
FNDMAC:	ld	c,STMDEF	; record type = macro def
	call	FNDREC
macros__FNDM1_464e444d31:	ret	c		; not found
	push	hl
	inc	hl		; skip type
	inc	hl		;  and record length
	inc	hl
	ld	a,(IDLEN)
	cp	(hl)		; compare name length
	jr	nz,macros__FNDM3_464e444d33	; branch if not same
	inc	hl
	ld	b,a
	ld	de,IDBUF
macros__FNDM2_464e444d32:	ld	a,(de)
	cp	(hl)
	jr	nz,macros__FNDM3_464e444d33
	inc	hl
	inc	de
	djnz	macros__FNDM2_464e444d32
	pop	de		; found, HL now points past macro name
	ret			; return with CY clear
macros__FNDM3_464e444d33:	pop	hl
	ld	c,STMDEF
	call	FNDNXT
	jr	macros__FNDM1_464e444d31
;
;	Reading from MACRO/REPT/IRP/IRPC
;
GNRMAC:	ld	c,STMEXP
	call	FNDREC		; find top-level executing macro
	jr	nc,macros__GNR1_474e5231		; branch if found

	xor	a		; if not found (should not happen!)
	ld	(MACLVL),a	;  reset the macro execution level
	jp	GNR		;   and switch back to reading from file

macros__GNR1_474e5231:	inc	hl		; skip struct type
	inc	hl		;  and length fields
	inc	hl

	ld	a,(hl)		; get macro type
	inc	hl
	inc	hl		; skip over saved conditional level
	cp	macros__DOLLAR_MACRO_244d4143524f
	jr	z,macros__XMACRO_584d4143524f	; execute MACRO
	cp	macros__DOLLAR_REPT_2452455054
	jp	z,macros__XREPT_5852455054		; execute REPT
	cp	macros__DOLLAR_IRP_24495250
	jp	z,macros__XIRP_58495250		; execute IRP
	cp	macros__DOLLAR_IRPC_2449525043
	jp	z,macros__XIRPC_5849525043		; execute IRPC
	jp	OERROR		; should never happen
;
;	Read from MACRO and expand arguments
;
macros__XMACRO_584d4143524f:	push	hl		; save pointer
	ld	c,(hl)		; get char index
	inc	hl
	ld	b,(hl)
	inc	hl
	ld	e,(hl)		; get LOCAL base number
	inc	hl
	ld	d,(hl)
	ld	(macros__LBASE_4c42415345),de
	inc	hl
	ld	e,(hl)		; get pointer to macro definition
	inc	hl
	ld	d,(hl)
	inc	hl
	ld	(macros__ARGS_41524753),hl	; save pointer to arguments
	ex	de,hl
	add	hl,bc		; index into macro text
	ld	a,(hl)		; get char
	cp	EOF
	jp	z,macros__XEND_58454e44		; end of text = end of macro

	ld	de,REC
	ld	(PTR1),de
	ld	a,RECMAX-1
	ld	(macros__RCOUNT_52434f554e54),a
macros__XM1_584d31:	ld	a,(hl)		; get char from macro text
	inc	hl
	inc	bc		; advance index
	or	a		; test for coded dummy parameter
	jp	p,macros__XM3_584d33		; branch if not parameter
	push	hl		; else save text pointer
	push	bc
	ld	hl,(macros__ARGS_41524753)	; get start address of argument list
	sub	80h-1		; get param number
	cp	40h+1
	jr	nc,macros__XM8_584d38		; branch if local variable
	ld	b,a		; B = param number
macros__XM6_584d36:	ld	a,(hl)		; get length
	inc	a		; 0FFh marks end of arguments
	jr	z,macros__XM4_584d34		; branch if not found
	dec	a
	inc	hl		; point to string
	djnz	macros__XM5_584d35		; count until found
	or	a
	jr	z,macros__XM7_584d37		; if null argument
	ld	b,a
macros__XM2_584d32:	ld	a,(hl)
	call	macros__SAVREC_534156524543		; expand argument
	inc	hl
	djnz	macros__XM2_584d32
macros__XM7_584d37:	pop	bc
	pop	hl		; restore text pointers
	jr	macros__XM1_584d31		; continue with text

macros__XM5_584d35:	ld	e,a		; get length into DE
	ld	d,0
	add	hl,de		; point to next argument
	jr	macros__XM6_584d36		; loop

macros__XM8_584d38:	sub	40h+1		; get label ordinal
	ld	e,a
	ld	d,0
	ld	hl,(macros__LBASE_4c42415345)
	add	hl,de
	ex	de,hl
	push	de
	ld	a,63
	call	macros__SAVREC_534156524543		; create label of type "??nnnn"
	call	macros__SAVREC_534156524543
	pop	de
	ld	hl,(PTR1)
	ld	c,d
	call	macros__XM9_584d39
	ld	c,e
	call	macros__XM9_584d39
	ld	(PTR1),hl
	pop	bc
	pop	hl
	jr	macros__XM1_584d31

macros__XM9_584d39:	ld	a,(macros__RCOUNT_52434f554e54)
	sub	2
	ret	c
	ld	(macros__RCOUNT_52434f554e54),a
	ld	a,c
	jp	CNV2HX

macros__XM4_584d34:	pop	bc
	pop	hl		; not found, restore text pointers
	jr	macros__XM1_584d31		;  and loop (will expand as null string)

macros__XM3_584d33:	call	macros__SAVREC_534156524543		; save char in REC buffer
	or	a		; end of line?
	jr	nz,macros__XM1_584d31		; loop if not
	ld	hl,(PTR1)
	ld	(hl),a		; append null in case line was truncated
	ld	hl,REC
	ld	(PTR1),hl
	pop	hl
	ld	(hl),c		; update text index
	inc	hl
	ld	(hl),b
	ret

macros__SAVREC_534156524543:	push	hl
	ld	e,a
	ld	hl,macros__RCOUNT_52434f554e54
	ld	a,(hl)
	or	a		; limit reached?
	jr	z,macros__ST1_535431		; return if yes
	dec	a
	ld	(hl),a
	ld	hl,(PTR1)
	ld	(hl),e		; store char in buffer
	inc	hl
	ld	(PTR1),hl
macros__ST1_535431:	ld	a,e
	pop	hl
	ret
;
;	Read from REPT, no arguments to expand
;
macros__XREPT_5852455054:	push	hl
	ld	c,(hl)		; get char index
	inc	hl
	ld	b,(hl)
	inc	hl
	ld	e,(hl)		; get count
	inc	hl
	ld	d,(hl)
	ld	a,d
	or	e		; counter reached zero?
	jp	z,macros__XEND_58454e44		; if yes, end execution

	inc	hl
	add	hl,bc		; index into macro text
	ld	a,(hl)
	cp	EOF		; end of text?
	jr	z,macros__XR3_585233		; branch if yes, start next iteration

	ld	de,REC
macros__XR1_585231:	ld	a,(hl)		; no arg substitution for REPT
	inc	hl
	inc	bc
	ld	(de),a		; and so no need to check for REC buf overflow
	or	a
	jr	z,macros__XR2_585232
	inc	de
	jr	macros__XR1_585231

macros__XR2_585232:	pop	hl
	ld	(hl),c		; update text index
	inc	hl
	ld	(hl),b
	ret

macros__XR3_585233:	pop	hl		; next iteration
	push	hl
	xor	a
	ld	(hl),a		; reset text index
	inc	hl
	ld	(hl),a
	inc	hl
	ld	c,(hl)
	inc	hl
	ld	b,(hl)
	dec	bc		; decrement iteration counter
	ld	(hl),b
	dec	hl
	ld	(hl),c
	pop	hl
	jr	macros__XREPT_5852455054		; restart execution
;
;	Read from IRP, expand single argument
;
macros__XIRP_58495250:	push	hl
	ld	c,(hl)		; get text index
	inc	hl
	ld	b,(hl)
	inc	hl
	ld	a,(hl)		; get argument index
	inc	hl		; point to argument list
	inc	a
macros__XP1_585031:	ld	e,(hl)		; get arg length
	inc	e
	jp	z,macros__XEND_58454e44		; arg list exhausted
	dec	a
	jr	z,macros__XP2_585032
	ld	d,0
	add	hl,de		; point to next argument
	jr	macros__XP1_585031

macros__XP2_585032:	ld	(macros__ARGS_41524753),hl
macros__XP3_585033:	ld	a,(hl)
	inc	hl
	inc	a
	jr	nz,macros__XP3_585033		; find start of body text
	add	hl,bc		; index into macro text
	ld	a,(hl)		; get char
	cp	EOF		; end of text?
	jr	z,macros__XP7_585037		; branch if yes, start next iteration

	ld	de,REC
	ld	(PTR1),de
	ld	a,RECMAX-1
	ld	(macros__RCOUNT_52434f554e54),a
macros__XP4_585034:	ld	a,(hl)		; get char from macro text
	inc	hl
	inc	bc		; advance index
	or	a		; test for coded dummy parameter
	jp	p,macros__XP5_585035		; branch if not parameter
	push	hl
	push	bc
	ld	hl,(macros__ARGS_41524753)	; else expand parameter
	ld	a,(hl)
	inc	a
	jr	z,macros__XP6_585036		; if no arguments
	dec	a
	jr	z,macros__XP6_585036		; if null argument
	ld	b,a
	inc	hl
macros__XP9_585039:	ld	a,(hl)
	call	macros__SAVREC_534156524543		; expand argument
	inc	hl
	djnz	macros__XP9_585039
macros__XP6_585036:	pop	bc
	pop	hl
	jr	macros__XP4_585034
macros__XP5_585035:	call	macros__SAVREC_534156524543		; save char in REC buffer
	or	a		; end of line?
	jr	nz,macros__XP4_585034		; loop if not
	ld	hl,(PTR1)
	ld	(hl),a		; append null in case line was truncated
	ld	hl,REC
	ld	(PTR1),hl
	pop	hl
	ld	(hl),c		; update text index
	inc	hl
	ld	(hl),b
	ret

macros__XP7_585037:	pop	hl		; next iteration
	push	hl
	xor	a
	ld	(hl),a		; reset text index
	inc	hl
	ld	(hl),a
	inc	hl
	inc	(hl)		; advance arg index
	pop	hl
	jr	macros__XIRP_58495250		; restart execution
;
;	Read from IRPC, expand single argument
;
macros__XIRPC_5849525043:	push	hl		; save pointer
	ld	c,(hl)		; get text index
	inc	hl
	ld	b,(hl)
	inc	hl
	ld	a,(hl)		; get string index
	inc	hl
	cp	(hl)		; compare with string length
	jr	nc,macros__XEND_58454e44		; end if string exhausted

	push	hl
	inc	hl
	ld	e,a
	ld	d,0
	add	hl,de		; index into string
	ld	a,(hl)		; get string char
	ld	(macros__ARGS_41524753),a	; save it
	pop	hl
	ld	e,(hl)
	ld	d,0
	inc	hl
	add	hl,de		; skip string, point to begin of body text
	add	hl,bc		; index into macro text
	ld	a,(hl)		; get char
	cp	EOF		; end of text?
	jr	z,macros__XC4_584334		; branch if yes, start next iteration

	ld	de,REC
macros__XC1_584331:	ld	a,(hl)		; get char from macro text
	inc	hl
	inc	bc		; advance index
	or	a		; test for coded dummy parameter
	jp	p,macros__XC3_584333		; branch if not parameter
	ld	a,(macros__ARGS_41524753)	; else use string char
macros__XC3_584333:	ld	(de),a		; save char in REC buf (no need for ovfl check)
	or	a		; end of line?
	jr	z,macros__XC2_584332		; branch if yes
	inc	de
	jr	macros__XC1_584331		; else loop for more
macros__XC2_584332:	pop	hl
	ld	(hl),c		; update text index
	inc	hl
	ld	(hl),b
	ret

macros__XC4_584334:	pop	hl		; next iteration
	push	hl
	xor	a
	ld	(hl),a		; reset text index
	inc	hl
	ld	(hl),a
	inc	hl
	inc	(hl)		; advance string index
	pop	hl
	jr	macros__XIRPC_5849525043		; restart execution
;
;	End of MACRO/REPT/IRP/IRPC execution
;
macros__XEND_58454e44:	pop	hl
	dec	hl
	dec	hl
	dec	hl
	dec	hl
	dec	hl
	call	MFREE		; release storage
	ld	hl,MACLVL
	dec	(hl)		; decrease macro execution level
	call	z,GBCOL		; if zero, perform garbage collection
	jp	GNR		; switch input back to GNR

;	SUBTTL	"EXITM pseudo-operator"
;
;	EXITM
;
ENDMAC:	ld	c,STMEXP
	call	FNDREC		; find top-level executing macro
	jp	c,OERROR	; error if not found: EXITM without MACRO
	push	hl
	inc	hl
	inc	hl
	inc	hl
	inc	hl
	ld	a,(hl)		; get saved conditional level
	ld	(CLEVEL),a
	ld	hl,CNDSTK
	ld	e,a
	ld	d,0
	sbc	hl,de		; note CY is still clear
	ld	(CONDSP),hl	; restore conditional stack pointer
	pop	hl
	call	MFREE		; release storage
	ld	hl,MACLVL
	dec	(hl)		; decrement macro execution level
	call	z,GBCOL
	ret

;	SUBTTL	"REPT pseudo-operator"
;
;	REPT structure as saved in high memory:
;
;	db	STMEXP		; type = MACRO expansion
;	dw	len		; length of following block:
;	db	$REPT		;  macro type
;	db	clevel		;  saved conditional level
;	dw	index		;  text index
;	dw	count		;  REPT argument
;	db	"body line 1",0	;  macro
;	db	"body line 2",0	;   body
;	db	...		;
;	db	EOF		;  end of macro
;
DFREPT:	ld	bc,2
	call	MCHECK
	jp	c,WERROR
	call	EVALNEW		; get argument
	ld	a,(EVMODE)
	or	a
	jr	z,macros__DFR1_44465231
	call	RELERR		; can't be reloc
	ld	de,0		; null counter to prevent execution
macros__DFR1_44465231:	ex	de,hl
	ld	hl,(SYMPTR)
	ld	(macros__PARAMS_504152414d53),hl
	ld	(hl),0FFh	; no parameters
	inc	hl
	ld	(macros__MACBGN_4d414342474e),hl
	ld	(hl),e		; store counter value
	inc	hl
	ld	(hl),d
	inc	hl
	ld	(MACPTR),hl	; init macro def pointer

	ld	a,macros__DOLLAR_REPT_2452455054
	ld	(macros__MACTYP_4d4143545950),a
	jp	macros__INCDFL_494e4344464c		; increase macro def level

;	SUBTTL	"IRP pseudo-operator"

;	IRP structure as saved in high memory:
;
;	db	STMEXP		; type = MACRO expansion
;	dw	len		; length of the following block:
;	db	$IRP		;  macro type
;	db	clevel		;  saved conditional level
;	dw	index		;  text index
;	db	argidx		;  argument index
;	db	len,"arg1"	;  IRP argument 1
;	db	len,"arg2"	;  IRP argument 2
;	db	...		;
;	db	0FFh		;  end of argument list
;	db	"body line 1",0	;  macro
;	db	"body line 2",0	;   body
;	db	...		;
;	db	EOF		;  end of macro
;
DFIRP:	ld	bc,RECMAX	; hopefully enough - if there are a lot
	call	MCHECK		;  of "%vars" then argument list can
	jp	c,WERROR	;   quickly grow in size!!!
	ld	hl,(SYMPTR)
	ld	(MACPTR),hl
	ld	(macros__PARAMS_504152414d53),hl
	call	ID
	ld	a,(IDLEN)
	or	a		; valid identifier?
	jr	nz,macros__DP1_445031		; yes -> branch
	call	OERROR		; no -> argument error
	ld	de,(MACPTR)
	jr	macros__DP2_445032
macros__DP1_445031:	ld	c,a
	ld	b,0
	ld	hl,IDBUF
	ld	de,(MACPTR)
	ld	(de),a		; store length
	inc	de
	ldir
macros__DP2_445032:	ld	a,0FFh
	ld	(de),a		; 0FFh marks end of params
	inc	de
	ld	(macros__MACBGN_4d414342474e),de	; set start address of body
	inc	a
	ld	(de),a		; arg index
	inc	de
	ld	(MACPTR),de
	call	GNC
	cp	44
	jp	nz,OERROR	; comma must follow
	call	GNC
	cp	60		; then 60
	jp	nz,OERROR
macros__DP3_445033:	ld	de,(MACPTR)
	push	de
	inc	de		; length placeholder
	call	GETSTR
	ex	de,hl
	ld	(MACPTR),hl
	pop	de
	push	af
	or	a
	sbc	hl,de
	dec	hl
	ld	a,l
	ld	(de),a		; store length
	pop	af
	jr	c,macros__DP4_445034		; argument error, stop scanning?
	call	GNC
	or	a
	jr	z,macros__DP4_445034		; argument error (missing 62) and exit loop
	cp	62
	jr	z,macros__DP5_445035		; success, exit loop
	cp	44
	jr	z,macros__DP3_445033
	call	BACKUP
	jr	macros__DP3_445033
macros__DP4_445034:	call	OERROR
macros__DP5_445035:	ld	hl,(MACPTR)
	ld	(hl),0FFh	; end of argument list
	inc	hl
	ld	(MACPTR),hl
	ld	a,macros__DOLLAR_IRP_24495250
	ld	(macros__MACTYP_4d4143545950),a
	jp	macros__INCDFL_494e4344464c		; increase macro def level
;
;	Skip blanks and get a single argument string until a comma or
;	another blank char is found. Angle brackets and/or quotes can
;	be used to delimit a substring containing spaces or commas.
;
GETSTR:	ld	c,0		; bracket nesting count
	call	GNC
	or	a
	ret	z
	ld	hl,(PTR1)
	dec	hl
macros__GS0_475330:	ld	a,(hl)		; since GNC converts char to uppercase
	inc	hl
	or	a
	jr	z,macros__GS9_475339
	cp	32
	jr	z,macros__GS6_475336		; delimiters are spaces,
	cp	TAB
	jr	z,macros__GS6_475336		;  tabs
	cp	44
	jr	z,macros__GS6_475336		;   commas
	cp	59
	jr	z,macros__GS6_475336		;    and semicolons
	cp	60
	jr	z,macros__GS1_475331		; opening bracket starts a substring
	cp	62
	jr	z,macros__GS2_475332
	cp	37		; percent sign followed by a var name or expr
	jr	z,macros__GS5_475335		;  expands to a numeric value
	cp	33
	jr	nz,macros__GS7_475337		; exclamation mark means escape char
	ld	a,(hl)
	inc	hl
	or	a
	scf
	jr	z,macros__GS8_475338
macros__GS7_475337:	ld	(de),a		; store char
	inc	de
	cp	27H		;'
	jr	z,macros__GS3_475333
	cp	34
	jr	nz,macros__GS0_475330
macros__GS3_475333:	ld	b,a		; get quote char into B
macros__GS4_475334:	ld	a,(hl)
	inc	hl
	or	a
	scf
	jr	z,macros__GS8_475338		; missing closing quote
	ld	(de),a
	inc	de
	cp	b
	jr	nz,macros__GS4_475334		; loop until closing quote found
	jr	macros__GS0_475330

macros__GS1_475331:	inc	c
	dec	c		; first opening bracket?
	jr	nz,macros__GS11_47533131	
	inc	c		; yes: increment nesting level
	jr	macros__GS0_475330		;  and remove the bracket
macros__GS11_47533131:	inc	c		; no: increment nesting level
	jr	macros__GS7_475337		;  but keep the bracket

macros__GS2_475332:	inc	c		; check bracket nesting
	dec	c		;  error if zero
;;	scf			;; do not tag as error here (caller will)
	jr	z,macros__GS8_475338		; 62 without 60
	dec	c		; decrement nesting level
	jr	nz,macros__GS7_475337		;  keep the bracket if not zero
	inc	hl		;   else remove the bracket
	or	a		;    and finish
	jr	macros__GS8_475338

macros__GS6_475336:	inc	c
	dec	c		; store delimiters
	jr	nz,macros__GS7_475337		;  if inside substring
macros__GS8_475338:	dec	hl
	ld	(PTR1),hl
	ld	a,0
	ld	(de),a
	ret

macros__GS9_475339:	inc	c		; end of arg string,
	dec	c		;  check for balanced brackets
	jr	z,macros__GS8_475338
	scf			; missing 62
	jr	macros__GS8_475338

macros__GS5_475335:	; expand %expr

	push	bc
	push	de
	ld	(PTR1),hl
	call	EVALNEW		; evaluate expression
	ld	a,(EVMODE)	; get mode
	and	0C0h+EXTSYM
	jr	z,macros__GS51_47533531
	call	RELERR		; value must be Absolute
	and	EXTSYM
	jr	z,macros__GS51_47533531
	ld	hl,0		; value is 0 for External
macros__GS51_47533531:	pop	de
	call	CVTNUM		; convert to string
	ld	hl,(PTR1)
	pop	bc
	jp	macros__GS0_475330
;
;	Convert value in HL to ASCII string using the current base.
;	Store the result at (DE).
;
CVTNUM:	push	de
	ld	de,(RADIX)
	ld	bc,macros__NUMBUF_4e554d425546
	ld	a,0FFh		; end marker
	ld	(bc),a
	inc	bc
macros__CN1_434e31:	push	bc
	xor	a
	ld	b,16		; HL=HL/E, remainder in A
macros__DLOOP_444c4f4f50:	add	hl,hl
	rla
	cp	e
	jr	c,macros__DNEXT_444e455854
	sub	e
	inc	l
macros__DNEXT_444e455854:	djnz	macros__DLOOP_444c4f4f50
	pop	bc
	ld	(bc),a		; save remainder
	inc	bc
	ld	a,h
	or	l		; result 0?
	jr	nz,macros__CN1_434e31		; loop if not
	pop	de
macros__CN2_434e32:	dec	bc
	ld	a,(bc)		; check digit
	cp	0FFh		; 0FFh is flag for no more
	ret	z		; if so, return
	add	a,90h		; else convert to ASCII
	daa
	adc	a,40h
	daa
	ld	(de),a		; store digit
	inc	de
	jr	macros__CN2_434e32		; go back for more

;	SUBTTL	"IRPC pseudo-operator"

;	IRPC structure as saved in high memory:
;
;	db	STMEXP		; type = MACRO expansion
;	dw	len		; length of the following block:
;	db	$IRPC		;  macro type
;	db	clevel		;  saved conditional level
;	dw	index		;  text index
;	db	stridx		;  string index
;	db	len,"string"	;  IRPC argument string
;	db	"body line 1",0	;  macro
;	db	"body line 2",0	;   body
;	db	EOF		;  end of macro
;
DFIRPC:	ld	bc,RECMAX
	call	MCHECK
	jp	c,WERROR
	ld	hl,(SYMPTR)
	ld	(MACPTR),hl	; save macro build pointer
	ld	(macros__PARAMS_504152414d53),hl
	call	ID		; get dummy parameter
	ld	a,(IDLEN)
	or	a		; valid identifier?
	jr	nz,macros__DC1_444331		; yes -> branch
	call	OERROR		; no -> argument error
	ld	de,(MACPTR)
	jr	macros__DC2_444332
macros__DC1_444331:	ld	c,a
	ld	b,0
	ld	hl,IDBUF
	ld	de,(MACPTR)
	ld	(de),a		; store length
	inc	de
	ldir
macros__DC2_444332:	ld	a,0FFh
	ld	(de),a		; 0FFh marks end of params
	inc	de
	ld	(macros__MACBGN_4d414342474e),de	; set start address of body
	inc	a
	ld	(de),a		; string index
	inc	de
	ld	(MACPTR),de
	call	GNC
	cp	44
	jp	nz,OERROR	; comma must follow
	ld	de,(MACPTR)
	push	de		; remember address of length field
	inc	de
	call	GNC
	ld	hl,(PTR1)
	dec	hl		; reload the original first char
	ld	a,(hl)		;  as GNC converted it to uppercase
	inc	hl
	cp	60
	ld	bc,1		; B = length, C = bracket nesting level
	jr	z,macros__DC5_444335
	dec	c
macros__DC3_444333:	ld	(de),a
	inc	b
	inc	de
	ld	a,(hl)
	or	a
	jr	z,macros__DC4_444334
	cp	32
	jr	z,macros__DC4_444334
	cp	TAB
	jr	z,macros__DC4_444334
	cp	44
	jr	z,macros__DC4_444334
	cp	59
	jr	z,macros__DC4_444334
	inc	hl
	jr	macros__DC3_444333
macros__DC4_444334:	ld	(PTR1),hl
	ld	(MACPTR),de
	pop	hl		; pop address of length field
	ld	(hl),b		; save length of string
	ld	a,macros__DOLLAR_IRPC_2449525043
	ld	(macros__MACTYP_4d4143545950),a
	jp	macros__INCDFL_494e4344464c		; increase macro def level

macros__DC5_444335:	ld	a,(hl)
	or	a
	jr	z,macros__DC8_444338
	inc	hl
	cp	62
	jr	z,macros__DC7_444337
	cp	60
	jr	nz,macros__DC6_444336
	inc	c
macros__DC6_444336:	ld	(de),a
	inc	b
	inc	de
	jr	macros__DC5_444335
macros__DC7_444337:	dec	c
	jr	nz,macros__DC6_444336
	jr	macros__DC4_444334
macros__DC8_444338:	call	ERRQ		; missing closing 62
	jr	macros__DC4_444334

;**********************************************************************;
;                                                                      ;
;   This file is part of ZSM4, a Z80/Z180/Z280 relocatable macro-      ;
;   assembler written in Z80 assembly.                                 ;
;   Copyright (C) 2017-2020, Hector Peraza.                            ;
;   Modified by Ladislau Szilagyi ( dec 2021 - jan 2022 )              ;
;								       ;
;   This program is free software; you can redistribute it and/or      ;
;   modify it under the terms of the GNU General Public License as     ;
;   published by the Free Software Foundation; either version 2 of     ;
;   the License, or (at your option) any later version.                ;
;                                                                      ;
;   This program is distributed in the hope that it will be useful,    ;
;   but WITHOUT ANY WARRANTY; without even the implied warranty of     ;
;   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the      ;
;   GNU General Public License for more details.                       ;
;                                                                      ;
;   You should have received a copy of the GNU General Public License  ;
;   along with this program; if not, write to the Free Software        ;
;   Foundation, Inc., 675 Mass Ave, Cambridge, MA 02139, USA.          ;
;                                                                      ;
;**********************************************************************;
;	TITLE	Z80AS Macro-Assembler
;	SUBTTL	Symbol table routines


;public
;extern


;-----------------------------------------------------------------------
;
;	Each symbol table entry is of varying length.
;
;	The first byte contains the length in the lower 5 bits
;	and flags in the upper 3 bits.
;
; Symbol modes (bit masks)
;
;DSGSYM	equ	080h		; symbol in data segment
;CSGSYM	equ	040h		; symbol in code segment
;BSGSYM	equ	0C0h		; symbol in bss segment
;GBLSYM	equ	020h		; global symbol
;EXTSYM	equ	010h		; external reference (global not in local source)
;UNDEF	equ	001h		; undefined symbol
;
;	This limits the max length of an identifier to 32 bytes.
;
;	Following the flag/length byte is the name which may be from
;	1 to IDMAX bytes in length.
;
;	Following the name are 2 bytes of value (lo,hi) 
;	and 1 byte of address mode
;
;	The table is scanned sequentially and is ended by a 00 byte.
;
;-----------------------------------------------------------------------
;
;	NUMfb - accept also ID as string of decimal digits, 
;	up to 5 digits, followed by 102 or 98
;
;	A = first digit
;
;	if valid string, 
;		returns CARRY=0, symbol length in IDLEN
;	else
;		returns CARRY=1
;
NUMfb:
	push	hl
	push	de
	push	bc		; save regs
	ld	de,IDBUF
	ld	b,5		; only 5 digits accepted
				; all next chars must be also decimal digits
				; ended with 102 or 98
	ld	hl,(PTR1)
	jr	symbols__store_73746f7265
symbols__loopd_6c6f6f7064:	ld	a,(hl)
	inc	hl
	cp	102
	jr	z,symbols__valid_76616c6964
	cp	98
	jr	z,symbols__valid_76616c6964
	call	ISDIG
	jr	c,symbols__notvalid_6e6f7476616c6964
symbols__store_73746f7265:	ld	(de),a		; store char
	inc	de
	djnz	symbols__loopd_6c6f6f7064
	ld	a,(hl)
	inc	hl
	cp	102
	jr	z,symbols__valid_76616c6964
	cp	98
	jr	nz,symbols__notvalid_6e6f7476616c6964
symbols__valid_76616c6964:	
	ld	c,a		;save final char
	ld	a,(hl)		;check next char
	call	UCASE
	call	symbols__IsHexa_497348657861		;if a hexa char or digit, may be a hex number
	jr	nc,symbols__notvalid_6e6f7476616c6964
	call	ISDIG
	jr	nc,symbols__notvalid_6e6f7476616c6964
	cp	72		;if h or H, may be a hex number
	jr	z,symbols__notvalid_6e6f7476616c6964
	ld	(PTR1),hl
	ld	a,5
	sub	b		;CARRY=0
	ld	(IDLEN),a
				;check now the reference type
	ld	a,c
	cp	102
	jr	nz,symbols__back_6261636b
				;forw ref
	call	symbols__CalcValue_43616c6356616c7565	;DE=temp symbol value
	call	symbols__SearchTempSym_53656172636854656d7053796d
	call	c,symbols__AddTempSym_41646454656d7053796d
	jr	c,symbols__notvalid_6e6f7476616c6964	;if table full, abandon
	ld	c,(hl)		;suffix
	call	symbols__AdjustSymbol_41646a75737453796d626f6c	;add suffix to IDBUF, increment IDLEN
	jr	symbols__doneref_646f6e65726566
symbols__back_6261636b:				
				;back ref
	call	symbols__CalcValue_43616c6356616c7565	;DE=temp symbol value
	call	symbols__SearchTempSym_53656172636854656d7053796d
	jr	c,symbols__notvalid_6e6f7476616c6964	;back ref not found == not valid
	ld	c,(hl)		;suffix
	dec	c		;-1
	call	symbols__AdjustSymbol_41646a75737453796d626f6c	;add suffix-1 to IDBUF, increment IDLEN
symbols__doneref_646f6e65726566:
	or	a		;CARRY=0
	pop	bc
	pop	de
	pop	hl
	ret
symbols__notvalid_6e6f7476616c6964:			; string of decimal digits not found, 
	scf			;CARRY=1
	pop	bc		;restore regs
	pop	de
	pop	hl
	ret
;
;	ID_OR_NUMBER - accept also strings of decimal digits, 
;	up to 2 digits, followed by 58
;
;	returns delimiter char (58) in A, , symbol length in IDLEN
;
ID_OR_NUMBER:
	push	hl
	push	de
	push	bc		; save regs
	ld	de,IDBUF
	ld	b,5		; only 5 digits accepted
	call	GNC		; skip blanks, get char, do NOT convert to uppercase
	push	af		; char on stack
	call	ISDIG		; first char is a decimal digit?
	jr	c,symbols__IDN5_49444e35
				; if yes, all next chars must be also decimal digits
				; ended with 58
	ld	hl,(PTR1)
	jr	symbols__IDN3_49444e33
symbols__IDN2_49444e32:	ld	a,(hl)
	inc	hl
	cp	58
	jr	z,symbols__IDN4_49444e34
	call	ISDIG
	jr	c,symbols__IDN5_49444e35
symbols__IDN3_49444e33:	ld	(de),a		; store char
	inc	de
	djnz	symbols__IDN2_49444e32
	ld	a,(hl)
	inc	hl
	cp	58
	jr	nz,symbols__IDN5_49444e35
symbols__IDN4_49444e34:	dec	hl
	ld	(PTR1),hl
	pop	hl		; drop char from stack
	ld	a,5
	sub	b
	ld	(IDLEN),a
				;now we have IDBUF=n or nn, IDLEN set
	call	symbols__CalcValue_43616c6356616c7565	;DE=temp symbol value
	call	symbols__SearchTempSym_53656172636854656d7053796d
	call	c,symbols__AddTempSym_41646454656d7053796d
	jr	c,symbols__IDN5_49444e35		;if table full, abandon
	ld	c,(hl)		;suffix
	push	hl
	call	symbols__AdjustSymbol_41646a75737453796d626f6c	;add suffix to IDBUF, increment IDLEN
	pop	hl
	inc	(hl)		;increment suffix
	ld	a,58
	pop	bc
	pop	de
	pop	hl
	ret
symbols__IDN5_49444e35:				; string of decimal digits not found, 
				; continue as for a normal ID
	pop	af
	ld	de,IDBUF
	ld	b,IDMAX
	jr	symbols__ID1_494431
;
;	ID - Collect ID and place in IDBUF
;	Returns delimiter character in A, symbol length in IDLEN
;
ID:	push	hl
	push	de
	push	bc		; save regs
	ld	de,IDBUF
	ld	b,IDMAX
	call	GNC		; skip blanks, get char, do NOT convert to uppercase
symbols__ID1_494431:
	cp	42		; accept * as first char (for *include ...)
	jr	z,symbols__ID1__4944315f
	call	VALID1
	jr	c,symbols__LERROR_4c4552524f52	; error if not a valid starting char
symbols__ID1__4944315f:
	ld	hl,(PTR1)
	jr	symbols__ID3_494433
;
symbols__ID2_494432:	ld	a,(hl)
;	call	UCASE		; do NOT convert to uppercase
	call	G_VALID
	jr	c,symbols__ID4_494434
	inc	hl
symbols__ID3_494433:	ld	(de),a
	inc	de
	djnz	symbols__ID2_494432
symbols__ID7_494437:	ld	a,(hl)
;	call	UCASE		; do NOT convert to uppercase
	call	G_VALID
	jr	c,symbols__ID4_494434
	inc	hl
	jr	symbols__ID7_494437
;
symbols__ID4_494434:	ld	(PTR1),hl
symbols__ID6_494436:	cp	59
	jr	nz,symbols__ID9_494439
symbols__ID8_494438:	xor	a
symbols__ID9_494439:	ld	c,a
	ld	a,IDMAX
	sub	b
	ld	(IDLEN),a	; store symbol length
	ld	a,c
	pop	bc
	pop	de
	pop	hl
	ret
;
symbols__LERROR_4c4552524f52:	ld	a,76
	ld	(ERRFLG),a
	jr	symbols__ID8_494438
;
G_VALID:	call	ISDIG
	ret	nc
VALID1:	call	ISLETR
	ret	nc
	cp	95
	ret	z
	cp	36
	ret	z
	cp	63
	ret	z
;	cp	46
;	ret	z
	cp	64
	ret	z
	scf
	ret
;
ISDIG:	cp	48
	ret	c
	cp	57+1
	ccf
	ret
;
ISLETR:	cp	65		; accept uppercase
	ret	c
	cp	90+1
	jr	c,symbols__ISUP_49535550
	cp	97		; ...and lowercase
	ret	c
	cp	122+1
symbols__ISUP_49535550:	ccf
	ret
;
;	returns CARRY=1 : is not hexa digit
;		      0 : is a hexa digit (A-F)
symbols__IsHexa_497348657861:
	cp	65
	ret	c
	cp	71
	ccf
	ret
;
;	ADDSYM - Add symbol to symbol table, if not already there
;
;	Upon entry, IDBUF contains the symbol name and IDLEN its length.
;
;	On return, HL and SYMADR point to value low byte in new entry for
;	possible further update, and IDADR is set to the address of the
;	length+flags field.
;
;	Z=1 if symbol already there, Z=0 otherwise.
;
;	Initial flags field is cleared.
;	Initial value is set to (VAL) and mode to (SYMMOD).
;
ADDSYM:	xor	a
	ld	(NEWSYM),a
	ld	de,(SYMTBL)	; no conflict with reg names
	ld	c,3		; value (2 bytes) + address mode (1 byte)
	call	SYMLUK		; lookup symbol
	ld	(SYMADR),hl	; save address for EQU
	ld	(IDADR),de
	ret	nc		; return if already there, else continue below !!!
;
;	SYMENT - Enter a symbol into the symbol table
;	Upon entry IDBUF is assumed to contain the name of the symbol
;	to enter, name length in IDLEN.
;
;	Entry format:	flags/length          (flags = 3 bits, length = 5 bits)
;			n a m e ...           (up to 31 bytes)
;			value                 (2 bytes)
;			address mode          (1 byte)
;
;	On return HL points to value low byte in new entry for possible
;	further update (used by EQU pseudo operator)
;
symbols__SYMENT_53594d454e54:	ld	bc,IDMAX+4+1	; max entry length + end marker
	call	MCHECK		; check for available memory
	jr	nc,symbols__SYMEN1_53594d454e31	; jump if enough
WERROR:	ld	a,87
	ld	(ERRFLG),a
	ret
;
symbols__SYMEN1_53594d454e31:	ld	a,(IDLEN)
	or	a
	jr	nz,symbols__SYMEN2_53594d454e32
	ld	a,76
	ld	(ERRFLG),a
	scf
	ret			; else label error
;
symbols__SYMEN2_53594d454e32:	ld	hl,(SYMPTR)
	ld	(IDADR),hl	; HL = dest ptr
	ld	c,a
	ld	b,0
	ld	(hl),a		; set up length, clear flags
	inc	hl
	ex	de,hl		; DE = dst
	ld	hl,IDBUF	; HL = src
	ldir			; copy name
	ld	hl,(VAL)
	ex	de,hl		; switch registers
	push	hl
	ld	(hl),e		; set value
	inc	hl
	ld	(hl),d
	inc	hl
	ld	a,(SYMMOD)
	ld	(hl),a		; set mode
;	inc	hl
;	ld	de,(CMNPTR)
;	ld	(hl),e
;	inc	hl
;	ld	(hl),d
	inc	hl
	ld	(SYMPTR),hl
	ld	(hl),0		; set up new pointer and new end marker
	pop	hl
	ld	(SYMADR),hl	; save address for EQU
	or	0FFh		; set Z=0
	ld	(NEWSYM),a
	ret
;
;	SYMLUK - Look up symbols in table
;
;	On entry, DE points to table to search and C contains data field
;	length. Symbol name in IDBUF and length in IDLEN.
;
;	On return, CY set means symbol not found.
;	Else DE points to start of table entry and HL to value low byte
;	in table entry.
;
SYMLUK:	ld	a,(IDLEN)
	ld	b,a
	inc	c		; include flags+length field
symbols__SYML1_53594d4c31:	ld	a,(de)
	or	a
	scf
	ret	z		; return if end of table
	and	1Fh		; get length of symbol
	cp	b
	jr	nz,symbols__SYML4_53594d4c34
	push	de
	push	bc
	inc	de		; skip length
	ld	hl,IDBUF
symbols__SYML2_53594d4c32:	ld	a,(de)
	cp	(hl)
	jr	nz,symbols__SYML3_53594d4c33
	inc	hl
	inc	de
	djnz	symbols__SYML2_53594d4c32
symbols__SYML3_53594d4c33:	pop	bc
	pop	de
	jr	z,symbols__SYML5_53594d4c35		; branch if match
	ld	a,b
symbols__SYML4_53594d4c34:	add	a,c		; get full entry length
	ld	l,a
	ld	h,0
	add	hl,de
	ex	de,hl
	jr	symbols__SYML1_53594d4c31		; advance pointer and continue to loop
;
symbols__SYML5_53594d4c35:	ld	a,(de)
	ld	b,a
	and	0E0h
	ld	(EVFLGS),a	; save flags for main processor
	ld	a,b
	and	1Fh
	ld	l,a
	ld	h,0
	add	hl,de
	inc	hl
	xor	a
	ret			; point to value low and exit
;
;	AdjustLabels - decrement the value of all labels 
;			that belong to the current segment (CURSEG)
;			and whose value is > (PC)
AdjustLabels:
	ld	hl,(SYMTBL)
symbols__adjloop_61646a6c6f6f70:ld	a,(hl)		;(type & len) or EOL
	inc	hl
	or	a		;if EOL
	ret	z		;return
	ld	c,a		;save-it C
	and	1FH		;A=len
	ld	d,0
	ld	e,a
	add	hl,de		;HL=pointer to value
	ld	a,c
	and	0E0H		;check type
	jr	nz,symbols__notlabel_6e6f746c6162656c
				;it's a label
	ld	e,(hl)
	inc	hl
	ld	d,(hl)		;DE=value
	inc	hl
	ld	a,(hl)		;mode
	inc	hl
	and	SEGMASK
	ld	c,a		;C=label's segment
	ld	a,(CURSEG)
	cp	c		;same as current seg?
	jr	nz,symbols__adjloop_61646a6c6f6f70
				;yes
	ex	de,hl		;DE=pointer in symbols table, HL=value,CARRY=0
	push	hl		;value on stack
	ld	bc,(PC)
	scf			;CARRY=1
	sbc	hl,bc		;val >= PC+1 ?
	pop	hl		;HL=value
	ex	de,hl		;DE=value, HL=pointer in symbols table
	jr	c,symbols__adjloop_61646a6c6f6f70
				;yes
	dec	de		;decrement value
	dec	hl
	dec	hl
	ld	(hl),d		;store-it
	dec	hl
	ld	(hl),e
symbols__notlabel_6e6f746c6162656c:
	inc	hl
	inc	hl
	inc	hl
	jr	symbols__adjloop_61646a6c6f6f70
;
;	Search opcode table using a binary search
;
FNDOPC:				
	call	IDTOUP		;first convert string to uppercase
	ld	a,(IDLEN)
	sub	2
	ret	c
	cp	8+1-2
	ccf
	ret	c
	ld	c,a
	ld	b,0
	ld	hl,OPLEN
	add	hl,bc
	ex	de,hl
	ld	hl,OPCODES
	add	hl,bc
	add	hl,bc
	add	a,4+2
	ld	c,a		; save item size
	ld	a,(hl)
	inc	hl
	ld	h,(hl)
	ld	l,a		; get table base address into HL
	ld	a,(de)
	ld	b,a		; get number of table items into B
	ld	d,c		; get item size into D

	; binary search

	ld	e,0FFh		; mark M <> old M
	ld	c,0		; lower bound = 0
symbols__BNEXT_424e455854:	ld	a,b
	add	a,c
	rra			; middle point = (upper+lower)/2
	cp	e		; same as last time?
	scf
	ret	z		; return error - not found

	ld	e,a		; new middle value
	push	hl		; table base addr
	push	de
	push	bc
	ld	b,d		; get item size into B and C
	ld	c,b		;  for loop counting below

	ld	d,0		; DE = middle point
symbols__BADD_42414444:	add	hl,de		; index into table (HL += DE times B)
	djnz	symbols__BADD_42414444		; count and loop

	push	hl
	inc	hl		; address of byte to compare
	ld	de,IDBUF
	ld	a,c
	sub	4
	ld	b,a		; B = string length
symbols__BCMP_42434d50:	ld	a,(de)
	cp	(hl)
	inc	de
	inc	hl
	jr	nz,symbols__DIFF_44494646		; branch if no match
	djnz	symbols__BCMP_42434d50
	pop	hl		; match found
	pop	bc
	pop	de
	pop	bc
	ld	a,e		; return index in A
	ex	de,hl
	jp	symbols__SYML5_53594d4c35

symbols__DIFF_44494646:	pop	hl
	pop	bc		; restore bounds
	pop	de		; restore item size and middle point
	pop	hl		; restore table base address
	jr	c,symbols__LOWER_4c4f574552		; IDBUF is lower
	ld	c,e		; lower = middle
	jr	symbols__BNEXT_424e455854		; IDBUF is higher

symbols__LOWER_4c4f574552:	ld	b,e		; upper = middle
	jr	symbols__BNEXT_424e455854		; IDBUF is lower
;
;	Convert ID to uppercase
;
IDTOUP:	ld	hl,IDBUF
	ld	a,(IDLEN)
	or	a
	ret	z
	ld	b,a
symbols__TOUP_544f5550:	ld	a,(hl)
	call	UCASE
	ld	(hl),a
	inc	hl
	djnz	symbols__TOUP_544f5550	
	ret
;
;	Search a temporary symbol
;	DE = symbol value to be found
;	returns CARRY = 0 : HL = symbol sufix pointer
;		CARRY = 1 : not found, HL=pointer to EOL
;	HL,BC affected
;
symbols__SearchTempSym_53656172636854656d7053796d:
	ld	bc,(TempCnt)
	ld	a,b
	or	c		;empty?
	scf
	ret	z		;yes, return CARRY=1
	ld	hl,symbols__TempSym_54656d7053796d
				;BC=counter
symbols__sloop_736c6f6f70:	ld	a,(hl)		;low
	inc	hl
	cp	e
	jr	nz,symbols__nexts_6e65787473
	ld	a,(hl)		;high
	inc	hl
	cp	d
	ret	z		;CARRY=0
	jr	symbols__nextss_6e6578747373		
symbols__nexts_6e65787473:	inc	hl
symbols__nextss_6e6578747373:	inc	hl
	dec	bc
	ld	a,b
	or	c
	jr	nz,symbols__sloop_736c6f6f70	
	scf			;no one matched
	ret
;
;	Add a temporary symbol
;
;	DE = symbol value to add
;	returns CARRY=0, HL=pointer to suffix
;		CARRY=1 table full
;	HL,BC affected
;
symbols__AddTempSym_41646454656d7053796d:
	ld	bc,(TempCnt)
	ld	hl,symbols__MAXTMP_4d4158544d50
	or	a
	sbc	hl,bc
	jr	z,symbols__full_66756c6c
	inc	bc
	ld	(TempCnt),bc
	dec	bc
	ld	h,b
	ld	l,c
	add	hl,hl		;*2
	add	hl,bc		;*3
	ld	bc,symbols__TempSym_54656d7053796d
	add	hl,bc		;CARRY=0
	ld	(hl),e		;store val 
	inc	hl
	ld	(hl),d
	inc	hl
	ld	a,65		;set initial sufix
	ld	(hl),a
	ret
symbols__full_66756c6c:	scf
	ret
;
;	Calculate temporary symbol value
;	symbol in IDBUF, length in IDLEN
;	returns DE = value
;	HL,BC affected
symbols__CalcValue_43616c6356616c7565:
	ld	hl,IDBUF
	ld	a,(IDLEN)
	ld	b,a
	ld	de,0		;init DE=val=0
symbols__nextchar_6e65787463686172:
	ld	a,(hl)		;get next char
	sub	48
	ld	c,a		;save char val
	push	hl
	ex	de,hl		;HL=val
	add	hl,hl		;*2
	ld	e,l
	ld	d,h
	add	hl,hl
	add	hl,hl
	add	hl,de		;val=val*10
	ld	e,c
	ld	d,0
	add	hl,de
	ex	de,hl		;DE=val
	pop	hl
	inc	hl
	djnz	symbols__nextchar_6e65787463686172
	ret			;DE=val
;
;	Adjust symbol
;
;	C=suffix
;	DE,HL affected
;
symbols__AdjustSymbol_41646a75737453796d626f6c:
	ld	a,(IDLEN)
	ld	e,a
	ld	d,0
	ld	hl,IDBUF
	add	hl,de
	ld	(hl),c		;store suffix
	inc	a		
	ld	(IDLEN),a	;save incremented IDLEN
	ret
;

atof__sign_7369676e:	defs	1
atof__float_666c6f6174:	defs	4
atof__exp_657870:	defs	2
atof__eexp_65657870:	defs	2
atof__expsign_6578707369676e:defs	1
atof__ten_74656e:	defb	00H,00H,0A0H,44H	;10 in float format
;
;----------------------------------------------------------------------


fperr:
	defb	0		;floating over/underflow flag
;

z80as1__ERMSG_45524d5347:  defb    CR,LF
        DB    "Errors: "
z80as1__ERMSGL_45524d53474c  equ     $-z80as1__ERMSG_45524d5347
z80as1__OPTMSG_4f50544d5347:  defb    CR,LF
        DB    "Jump optimizations done: "
z80as1__OPTMSGL_4f50544d53474c  equ     $-z80as1__OPTMSG_4f50544d5347


;
;**********************************************************************;
;-----------------------------------------------------------------------
;
;       Instruction class dispatch table
;
TYPTBL: defw    CL1     ; Class  1 - Opcode only
        defw    z80as2__CL2_434c32     ; Class  2 - Rotates
        defw    z80as2__CL3_434c33     ; Class  3 - Jumps (non relative) calls
        defw    z80as2__CL4_434c34     ; Class  4 - Relative jumps (JR and DJNZ)
        defw    z80as2__CL5_434c35     ; Class  5 - RST
        defw    z80as2__CL6_434c36     ; Class  6 - Arithmetic instructions
        defw    z80as2__CL7_434c37     ; Class  7 - I/O
        defw    CL8     ; Class  8 - LD instructions
        defw    CL9     ; Class  9 - PUSH, POP
        defw    CL10    ; Class 10 - Exchange (EX)
        defw    CL11    ; Class 11 - Returns
        defw    CL12    ; Class 12 - BIT, SET, RES
        defw    CL13    ; Class 13 - INC, DEC
        defw    CL14    ; Class 14 - MLT, TST (Z180)
        defw    CL15    ; Class 15 - ADDW, CPW, SUBW, MULTW, MULTUW (Z280)
        defw    CL16    ; Class 16 - INCW, DECW (Z280)
        defw    CL17    ; Class 17 - DIV, DIVU (Z280)
        defw    CL18    ; Class 18 - DIVW, DIVUW (Z280)
        defw    CL19    ; Class 19 - LDA (Z280)
        defw    CL20    ; Class 20 - LDCTL (Z280)
        defw    CL21    ; Class 21 - LDUD, LDUP (Z280)
        defw    CL22    ; Class 22 - MULT, MULTU (Z280)
        defw    CL23    ; Class 23 - CPL, NEG, EXTS
        defw    CL24    ; Class 24 - DI, EI
        defw    CL25    ; Class 25 - SC (Z280)
        defw    CL26    ; Class 26 - EPUM, MEPU (Z280)
        defw    CL27    ; Class 27 - Pseudo operators


;
z80as2__JPCOND_4a50434f4e44:	defs	1
z80as2__PTR_505452:	defs	2
z80as2__CODE_434f4445:	defs	1
;


;
z80as2__ADTBL_414454424c:  defw    z80as2__S92_533932             ; (addr)
        defw    OERROR          ; (r)
        defw    z80as2__S87_533837             ; (rp)
        defw    z80as2__S91_533931             ; (rp+d8)
        defw    z80as2__S87A_53383741            ; (rp+d16)  Z280
        defw    z80as2__S88_533838             ; (x+y)     Z280
        defw    z80as2__S86_533836             ; (PC+d16)  Z280
        defw    z80as2__S86_533836             ; <addr>    Z280


;
z80as2__IOTBL_494f54424c:  defw    z80as2__ZIN_5a494e             ; IN
        defw    z80as2__ZOUT_5a4f5554            ; OUT
        defw    z80as2__ZIN0_5a494e30            ; IN0   (Z180)
        defw    z80as2__ZOUT0_5a4f555430           ; OUT0  (Z180)
        defw    z80as2__ZTSTIO_5a545354494f          ; TSTIO (Z180)
        defw    z80as2__ZTSTI_5a54535449           ; TSTI  (Z280)
        defw    z80as2__ZINW_5a494e57            ; INW   (Z280)
        defw    z80as2__ZOUTW_5a4f555457           ; OUTW  (Z280)


;
z80as3__LDTBL1_4c4454424c31: defw    z80as3__S134_53313334            ; (addr)
        defw    OERROR          ; (r)
        defw    z80as3__S135_53313335            ; (rp)
        defw    z80as3__S140_53313430            ; (rp+d8)
        defw    z80as3__S136_53313336            ; (rp+d16)  Z280
        defw    z80as3__S144_53313434            ; (x+y)     Z280
        defw    z80as3__S150_53313530            ; (PC+d16)  Z280
        defw    z80as3__S150_53313530            ; <addr>    Z280


;
z80as3__LDTBL2_4c4454424c32: defw    z80as3__S160_53313630            ; (addr)
        defw    OERROR          ; (r)
        defw    z80as3__S161_53313631            ; (rp)      Z280
        defw    z80as3__S162_53313632            ; (rp+d8)   Z280
        defw    z80as3__S163_53313633            ; (rp+d16)  Z280
        defw    z80as3__S164_53313634            ; (x+y)     Z280
        defw    z80as3__S166_53313636            ; (PC+d16)  Z280
        defw    z80as3__S166_53313636            ; <addr>    Z280


;
z80as3__LDTBL3_4c4454424c33: defw    z80as3__S187_53313837            ; (addr)
        defw    OERROR          ; (r)
        defw    z80as3__S200_53323030            ; (rp)
        defw    z80as3__S210_53323130            ; (rp+d8)
        defw    z80as3__S202_53323032            ; (rp+d16)  Z280
        defw    z80as3__S197_53313937            ; (x+y)     Z280
        defw    z80as3__S219_53323139            ; (PC+d16)  Z280
        defw    z80as3__S219_53323139            ; <addr>    Z280

;
z80as3__INCTBL_494e4354424c: defw    z80as3__S295_53323935            ; (addr)
        defw    OERROR          ; (r)
        defw    z80as3__S291_53323931            ; (rp)
        defw    z80as3__S294_53323934            ; (rp+d8)
        defw    z80as3__S297_53323937            ; (rp+d16)
        defw    z80as3__S292_53323932            ; (x+y)
        defw    z80as3__S271_53323731            ; (PC+d16)
        defw    z80as3__S271_53323731            ; <addr>


;
z80as4__PSDTAB_505344544142: defw    z80as4__S300_53333030            ; EQU,ASET,DEFL
        defw    z80as4__S307_53333037            ; DEFS,DS
        defw    z80as4__S308_53333038            ; DEFB,DEFC,DEFM,DEFZ,DB,DC
        defw    z80as4__S317_53333137            ; DEFW,DW
        defw    z80as4__S320_53333230            ; END
        defw    z80as4__S323_53333233            ; ORG
        defw    z80as4__S324_53333234            ; FORM,PAGE,EJECT
        defw    z80as4__S330_53333330            ; IF
        defw    z80as4__S340_53333430            ; ELSE
        defw    z80as4__S350_53333530            ; ENDIF
        defw    S360            ; LIST,.LIST,.XLIST,.LALL,.XALL,.SALL,etc.
        defw    S370            ; TITLE,SUBTTL
        defw    S390            ; CSEG
        defw    S391            ; DSEG
        defw    S380            ; ASEG
        defw    S392            ; COMMON
        defw    S500            ; PUBLIC
        defw    S520            ; EXTERN
        defw    S530            ; .Z80,.Z180,.Z280
        defw    S540            ; .EVEN,.ODD
        defw    S550            ; NAME
        defw    S560            ; IDENT
        defw    S570            ; INCLUDE,MACLIB
        defw    S580            ; MACRO,RETP,IRP,IRPC
        defw    S590            ; ENDM
        defw    S600            ; EXITM
        defw    S610            ; LOCAL
        defw    S620            ; RQST,.REQUEST
        defw    S630            ; .PHASE,.DEPHASE
        defw    S640            ; .RADIX
        defw    S650            ; .PRINTX
        defw    S660            ; .COMMENT
        defw    S670            ; PSECT
	defw	z80as4__SDEFF_5344454646		; DEFF
	defw	z80as4__SJOPT_534a4f5054		; JOPT
	defw	z80as4__SetAM9511_536574414d39353131	; *AM9511


z80as4__IFTBL_494654424c:  defw    z80as4__ZIF_5a4946             ; IF
        defw    z80as4__ZIF1_5a494631            ; IF1
        defw    z80as4__ZIF2_5a494632            ; IF2
        defw    z80as4__ZIF_5a4946             ; IFT
        defw    z80as4__ZIFF_5a494646            ; IFF
        defw    z80as4__ZIFDEF_5a4946444546          ; IFDEF
        defw    z80as4__ZIFNDF_5a49464e4446          ; IFNDEF
        defw    z80as4__ZIFB_5a494642            ; IFB
        defw    z80as4__ZIFNB_5a49464e42           ; IFNB
        defw    z80as4__ZIFIDN_5a494649444e          ; IFIDN
        defw    z80as4__ZIFDIF_5a4946444946          ; IFDIF
        defw    z80as4__ZIF80_5a49463830           ; IFZ80
        defw    z80as4__ZIF180_5a4946313830          ; IFZ180
        defw    z80as4__ZIF280_5a4946323830          ; IFZ280


;
z80as5__LSTOPS_4c53544f5053: defb    2
        DB    "ON"
        defb    0
        defb    3
        DB    "OFF"
        defb    1
        defb    4
        DB    "COND"
        defb    2
        defb    6
        DB    "NOCOND"
        defb    3
        defb    6
        DB    "SYMBOL"
        defb    4
        defb    8
        DB    "NOSYMBOL"
        defb    5
        defb    4
        DB    "SORT"
        defb    6
        defb    6
        DB    "NOSORT"
        defb    7
        defb    6
        DB    "MACROS"
        defb    8
        defb    7
        DB    "XMACROS"
        defb    9
        defb    8
        DB    "NOMACROS"
        defb    10
        defb    0
;
z80as5__LSTTAB_4c5354544142: defw    z80as5__LST10_4c53543130           ; ON            .LIST
        defw    z80as5__LST20_4c53543230           ; OFF           .XLIST
        defw    z80as5__LST30_4c53543330           ; COND          .LFCOND
        defw    z80as5__LST40_4c53543430           ; NOCOND        .SFCOND
        defw    z80as5__LST50_4c53543530           ; SYMBOL
        defw    z80as5__LST60_4c53543630           ; NOSYMBOL
        defw    z80as5__LST70_4c53543730           ; SORT
        defw    z80as5__LST80_4c53543830           ; NOSORT
        defw    z80as5__LST90_4c53543930           ; MACROS        .LALL
        defw    z80as5__LST91_4c53543931           ; XMACROS       .XALL
        defw    z80as5__LST92_4c53543932           ; NOMACROS      .SALL


;
;	PSECT keywords table
;
;	Fixed PSECT names (4 chars, blanks appended) : text,data,bss
;	3 Custom PSECT names (4 chars, blanks appended)
;	PSECT flags: abs,pure,local,global,ovrld
;
z80as5__PSECT_TAB_50534543545f544142:
	defb	4
	DB	"text"
	defb	0	;0=text
	defb	4
	DB	"data"
	defb	1	;1=data
	defb	4
	DB	"bss "
	defb	2	;2=bss
	defb	3
	DB	"abs"
	defb	3	;3=abs
	defb	4
	DB	"pure"
	defb	4	;4=pure
	defb	5
	DB	"local"
	defb	5	;5=local
	defb	6
	DB	"global"
	defb	6	;6=global
	defb	5
	DB	"ovrld"
	defb	7	;7=ovrld
	defb	0		;end mark / length
C1N:	defb	0,0,0,0		;place for CUST1 name
	defb	8	;8=cust1
	defb	0		;end mark / length
C2N:	defb	0,0,0,0		;place for CUST2 name
	defb	9	;9=cust2
	defb	0		;end mark / length
C3N:	defb	0,0,0,0		;place for CUST3 name
	defb	10	;10=cust3
	defb	0		;end mark
;
z80as5__CUST_CNT_435553545f434e54:defb	0		;counter of custom segs
;

z80as5__MTBL_4d54424c:   defw    DEFMAC          ; MACRO
        defw    DFREPT          ; REPT
        defw    DFIRP           ; IRP
        defw    DFIRPC          ; IRPC


;       SUBTTL  Opcode Table
;-----------------------------------------------------------------------
;
;       O P C O D E   T A B L E
;
;-----------------------------------------------------------------------
;
;       In order to enable binary searches, the opcode table has been
;       divided into several sections, each section containing entries
;       of equal length sorted alphabetically.

OPCODES:defw    z80as5__OPCOD2_4f50434f4432,z80as5__OPCOD3_4f50434f4433,z80as5__OPCOD4_4f50434f4434,z80as5__OPCOD5_4f50434f4435,z80as5__OPCOD6_4f50434f4436,z80as5__OPCOD7_4f50434f4437,z80as5__OPCOD8_4f50434f4438
OPLEN:  defb    z80as5__NUMOP2_4e554d4f5032,z80as5__NUMOP3_4e554d4f5033,z80as5__NUMOP4_4e554d4f5034,z80as5__NUMOP5_4e554d4f5035,z80as5__NUMOP6_4e554d4f5036,z80as5__NUMOP7_4e554d4f5037,z80as5__NUMOP8_4e554d4f5038

z80as5__OPCOD2_4f50434f4432: defb    2
        DB    "CP"
        defb    38h,0,6
        defb    2
        DB    "DB"
        defb    3,0,27
        defb    2
        DB    "DC"
        defb    3,1,27
        defb    2
        DB    "DI"
        defb    0F3h,0,24
        defb    2
        DB    "DS"
        defb    2,0,27
        defb    2
        DB    "DW"
        defb    4,0,27
        defb    2
        DB    "EI"
        defb    0FBh,0,24
        defb    2
        DB    "EX"
        defb    0EBh,0,10
        defb    2
        DB    "IF"
        defb    8,0,27
        defb    2
        DB    "IM"
        defb    0EDh,0FFh,1
        defb    2
        DB    "IN"
        defb    0,40h,7
        defb    2
        DB    "JP"
        defb    0C3h,0,3
        defb    2
        DB    "JR"
        defb    18h,0,4
        defb    2
        DB    "LD"
        defb    0,0,8
        defb    2
        DB    "OR"
        defb    30h,0,6
        defb    2
        DB    "RL"
        defb    10h,0,2
        defb    2
        DB    "RR"
        defb    18h,0,2
;        defb    2+Z280
;        defm    "SC"
;        defb    0EDh,71h,25
z80as5__tmp2_746d7032    equ     $ - z80as5__OPCOD2_4f50434f4432
z80as5__NUMOP2_4e554d4f5032  equ     z80as5__tmp2_746d7032/6  ;(2+4)

z80as5__OPCOD3_4f50434f4433: defb    3
        DB    "ADC"
        defb    8,4Ah,6
        defb    3
        DB    "ADD"
        defb    0,9,6
        defb    3
        DB    "AND"
        defb    20h,0,6
        defb    3
        DB    "BIT"
        defb    040h,0,12
        defb    3
        DB    "CCF"
        defb    03Fh,0,1
        defb    3
        DB    "CPD"
        defb    0EDh,0A9h,1
        defb    3
        DB    "CPI"
        defb    0EDh,0A1h,1
        defb    3
        DB    "CPL"
        defb    2Fh,0,23
;        defb    3+Z280
;        defm    "CPW"
;        defb    0C7h,0,15
        defb    3
        DB    "DAA"
        defb    27h,0,1
        defb    3
        DB    "DEC"
        defb    05h,0Bh,13
;        defb    3+Z280
;        defm    "DIV"
;        defb    0C4h,0,17
        defb    3
        DB    "END"
        defb    5,0,27
        defb    3
        DB    "EQU"
        defb    1,0,27
        defb    3
        DB    "EXT"
        defb    18,0,27
        defb    3
        DB    "EXX"
        defb    0D9h,0,1
        defb    3
        DB    "IF1"
        defb    8,1,27
        defb    3
        DB    "IF2"
        defb    8,2,27
        defb    3
        DB    "IFB"
        defb    8,7,27
        defb    3
        DB    "IFF"
        defb    8,4,27
        defb    3
        DB    "IFT"
        defb    8,3,27
        defb    3+Z180
        DB    "IN0"
        defb    2,0,7
        defb    3
        DB    "INC"
        defb    04h,03h,13
        defb    3
        DB    "IND"
        defb    0EDh,0AAh,1
        defb    3
        DB    "INI"
        defb    0EDh,0A2h,1
;        defb    3+Z280
;        defm    "INW"
;        defb    6,0,7
        defb    3
        DB    "IRP"
        defb    24,2,27
;        defb    3+Z280
;        defm    "JAF"
;        defb    28h,0DDh,4
;        defb    3+Z280
;        defm    "JAR"
;        defb    20h,0DDh,4
;        defb    3+Z280
;        defm    "LDA"
;        defb    0,0,19
        defb    3
        DB    "LDD"
        defb    0EDh,0A8h,1
        defb    3
        DB    "LDI"
        defb    0EDh,0A0h,1
;        defb    3+Z280
;        defm    "LDW"
;        defb    1,0,8
;        defb    3+Z180
;        defm    "MLT"
;        defb    0,0,14
        defb    3
        DB    "NEG"
        defb    0EDh,044h,23
        defb    3
        DB    "NOP"
        defb    0,0,1
        defb    3
        DB    "ORG"
        defb    6,0,27
        defb    3
        DB    "OUT"
        defb    1,41h,7
        defb    3
        DB    "POP"
        defb    0C1h,0,9
        defb    3
        DB    "RES"
        defb    80h,0,12
        defb    3
        DB    "RET"
        defb    0C9h,0,11
        defb    3
        DB    "RLA"
        defb    17h,0,1
        defb    3
        DB    "RLC"
        defb    0,0,2
        defb    3
        DB    "RLD"
        defb    0EDh,06Fh,1
        defb    3
        DB    "RRA"
        defb    1Fh,0,1
        defb    3
        DB    "RRC"
        defb    8,0,2
        defb    3
        DB    "RRD"
        defb    0EDh,067h,1
        defb    3
        DB    "RST"
        defb    0C7h,0,5
        defb    3
        DB    "SBC"
        defb    18h,42h,6
        defb    3
        DB    "SCF"
        defb    037h,0,1
        defb    3
        DB    "SET"
        defb    0C0h,0,12
        defb    3
        DB    "SLA"
        defb    20h,0,2
        defb    3
        DB    "SLL"
        defb    20h,0,2
;        defb    3+Z180
;        defm    "SLP"
;        defb    0EDh,76h,1
        defb    3
        DB    "SRA"
        defb    28h,0,2
        defb    3
        DB    "SRL"
        defb    38h,0,2
        defb    3
        DB    "SUB"
        defb    10h,0,6
;        defb    3+Z180
;        defm    "TST"
;        defb    1,0,14
        defb    3
        DB    "XOR"
        defb    28h,0,6
z80as5__tmp3_746d7033    equ     $ - z80as5__OPCOD3_4f50434f4433
z80as5__NUMOP3_4e554d4f5033  equ     z80as5__tmp3_746d7033/7  ;(3+4)

z80as5__OPCOD4_4f50434f4434: 
;	defb    4
;        defm    ".ODD"
;        defb    20,1,27
;        defb    4
;        defm    ".Z80"
;        defb    19,0,27
;        defb    4+Z280
;        defm    "ADDW"
;        defb    0C6h,0,15
        defb    4
        DB    "ASEG"
        defb    15,0,27
;        defb    4
;        defm    "ASET"
;        defb    1,1,27
        defb    4
        DB    "CALL"
        defb    0CDh,0,3
        defb    4
        DB    "COND"
        defb    8,0,27
        defb    4
        DB    "CPDR"
        defb    0EDh,0B9h,1
        defb    4
        DB    "CPIR"
        defb    0EDh,0B1h,1
        defb    4
        DB    "CSEG"
        defb    13,0,27
;        defb    4+Z280
;        defm    "DECW"
;        defb    0,0Bh,16
        defb    4
        DB    "DEFB"
        defb    3,0,27
        defb    4
        DB    "DEFC"
        defb    3,1,27
;        defb    4
;        defm    "DEFL"
;        defb    1,1,27
        defb    4
        DB    "DEFF"
        defb    34,0,27
        defb    4
        DB    "DEFM"
        defb    3,0,27
        defb    4
        DB    "DEFS"
        defb    2,0,27
        defb    4
        DB    "DEFW"
        defb    4,0,27
        defb    4
        DB    "DEFZ"
        defb    3,2,27
;        defb    4+Z280
;        defm    "DIVU"
;        defb    0C5h,0,17
;        defb    4+Z280
;        defm    "DIVW"
;        defb    0CAh,0,18
        defb    4
        DB    "DJNZ"
        defb    10h,0,4
        defb    4
        DB    "DSEG"
        defb    14,0,27
        defb    4
        DB    "ELSE"
        defb    9,0,27
        defb    4
        DB    "ENDC"
        defb    10,0,27
        defb    4
        DB    "ENDM"
        defb    25,0,27
;        defb    4+Z280
;        defm    "EPUF"
;        defb    0EDh,97h,1
;        defb    4+Z280
;        defm    "EPUI"
;        defb    0EDh,9Fh,1
;        defb    4+Z280
;        defm    "EPUM"
;        defb    0EDh,84h,26
;        defb    4+Z280
;        defm    "EXTS"
;        defb    0EDh,64h,23
        defb    4
        DB    "FORM"
        defb    7,0,27
        defb    4
        DB    "HALT"
        defb    76h,0,1
        defb    4
        DB    "IFNB"
        defb    8,8,27
;        defb    4+Z280
;        defm    "INCW"
;        defb    0,03h,16
        defb    4
        DB    "INDR"
        defb    0EDh,0BAh,1
        defb    4+Z280
        DB    "INDW"
        defb    0EDh,8Ah,1
        defb    4
        DB    "INIR"
        defb    0EDh,0B2h,1
;        defb    4+Z280
;        defm    "INIW"
;        defb    0EDh,82h,1
        defb    4
        DB    "IRPC"
        defb    24,3,27
        defb    4
        DB    "JOPT"
        defb    35,0,27
        defb    4
        DB    "LDDR"
        defb    0EDh,0B8h,1
        defb    4
        DB    "LDIR"
        defb    0EDh,0B0h,1
;        defb    4+Z280
;        defm    "LDUD"
;        defb    86h,0,21
;        defb    4+Z280
;        defm    "LDUP"
;        defb    96h,0,21
        defb    4
        DB    "LIST"
        defb    11,0,27
;        defb    4+Z280
;        defm    "MEPU"
;        defb    0EDh,85h,26
;        defb    4+Z280
;        defm    "MULT"
;        defb    0C0h,0,22
;        defb    4
;        defm    "NAME"
;        defb    21,0,27
;        defb    4+Z180
;        defm    "OTDM"
;        defb    0EDh,8Bh,1
        defb    4
        DB    "OTDR"
        defb    0EDh,0BBh,1
;        defb    4+Z180
;        defm    "OTIM"
;        defb    0EDh,83h,1
        defb    4
        DB    "OTIR"
        defb    0EDh,0B3h,1
;        defb    4+Z180
;        defm    "OUT0"
;        defb    3,0,7
        defb    4
        DB    "OUTD"
        defb    0EDh,0ABh,1
        defb    4
        DB    "OUTI"
        defb    0EDh,0A3h,1
;        defb    4+Z280
;        defm    "OUTW"
;        defb    7,0,7
        defb    4
        DB    "PAGE"
        defb    7,1,27
        defb    4
        DB    "PUSH"
        defb    0C5h,0,9
        defb    4
        DB    "REPT"
        defb    24,1,27
        defb    4
        DB    "RETI"
        defb    0EDh,4Dh,1
        defb    4
        DB    "RETN"
        defb    0EDh,45h,1
        defb    4
        DB    "RLCA"
        defb    07h,0,1
;        defb    4
;        defm    "RQST"
;        defb    28,0,27
        defb    4
        DB    "RRCA"
        defb    0Fh,0,1
;        defb    4+Z280
;        defm    "SUBW"
;        defb    0CEh,0,15
;        defb    4+Z280
;        defm    "TSET"
;        defb    30h,0,2
;        defb    4+Z280
;        defm    "TSTI"
;        defb    5,0,7
z80as5__tmp4_746d7034    equ     $ - z80as5__OPCOD4_4f50434f4434
z80as5__NUMOP4_4e554d4f5034  equ     z80as5__tmp4_746d7034/8  ;(4+4)

z80as5__OPCOD5_4f50434f4435: 
;	defb    5
;        defm    ".EVEN"
;        defb    20,0,27
        defb    5
        DB    "$LALL"
        defb    11,9,27
        defb    5
        DB    "$LIST"
        defb    11,1,27
        defb    5
        DB    "$SALL"
        defb    11,11,27
        defb    5
        DB    "$XALL"
        defb    11,10,27
        defb    5
        DB    "*LIST"
        defb    11,0,27
;        defb    5
;        defm    ".Z180"
;        defb    19,1,27
;        defb    5
;        defm    ".Z280"
;        defb    19,2,27
;        defb    5+Z280
;        defm    "DIVUW"
;        defb    0CBh,0,18
        defb    5
        DB    "EJECT"
        defb    7,0,27
        defb    5
        DB    "ENDIF"
        defb    10,0,27
;        defb    5
;        defm    "ENTRY"
;        defb    17,0,27
        defb    5
        DB    "EXITM"
        defb    26,0,27
;        defb    5
;        defm    "EXTRN"
;        defb    18,0,27
        defb    5
        DB    "IDENT"
        defb    22,0,27
        defb    5
        DB    "IFDEF"
        defb    8,5,27
        defb    5
        DB    "IFDIF"
        defb    8,10,27
        defb    5
        DB    "IFIDN"
        defb    8,9,27
;        defb    5
;        defm    "IFZ80"
;        defb    8,11,27
;        defb    5+Z280
;        defm    "INDRW"
;        defb    0EDh,9Ah,1
;        defb    5+Z280
;        defm    "INIRW"
;        defb    0EDh,92h,1
;        defb    5+Z280
;        defm    "LDCTL"
;        defb    0,0,20
        defb    5
        DB    "LOCAL"
        defb    27,0,27
        defb    5
        DB    "MACRO"
        defb    24,0,27
;        defb    5+Z280
;        defm    "MULTU"
;        defb    0C1h,0,22
;        defb    5+Z280
;        defm    "MULTW"
;        defb    0C2h,0,15
;        defb    5+Z180
;        defm    "OTDMR"
;        defb    0EDh,9Bh,1
;        defb    5+Z280
;        defm    "OTDRW"
;        defb    0EDh,9Bh,1
;        defb    5+Z180
;        defm    "OTIMR"
;        defb    0EDh,93h,1
;        defb    5+Z280
;        defm    "OTIRW"
;        defb    0EDh,93h,1
;        defb    5+Z280
;        defm    "OUTDW"
;        defb    0EDh,8Bh,1
;        defb    5+Z280
;        defm    "OUTIW"
;        defb    0EDh,83h,1
        defb    5
        DB    "PSECT"
        defb    33,0,27
;        defb    5+Z280
;        defm    "RETIL"
;        defb    0EDh,55h,1
        defb    5
        DB    "TITLE"
        defb    12,0,27
;        defb    5+Z180
;        defm    "TSTIO"
;        defb    4,0,7
z80as5__tmp5_746d7035    equ     $ - z80as5__OPCOD5_4f50434f4435
z80as5__NUMOP5_4e554d4f5035  equ     z80as5__tmp5_746d7035/9  ;(5+4)

z80as5__OPCOD6_4f50434f4436: 
;	defb    6
;        defm    ".PHASE"
;        defb    29,0,27
        defb    6
        DB    "$RADIX"
        defb    30,0,27
        defb    6
        DB    "$XLIST"
        defb    11,2,27
        defb    6
        DB    "*EJECT"
        defb    7,0,27
        defb    6
        DB    "*TITLE"
        defb    12,0,27
;        defb    6
;        defm    "COMMON"
;        defb    16,0,27
        defb    6
        DB    "GLOBAL"
        defb    17,0,27
        defb    6
        DB    "IFNDEF"
        defb    8,6,27
;        defb    6
;        defm    "IFZ180"
;        defb    8,12,27
;        defb    6
;        defm    "IFZ280"
;        defb    8,13,27
;        defb    6
;        defm    "MACLIB"
;        defb    23,1,27
;        defb    6+Z280
;        defm    "MULTUW"
;        defb    0C3h,0,15
;        defb    6+Z280
;        defm    "PCACHE"
;        defb    0EDh,65h,1
;        defb    6
;        defm    "PUBLIC"
;        defb    17,0,27
        defb    6
        DB    "SUBTTL"
        defb    12,1,27
z80as5__tmp6_746d7036    equ     $ - z80as5__OPCOD6_4f50434f4436
z80as5__NUMOP6_4e554d4f5036  equ     z80as5__tmp6_746d7036/10 ;(6+4)

z80as5__OPCOD7_4f50434f4437: defb    7
        DB    "$LFCOND"
        defb    11,3,27
        defb    7
        DB    "$PRINTX"
        defb    31,0,27
        defb    7
        DB    "$SFCOND"
        defb    11,4,27
        defb    7
        DB    "*AM9511"
        defb    36,0,27
        defb    7
        DB    "INCLUDE"
        defb    23,0,27
z80as5__tmp7_746d7037    equ     $ - z80as5__OPCOD7_4f50434f4437
z80as5__NUMOP7_4e554d4f5037  equ     z80as5__tmp7_746d7037/11 ;(7+4)

z80as5__OPCOD8_4f50434f4438: 
        defb    8
        DB    "*HEADING"
        defb    12,1,27
        defb    8
        DB    "*INCLUDE"
        defb    23,0,27
;	 defb    8
;        defm    ".COMMENT"
;        defb    32,0,27
;        defb    8
;        defm    ".DEPHASE"
;        defb    29,1,27
;        defb    8
;        defm    ".REQUEST"
;        defb    28,0,27
z80as5__tmp8_746d7038    equ     $ - z80as5__OPCOD8_4f50434f4438
z80as5__NUMOP8_4e554d4f5038  equ     z80as5__tmp8_746d7038/12 ;(8+4)

        defb    0

;-----------------------------------------------------------------------
;               COMMON DATA AREA
;-----------------------------------------------------------------------

HOFMSG: defb    0Ch
        DB    "Z80AS "
        defb    VER1
        DB    46
        defb    VER2
        defb    TAB
        DB    "Source file: "
HOFNAM: DB    "         "
        defb    TAB
        DB    "Page "
HOFPG:  DB    "    "
HOFEND: defb    0

HDRBUF: defs    HDRSZ   ; line header buffer
REC:    defs    RECMAX  ; input line, must follow HDRBUF

TITLEB: defs    81      ; title buffer (80 chars + trailing null)
SBTTLB: defs    61      ; subtitle buffer (60 chars + trailing null)

;
;	JP optimization table
;
z80as5__JRTAB_4a52544142:			; space for 1024 JR pointers = 8 groups x 8 lines x 16 words
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0	;1
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0 ;2
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0	;3
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0 ;4
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0 ;5
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0 ;6
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0 ;7
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0 ;8
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
	defw	0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0

	defw	0FFFFH	;EOL
z80as5__JRTABPS_4a525441425053:defs	2	; search pointer
z80as5__JRTABPA_4a525441425041:defs	2	; add pointer
;
IDLEN:  defb    0       ; length of identifier
IDBUF:  defs    IDMAX   ; current identifier

;NAMLEN: defb    6       ; max REL symbol length (5..8)

;MODNAM: defb    0       ; length
;        defs    8       ; module name
;MODIDN: defb    0       ; length
;        defs    8       ; module ID

AM9511F:defb	0	; AM9511 flag (0 = OFF)
CPU:    defb    0       ; target CPU type: 0=Z80, 1=Z180, 2=Z280
DEFCPU: defb    0       ; default CPU type from command line
PC:     defw    0       ; current program counter
;
;	order is critical - do not move ---------
;
z80as5__ASEGUSED_4153454755534544:defb	0
z80as5__CSEGUSED_4353454755534544:defb	0
z80as5__CUST1SEGUSED_435553543153454755534544:defb 0
z80as5__CUST2SEGUSED_435553543253454755534544:defb 0
z80as5__CUST3SEGUSED_435553543353454755534544:defb 0
;
;------------------------------------------------
;
ASEGPC: defw    0       ; current absolute segment counter
CSEGPC: defw    0       ; current code segment counter
CUST1SEGPC:defw	0	; current custom1 segment counter
CUST2SEGPC:defw	0	; current custom2 segment counter
CUST3SEGPC:defw	0	; current custom3 segment counter
DSEGPC: defw    0       ; current data segment counter
BSEGPC: defw    0       ; current bss segment counter

;PSECT flag =
;(if local) 
;	(if ovrld) 40H + (if abs) 80H + (if pure) 20H
;else (global is default)
;	10H + (if ovrld) 40H + (if abs) 80H + (if pure) 20H

;FLAG_A=0D0H (ovrld+abs+global) ASEG PSECT FLAG
FLAG_T:	defb	10H	;TEXT PSECT flag (global is default)
FLAG_D:	defb	10H	;DATA PSECT flag (global is default)
FLAG_B:	defb	10H	;BSS PSECT flag (global is default)
FLAG_C1:defb	10H	;CUST1 PSECT flag (global is default)
FLAG_C2:defb	10H	;CUST2 PSECT flag (global is default)
FLAG_C3:defb	10H	;CUST3 PSECT flag (global is default)

LEN:    defb    0       ; length of current instruction
LENDS:  defw    0       ; for DEFS
CURSEG: defb    0       ; current segment: 40h=TEXT, 80h=DATA, C0h=BSS
			;	2=custom1, 4=custom2, 8=custom3
PTR1:   defw    0       ; points to next char in REC
CURLNE: defb    0       ; current line number for paging output
EQUFLG: defb    0       ; if non-zero VAL is used instead of PC for print
LBLFLG: defb    0       ; if non-zero, force PC output to listing
DSFLAG: defb    0       ; if non-zero LENDS is used for print
DBWFLG: defb    0       ; DB/DC/DW flag
LOCFLG: defb    0       ; if non-zero, loc counter is pending output
NEWSYM: defb    0       ; new symbol flag
ENDADR: defw    0       ; expression value on END statement
ENDMOD: defb    0       ; expression result mode on END statement
ENDMARK:defb	0	; 0 if no END start
EFLG:   defb    0       ; end of program flag (to allow printing of END stmt)
OPCODE: defw    0       ; current opcode from symbol table
RADIX:  defw    0       ; default radix for numeric conversion
COMNTC: defb    0       ; .COMMENT delimiter char

VAL:    defw    0       ; return from EVAL routine      !   do   !
EVMODE: defb    0       ; expression result mode        !  not   !
EXTCHN: defw    0       ; External chain address        ! change !
CMNPTR: defw    0       ; pointer to COMMON segment     ! order  !

SAVVAL: defw    0       ; saved contents of VAL         !   do   !
z80as5__SAVMOD_5341564d4f44: defb    0       ; saved contents of EVMODE      !  not   !
z80as5__SAVCHN_53415643484e: defw    0       ; saved contents of EXTCHN      ! change !
z80as5__SAVCMN_534156434d4e: defw    0       ; saved contents of CMNPTR      ! order  !

z80as5__LPFLAG_4c50464c4147: defb    0       ; listing line pending flag
z80as5__LSTCNT_4c5354434e54: defb    0       ; character count of object code field in listing
LFLAG:  defb    0       ; listing flag:"A-D" = PRN file destn drive
                        ; 90 = no listing; 88 = listing to screen
                        ; 89 = listing to screen, errors echoed to printer
                        ; 80 = listing to printer
OFLAG:  defb    0       ; object flag: 90 = no obj, "A-D" = REL file destn drive
QFLAG:  defb    0       ; quiet flag
XFLAG:	defb	0	; global/external symbols flag
DFLAG:	defb	0	; DEFS init flag

;order of next 4 bytes is mandatory!
JOPTDIS:defb	0FFH	; 0 = jump optimization disabled
JFLAG:	defb	0	; if 0FFH, check all JP ranges
JPASS:	defb	0	; extra pass marker (0FFH = ON)
PASSNO: defb    0       ; current pass: 0=pass 1, FF=pass 2
;
JCOUNT:	defw	0	; jump optimization counter
UMODE:  defb    0       ; if set, treat all undefined symbols as externals
ERRFLG: defb    0       ; error character for this line
ERRCNT: defw    0       ; error count
MACFLG: defb    0       ; MACRO expansion flag for listing
SYMPTR: defw    0       ; address of next symbol table entry
MAXMEM: defw    0       ; maximum usable memory address
DSPTR:  defw    0       ; pointer to start of dynamic storage
PCFLAG: defb    0       ; PC relative value in EVAL
UFLAG:  defb    0       ; undefined flag from EVAL, 0 = all ok, 1 or >1 = undefined
EVFLGS: defb    0       ; flag field from last SYMLUK
LSTOPT: defb    0       ; list options
IFLIST: defb    0       ; set true to suppress listing on IF, ELSE, ENDIF
                        ;  when "LIST NOCOND" is current.
NOLIST: defb    0       ; set to true to avoid listing TITLE, FORM, PAGE, EJECT

CONDSP: defw    CNDSTK  ; conditionals stack pointer
        defs    CSTKSZ  ; conditionals stack
CNDSTK: defb    0FFh    ; we always start true
CLEVEL: defb    0       ; conditionals stack level

SYMMOD: defb    0       ; symbol address mode
SYMADR: defw    0       ; address of data field for last SYMENT
IDADR:  defw    0       ; address of ID field for last SYMENT

SYMTBL: defw    0       ; address of first available sym table slot

INTBUF:	defw	0		; returned value from INT routine
REGVAL:	defw	0		; register value from (rp+dd) expression
eval__BASE_42415345:	defw	0		; base of number in INT convert loop
eval__VOID_564f4944:	defb	0
SYMPT:	defw	0
OPMODE:	defb	0		; mode of last operand
;OPCOMN:	defw	0		; address of COMMON block of last operand
eval__UNARY_554e415259:	defb	0		; unary +/- flag

eval__OPSTK_4f5053544b:	defb	0		; operator stack index
	defs	OSTKSZ*3	; stack space

eval__VALSTK_56414c53544b:	defb	0		; operand stack index
	defs	OSTKSZ*3	; stack space

;	END

MAXLNE:	defb	0	; lines per page
listing__LSTCNT_4c5354434e54:	defb	0	; object code field character count
listing__PCLINE_50434c494e45:	defw	0	; PC for current listing line
listing__SYMREF_53594d524546:	defw	0	; symbol ref address
listing__SWPFLG_535750464c47:	defb	0	; flag to indicate a swap in the sort
listing__SYMCNT_53594d434e54:	defb	0	; symbols-per-line counter

;	END

MDFLVL:	defb	0	; nested MACRO definition counter
macros__MACTYP_4d4143545950:	defb	0	; type of macro being defined
MACLVL:	defb	0	; macro execution level
macros__MACBGN_4d414342474e:	defw	0	; begin of macro body
MACPTR:	defw	0	; macro build ptr
macros__PARAMS_504152414d53:	defw	0	; pointer to dummy parameters during MACRO build
macros__ARGS_41524753:	defw	0	; pointer to argument list during MACRO expansion
macros__LCLFLG_4c434c464c47:	defb	0	; LOCAL variable flag
LCLNUM:	defw	0	; LOCAL label number for next MACRO expansion
macros__LBASE_4c42415345:	defw	0	; LOCAL label base number for executing MACRO
macros__LCOUNT_4c434f554e54:	defb	0	; number of LOCAL variables in a MACRO
macros__RCOUNT_52434f554e54:	defb	0	; REC char count during MACRO expansion
macros__NUMBUF_4e554d425546:	defs	17	; buffer for numeric conv. (max size = binary base)

;	end
;
symbols__MAXTMP_4d4158544d50	equ	600	;maximum number of temporary symbols
;
TempCnt:defw	0	;counter
symbols__TempSym_54656d7053796d:defs	600 * 3
;
;	value (word)
;	sufix (byte)
;
; slash IOCS port. Copyright 2026. GPL-2.0-or-later.
; Public core I/O interface retains its original register/flag contracts.
N_ENTRY:
    LD (N_PARENT_SP),SP
    LD HL,0A401H
    OR A
    SBC HL,BC
    JP NZ,N_BAD_ABI
    LD HL,02F00H
    OR A
    SBC HL,DE
    JP NZ,N_BAD_ABI
    LD HL,(02F00H)
    LD DE,03441H
    OR A
    SBC HL,DE
    JP NZ,N_BAD_ABI
    LD SP,0F800H
    LD HL,N_USAGE
    LD A,(02F02H)
    CP 2
    JP C,N_FAIL
    LD (N_ARGC),A
    LD A,1
    LD (N_ARGI),A
N_ARGS:
    CALL N_NEXT_ARG
    JR Z,N_ARGS_DONE
    LD A,(HL)
    CP '-'
    JR NZ,N_SOURCE_ARG
    INC HL
    LD A,(HL)
    INC HL
    LD B,(HL)
    INC B
    DEC B
    JP NZ,N_USAGE_FAIL
    CP 'l'
    JR Z,N_LIST_OPTION
    CP 'q'
    JR Z,N_QUIET_OPTION
    CP 'o'
    JP NZ,N_USAGE_FAIL
    CALL N_NEXT_ARG
    JP Z,N_USAGE_FAIL
    LD DE,N_OUTPUT
    CALL N_COPY_NAME
    JR N_ARGS
N_LIST_OPTION:
    LD A,1
    LD (N_WANT_LIST),A
    JR N_ARGS
N_QUIET_OPTION:
    LD (QFLAG),A
    JR N_ARGS
N_SOURCE_ARG:
    LD A,(N_SOURCE)
    OR A
    JP NZ,N_USAGE_FAIL
    LD DE,N_SOURCE
    CALL N_COPY_NAME
    JR N_ARGS
N_ARGS_DONE:
    LD A,(N_SOURCE)
    OR A
    JP Z,N_USAGE_FAIL
    LD HL,N_SOURCE
    LD DE,N_DEFAULT_AS
    CALL N_ADD_EXTENSION
    LD A,(N_OUTPUT)
    OR A
    JR NZ,N_OUTPUT_READY
    LD HL,N_SOURCE
    LD DE,N_OUTPUT
    CALL N_COPY_NAME
    LD HL,N_OUTPUT
    LD DE,N_DEFAULT_BIN
    CALL N_REPLACE_EXTENSION
N_OUTPUT_READY:
    LD HL,N_SOURCE
    LD DE,N_LIST_NAME
    CALL N_COPY_NAME
    LD HL,N_LIST_NAME
    LD DE,N_DEFAULT_LST
    CALL N_REPLACE_EXTENSION
    ; Symbol/dynamic heap excludes 2 KB of top-of-memory stack reserve.
    LD HL,MEMORY_BEGIN
    LD (SYMTBL),HL
    LD (SYMPTR),HL
    LD (HL),0
    LD HL,0EFFFH
    LD (MAXMEM),HL
    LD (DSPTR),HL
    LD (HL),0
    LD A,'Z'
    LD (LFLAG),A
    LD A,'@'
    LD (OFLAG),A
    XOR A
    LD (UMODE),A
    LD HL,10
    LD (RADIX),HL
    LD HL,N_CHECK_CHANNELS
    CALL N_TRY
    CALL N_IO_CHECK
    LD A,(N_BUSY)
    OR A
    LD HL,N_BUSY_MSG
    JP NZ,N_FAIL
    ; Check both outputs before creating either of them.
    LD HL,N_OUTPUT_ID
    LD (N_CURRENT_ID),HL
    LD HL,N_OUTPUT
    CALL N_CHECK_NEW
    LD A,(N_WANT_LIST)
    OR A
    JR Z,N_PREFLIGHT_DONE
    LD HL,N_LIST_ID
    LD (N_CURRENT_ID),HL
    LD HL,N_LIST_NAME
    CALL N_CHECK_NEW
    CALL N_PROTECT_OUTPUT_NAMES
N_PREFLIGHT_DONE:
    CALL N_OPEN_SOURCE
    LD A,(N_WANT_LIST)
    OR A
    JR Z,N_START_CORE
    LD A,'@'
    LD (LFLAG),A
N_START_CORE:
    LD HL,N_SIGNON
    CALL CLINE
    CALL Z80ASM
    LD HL,(ERRCNT)
    LD A,H
    OR L
    JR Z,N_GOOD
    LD A,1
    LD (N_STATUS),A
    JP N_CLEANUP
N_GOOD:
    LD HL,N_DONE
    CALL CLINE
    JP N_CLEANUP
N_USAGE_FAIL:
    LD HL,N_USAGE
N_FAIL:
    CALL CLINE
    LD A,1
    LD (N_STATUS),A
    LD SP,0F800H
    JP N_CLEANUP
N_BAD_ABI:
    LD HL,N_ABI_MSG
    CALL CLINE
    LD HL,2
    LD SP,(N_PARENT_SP)
    RET
N_NEXT_ARG:
    LD A,(N_ARGI)
    LD B,A
    LD A,(N_ARGC)
    CP B
    RET Z
    LD A,B
    INC A
    LD (N_ARGI),A
    LD L,B
    LD H,0
    ADD HL,HL
    LD DE,02F04H
    ADD HL,DE
    LD E,(HL)
    INC HL
    LD D,(HL)
    EX DE,HL
    OR 1
    RET
N_COPY_NAME:
    LD B,64
N_COPY_LOOP:
    LD A,(HL)
    CP '*'
    JP Z,N_NAME_FAIL
    CP '?'
    JP Z,N_NAME_FAIL
    LD (DE),A
    INC HL
    INC DE
    OR A
    RET Z
    DJNZ N_COPY_LOOP
N_NAME_FAIL:
    LD HL,N_NAME_MSG
    JP N_FAIL
; Add a default extension only if the basename has none.
N_ADD_EXTENSION:
    PUSH DE
    CALL N_FIND_EXTENSION
    POP DE
    LD A,B
    OR C
    RET NZ
    JP N_APPEND_EXTENSION
N_REPLACE_EXTENSION:
    PUSH DE
    CALL N_FIND_EXTENSION
    POP DE
    LD A,B
    OR C
    JR Z,N_APPEND_EXTENSION
    LD H,B
    LD L,C
N_APPEND_EXTENSION:
    EX DE,HL
    JP N_COPY_NAME
N_FIND_EXTENSION:
    LD BC,0
N_FIND_LOOP:
    LD A,(HL)
    OR A
    RET Z
    CP '/'
    JR Z,N_FIND_RESET
    CP ':'
    JR Z,N_FIND_RESET
    CP '.'
    JR NZ,N_FIND_NEXT
    LD B,H
    LD C,L
    JR N_FIND_NEXT
N_FIND_RESET:
    LD BC,0
N_FIND_NEXT:
    INC HL
    JR N_FIND_LOOP
UCASE:
    CP 'a'
    RET C
    CP 'z'+1
    RET NC
    AND 05FH
    RET
; Console calls preserve the registers used by the assembler core.
CLINE:
    PUSH AF
    PUSH HL
N_CONSOLE_NEXT:
    LD A,(HL)
    INC HL
    OR A
    JR Z,N_CONSOLE_END
    CALL N_CHAR
    JR N_CONSOLE_NEXT
N_CONSOLE_END:
    LD A,13
    CALL N_CHAR
    POP HL
    POP AF
    RET
N_CHAR:
    CP 10
    RET Z
    PUSH IX
    PUSH IY
    RST 18H
    DB 03H
    POP IY
    POP IX
    RET
WLINE:
    PUSH AF
    PUSH HL
N_LIST_NEXT:
    LD A,(HL)
    INC HL
    OR A
    JR Z,N_LIST_END
    CALL WNB
    JR N_LIST_NEXT
N_LIST_END:
    LD A,13
    CALL WNB
    POP HL
    POP AF
    RET
; Text output for listing file #7; buffered in 256-byte chunks.
WNB:
    CP 10
    RET Z
    PUSH HL
    PUSH DE
    PUSH BC
    LD E,A
    LD A,(N_WANT_LIST)
    OR A
    JR Z,N_LIST_SKIP
    LD A,(N_LIST_CREATED)
    OR A
    JR Z,N_LIST_SKIP
    LD HL,(N_LIST_COUNT)
    LD BC,N_LIST_BUFFER
    ADD HL,BC
    LD (HL),E
    LD HL,(N_LIST_COUNT)
    INC HL
    LD (N_LIST_COUNT),HL
    LD A,H
    OR A
    CALL NZ,N_FLUSH_LIST
N_LIST_SKIP:
    POP BC
    POP DE
    POP HL
    OR A
    RET
N_FLUSH_LIST:
    LD HL,N_LIST_WRITE_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD HL,0
    LD (N_LIST_COUNT),HL
    RET
N_LIST_WRITE_OP:
    LD A,7
    RST 18H
    DB 2EH
    LD HL,N_LIST_BUFFER
    LD BC,(N_LIST_COUNT)
N_LIST_WRITE:
    LD A,B
    OR C
    RET Z
    LD A,(HL)
    RST 18H
    DB 26H
    INC HL
    DEC BC
    JR N_LIST_WRITE
CLOSE1:
    LD A,(N_LIST_CREATED)
    OR A
    RET Z
    CALL N_FLUSH_LIST
    LD A,7
    LD (N_CHANNEL),A
    LD HL,N_CLOSE_OP
    CALL N_TRY
    JP N_IO_CHECK
; Main source and up to five nested INCLUDEs use file numbers 1..6.
N_OPEN_SOURCE:
    XOR A
    LD (INCLVL),A
    LD HL,N_SOURCE
    CALL N_STAGE_NAME
    LD A,1
    LD (N_CHANNEL),A
    CALL N_OPEN_INPUT
    RET
N_OPEN_INPUT:
    ; Keep each source's path so nested INCLUDE is relative to its parent.
    LD A,(INCLVL)
    LD L,A
    LD H,0
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    LD DE,N_INPUT_PATHS
    ADD HL,DE
    EX DE,HL
    LD HL,0A01H
    CALL N_COPY_NAME
    LD A,(N_OUTPUT_ID)
    LD B,A
    LD A,(N_LIST_ID)
    OR B
    JR Z,N_INPUT_PROBED
    LD HL,0A01H
    LD DE,N_PROBE_NAME
    CALL N_COPY_NAME
    LD HL,N_INPUT_PROBE_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD HL,N_PROBE_NAME
    CALL N_STAGE_NAME
N_INPUT_PROBED:
    LD HL,N_INPUT_OPEN_OP
    CALL N_TRY
    CALL N_IO_CHECK
    CALL N_CONTEXT
    LD (IX+0),0
    LD (IX+1),0
    LD (IX+2),0
    LD (IX+3),0
    LD A,(INCLVL)
    LD E,A
    LD D,0
    LD HL,N_CR_FLAGS
    ADD HL,DE
    LD (HL),0
    RET
N_CONTEXT:
    LD A,(INCLVL)
    LD L,A
    LD H,0
    ADD HL,HL
    ADD HL,HL
    LD DE,N_CONTEXTS
    ADD HL,DE
    PUSH HL
    POP IX
    LD D,A
    LD E,0
    LD HL,N_INPUT_BUFFERS
    ADD HL,DE
    RET
GNB:
    PUSH BC
    PUSH DE
    PUSH HL
    PUSH IX
    PUSH IY
N_INPUT_RAW:
    CALL N_CONTEXT
    PUSH HL
    LD L,(IX+0)
    LD H,(IX+1)
    LD E,(IX+2)
    LD D,(IX+3)
    OR A
    SBC HL,DE
    POP HL
    JR NZ,N_INPUT_HAVE
    LD (N_READ_POINTER),HL
    LD HL,N_READ_OP
    CALL N_TRY
    CALL N_IO_CHECK
    CALL N_POLL
    CALL N_CONTEXT
    LD DE,(N_READ_LENGTH)
    LD (IX+2),E
    LD (IX+3),D
    LD (IX+0),0
    LD (IX+1),0
    LD A,D
    OR E
    LD A,EOF
    JR Z,N_INPUT_DONE
N_INPUT_HAVE:
    LD E,(IX+0)
    LD D,(IX+1)
    ADD HL,DE
    LD A,(HL)
    INC DE
    LD (IX+0),E
    LD (IX+1),D
    AND 07FH
    ; Upstream consumes LF and skips CR. MZ text normally uses CR alone.
    LD C,A
    LD A,(INCLVL)
    LD E,A
    LD D,0
    LD HL,N_CR_FLAGS
    ADD HL,DE
    LD A,C
    CP 13
    JR Z,N_INPUT_CR
    CP 10
    JR NZ,N_INPUT_OTHER
    LD A,(HL)
    LD (HL),0
    OR A
    JR NZ,N_INPUT_RAW
    LD A,10
    JR N_INPUT_DONE
N_INPUT_CR:
    LD (HL),1
    LD A,10
    JR N_INPUT_DONE
N_INPUT_OTHER:
    LD (HL),0
N_INPUT_DONE:
    AND 07FH
    POP IY
    POP IX
    POP HL
    POP DE
    POP BC
    RET
N_READ_OP:
    LD A,(INCLVL)
    INC A
    RST 18H
    DB 2EH
    LD HL,(N_READ_POINTER)
    LD B,0
    LD DE,0
N_READ_LOOP:
    RST 18H
    DB 27H
    JR C,N_READ_FINISH
    LD (HL),A
    INC HL
    INC DE
    DJNZ N_READ_LOOP
N_READ_FINISH:
    LD (N_READ_LENGTH),DE
    RET
N_POLL:
    PUSH BC
    PUSH DE
    PUSH HL
    PUSH IX
    PUSH IY
    EXX
    PUSH BC
    PUSH DE
    PUSH HL
    EXX
    EX AF,AF'
    PUSH AF
    EX AF,AF'
    LD A,4
    RST 18H
    DB 0DH
    LD A,0
    JR Z,N_KEY_GOT
    LD A,B
N_KEY_GOT:
    LD (N_KEY),A
    EX AF,AF'
    POP AF
    EX AF,AF'
    EXX
    POP HL
    POP DE
    POP BC
    EXX
    POP IY
    POP IX
    POP HL
    POP DE
    POP BC
    LD A,(N_KEY)
    CP 093H
    JR Z,N_BREAK
    CP 095H
    RET NZ
N_BREAK:
    LD HL,N_BREAK_MSG
    JP N_FAIL
OPNLIB:
    LD A,(INCLVL)
    CP 5
    JR NC,N_INCLUDE_BAD
    LD DE,N_INCLUDE_NAME
    LD B,63
    LD A,(HL)
    CP '"'
    JR Z,N_INCLUDE_QUOTED
    CP 39
    JR Z,N_INCLUDE_QUOTED
    XOR A
    JR N_INCLUDE_DELIMITER
N_INCLUDE_QUOTED:
    INC HL
N_INCLUDE_DELIMITER:
    LD C,A
N_INCLUDE_COPY:
    LD A,(HL)
    OR A
    JR Z,N_INCLUDE_END
    CP C
    JR Z,N_INCLUDE_END
    LD A,C
    OR A
    JR NZ,N_INCLUDE_CHARACTER
    LD A,(HL)
    CP 32
    JR Z,N_INCLUDE_END
    CP 9
    JR Z,N_INCLUDE_END
    CP ';'
    JR Z,N_INCLUDE_END
N_INCLUDE_CHARACTER:
    LD A,(HL)
    CP '*'
    JR Z,N_INCLUDE_BAD
    CP '?'
    JR Z,N_INCLUDE_BAD
    LD (DE),A
    INC HL
    INC DE
    DJNZ N_INCLUDE_COPY
    JR N_INCLUDE_BAD
N_INCLUDE_END:
    XOR A
    LD (DE),A
    LD A,C
    OR A
    JR Z,N_INCLUDE_NO_QUOTE
    INC HL
N_INCLUDE_NO_QUOTE:
    PUSH HL
    CALL N_INCLUDE_RESOLVE
    CALL N_STAGE_NAME
    LD HL,INCLVL
    INC (HL)
    LD A,(HL)
    INC A
    LD (N_CHANNEL),A
    CALL N_OPEN_INPUT
    POP HL
    OR A
    RET
N_INCLUDE_BAD:
    LD A,'V'
    LD (ERRFLG),A
    SCF
    RET
N_INCLUDE_RESOLVE:
    LD HL,N_INCLUDE_NAME
    LD A,(HL)
    CP '/'
    RET Z
    ; Scan with DE, preserving the name start in HL.
    LD DE,N_INCLUDE_NAME
N_INCLUDE_COLON:
    LD A,(DE)
    CP ':'
    RET Z
    OR A
    JR Z,N_INCLUDE_RELATIVE
    INC DE
    JR N_INCLUDE_COLON
N_INCLUDE_RELATIVE:
    LD A,(INCLVL)
    LD L,A
    LD H,0
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    ADD HL,HL
    LD DE,N_INPUT_PATHS
    ADD HL,DE
    PUSH HL
    LD B,0
    LD C,0
N_INCLUDE_DIR_SCAN:
    LD A,(HL)
    OR A
    JR Z,N_INCLUDE_DIR_END
    INC HL
    INC B
    CP '/'
    JR Z,N_INCLUDE_DIR_MARK
    CP ':'
    JR NZ,N_INCLUDE_DIR_SCAN
N_INCLUDE_DIR_MARK:
    LD C,B
    JR N_INCLUDE_DIR_SCAN
N_INCLUDE_DIR_END:
    POP HL
    LD DE,N_RESOLVED_NAME
    LD B,0
    LD A,C
    OR A
    JR Z,N_INCLUDE_APPEND
    LDIR
N_INCLUDE_APPEND:
    LD HL,N_INCLUDE_NAME
    ; Prefix length is <=63. Bound the combined path, not just its suffix.
    PUSH DE
    LD HL,N_RESOLVED_NAME
    EX DE,HL
    OR A
    SBC HL,DE
    LD A,63
    SUB L
    LD B,A
    POP DE
    LD HL,N_INCLUDE_NAME
N_INCLUDE_APPEND_LOOP:
    LD A,(HL)
    OR A
    JR Z,N_INCLUDE_RESOLVED
    INC B
    DEC B
    JP Z,N_NAME_FAIL
    LD (DE),A
    INC DE
    INC HL
    DJNZ N_INCLUDE_APPEND_LOOP
    LD A,(HL)
    OR A
    JP NZ,N_NAME_FAIL
N_INCLUDE_RESOLVED:
    LD (DE),A
    LD HL,N_RESOLVED_NAME
    RET
CLSLIB:
    LD A,(INCLVL)
    OR A
    RET Z
    INC A
    LD (N_CHANNEL),A
    LD HL,N_CLOSE_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD HL,INCLVL
    DEC (HL)
    OR 1
    RET
CLSINP:
    LD A,(INCLVL)
    OR A
    JR Z,N_CLOSE_MAIN
    CALL CLSLIB
    JR CLSINP
N_CLOSE_MAIN:
    LD A,1
    LD (N_CHANNEL),A
    LD HL,N_CLOSE_OP
    CALL N_TRY
    JP N_IO_CHECK
REWIND:
    CALL CLSINP
    ; First pass has established the complete span. Allocate an OBJ, then
    ; stream second-pass bytes to its physical records through DEFNC.
    LD A,(N_CREATED)
    OR A
    JP NZ,N_REOPEN
    LD HL,(ERRCNT)
    LD A,H
    OR L
    LD HL,N_PASS_MSG
    JP NZ,N_FAIL
    LD HL,(N_ORIGIN)
    LD A,H
    AND L
    INC A
    LD HL,N_ORG_MSG
    JP Z,N_FAIL
    LD HL,(PC)
    LD DE,(N_ORIGIN)
    OR A
    SBC HL,DE
    JP C,N_RANGE_FAIL
    LD A,H
    OR L
    JP Z,N_RANGE_FAIL
    LD (N_LENGTH),HL
    LD HL,(N_ORIGIN)
    LD (N_EXEC),HL
    LD A,(ENDMARK)
    OR A
    JR Z,N_ENTRY_READY
    LD A,(ENDMOD)
    AND SEGMASK|EXTSYM|UNDEF
    JP NZ,N_RELOC_FAIL
    LD HL,(ENDADR)
    LD (N_EXEC),HL
N_ENTRY_READY:
    LD A,(N_OUTPUT_ID)
    OR A
    JR Z,N_OLD_OUTPUT_REMOVED
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    LD HL,N_DELETE_OP
    CALL N_TRY
    CALL N_IO_CHECK
N_OLD_OUTPUT_REMOVED:
    LD HL,N_ALLOCATE_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD A,(N_WANT_LIST)
    OR A
    JR Z,N_REOPEN
    LD A,(N_LIST_ID)
    OR A
    JR Z,N_OLD_LIST_REMOVED
    LD HL,N_LIST_NAME
    CALL N_STAGE_NAME
    LD HL,N_DELETE_OP
    CALL N_TRY
    CALL N_IO_CHECK
N_OLD_LIST_REMOVED:
    LD HL,N_LIST_NAME
    CALL N_STAGE_NAME
    LD A,7
    LD (N_CHANNEL),A
    LD HL,N_CREATE_LIST_OP
    CALL N_TRY
    CALL N_IO_CHECK
N_REOPEN:
    JP N_OPEN_SOURCE
INCMEM:
    SCF
    RET
; Raw absolute object emitter. Relocatable objects require a linker and are
; deliberately rejected instead of silently flattening relocations.
INIOBJ:
WDFENT:
    RET
N_ORG:
    PUSH AF
    PUSH HL
    LD A,(PASSNO)
    OR A
    JR NZ,N_ORG_DONE
    LD HL,(N_ORIGIN)
    LD A,H
    AND L
    INC A
    JR NZ,N_ORG_DONE
    LD HL,(PC)
    LD (N_ORIGIN),HL
N_ORG_DONE:
    POP HL
    POP AF
    RET
WOBJ16:
    LD A,C
    OR A
    JP NZ,N_RELOC_FAIL
    PUSH HL
    LD A,L
    CALL WOBJ
    POP HL
    LD A,H
    JP WOBJ
WOBJ:
    PUSH HL
    PUSH DE
    PUSH BC
    LD E,A
    LD HL,(N_WRITTEN)
    LD BC,(N_LENGTH)
    OR A
    SBC HL,BC
    JP NC,N_RANGE_FAIL
    LD HL,(N_OUTPUT_COUNT)
    LD BC,N_OUTPUT_BUFFER
    ADD HL,BC
    LD (HL),E
    LD HL,(N_WRITTEN)
    INC HL
    LD (N_WRITTEN),HL
    LD HL,(N_OUTPUT_COUNT)
    INC HL
    LD (N_OUTPUT_COUNT),HL
    LD A,H
    OR A
    CALL NZ,N_FLUSH_OBJECT
    POP BC
    POP DE
    POP HL
    RET
WLOC:
    LD A,E
    OR A
    JP NZ,N_RELOC_FAIL
    LD DE,(N_ORIGIN)
    OR A
    SBC HL,DE
    LD DE,(N_WRITTEN)
    OR A
    SBC HL,DE
    JP C,N_RANGE_FAIL
    LD B,H
    LD C,L
N_PAD_LOOP:
    LD A,B
    OR C
    RET Z
    PUSH BC
    XOR A
    CALL WOBJ
    POP BC
    DEC BC
    JR N_PAD_LOOP
CLOSE2:
CLSOBJ:
    LD HL,(N_OUTPUT_COUNT)
    LD A,H
    OR L
    CALL NZ,N_FLUSH_OBJECT
    RET
N_FLUSH_OBJECT:
    LD HL,N_WRITE_OBJECT_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD HL,0
    LD (N_OUTPUT_COUNT),HL
    LD HL,N_OUTPUT_BUFFER
    LD DE,N_OUTPUT_BUFFER+1
    LD BC,255
    LD (HL),0
    LDIR
    RET
N_RELOC_FAIL:
    LD HL,N_RELOC_MSG
    JP N_FAIL
N_RANGE_FAIL:
    LD HL,N_RANGE_MSG
    JP N_FAIL
; I/O helpers. All path descriptors are copied to common block 0.
N_STAGE_NAME:
    LD DE,0A01H
    LD B,0
N_STAGE_LOOP:
    LD A,(HL)
    LD (DE),A
    INC HL
    INC DE
    OR A
    RET Z
    INC B
    JR N_STAGE_LOOP
N_NAME_ARGS:
    LD HL,0A01H
    LD DE,0A01H
    LD B,0
N_NAME_LENGTH:
    LD A,(HL)
    OR A
    RET Z
    INC HL
    INC B
    JR N_NAME_LENGTH
N_CHECK_NEW:
    LD (N_CHECK_PATH),HL
    CALL N_STAGE_NAME
    LD HL,N_EXISTS_OP
    CALL N_TRY
    CALL N_IO_CHECK
    LD A,(N_EXISTS)
    OR A
    RET Z
    LD HL,N_OVERWRITE_MSG
    CALL N_PRINT
    LD HL,(N_CHECK_PATH)
    CALL N_PRINT
    LD HL,N_CONFIRM_MSG
    CALL N_PRINT
N_CONFIRM_WAIT:
    LD A,4
    RST 18H
    DB 0DH
    JR Z,N_CONFIRM_WAIT
    LD A,B
    OR A
    JR Z,N_CONFIRM_WAIT
    BIT 7,C
    JR NZ,N_CONFIRM_NO
    OR 20H
    CP 'y'
    JR NZ,N_CONFIRM_NO
    LD HL,N_YES_MSG
    JP CLINE
N_CONFIRM_NO:
    LD A,13
    CALL N_CHAR
    LD HL,N_CANCEL_MSG
    JP N_FAIL
N_PRINT:
    PUSH AF
    PUSH HL
N_PRINT_NEXT:
    LD A,(HL)
    OR A
    JR Z,N_PRINT_END
    CALL N_CHAR
    INC HL
    JR N_PRINT_NEXT
N_PRINT_END:
    POP HL
    POP AF
    RET
N_EXISTS_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2CH
    PUSH HL
    LD HL,(N_CURRENT_ID)
    LD (HL),0
    INC HL
    LD DE,(0844H)
    LD (HL),E
    INC HL
    LD (HL),D
    INC HL
    LD A,(0846H)
    LD (HL),A
    INC HL
    LD DE,(0847H)
    LD (HL),E
    INC HL
    LD (HL),D
    INC HL
    LD (HL),0
    INC HL
    LD (HL),0
    INC HL
    EX DE,HL
    POP HL
    PUSH HL
    LD B,17
N_ID_COPY_NAME:
    LD A,(HL)
    LD (DE),A
    OR A
    JR Z,N_ID_NAME_END
    INC HL
    INC DE
    DJNZ N_ID_COPY_NAME
N_ID_NAME_END:
    XOR A
    LD (DE),A
    POP HL
    XOR A
    RST 18H
    DB 39H
    LD HL,1000H
    LD DE,32
    LD B,64
    XOR A
    LD (N_EXISTS),A
N_EXISTS_LOOP:
    LD A,(HL)
    OR A
    JR Z,N_EXISTS_NEXT
    LD A,1
    LD (N_EXISTS),A
    LD A,(HL)
    CP 15
    JR NZ,N_ID_FILE
    LD A,0F5H
    JP N_TRY_ERROR
N_ID_FILE:
    PUSH HL
    LD DE,30
    ADD HL,DE
    LD E,(HL)
    INC HL
    LD D,(HL)
    LD HL,(N_CURRENT_ID)
    LD (HL),1
    LD BC,6
    ADD HL,BC
    LD (HL),E
    INC HL
    LD (HL),D
    POP HL
    JR N_EXISTS_DONE
N_EXISTS_NEXT:
    ADD HL,DE
    DJNZ N_EXISTS_LOOP
N_EXISTS_DONE:
    RST 18H
    DB 43H
    RET
N_INPUT_OPEN_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2DH
    CALL N_MARK_OWNED
    LD A,(N_CHANNEL)
    LD D,1
    LD E,0
    RST 18H
    DB 33H
    LD A,(N_CHANNEL)
    RST 18H
    DB 2EH
    LD A,(0800H)
    CP 3
    RET Z
    LD A,0F3H
    JP N_TRY_ERROR
; Identity includes device/unit/parent/first record, so path aliases are safe.
N_PROTECT_INPUT:
    LD HL,N_OUTPUT_ID
    CALL N_COMPARE_INPUT
    LD HL,N_LIST_ID
    JP N_COMPARE_INPUT
; Read the directory entry before RWOPEN: its live channel header changes
; 081EH while traversing a BSD chain, so that field is not an identity.
N_INPUT_PROBE_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2CH
    PUSH HL
    LD HL,(0844H)
    LD (N_INPUT_ID),HL
    LD A,(0846H)
    LD (N_INPUT_ID+2),A
    LD HL,(0847H)
    LD (N_INPUT_ID+3),HL
    POP HL
    XOR A
    RST 18H
    DB 39H
    LD HL,1000H
    LD DE,32
    LD B,64
N_INPUT_FIND:
    LD A,(HL)
    OR A
    JR NZ,N_INPUT_FOUND
    ADD HL,DE
    DJNZ N_INPUT_FIND
    RST 18H
    DB 43H
    RET
N_INPUT_FOUND:
    LD DE,30
    ADD HL,DE
    LD E,(HL)
    INC HL
    LD D,(HL)
    EX DE,HL
    LD (N_INPUT_ID+5),HL
    RST 18H
    DB 43H
    JP N_PROTECT_INPUT
N_COMPARE_INPUT:
    LD A,(HL)
    OR A
    RET Z
    INC HL
    LD DE,N_INPUT_ID
    LD B,7
N_COMPARE_INPUT_BYTE:
    LD A,(DE)
    CP (HL)
    RET NZ
    INC HL
    INC DE
    DJNZ N_COMPARE_INPUT_BYTE
    LD A,0F6H
    JP N_TRY_ERROR
N_PROTECT_OUTPUT_NAMES:
    LD HL,N_OUTPUT_ID+1
    LD DE,N_LIST_ID+1
    LD B,5
    CALL N_COMPARE_NAMES
    RET NZ
    LD HL,N_OUTPUT_ID+8
    LD DE,N_LIST_ID+8
    LD B,18
    CALL N_COMPARE_NAMES
    RET NZ
    LD HL,N_ALIAS_MSG
    JP N_FAIL
N_COMPARE_NAMES:
    LD A,(DE)
    CP (HL)
    RET NZ
    INC HL
    INC DE
    DJNZ N_COMPARE_NAMES
    XOR A
    RET
N_CREATE_LIST_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2DH
    LD A,3
    LD (0800H),A
    CALL N_MARK_OWNED
    LD A,1
    LD (N_LIST_CREATED),A
    LD A,7
    LD D,2
    LD E,0
    RST 18H
    DB 33H
    RET
N_MARK_OWNED:
    LD A,(N_CHANNEL)
    LD E,A
    LD D,0
    LD HL,N_OWNED
    ADD HL,DE
    LD (HL),1
    RET
N_CLOSE_OP:
    LD A,(N_CHANNEL)
    LD E,A
    LD D,0
    LD HL,N_OWNED
    ADD HL,DE
    LD A,(HL)
    OR A
    RET Z
    PUSH HL
    LD A,(N_CHANNEL)
    LD B,1
    RST 18H
    DB 38H
    POP HL
    LD (HL),0
    RET
N_ALLOCATE_OP:
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    CALL N_NAME_ARGS
    RST 18H
    DB 2DH
    LD A,1
    LD (0800H),A
    LD HL,0
    LD (0812H),HL
    LD (081EH),HL
    LD HL,(N_LENGTH)
    LD (0814H),HL
    LD HL,(N_ORIGIN)
    LD (0816H),HL
    LD HL,(N_EXEC)
    LD (0818H),HL
    LD HL,N_TRY_CPU
    LD DE,0578H
    LD BC,8
    LDIR
    ; 2026-12-15 slash standalone IOCS: reserve OBJ records for DEFNC writes.
    LD DE,0F600H
    XOR A
    RST 18H
    DB 31H
    LD A,1
    LD (N_CREATED),A
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    CALL N_NAME_ARGS
    RST 18H
    DB 2CH
    XOR A
    RST 18H
    DB 39H
    LD HL,1000H
    LD DE,32
    LD B,64
N_FIND_RECORD:
    LD A,(HL)
    OR A
    JR NZ,N_FOUND_RECORD
    ADD HL,DE
    DJNZ N_FIND_RECORD
    LD A,0F4H
    JP N_TRY_ERROR
N_FOUND_RECORD:
    LD DE,30
    ADD HL,DE
    LD E,(HL)
    INC HL
    LD D,(HL)
    LD (N_OUTPUT_RECORD),DE
    RST 18H
    DB 43H
    RET
N_WRITE_OBJECT_OP:
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    CALL N_NAME_ARGS
    RST 18H
    DB 2CH
    LD HL,N_TRY_CPU
    LD DE,0578H
    LD BC,8
    LDIR
    LD BC,(N_OUTPUT_RECORD)
    LD DE,256
    LD HL,N_OUTPUT_BUFFER
    LD A,2
    RST 18H
    DB 42H
    LD HL,(N_OUTPUT_RECORD)
    INC HL
    LD (N_OUTPUT_RECORD),HL
    RET
N_DELETE_OP:
    CALL N_NAME_ARGS
    RST 18H
    DB 2DH
    OR A
    RST 18H
    DB 3DH
    RET
N_CHECK_CHANNELS:
    DI
    LD A,1
    OUT (0B4H),A
    LD A,(0588H)
    OUT (0B5H),A
    LD HL,(0596H)
    LD B,32
N_CHANNEL_SCAN:
    LD A,(HL)
    OR A
    JR Z,N_CHANNEL_RESTORE
    CP 8
    JR NC,N_CHANNEL_NEXT
    LD A,1
    LD (N_BUSY),A
    JR N_CHANNEL_RESTORE
N_CHANNEL_NEXT:
    INC HL
    LD E,(HL)
    INC HL
    LD D,(HL)
    INC HL
    ADD HL,DE
    DJNZ N_CHANNEL_SCAN
    LD A,1
    LD (N_BUSY),A
N_CHANNEL_RESTORE:
    LD A,1
    OUT (0B4H),A
    LD A,(N_TRY_CPU+1)
    OUT (0B5H),A
    EI
    RET
N_IO_CHECK:
    OR A
    RET Z
    LD (N_LAST_ERROR),A
    CP 0F6H
    LD HL,N_ALIAS_MSG
    JP Z,N_FAIL
    LD HL,N_IO_MSG
    JP N_FAIL
N_CLEANUP:
    LD A,1
    LD (N_CHANNEL),A
N_CLEANUP_LOOP:
    LD HL,N_CLOSE_OP
    CALL N_TRY
    LD A,(N_CHANNEL)
    INC A
    LD (N_CHANNEL),A
    CP 8
    JR C,N_CLEANUP_LOOP
    LD A,(N_STATUS)
    OR A
    JR Z,N_EXIT
    LD A,(N_CREATED)
    OR A
    JR Z,N_DELETE_LIST
    LD HL,N_OUTPUT
    CALL N_STAGE_NAME
    LD HL,N_DELETE_OP
    CALL N_TRY
N_DELETE_LIST:
    LD A,(N_LIST_CREATED)
    OR A
    JR Z,N_EXIT
    LD HL,N_LIST_NAME
    CALL N_STAGE_NAME
    LD HL,N_DELETE_OP
    CALL N_TRY
N_EXIT:
    LD A,(N_STATUS)
    LD L,A
    LD H,0
    LD SP,(N_PARENT_SP)
    RET
; IOCS error isolation; never invokes a CP/M jump vector or BDOS service.
N_TRY:
    LD (N_TRY_OP),HL
    PUSH IX
    PUSH IY
    EXX
    PUSH BC
    PUSH DE
    PUSH HL
    EXX
    EX AF,AF'
    PUSH AF
    EX AF,AF'
    LD A,I
    PUSH AF
    POP HL
    LD (N_TRY_IFF),HL
    DI
    LD (N_TRY_SP),SP
    LD HL,(059EH)
    LD (N_TRY_VECTOR),HL
    LD HL,N_TRY_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    INIR
    LD HL,0570H
    LD DE,N_TRY_MAPS
    LD BC,24
    LDIR
    LD HL,N_TRY_CPU
    LD DE,0570H
    LD BC,8
    LDIR
    LD HL,N_TRY_ERROR
    LD (059EH),HL
    XOR A
    LD (N_TRY_CODE),A
    EI
    CALL N_TRY_CALL
    JR N_TRY_FINISH
N_TRY_ERROR:
    LD (N_TRY_CODE),A
N_TRY_FINISH:
    DI
    LD SP,(N_TRY_SP)
    LD HL,(N_TRY_VECTOR)
    LD (059EH),HL
    LD HL,N_TRY_MAPS
    LD DE,0570H
    LD BC,24
    LDIR
    LD HL,N_TRY_CPU
    LD BC,08B5H
    XOR A
    OUT (0B4H),A
    OTIR
    EX AF,AF'
    POP AF
    EX AF,AF'
    EXX
    POP HL
    POP DE
    POP BC
    EXX
    POP IY
    POP IX
    LD A,(N_TRY_IFF)
    AND 4
    JR Z,N_TRY_OFF
    EI
N_TRY_OFF:
    LD A,(N_TRY_CODE)
    OR A
    RET
N_TRY_CALL:
    LD HL,(N_TRY_OP)
    JP (HL)
N_PARENT_SP: DW 0
N_STATUS: DB 0
N_ARGC: DB 0
N_ARGI: DB 0
N_WANT_LIST: DB 0
N_CREATED: DB 0
N_LIST_CREATED: DB 0
N_BUSY: DB 0
N_EXISTS: DB 0
N_CURRENT_ID: DW 0
N_CHECK_PATH: DW 0
N_OUTPUT_ID: DS 26
N_LIST_ID: DS 26
N_INPUT_ID: DS 7
N_PROBE_NAME: DS 64
N_CHANNEL: DB 0
N_LAST_ERROR: DB 0
N_KEY: DB 0
N_SUCCESS: DW 0
LASTEXTSYM: DW 0
N_ORIGIN: DW 0FFFFH
N_LENGTH: DW 0
N_EXEC: DW 0
N_WRITTEN: DW 0
N_OUTPUT_COUNT: DW 0
N_OUTPUT_RECORD: DW 0
N_LIST_COUNT: DW 0
N_READ_POINTER: DW 0
N_READ_LENGTH: DW 0
INCLVL: DB 0
N_OWNED: DS 8
N_CONTEXTS: DS 24
N_CR_FLAGS: DS 6
N_SOURCE: DS 68
N_OUTPUT: DS 68
N_LIST_NAME: DS 68
N_INCLUDE_NAME: DS 64
N_INPUT_PATHS: DS 384
N_RESOLVED_NAME: DS 64
N_OUTPUT_BUFFER: DS 256
N_LIST_BUFFER: DS 256
N_INPUT_BUFFERS: DS 1536
N_TRY_OP: DW 0
N_TRY_SP: DW 0
N_TRY_VECTOR: DW 0
N_TRY_IFF: DW 0
N_TRY_CODE: DB 0
N_TRY_CPU: DS 8
N_TRY_MAPS: DS 24
N_DEFAULT_AS: DB '.AS',0
N_DEFAULT_BIN: DB '.BIN',0
N_DEFAULT_LST: DB '.LST',0
N_SIGNON: DB 'Z80AS 4.8 / slash port 0.2 (absolute OBJ)',0
N_USAGE: DB 'usage: z80as [-l] [-q] [-o output] source',0
N_DONE: DB 'z80as: done',0
N_IO_MSG: DB 'z80as: IOCS I/O error',0
N_BUSY_MSG: DB 'z80as: file channel 1..7 already in use',0
N_ABI_MSG: DB 'z80as: native slashAPP/A4 required',0
N_NAME_MSG: DB 'z80as: path too long',0
N_OVERWRITE_MSG: DB 'z80as: overwrite ',0
N_CONFIRM_MSG: DB '? [y/N] ',0
N_YES_MSG: DB 'yes',0
N_CANCEL_MSG: DB 'z80as: cancelled; existing outputs preserved',0
N_ALIAS_MSG: DB 'z80as: output aliases an input or another output',0
N_PASS_MSG: DB 'z80as: first pass failed; existing outputs preserved',0
N_ORG_MSG: DB 'z80as: ORG required for absolute output',0
N_RELOC_MSG: DB 'z80as: relocation requires a linker',0
N_RANGE_MSG: DB 'z80as: invalid/backward/wrapped output range',0
N_BREAK_MSG: DB 'z80as: interrupted',0

MEMORY_BEGIN EQU $+16
