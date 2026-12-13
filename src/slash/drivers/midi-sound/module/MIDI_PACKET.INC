; Called only by the common manager packet route. Staged input/output stay in 4000h.
; Foreground transport cannot interleave with the resident MIQ scheduler.
MD_PACKET:
 PUSH HL
 LD A,(MD_STATE)
 OR A
 JR NZ,MD_PACKET_BUSY
 LD A,(AM_ACTIVE)
 OR A
 JR NZ,MD_PACKET_BUSY
 POP HL
 CALL MX_MIDI_ENTRY
 RET C
 PUSH AF
 PUSH BC
 PUSH DE
 PUSH HL
 LD A,(MX_COMMAND)
 CP $21
 JR NZ,MD_PACKET_DONE
 LD HL,MX_PACKET+12
 CALL MD_MON_OBSERVE_EXTERNAL
MD_PACKET_DONE:
 POP HL
 POP DE
 POP BC
 POP AF
 RET
MD_PACKET_BUSY:
 POP HL
 LD HL,$9203
 LD B,0
 SCF
 RET
