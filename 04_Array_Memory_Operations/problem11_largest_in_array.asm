;=========================================================
; Problem 11: Largest element in an array
; Input:  3000H = count, 3001H.. = array elements
; Output: 3100H = largest
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV C, M            ; C = count
        INX H
        MOV A, M            ; A = first element = max
        DCR C
        JZ STORE
LOOP:   INX H
        CMP M
        JNC SKIP
        MOV A, M            ; new max
SKIP:   DCR C
        JNZ LOOP
STORE:  STA 3100H
        HLT
        END
