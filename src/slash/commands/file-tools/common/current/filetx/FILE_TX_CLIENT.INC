; 私有・常駐取引API用の共通クライアント。要求番号の採番やnative再送はしない。
; caller defines FTX_PACKET(>=23), FTX_REPLY(14), FTX_HANDLE(4),
; FTX_DIAG(32), FTX_RESULT(128), FTX_POLLS(2), FTX_SELECTOR(1),
; FTX_YIELD(callback), and includes SLASH_DRIVER_CALLS.INC.
; All areas must remain in caller WORK and must not overlap.
; FTX_WAIT: B=request length; returns HL semantic/transport result and CF.
; 9605 retains the job: next owner must use FTX_RESUME, never repeat mutation.
FTX_CONNECT:
 LD A,4
 RST $38
 DB SLDM_FIND
 RET C
 LD (FTX_HANDLE),A
 LD (FTX_HANDLE+1),IX
 XOR A
 LD (FTX_HANDLE+3),A
 LD HL,0
 OR A
 RET
FTX_WAIT:
 LD HL,4096
 LD (FTX_POLLS),HL
FTX_WAIT_NEXT:
 XOR A
 LD (FTX_HANDLE+3),A
 LD HL,FTX_PACKET
 LD DE,FTX_REPLY
 LD C,14
 PUSH IY
 LD IY,FTX_HANDLE
 RST $38
 DB SLDM_REQUEST
 POP IY
 LD A,H
 CP $96
 JR NZ,FTX_WAIT_DONE
 LD A,L
 CP 1
 JR NZ,FTX_WAIT_DONE
 CALL FTX_YIELD
 LD HL,(FTX_POLLS)
 DEC HL
 LD (FTX_POLLS),HL
 LD A,H
 OR L
 JR Z,FTX_TIMEOUT
 ; The resident continuation owns the request. Never resubmit its body.
 LD HL,FTX_PACKET
 LD (HL),2
 INC HL
 LD (HL),0
 LD DE,FTX_PACKET+2
 LD BC,3
 LDIR
 LD B,5
 JR FTX_WAIT_NEXT
FTX_WAIT_DONE:
 LD A,H
 OR L
 JR NZ,FTX_ERROR
 LD HL,(FTX_REPLY)
 LD A,H
 OR L
 RET Z
FTX_ERROR:
 SCF
 RET
FTX_TIMEOUT:
 LD HL,$9605
 SCF
 RET
; Readonly diagnostic: does not change pending job, request or reply target.
FTX_VIEW:
 LD A,3
 LD (FTX_SELECTOR),A
 PUSH IY
 LD IY,FTX_HANDLE
 LD HL,FTX_SELECTOR
 LD DE,FTX_DIAG
 LD BC,$0120
 LD A,1
 LD (FTX_HANDLE+3),A
 RST $38
 DB SLDM_REQUEST
 POP IY
 PUSH AF
 XOR A
 LD (FTX_HANDLE+3),A
 POP AF
 RET
; A=native FILE op, HL=prefix+body, B=length, DE=128-byte reply area.
; Packet construction only. The resident driver allocates ID and owns pending data.
FTX_NATIVE:
 LD (FTX_PACKET+12),A
 LD (FTX_PACKET+6),HL
 LD (FTX_PACKET+14),DE
 LD A,B
 LD (FTX_PACKET+8),A
 XOR A
 LD (FTX_PACKET+9),A
 LD (FTX_PACKET+10),A
 LD (FTX_PACKET+11),A
 LD (FTX_PACKET+13),A
 CALL FTX_ZERO_EPOCH
 LD A,7
 LD (FTX_PACKET),A
 LD A,12
 LD (FTX_PACKET+5),A
 LD B,16
 JP FTX_WAIT
; A=1 CLAIM,2 CAPTURE,3 FINISH. No implicit native reserve/release.
FTX_LOCAL:
 PUSH AF
 LD HL,FTX_PACKET
 LD DE,FTX_PACKET+1
 LD (HL),0
 LD BC,15
 LDIR
 POP AF
 LD (FTX_PACKET+5),A
 LD A,9
 LD (FTX_PACKET),A
 LD B,16
 JP FTX_WAIT
FTX_ZERO_EPOCH:
 LD HL,FTX_PACKET+1
 LD DE,FTX_PACKET+2
 LD (HL),0
 LD BC,3
 LDIR
 RET
; Obtain current request high water for a distinct native owner (not an ID claim).
; Single foreground producer must increment it before the next typed request.
FTX_ALLOCATOR:
 LD A,4
 LD (FTX_SELECTOR),A
 PUSH IY
 LD IY,FTX_HANDLE
 LD HL,FTX_SELECTOR
 LD DE,FTX_DIAG
 LD BC,$0104
 LD A,1
 LD (FTX_HANDLE+3),A
 RST $38
 DB SLDM_REQUEST
 POP IY
 PUSH AF
 XOR A
 LD (FTX_HANDLE+3),A
 POP AF
 RET
FTX_CLIENT_END:
