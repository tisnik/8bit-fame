; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: rtc.obj
; Page:       1


        .setcpu "6502"

L000A           := $000A
L3000           := $3000
L3003           := $3003
L3010           := $3010
L3016           := $3016
L3054           := $3054
L3085           := $3085
L3090           := $3090
L30A0           := $30A0
L30A2           := $30A2
L30D5           := $30D5
L30EF           := $30EF
L30FC           := $30FC
L3115           := $3115
L3122           := $3122
L312F           := $312F
L314F           := $314F
L315F           := $315F
L3162           := $3162
L3172           := $3172
L3176           := $3176
L3187           := $3187
L31AB           := $31AB
L31CD           := $31CD
L3203           := $3203
L4553           := $4553
L4E49           := $4E49
LD8E6           := $D8E6
LD9AA           := $D9AA
LE456           := $E456
        jmp     L3003

        lda     #$06
        cmp     $D01F
        bcc     LFDB9
        jmp     L3010

LFDB9:  jmp     L3003

        rts

        brk
        brk
        jmp     L3016

        ldy     #$00
        sty     $12
        sty     $13
        sty     $14
        jsr     L3000
        lda     #$01
        sta     $85
        lda     #$00
        sta     $84
        lda     $13
        ldx     #$00
        jsr     L31CD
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
        jmp     L3054

        .byte   $0C
        lsr     $49
        lsr     $5349
        pha
        eor     $44
        jsr     L4E49
        jsr     L30A2
        lda     #$47
        jsr     L3122
        lda     #$00
        sta     $85
        lda     #$32
        sta     $84
        lda     $3012
        tax
        lda     $3011
        jsr     L3203
        sta     $A0
        txa
        sta     $A1
        ldx     $A1
        lda     $A0
        jsr     L314F
        jmp     L3085

        php
        jsr     L4553
        .byte   $43
        .byte   $4F
        lsr     $5344
        ldx     #$30
        lda     #$7C
        jsr     L3115
        jsr     L3000
        rts

        sty     $A6
        ldy     #$0B
        bne     LFE46
        sty     $A6
        ldy     #$05
LFE46:  stx     $A5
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
        beq     LFE63
        sta     $034A,x
        lda     $A4
        sta     $034B,x
        lda     #$00
LFE63:  tay
        sta     $0349,x
        lda     ($A5),y
        sta     $0348,x
        beq     LFE80
        clc
        lda     $A5
        adc     #$01
        sta     $0344,x
        lda     $A6
        adc     #$00
        sta     $0345,x
        jmp     LE456

LFE80:  rts

        stx     $A5
        sty     $A6
        ldx     #$00
        stx     $A3
        ldy     #$09
        jsr     L30A0
        bne     LFE9A
        lda     #$0B
        sta     $0342,x
        lda     #$9B
        jmp     LE456

LFE9A:  rts

        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L30EF

        bpl     LFEC0
        cpy     #$88
        beq     LFEB6
        tya
        cpy     #$80
        beq     LFEC4
        jmp     L30EF

LFEB6:  txa
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        tax
        tya
        sta     $05C0,x
LFEC0:  rts

        stx     $A1
        tax
LFEC4:  ldy     $A1
        lda     $B7
        jsr     L30D5
        jmp     L30FC

        stx     $A1
        tax
        ldy     $A1
        lda     $B7
        jsr     L3090
        jmp     L30FC

        sta     $D4
        stx     $D5
        jsr     LD9AA
        jsr     LD8E6
        ldy     #$FF
        ldx     #$00
LFEE9:  iny
        inx
        lda     ($F3),y
        sta     $0550,x
        bpl     LFEE9
        eor     #$80
        sta     $0550,x
        stx     $0550
        rts

        jsr     L312F
        lda     $B7
        ldx     #$50
        ldy     #$05
        jsr     L3090
        jmp     L30FC

        brk
        jmp     L3162

        sta     $315E
        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L315F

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
        jsr     L3176
LFF3C:  sta     $82
        stx     $83
        lda     $85
        bpl     LFF52
        tax
        eor     $D3
        sta     $D3
        lda     $84
        jsr     L3176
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

        jsr     L3187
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
        jsr     L31AB
        lda     $83
        ldx     $84
        jsr     L31AB
        jmp     L3172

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
        jsr     L315F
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

