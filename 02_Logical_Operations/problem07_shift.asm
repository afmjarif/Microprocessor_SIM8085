;=========================================================
; Problem 07: Shift accumulator (implement using rotate/clear carry)
; Input:  3000H
; Output: 3001H (left shift ×2), 3002H (right shift ÷2)
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV A, M

        STC
        CMC                 ; Clear carry
        RAL                 ; Left shift
        INX H
        MOV M, A

        LDA 3000H
        STC
        CMC
        RAR                 ; Right shift
        INX H
        MOV M, A
        HLT
        END
