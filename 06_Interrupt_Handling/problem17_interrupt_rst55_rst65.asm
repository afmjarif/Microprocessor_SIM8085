;=========================================================
; Problem 17: RST 5.5 & RST 6.5 interrupt demo
; - Disable interrupts initially
; - Unmask RST 5.5 and 6.5, keep RST 7.5 masked
; - B = 08H countdown loop
; - Enable interrupts, continue loop
; - Halt after loop
; ISR RST 5.5: preserve A,B,C; compute 05H+03H; store 3100H
; ISR RST 6.5: preserve A,B,C; compute 08H-03H; store 3101H
;=========================================================
        ORG 2000H
START:  DI                  ; disable interrupts
        MVI A, 0CH          ; unmask 5.5 & 6.5, mask 7.5
        SIM
        MVI B, 08H
        EI
        NOP

LOOP:   DCR B
        JNZ LOOP
        HLT

;-------- RST 5.5 ISR (vector 002CH) — ADDITION --------
        ORG 002CH
        JMP ADD_ISR

        ORG 3000H
ADD_ISR:
        PUSH PSW            ; save A + flags
        PUSH B              ; save B and C
        MVI A, 05H
        ADI 03H             ; A = 08H
        STA 3100H
        POP B
        POP PSW
        EI
        RET

;-------- RST 6.5 ISR (vector 0034H) — SUBTRACTION -----
        ORG 0034H
        JMP SUB_ISR

        ORG 5000H
SUB_ISR:
        PUSH PSW
        PUSH B
        MVI A, 08H
        SUI 03H             ; A = 05H
        STA 3101H
        POP B
        POP PSW
        EI
        RET

        END
