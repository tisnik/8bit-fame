; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: rsh.obj
; Page:       1


        .setcpu "6502"

L3008           := $3008
        brk
        brk
        brk
        brk
        brk
        jmp     L3008

        lda     #$0A
        sta     $3000
        ldy     #$00
        sty     $3002
        lda     #$0A
        sta     $3001
        sty     $3004
        lda     #$0A
        sta     $3003
        lda     $3000
        lsr     a
        sta     $3000
        lsr     $3002
        ror     $3001
        lsr     $3004
        ror     $3003
        rts

        rts

