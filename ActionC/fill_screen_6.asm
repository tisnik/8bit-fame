; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-04 23:21:33
; Input file: fill_screen_6.obj
; Page:       1


        .setcpu "6502"

L3011           := $3011
L302A           := $302A
        lda     $58
        clc
        adc     #$C7
        sta     $A1
        lda     $59
        adc     #$00
        sta     $A2
        lda     #$C7
        sta     $A0
        lda     #$21
        ldy     #$00
        sta     ($A1),y
        lda     $A1
        bne     LFFF0
        dec     $A2
LFFF0:  dec     $A1
        lda     $A0
        cmp     #$01
        bcc     LFFFD
        dec     $A0
        jmp     L3011

LFFFD:  jmp     L302A

