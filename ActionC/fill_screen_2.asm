; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: fill_screen_2.obj
; Page:       1


        .setcpu "6502"

L3007           := $3007
L301A           := $301A
L3060           := $3060
        brk
        brk
        brk
        brk
        jmp     L3007

        lda     $59
        sta     $3003
        lda     $58
        sta     $3002
        ldy     #$00
        sty     $3001
        iny
        sty     $3000
        lda     $3001
        sta     $AD
        lda     $3000
        sta     $AC
        ldy     #$00
        sty     $C1
        lda     #$C8
        sta     $C0
        lda     $C0
        cmp     $AC
        lda     $C1
        sbc     $AD
        bcs     LFFD4
        jmp     L3060

LFFD4:  lda     $3002
        sta     $AE
        lda     $3003
        sta     $AF
        lda     #$00
        iny
        sta     ($AE),y
        lda     #$21
        dey
        sta     ($AE),y
        inc     $3002
        bne     LFFF0
        inc     $3003
LFFF0:  inc     $3000
        bne     LFFF8
        inc     $3001
LFFF8:  jmp     L301A

        jmp     L3060

        rts

        rts

