;=========================================================
; Problem 12: Smallest element in an array
; Input:  3000H = count, 3001H.. = array
; Output: 3100H = smallest
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV C, M
        INX H
        MOV A, M
        DCR C
        JZ STORE
LOOP:   INX H
        CMP M
        JC SKIP             ; if A < M, keep A
        MOV A, M
SKIP:   DCR C
        JNZ LOOP
STORE:  STA 3100H
        HLT
        END
