;=========================================================
; Problem 10: Fibonacci series (first N terms)
; Input:  3000H = N
; Output: 3001H onwards: series terms
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV C, M            ; C = N
        LXI H, 3001H        ; output pointer
        MVI A, 00H
        MOV M, A            ; F0 = 0
        INX H
        MVI A, 01H
        MOV M, A            ; F1 = 1
        DCR C
        DCR C
        JZ DONE
        MOV D, 00H          ; D = F(n-2)
        MOV E, 01H          ; E = F(n-1)
LOOP:   MOV A, D
        ADD E               ; A = F(n-2) + F(n-1)
        INX H
        MOV M, A
        MOV D, E
        MOV E, A
        DCR C
        JNZ LOOP
DONE:   HLT
        END
