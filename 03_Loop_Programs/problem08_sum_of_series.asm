;=========================================================
; Problem 08: Sum of series 1 + 2 + ... + N
; Input:  3000H = N (≤ 255)
; Output: 3001H = LSB of sum, 3002H = MSB
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV C, M            ; C = N
        MVI A, 00H          ; A = running sum LSB
        MVI B, 00H          ; B = MSB
LOOP:   ADD C
        JNC SKIP
        INR B
SKIP:   DCR C
        JNZ LOOP
        INX H
        MOV M, A
        INX H
        MOV M, B
        HLT
        END
