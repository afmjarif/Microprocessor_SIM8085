;=========================================================
; 8085 Interrupt Demo — RST 5.5 (add) & RST 6.5 (sub)
;=========================================================
        ORG 2000H
START:  DI                  ; Disable interrupts initially
        MVI A, 0CH          ; 0000 1100B: unmask 5.5 & 6.5, mask 7.5
        SIM
        MVI B, 08H          ; Counter = 08H
        EI                  ; Enable interrupts
        NOP                 ; Delay slot

LOOP:   DCR B
        JNZ LOOP
        HLT

;-------- RST 5.5 ISR  (vector 002CH) — ADDITION --------
        ORG 002CH
        JMP ADD_ISR

        ORG 3000H
ADD_ISR:
        PUSH PSW            ; Save A + flags
        PUSH B              ; Save B and C
        MVI A, 05H
        ADI 03H             ; A = 05H + 03H = 08H
        STA 3100H           ; Store at 3100H
        POP B
        POP PSW
        EI
        RET

;-------- RST 6.5 ISR  (vector 0034H) — SUBTRACTION -----
        ORG 0034H
        JMP SUB_ISR

        ORG 5000H
SUB_ISR:
        PUSH PSW
        PUSH B
        MVI A, 08H
        SUI 03H             ; A = 08H - 03H = 05H
        STA 3101H           ; Store at 3101H
        POP B
        POP PSW
        EI
        RET

        END
