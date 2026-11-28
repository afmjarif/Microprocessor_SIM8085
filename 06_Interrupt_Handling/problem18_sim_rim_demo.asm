;=========================================================
; Problem 18: SIM/RIM demo
; - Set mask via SIM (unmask 5.5 only)
; - Read mask via RIM into 3100H
;=========================================================
        ORG 2000H
        DI
        MVI A, 08H          ; M5.5 = 1 only
        SIM
        RIM                 ; read interrupt mask
        STA 3100H
        EI
        HLT
        END
