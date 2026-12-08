; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-08 21:02:57
; Input file: sprite4.obj
; Page:       1


        .setcpu "6502"

L3001           := $3001
L3004           := $3004
L3009           := $3009
L3016           := $3016
L3022           := $3022
L3025           := $3025
L302F           := $302F
L3060           := $3060
L306A           := $306A
L3086           := $3086
L3099           := $3099
L30A6           := $30A6
L30B3           := $30B3
        brk
        jmp     L3004

        lda     $14
        sta     $3000
        lda     $3000
        eor     $14
        beq     LFF55
        jmp     L3016

LFF55:  jmp     L3009

        rts

        clc
        .byte   $3C
        ror     LFFDB,x
        bit     $5A
        lda     $40
        txs
        brk
        jmp     L3025

        lda     #$98
        sta     $D407
        ldy     #$00
        sty     $3021
        lda     #$07
        cmp     $3021
        bcs     LFF7B
        jmp     L3060

LFF7B:  clc
        lda     $301F
        adc     $3021
        sta     $A0
        lda     $3020
        adc     #$00
        sta     $A1
        ldx     $3021
        lda     $3017,x
        sta     $A2
        ldy     $A2
        ldx     $A1
        lda     $A0
        jsr     L30B3
        inc     $3021
        jmp     L302F

        lda     #$2E
        sta     $022F
        rts

        brk
        jmp     L306A

        jsr     L3022
        lda     #$80
        sta     $D000
        lda     #$58
        sta     $02C0
        lda     #$FF
        sta     $D00D
        lda     #$03
        sta     $D01D
        lda     #$80
        sta     $3066
        lda     $0278
        eor     #$0B
        beq     LFFD2
        jmp     L3099

LFFD2:  sec
        lda     $3066
        sbc     #$01
        sta     $3066
LFFDB:  lda     $0278
        eor     #$07
        beq     LFFE5
        jmp     L30A6

LFFE5:  inc     $3066
        lda     $3066
        sta     $D000
        jsr     L3001
        jmp     L3086

        rts

        sta     $A0
        stx     $A1
        tya
        ldy     #$00
        sta     ($A0),y
        rts

        rts

