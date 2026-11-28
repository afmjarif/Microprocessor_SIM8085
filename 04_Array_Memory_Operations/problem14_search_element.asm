;=========================================================
; Problem 14: Linear search
; Input:  3000H = count, 3001H.. = array, 3100H = key
; Output: 3101H = position (1-based) or 00H if not found
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV C, M
        INX H
        LDA 3100H
        MVI D, 01H          ; position counter
LOOP:   CMP M
        JZ FOUND
        INX H
        INR D
        DCR C
        JNZ LOOP
        MVI A, 00H
        STA 3101H
        HLT
FOUND:  MOV A, D
        STA 3101H
        HLT
        END
