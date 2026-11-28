;=========================================================
; Problem 06: Rotate accumulator
; Input:  3000H
; Output: 3001H (RLC), 3002H (RRC), 3003H (RAL), 3004H (RAR)
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV A, M

        RLC
        INX H
        MOV M, A

        LDA 3000H
        RRC
        INX H
        MOV M, A

        LDA 3000H
        RAL
        INX H
        MOV M, A

        LDA 3000H
        RAR
        INX H
        MOV M, A
        HLT
        END
