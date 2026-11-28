;=========================================================
; Problem 04: Divide two 8-bit numbers (repeated subtraction)
; Input:  3000H = dividend, 3001H = divisor
; Output: 3002H = quotient, 3003H = remainder
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV A, M            ; A = dividend
        INX H
        MOV B, M            ; B = divisor
        MVI C, 00H          ; C = quotient
LOOP:   CMP B
        JC DONE             ; if A < B, done
        SUB B               ; A = A - B
        INR C               ; quotient++
        JMP LOOP
DONE:   INX H
        MOV M, C            ; Store quotient at 3002H
        INX H
        MOV M, A            ; Store remainder at 3003H
        HLT
        END
