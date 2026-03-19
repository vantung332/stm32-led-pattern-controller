        AREA    MYCODE, CODE, READONLY
        ENTRY
        THUMB
        EXPORT  __main

; ===== Register addresses =====
RCC_APB2ENR EQU 0x40021018
GPIOA_CRL   EQU 0x40010800
GPIOA_ODR   EQU 0x4001080C

__main
        ; Enable clock GPIOA
        LDR     R1, =RCC_APB2ENR
        LDR     R0, [R1]
        ORR     R0, R0, #(1<<2)
        STR     R0, [R1]

        ; Config PA0-PA7 output
        LDR     R1, =GPIOA_CRL
        LDR     R0, =0x22222222
        STR     R0, [R1]

MAIN_LOOP
        BL butterfly
        BL fade
        BL water
        B MAIN_LOOP

; ==============================
; ?? Butterfly
; ==============================
butterfly
        PUSH {LR}
        MOV R4, #0x81

bf_loop
        MOV R0, R4
        BL show8
        BL delay

        LSL R5, R4, #1
        LSR R6, R4, #1
        ORR R4, R5, R6

        CMP R4, #0xFF
        BNE bf_loop

        POP {LR}
        BX LR

; ==============================
; ?? Fade
; ==============================
fade
        PUSH {LR}
        MOV R4, #1

fade_loop
        MOV R0, R4
        BL show8
        BL delay

        LSL R4, R4, #1
        ADD R4, R4, #1

        CMP R4, #0xFF
        BLE fade_loop

        POP {LR}
        BX LR

; ==============================
; ?? Water drop
; ==============================
water
        PUSH {LR}

water_main
        MOV R4, #1

water_loop
        MOV R0, R4
        BL show8
        BL delay

        LSL R4, R4, #1
        CMP R4, #0x100
        BNE water_loop

        B water_main

; ==============================
; Show LED
; ==============================
show8
        PUSH {LR}

        EOR R0, R0, #0xFF   ; active-low

        LDR R1, =GPIOA_ODR
        LDR R2, [R1]
        BIC R2, R2, #0xFF
        AND R0, R0, #0xFF
        ORR R2, R2, R0
        STR R2, [R1]

        POP {LR}
        BX LR

; ==============================
; Delay
; ==============================
delay
        PUSH {R4,R5,LR}

        MOV R4, #40

delay_outer
        MOV R5, #200
        LSL R5, R5, #10

delay_inner
        SUBS R5, R5, #1
        BNE delay_inner

        SUBS R4, R4, #1
        BNE delay_outer

        POP {R4,R5,LR}
        BX LR

        END