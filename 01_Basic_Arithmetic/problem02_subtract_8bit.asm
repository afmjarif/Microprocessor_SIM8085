;=========================================================
; Problem 02: Subtract two 8-bit numbers
; Input:  3000H = first number, 3001H = second number
; Output: 3002H = difference, 3003H = borrow
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV A, M            ; A = first number
        INX H
        SUB M               ; A = A - second number
        INX H
        MOV M, A            ; Store difference
        MVI A, 00H
        ACI 00H             ; A = borrow (00 = no, FF = yes)
        INX H
        MOV M, A            ; Store borrow
        HLT
        END
