;=========================================================
; Problem 16: Stack demo — PUSH/POP values
; Input:  3000H, 3001H
; Output: 3002H, 3003H (reversed back)
;=========================================================
        ORG 2000H
        LXI SP, 3FFFH       ; initialize stack pointer
        LXI H, 3000H
        MOV A, M
        PUSH PSW            ; push first value
        INX H
        MOV A, M
        PUSH PSW            ; push second value
        POP PSW             ; pop second value
        INX H
        MOV M, A
        POP PSW             ; pop first value
        INX H
        MOV M, A
        HLT
        END
