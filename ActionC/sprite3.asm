; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: sprite3.obj
; Page:       1


        .setcpu "6502"

L3001           := $3001
L3004           := $3004
L3009           := $3009
L3016           := $3016
L301B           := $301B
L3034           := $3034
L3047           := $3047
L3054           := $3054
        brk
        jmp     L3004

        lda     $14
        sta     $3000
        lda     $3000
        eor     $14
        beq     LFFB1
        jmp     L3016

LFFB1:  jmp     L3009

        rts

        brk
        jmp     L301B

        lda     #$80
        sta     $D000
        lda     #$58
        sta     $02C0
        lda     #$FF
        sta     $D00D
        ldy     #$00
        sty     $D01D
        lda     #$80
        sta     $3017
        lda     $0278
        eor     #$0B
        beq     LFFDC
        jmp     L3047

LFFDC:  sec
        lda     $3017
        sbc     #$01
        sta     $3017
        lda     $0278
        eor     #$07
        beq     LFFEF
        jmp     L3054

LFFEF:  inc     $3017
        lda     $3017
        sta     $D000
        jsr     L3001
        jmp     L3034

        rts

        rts

