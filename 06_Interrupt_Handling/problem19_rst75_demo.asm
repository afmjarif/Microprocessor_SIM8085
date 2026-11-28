;=========================================================
; Problem 19: RST 7.5 interrupt demo
; - Unmask RST 7.5 only
; - ISR at 003CH stores A at 3100H
;=========================================================
        ORG 2000H
        DI
        MVI A, 02H          ; unmask RST 7.5 only
        SIM
        EI
        NOP
        HLT

        ORG 003CH
        PUSH PSW
        PUSH B
        MVI A, 0AAH
        STA 3100H
        POP B
        POP PSW
        EI
        RET

        END
