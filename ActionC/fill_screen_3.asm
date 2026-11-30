; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: fill_screen_3.obj
; Page:       1


        .setcpu "6502"

L3007           := $3007
L301B           := $301B
L3062           := $3062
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
        lda     #$C7
        sta     $3000
        lda     $3000
        cmp     #$00
        lda     $3001
        sbc     #$00
        bcs     LFFC3
        jmp     L3062

LFFC3:  lda     $3002
        sta     $AE
        lda     $3003
        sta     $AF
        lda     #$21
        ldy     #$00
        sta     ($AE),y
        inc     $3002
        bne     LFFDB
        inc     $3003
LFFDB:  lda     $3000
        cmp     #$01
        lda     $3001
        sbc     #$00
        bcc     LFFFB
        lda     $3000
        sec
        sbc     #$01
        sta     $3000
        lda     $3001
        sbc     #$00
        sta     $3001
        jmp     L301B

LFFFB:  jmp     L3062

        rts

        rts

