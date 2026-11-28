;=========================================================
; Problem 03: Multiply two 8-bit numbers (repeated addition)
; Input:  3000H = multiplicand, 3001H = multiplier
; Output: 3002H = LSB, 3003H = MSB
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV E, M            ; E = multiplicand
        INX H
        MOV C, M            ; C = multiplier
        MVI A, 00H          ; A = product LSB
        MVI D, 00H          ; D = product MSB
LOOP:   MOV B, E
        ADD B               ; A = A + multiplicand
        JNC SKIP
        INR D               ; increment MSB on carry
SKIP:   DCR C
        JNZ LOOP
        INX H
        MOV M, A            ; Store LSB at 3002H
        INX H
        MOV M, D            ; Store MSB at 3003H
        HLT
        END
