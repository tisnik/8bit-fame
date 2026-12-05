; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-04 23:17:24
; Input file: sprite5.obj
; Page:       1


        .setcpu "6502"

L3001           := $3001
L3004           := $3004
L3009           := $3009
L3016           := $3016
L301F           := $301F
L303C           := $303C
L3058           := $3058
L3078           := $3078
LFF46           := $FF46
        brk
        jmp     L3004

        lda     $14
        sta     $3000
        lda     $3000
        eor     $14
        beq     LFF8D
        jmp     L3016

LFF8D:  jmp     L3009

        rts

        clc
        .byte   $3C
        ror     LFFDB,x
        bit     $5A
        lda     $4C
        .byte   $22
        bmi     LFF46
        tya
        sta     $D407
        ldx     #$08
LFFA3:  lda     L3016,x
        sta     $9A40,x
        dex
        bne     LFFA3
        lda     #$2E
        sta     $022F
        rts

        brk
        jmp     L303C

        jsr     L301F
        lda     #$80
        sta     $D000
        lda     #$58
        sta     $02C0
        lda     #$FF
        sta     $D00D
        lda     #$03
        sta     $D01D
        lda     #$80
        sta     $3038
        lda     $0278
        eor     #$0B
        beq     LFFDC
        .byte   $4C
        .byte   $6B
LFFDB:  .byte   $30
LFFDC:  sec
        lda     $3038
        sbc     #$01
        sta     $3038
        lda     $0278
        eor     #$07
        beq     LFFEF
        jmp     L3078

LFFEF:  inc     $3038
        lda     $3038
        sta     $D000
        jsr     L3001
        jmp     L3058

        rts

        rts

