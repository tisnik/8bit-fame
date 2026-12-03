; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-02 16:43:54
; Input file: drawto_3.obj
; Page:       1


        .setcpu "6502"

L000A           := $000A
L3000           := $3000
L3003           := $3003
L3010           := $3010
L3014           := $3014
L3017           := $3017
L3027           := $3027
L3068           := $3068
L306E           := $306E
L30A2           := $30A2
L30AC           := $30AC
L30DD           := $30DD
L30E8           := $30E8
L30F0           := $30F0
L3100           := $3100
L3135           := $3135
L313E           := $313E
L3158           := $3158
L3165           := $3165
L317E           := $317E
L31A8           := $31A8
L31B5           := $31B5
L31BB           := $31BB
L31C8           := $31C8
L31E5           := $31E5
L31EE           := $31EE
L31F4           := $31F4
L3214           := $3214
L3235           := $3235
L3263           := $3263
L326A           := $326A
L3286           := $3286
L328E           := $328E
L329A           := $329A
L329D           := $329D
L32AD           := $32AD
L32B1           := $32B1
L32C2           := $32C2
L32E6           := $32E6
L3308           := $3308
L333E           := $333E
L4553           := $4553
L4E49           := $4E49
LD8E6           := $D8E6
LD9AA           := $D9AA
LE456           := $E456
        jmp     L3003

        lda     #$06
        cmp     $D01F
        bcc     LFC7E
        jmp     L3010

LFC7E:  jmp     L3003

        rts

        brk
        brk
        brk
        jmp     L3017

        lda     #$07
        jsr     L3235
        ldy     #$00
        sty     $3013
        sty     $3012
        sty     $3011
        lda     #$9F
        cmp     $3011
        lda     #$00
        sbc     $3012
        bcs     LFCA7
        jmp     L3068

LFCA7:  lda     $3013
        sta     $02FD
        inc     $3013
        lda     $3013
        and     #$03
        sta     $3013
        ldy     #$00
        ldx     $3012
        lda     $3011
        jsr     L328E
        ldy     #$46
        ldx     $3012
        lda     $3011
        jsr     L3286
        inc     $3011
        bne     LFCD6
        inc     $3012
LFCD6:  jmp     L3027

        rts

        brk
        brk
        jmp     L306E

        ldy     #$00
        sty     $12
        sty     $13
        sty     $14
        jsr     L3014
        lda     #$01
        sta     $85
        lda     #$00
        sta     $84
        lda     $13
        ldx     #$00
        jsr     L3308
        sta     $AC
        txa
        sta     $AD
        clc
        lda     $AC
        adc     $14
        sta     $3069
        lda     $AD
        adc     #$00
        sta     $306A
        jmp     L30AC

        .byte   $0C
        lsr     $49
        lsr     $5349
        pha
        eor     $44
        jsr     L4E49
        jsr     L30A2
        lda     #$9F
        jsr     L31BB
        lda     #$00
        sta     $85
        lda     #$32
        sta     $84
        lda     $306A
        tax
        lda     $3069
        jsr     L333E
        sta     $A0
        txa
        sta     $A1
        ldx     $A1
        lda     $A0
        jsr     L3214
        jmp     L30DD

        php
        jsr     L4553
        .byte   $43
        .byte   $4F
        lsr     $5344
        ldx     #$30
        lda     #$D4
        jsr     L31A8
        jsr     L3000
        rts

        ldx     #$FF
        stx     $A6
        ldy     #$0C
        bne     LFD6B
        sty     $A6
        ldy     #$0B
        bne     LFD6B
        sty     $A6
        ldy     #$05
LFD6B:  stx     $A5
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
        beq     LFD88
        sta     $034A,x
        lda     $A4
        sta     $034B,x
        lda     #$00
LFD88:  tay
        sta     $0349,x
        lda     ($A5),y
        sta     $0348,x
        beq     LFDA5
        clc
        lda     $A5
        adc     #$01
        sta     $0344,x
        lda     $A6
        adc     #$00
        sta     $0345,x
        jmp     LE456

LFDA5:  rts

        stx     $A5
        sty     $A6
        ldy     #$03
        jmp     L3100

        stx     $A5
        sty     $A6
        ldx     #$00
        stx     $A3
        ldy     #$09
        jsr     L3100
        bne     LFDC8
        lda     #$0B
        sta     $0342,x
        lda     #$9B
        jmp     LE456

LFDC8:  rts

        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L3158

        bpl     LFDEE
        cpy     #$88
        beq     LFDE4
        tya
        cpy     #$80
        beq     LFDF2
        jmp     L3158

LFDE4:  txa
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        tax
        tya
        sta     $05C0,x
LFDEE:  rts

        pha
        stx     $A1
LFDF2:  sty     $A2
        tay
        lda     #$00
        sta     $05C0,y
        tay
        lda     ($A1),y
        sta     $0500
        tay
        iny
        lda     #$9B
        bne     LFE08
LFE06:  lda     ($A1),y
LFE08:  sta     $0500,y
        dey
        bne     LFE06
        pla
        ldx     #$00
        ldy     #$05
        jsr     L3135
        jmp     L3165

        stx     $A1
        tax
        ldy     $A1
        lda     $B7
        jsr     L313E
        jmp     L3165

        jsr     L30E8
        jmp     L3165

        stx     $A1
        tax
        ldy     $A1
        lda     $B7
        jsr     L30F0
        jmp     L3165

        stx     $A4
        asl     a
        asl     a
        asl     a
        asl     a
        tax
        lda     $A4
        sta     $0342,x
        lda     #$00
        sta     $0348,x
        sta     $0349,x
        tya
        jsr     LE456
        sta     $A0
        jmp     L3165

        stx     $A1
        ldy     $A1
        ldx     #$0B
        jmp     L31C8

        jsr     L3100
        jmp     L3165

        sta     $D4
        stx     $D5
        jsr     LD9AA
        jsr     LD8E6
        ldy     #$FF
        ldx     #$00
LFE73:  iny
        inx
        lda     ($F3),y
        sta     $0550,x
        bpl     LFE73
        eor     #$80
        sta     $0550,x
        stx     $0550
        rts

        jsr     L31F4
        lda     $B7
        ldx     #$50
        ldy     #$05
        jsr     L30F0
        jmp     L3165

        .byte   $02
        .byte   $53
        .byte   $3A
        .byte   $02
        eor     $3A
        .byte   $23
        .byte   $32
        and     #$32
        brk
        brk
        rol     $32
        .byte   $2F
        .byte   $32
        brk
        brk
        pha
        lda     #$00
        jsr     L31B5
        lda     #$0C
        sta     $A3
        lda     #$00
        ldx     $322F
        ldy     $3230
        jsr     L317E
        lda     #$06
        jsr     L31B5
        pla
        sta     $A4
        and     #$30
        eor     #$1C
        sta     $A3
        lda     #$06
        ldx     $3229
        ldy     $322A
        jmp     L317E

        sta     $55
        stx     $56
        sty     $54
        rts

        jsr     L3263
        lda     $02FD
        sta     $02FB
        lda     $3229
        sta     $A5
        lda     $322A
        sta     $A6
        lda     #$00
        sta     $A3
        sta     $A4
        lda     #$06
        rts

        jsr     L326A
        ldy     #$11
        jmp     L31EE

        jsr     L3263
        lda     #$06
        ldx     $02FD
        jmp     L31E5

        brk
        jmp     L329D

        sta     $3299
        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L329A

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
        jsr     L32B1
LFF3C:  sta     $82
        stx     $83
        lda     $85
        bpl     LFF52
        tax
        eor     $D3
        sta     $D3
        lda     $84
        jsr     L32B1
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

        jsr     L32C2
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
        jsr     L32E6
        lda     $83
        ldx     $84
        jsr     L32E6
        jmp     L32AD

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
        jsr     L329A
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

