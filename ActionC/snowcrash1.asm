; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: snowcrash1.obj
; Page:       1


        .setcpu "6502"

L000A           := $000A
L3000           := $3000
L3003           := $3003
L3010           := $3010
L301C           := $301C
L3068           := $3068
L309D           := $309D
L30A2           := $30A2
L30D0           := $30D0
L3101           := $3101
L310C           := $310C
L3114           := $3114
L3124           := $3124
L3159           := $3159
L3162           := $3162
L317C           := $317C
L3189           := $3189
L31A2           := $31A2
L31CC           := $31CC
L31D9           := $31D9
L31DF           := $31DF
L31EC           := $31EC
L320C           := $320C
L322D           := $322D
L325B           := $325B
L3266           := $3266
L3269           := $3269
L3279           := $3279
L327D           := $327D
L328E           := $328E
L32B2           := $32B2
L32D4           := $32D4
L330A           := $330A
L4553           := $4553
L4E49           := $4E49
LD8E6           := $D8E6
LD9AA           := $D9AA
LE456           := $E456
        jmp     L3003

        lda     #$06
        cmp     $D01F
        bcc     LFCB2
        jmp     L3010

LFCB2:  jmp     L3003

        rts

        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        jmp     L301C

        ldy     #$00
        sty     $12
        sty     $13
        sty     $14
        lda     #$08
        jsr     L322D
        lda     $59
        sta     $3014
        lda     $58
        sta     $3013
        lda     #$28
        sta     $A0
        lda     #$00
        sta     $85
        lda     #$A0
        sta     $84
        lda     #$28
        ldx     #$00
        jsr     L32D4
        sta     $AC
        txa
        sta     $AD
        clc
        lda     $AC
        adc     $3013
        sta     $3015
        lda     $AD
        adc     $3014
        sta     $3016
        lda     $3014
        sta     $3018
        lda     $3013
        sta     $3017
        lda     $3015
        cmp     $3017
        lda     $3016
        sbc     $3018
        bcs     LFD1E
        jmp     L309D

LFD1E:  lda     $D20A
        tay
        ldx     $3018
        lda     $3017
        jsr     L325B
        lda     #$FE
        cmp     $3017
        lda     #$FF
        sbc     $3018
        bcc     LFD42
        inc     $3017
        bne     LFD3F
        inc     $3018
LFD3F:  jmp     L3068

LFD42:  lda     #$01
        sta     $85
        lda     #$00
        sta     $84
        lda     $13
        ldx     #$00
        jsr     L32D4
        sta     $AC
        txa
        sta     $AD
        clc
        lda     $AC
        adc     $14
        sta     $3011
        lda     $AD
        adc     #$00
        sta     $3012
        jmp     L30D0

        .byte   $0C
        lsr     $49
        lsr     $5349
        pha
        eor     $44
        jsr     L4E49
        jsr     L30A2
        lda     #$C3
        jsr     L31DF
        lda     #$00
        sta     $85
        lda     #$32
        sta     $84
        lda     $3012
        tax
        lda     $3011
        jsr     L330A
        sta     $A0
        txa
        sta     $A1
        ldx     $A1
        lda     $A0
        jsr     L320C
        jmp     L3101

        php
        jsr     L4553
        .byte   $43
        .byte   $4F
        lsr     $5344
        ldx     #$30
        lda     #$F8
        jsr     L31CC
        jsr     L3000
        rts

        ldx     #$FF
        stx     $A6
        ldy     #$0C
        bne     LFDC3
        sty     $A6
        ldy     #$0B
        bne     LFDC3
        sty     $A6
        ldy     #$05
LFDC3:  stx     $A5
        ldx     #$00
        stx     $A3
        asl     a
        asl     a
        asl     a
        asl     a
        tax
        tya
        sta     $0342,x
        lda     $A3
        beq     LFDE0
        sta     $034A,x
        lda     $A4
        sta     $034B,x
        lda     #$00
LFDE0:  tay
        sta     $0349,x
        lda     ($A5),y
        sta     $0348,x
        beq     LFDFD
        clc
        lda     $A5
        adc     #$01
        sta     $0344,x
        lda     $A6
        adc     #$00
        sta     $0345,x
        jmp     LE456

LFDFD:  rts

        stx     $A5
        sty     $A6
        ldy     #$03
        jmp     L3124

        stx     $A5
        sty     $A6
        ldx     #$00
        stx     $A3
        ldy     #$09
        jsr     L3124
        bne     LFE20
        lda     #$0B
        sta     $0342,x
        lda     #$9B
        jmp     LE456

LFE20:  rts

        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L317C

        bpl     LFE46
        cpy     #$88
        beq     LFE3C
        tya
        cpy     #$80
        beq     LFE4A
        jmp     L317C

LFE3C:  txa
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        tax
        tya
        sta     $05C0,x
LFE46:  rts

        pha
        stx     $A1
LFE4A:  sty     $A2
        tay
        lda     #$00
        sta     $05C0,y
        tay
        lda     ($A1),y
        sta     $0500
        tay
        iny
        lda     #$9B
        bne     LFE60
LFE5E:  lda     ($A1),y
LFE60:  sta     $0500,y
        dey
        bne     LFE5E
        pla
        ldx     #$00
        ldy     #$05
        jsr     L3159
        jmp     L3189

        stx     $A1
        tax
        ldy     $A1
        lda     $B7
        jsr     L3162
        jmp     L3189

        jsr     L310C
        jmp     L3189

        stx     $A1
        tax
        ldy     $A1
        lda     $B7
        jsr     L3114
        jmp     L3189

        sta     $D4
        stx     $D5
        jsr     LD9AA
        jsr     LD8E6
        ldy     #$FF
        ldx     #$00
LFE9F:  iny
        inx
        lda     ($F3),y
        sta     $0550,x
        bpl     LFE9F
        eor     #$80
        sta     $0550,x
        stx     $0550
        rts

        jsr     L31EC
        lda     $B7
        ldx     #$50
        ldy     #$05
        jsr     L3114
        jmp     L3189

        .byte   $02
        .byte   $53
        .byte   $3A
        .byte   $02
        eor     $3A
        .byte   $1B
        .byte   $32
        and     ($32,x)
        brk
        brk
        asl     $2732,x
        .byte   $32
        brk
        brk
        pha
        lda     #$00
        jsr     L31D9
        lda     #$0C
        sta     $A3
        lda     #$00
        ldx     $3227
        ldy     $3228
        jsr     L31A2
        lda     #$06
        jsr     L31D9
        pla
        sta     $A4
        and     #$30
        eor     #$1C
        sta     $A3
        lda     #$06
        ldx     $3221
        ldy     $3222
        jmp     L31A2

        sta     $A0
        stx     $A1
        tya
        ldy     #$00
        sta     ($A0),y
        rts

        brk
        jmp     L3269

        sta     $3265
        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L3266

        ldy     $D3
        bpl     LFF32
        sta     $86
        stx     $87
        sec
        lda     #$00
        sbc     $86
        tay
        lda     #$00
        sbc     $87
        tax
        tya
LFF32:  rts

        stx     $D3
        cpx     #$00
        bpl     LFF3C
        jsr     L327D
LFF3C:  sta     $82
        stx     $83
        lda     $85
        bpl     LFF52
        tax
        eor     $D3
        sta     $D3
        lda     $84
        jsr     L327D
        sta     $84
        stx     $85
LFF52:  lda     #$00
        sta     $87
        rts

        beq     LFF74
        dex
        stx     $C7
        tax
        beq     LFF74
        stx     $C6
        lda     #$00
        ldx     #$08
LFF65:  asl     a
        asl     $C6
        bcc     LFF6C
        adc     $C7
LFF6C:  dex
        bne     LFF65
        clc
        adc     $87
        sta     $87
LFF74:  lda     $86
        ldx     $87
        rts

        jsr     L328E
        ldx     $82
        beq     LFF9B
        stx     $C6
        ldx     $84
        beq     LFF9B
        dex
        stx     $C7
        ldx     #$08
LFF8B:  asl     a
        rol     $87
        asl     $C6
        bcc     LFF98
        adc     $C7
        bcc     LFF98
        inc     $87
LFF98:  dex
        bne     LFF8B
LFF9B:  sta     $86
        lda     $82
        ldx     $85
        jsr     L32B2
        lda     $83
        ldx     $84
        jsr     L32B2
        jmp     L3279

        rts

        cld
        sta     $82
        stx     $83
        lda     $84
        ora     $85
        bne     LFFC9
        ldy     #$65
        tya
        ldx     #$00
        jsr     L3266
        cld
        ldy     #$65
        tya
        sec
LFFC7:  bcs     LFFC7
LFFC9:  lda     #$00
        sta     $86
        sta     $87
        ldx     #$10
LFFD1:  asl     $82
        rol     $83
        rol     $86
        rol     $87
        bcs     LFFE9
        lda     $87
        cmp     $85
        bcc     LFFF8
        bne     LFFE9
        lda     $86
        cmp     $84
        bcc     LFFF8
LFFE9:  sec
        lda     $86
        sbc     $84
        sta     $86
        lda     $87
        sbc     $85
        sta     $87
        inc     $82
LFFF8:  dex
        bne     LFFD1
        lda     $82
        ldx     $83
        rts

