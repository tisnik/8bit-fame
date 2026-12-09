; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-08 21:02:57
; Input file: fill_screen_7.obj
; Page:       1


        .setcpu "6502"

L3003           := $3003
L300E           := $300E
        jmp     L3003

        lda     #$21
        ldy     #$00
LFFF4:  sta     ($58),y
        iny
        cpy     #$C8
        bne     LFFF4
        jmp     L300E

        rts

        rts

