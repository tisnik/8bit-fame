; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-05 20:53:31
; Input file: snowcrash3.obj
; Page:       1


        .setcpu "6502"

L000A           := $000A
L3000           := $3000
L3003           := $3003
L3010           := $3010
L301D           := $301D
L302F           := $302F
L3078           := $3078
L30A2           := $30A2
L30AD           := $30AD
L30B3           := $30B3
L30E6           := $30E6
L3102           := $3102
L310D           := $310D
L3115           := $3115
L3125           := $3125
L315A           := $315A
L3163           := $3163
L317D           := $317D
L318A           := $318A
L31A3           := $31A3
L31CD           := $31CD
L31DA           := $31DA
L31E0           := $31E0
L31ED           := $31ED
L320D           := $320D
L322E           := $322E
L325C           := $325C
L3266           := $3266
L326A           := $326A
L327B           := $327B
L329F           := $329F
L32C1           := $32C1
L494A           := $494A
L4E49           := $4E49
LD8E6           := $D8E6
LD9AA           := $D9AA
LE456           := $E456
        jmp     L3003

        lda     #$06
        cmp     $D01F
        bcc     LFD16
        jmp     L3010

LFD16:  jmp     L3003

        rts

        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        jmp     L301D

        ldy     #$00
        sty     $12
        sty     $13
        sty     $14
        lda     #$08
        jsr     L322E
        ldy     #$00
        sty     $3019
        lda     #$0A
        cmp     $3019
        bcs     LFD42
        jmp     L30B3

LFD42:  lda     $59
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
        jsr     L32C1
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
        bcs     LFD92
        jmp     L30AD

LFD92:  lda     $D20A
        tay
        ldx     $3018
        lda     $3017
        jsr     L325C
        lda     #$FE
        cmp     $3017
        lda     #$FF
        sbc     $3018
        bcc     LFDB6
        inc     $3017
        bne     LFDB3
        inc     $3018
LFDB3:  jmp     L3078

LFDB6:  inc     $3019
        jmp     L302F

        lda     #$01
        sta     $85
        lda     #$00
        sta     $84
        lda     $13
        ldx     #$00
        jsr     L32C1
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
        jmp     L30E6

        .byte   $0C
        lsr     $49
        lsr     $5349
        pha
        eor     $44
        jsr     L4E49
        jsr     L30A2
        lda     #$D9
        jsr     L31E0
        ldx     $3012
        lda     $3011
        jsr     L320D
        jmp     L3102

        php
        jsr     L494A
        lsr     $46
        eor     #$45
        .byte   $53
        ldx     #$30
        lda     #$F9
        jsr     L31CD
        jsr     L3000
        rts

        ldx     #$FF
        stx     $A6
        ldy     #$0C
        bne     LFE28
        sty     $A6
        ldy     #$0B
        bne     LFE28
        sty     $A6
        ldy     #$05
LFE28:  stx     $A5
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
        beq     LFE45
        sta     $034A,x
        lda     $A4
        sta     $034B,x
        lda     #$00
LFE45:  tay
        sta     $0349,x
        lda     ($A5),y
        sta     $0348,x
        beq     LFE62
        clc
        lda     $A5
        adc     #$01
        sta     $0344,x
        lda     $A6
        adc     #$00
        sta     $0345,x
        jmp     LE456

LFE62:  rts

        stx     $A5
        sty     $A6
        ldy     #$03
        jmp     L3125

        stx     $A5
        sty     $A6
        ldx     #$00
        stx     $A3
        ldy     #$09
        jsr     L3125
        bne     LFE85
        lda     #$0B
        sta     $0342,x
        lda     #$9B
        jmp     LE456

LFE85:  rts

        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L317D

        bpl     LFEAB
        cpy     #$88
        beq     LFEA1
        tya
        cpy     #$80
        beq     LFEAF
        jmp     L317D

LFEA1:  txa
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        tax
        tya
        sta     $05C0,x
LFEAB:  rts

        pha
        stx     $A1
LFEAF:  sty     $A2
        tay
        lda     #$00
        sta     $05C0,y
        tay
        lda     ($A1),y
        sta     $0500
        tay
        iny
        lda     #$9B
        bne     LFEC5
LFEC3:  lda     ($A1),y
LFEC5:  sta     $0500,y
        dey
        bne     LFEC3
        pla
        ldx     #$00
        ldy     #$05
        jsr     L315A
        jmp     L318A

        stx     $A1
        tax
        ldy     $A1
        lda     $B7
        jsr     L3163
        jmp     L318A

        jsr     L310D
        jmp     L318A

        stx     $A1
        tax
        ldy     $A1
        lda     $B7
        jsr     L3115
        jmp     L318A

        sta     $D4
        stx     $D5
        jsr     LD9AA
        jsr     LD8E6
        ldy     #$FF
        ldx     #$00
LFF04:  iny
        inx
        lda     ($F3),y
        sta     $0550,x
        bpl     LFF04
        eor     #$80
        sta     $0550,x
        stx     $0550
        rts

        jsr     L31ED
        lda     $B7
        ldx     #$50
        ldy     #$05
        jsr     L3115
        jmp     L318A

        .byte   $02
        .byte   $53
        .byte   $3A
        .byte   $02
        eor     $3A
        .byte   $1C
        .byte   $32
        .byte   $22
        .byte   $32
        brk
        brk
        .byte   $1F
        .byte   $32
        plp
        .byte   $32
        brk
        brk
        pha
        lda     #$00
        jsr     L31DA
        lda     #$0C
        sta     $A3
        lda     #$00
        ldx     $3228
        ldy     $3229
        jsr     L31A3
        lda     #$06
        jsr     L31DA
        pla
        sta     $A4
        and     #$30
        eor     #$1C
        sta     $A3
        lda     #$06
        ldx     $3222
        ldy     $3223
        jmp     L31A3

        sta     $A0
        stx     $A1
        tya
        ldy     #$00
        sta     ($A0),y
        rts

        ldy     $D3
        bpl     LFF83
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
LFF83:  rts

        stx     $D3
        cpx     #$00
        bpl     LFF8D
        jsr     L326A
LFF8D:  sta     $82
        stx     $83
        lda     $85
        bpl     LFFA3
        tax
        eor     $D3
        sta     $D3
        lda     $84
        jsr     L326A
        sta     $84
        stx     $85
LFFA3:  lda     #$00
        sta     $87
        rts

        beq     LFFC5
        dex
        stx     $C7
        tax
        beq     LFFC5
        stx     $C6
        lda     #$00
        ldx     #$08
LFFB6:  asl     a
        asl     $C6
        bcc     LFFBD
        adc     $C7
LFFBD:  dex
        bne     LFFB6
        clc
        adc     $87
        sta     $87
LFFC5:  lda     $86
        ldx     $87
        rts

        jsr     L327B
        ldx     $82
        beq     LFFEC
        stx     $C6
        ldx     $84
        beq     LFFEC
        dex
        stx     $C7
        ldx     #$08
LFFDC:  asl     a
        rol     $87
        asl     $C6
        bcc     LFFE9
        adc     $C7
        bcc     LFFE9
        inc     $87
LFFE9:  dex
        bne     LFFDC
LFFEC:  sta     $86
        lda     $82
        ldx     $85
        jsr     L329F
        lda     $83
        ldx     $84
        jsr     L329F
        jmp     L3266

        rts

