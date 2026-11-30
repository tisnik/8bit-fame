; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: inc.obj
; Page:       1


        .setcpu "6502"

L3008           := $3008
        brk
        brk
        brk
        brk
        brk
        jmp     L3008

        ldy     #$01
        sty     $3000
        lda     #$EA
        sta     $3002
        lda     #$60
        sta     $3001
        lda     #$75
        sta     $3004
        lda     #$30
        sta     $3003
        inc     $3000
        inc     $3001
        bne     LFFF6
        inc     $3002
LFFF6:  inc     $3003
        bne     LFFFE
        inc     $3004
LFFFE:  rts

        rts

