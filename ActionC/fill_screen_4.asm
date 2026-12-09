; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-08 21:02:57
; Input file: fill_screen_4.obj
; Page:       1


        .setcpu "6502"

L3006           := $3006
L3015           := $3015
L3047           := $3047
        brk
        brk
        brk
        jmp     L3006

        lda     $59
        sta     $3002
        lda     $58
        sta     $3001
        ldy     #$00
        sty     $3000
        lda     $3000
        sta     $AC
        lda     #$C7
        sta     $C0
        lda     $AC
        cmp     $C0
        bcc     LFFDD
        beq     LFFDD
        jmp     L3047

LFFDD:  lda     $3001
        sta     $AE
        lda     $3002
        sta     $AF
        lda     #$21
        ldy     #$00
        sta     ($AE),y
        inc     $3001
        bne     LFFF5
        inc     $3002
LFFF5:  inc     $3000
        jmp     L3015

        jmp     L3047

        rts

        rts

