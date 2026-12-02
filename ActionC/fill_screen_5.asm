; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-02 16:23:02
; Input file: fill_screen_5.obj
; Page:       1


        .setcpu "6502"

L3012           := $3012
L3043           := $3043
        brk
        brk
        brk
        lda     $59
        sta     $3002
        lda     $58
        sta     $3001
        ldy     #$00
        sty     $3000
        lda     $3000
        sta     $A0
        pha
        lda     #$C7
        sta     $A0
        pla
        sta     $AE
        cmp     $A0
        bcc     LFFDE
        bne     LFFFC
LFFDE:  lda     $3001
        sta     $AE
        lda     $3002
        sta     $AF
        lda     #$21
        ldy     #$00
        sta     ($AE),y
        inc     $3001
        bne     LFFF6
        inc     $3002
LFFF6:  inc     $3000
        jmp     L3012

LFFFC:  jmp     L3043

        rts

