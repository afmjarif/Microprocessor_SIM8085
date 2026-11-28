;=========================================================
; Problem 21: BCD to HEX
; Input:  3000H = tens, 3001H = units
; Output: 3002H = HEX value
;=========================================================
        ORG 2000H
        LDA 3000H
        MOV B, A            ; B = tens
        MVI A, 00H
        MVI C, 0AH
MUL10:  ADD B
        DCR C
        JNZ MUL10           ; A = tens * 10
        MOV B, A
        LDA 3001H
        ADD B               ; A = tens*10 + units
        STA 3002H
        HLT
        END
