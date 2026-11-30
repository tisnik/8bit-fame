; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: sprite1.obj
; Page:       1


        .setcpu "6502"

L3003           := $3003
        jmp     L3003

        lda     #$80
        sta     $D000
        lda     #$58
        sta     $02C0
        lda     #$FF
        sta     $D00D
        ldy     #$00
        sty     $D01D
        rts

        rts

