;=========================================================
; Problem 13: Bubble sort (ascending)
; Input:  3000H = count, 3001H.. = array
; Output: sorted array in place
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV C, M            ; C = N
        DCR C               ; outer passes = N-1
OUTER:  MOV D, C            ; D = inner count
        LXI H, 3001H
INNER:  MOV A, M
        INX H
        CMP M
        JC NOSWAP
        MOV B, M
        MOV M, A
        DCX H
        MOV M, B
        INX H
NOSWAP: DCR D
        JNZ INNER
        DCR C
        JNZ OUTER
        HLT
        END
