;=========================================================
; Problem 15: Add two numbers using a subroutine
; Input:  3000H, 3001H
; Output: 3002H
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV A, M
        INX H
        MOV B, M
        CALL ADD_SUB
        STA 3002H
        HLT

ADD_SUB:
        ADD B
        RET
        END
