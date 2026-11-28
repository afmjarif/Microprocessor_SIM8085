;=========================================================
; Problem 01: Add two 8-bit numbers
; Input:  3000H = first number, 3001H = second number
; Output: 3002H = sum, 3003H = carry
;=========================================================
        ORG 2000H
        LXI H, 3000H        ; HL → 3000H
        MOV A, M            ; A = first number
        INX H               ; HL → 3001H
        ADD M               ; A = A + second number
        INX H               ; HL → 3002H
        MOV M, A            ; Store sum
        MVI A, 00H
        ACI 00H             ; A = carry
        INX H               ; HL → 3003H
        MOV M, A            ; Store carry
        HLT
        END
