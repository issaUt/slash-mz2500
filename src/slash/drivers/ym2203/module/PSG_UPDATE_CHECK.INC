; D=0 updates only an active tone effect. No state changes before validation.
P_DURATION_CHECK:
    LD A,D
    OR A
    RET NZ
    LD A,H
    OR A
    JP NZ,RES_BUSY
    LD A,(P_ACTIVE)
    OR A
    JP Z,RES_BUSY
    LD A,(P_MODE)
    OR A
    JP NZ,RES_BUSY
    RET
