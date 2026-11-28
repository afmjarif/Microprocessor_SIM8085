;=========================================================
; Problem 20: HEX to BCD
; Input:  3000H = HEX value (00-FF)
; Output: 3001H = hundreds, 3002H = tens, 3003H = units
;=========================================================
        ORG 2000H
        LDA 3000H
        MVI B, 64H          ; 100
        MVI C, 00H
HUN:    CMP B
        JC TENS
        SUB B
        INR C
        JMP HUN
TENS:   STA 3003H           ; temporarily store remainder
        MOV A, C
        STA 3001H           ; hundreds
        LDA 3003H
        MVI B, 0AH          ; 10
        MVI C, 00H
TENSL:  CMP B
        JC UNITS
        SUB B
        INR C
        JMP TENSL
UNITS:  STA 3003H
        MOV A, C
        STA 3002H           ; tens
        HLT
        END
