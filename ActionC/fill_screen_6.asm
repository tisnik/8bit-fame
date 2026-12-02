; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-02 16:24:16
; Input file: fill_screen_6.obj
; Page:       1


        .setcpu "6502"

L3020           := $3020
        lda     $58
        sta     $A1
        lda     $59
        sta     $A2
        lda     #$00
        sta     $A0
LFFE9:  lda     #$21
        ldy     #$00
        sta     ($A1),y
        inc     $A1
        bne     LFFF5
        inc     $A2
LFFF5:  inc     $A0
        lda     $A0
        cmp     #$C8
        bcc     LFFE9
        jmp     L3020

