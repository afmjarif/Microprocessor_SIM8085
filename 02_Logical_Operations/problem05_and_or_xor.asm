;=========================================================
; Problem 05: AND, OR, XOR of two 8-bit numbers
; Input:  3000H, 3001H
; Output: 3002H (AND), 3003H (OR), 3004H (XOR)
;=========================================================
        ORG 2000H
        LXI H, 3000H
        MOV A, M            ; A = first
        INX H
        MOV B, M            ; B = second

        ANA B               ; AND
        INX H
        MOV M, A            ; Store AND at 3002H

        MOV A, M            ; Reload first? No — recompute
        LDA 3000H
        ORA B               ; OR
        INX H
        MOV M, A            ; Store OR at 3003H

        LDA 3000H
        XRA B               ; XOR
        INX H
        MOV M, A            ; Store XOR at 3004H
        HLT
        END
