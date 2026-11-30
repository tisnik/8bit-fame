; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: drawto_2.obj
; Page:       1


        .setcpu "6502"

L000A           := $000A
L3000           := $3000
L3003           := $3003
L3010           := $3010
L3017           := $3017
L3029           := $3029
L306B           := $306B
L306F           := $306F
L3087           := $3087
L30BC           := $30BC
L30C5           := $30C5
L30D2           := $30D2
L30EB           := $30EB
L3115           := $3115
L311B           := $311B
L3138           := $3138
L3141           := $3141
L3159           := $3159
L3187           := $3187
L318E           := $318E
L31AA           := $31AA
L31B2           := $31B2
LE456           := $E456
        jmp     L3003

        lda     #$06
        cmp     $D01F
        bcc     LFE4F
        jmp     L3010

LFE4F:  jmp     L3003

        rts

        brk
        brk
        brk
        jmp     L3017

        lda     #$07
        jsr     L3159
        ldy     #$00
        sty     $3013
        sty     $3012
        lda     #$0A
        sta     $3011
        lda     #$96
        cmp     $3011
        lda     #$00
        sbc     $3012
        bcs     LFE7A
        jmp     L306B

LFE7A:  lda     $3013
        sta     $02FD
        inc     $3013
        ldy     #$00
        ldx     $3012
        lda     $3011
        jsr     L31B2
        ldy     #$46
        ldx     $3012
        lda     $3011
        jsr     L31AA
        lda     $3011
        clc
        adc     #$05
        sta     $3011
        lda     $3012
        adc     #$00
        sta     $3012
        jmp     L3029

        jsr     L3000
        rts

        ldx     #$FF
        stx     $A6
        ldy     #$0C
        bne     LFEC3
        sty     $A6
        ldy     #$0B
        bne     LFEC3
        sty     $A6
        ldy     #$05
LFEC3:  stx     $A5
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
        beq     LFEE0
        sta     $034A,x
        lda     $A4
        sta     $034B,x
        lda     #$00
LFEE0:  tay
        sta     $0349,x
        lda     ($A5),y
        sta     $0348,x
        beq     LFEFD
        clc
        lda     $A5
        adc     #$01
        sta     $0344,x
        lda     $A6
        adc     #$00
        sta     $0345,x
        jmp     LE456

LFEFD:  rts

        stx     $A5
        sty     $A6
        ldy     #$03
        jmp     L3087

        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L30C5

        bpl     LFF2C
        cpy     #$88
        beq     LFF22
        tya
        cpy     #$80
        beq     LFF30
        jmp     L30C5

LFF22:  txa
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        tax
        tya
        sta     $05C0,x
LFF2C:  rts

        pha
        stx     $A1
LFF30:  sty     $A2
        tay
        lda     #$00
        sta     $05C0,y
        tay
        lda     ($A1),y
        sta     $0500
        tay
        iny
        lda     #$9B
        bne     LFF46
LFF44:  lda     ($A1),y
LFF46:  sta     $0500,y
        dey
        bne     LFF44
        pla
        ldx     #$00
        ldy     #$05
        jsr     L30BC
        jmp     L30D2

        jsr     L306F
        jmp     L30D2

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
        jmp     L30D2

        stx     $A1
        ldy     $A1
        ldx     #$0B
        jmp     L311B

        jsr     L3087
        jmp     L30D2

        .byte   $02
        .byte   $53
        .byte   $3A
        .byte   $02
        eor     $3A
        .byte   $47
        and     ($4D),y
        and     ($00),y
        brk
        lsr     a
        and     ($53),y
        and     ($00),y
        brk
        pha
        lda     #$00
        jsr     L3115
        lda     #$0C
        sta     $A3
        lda     #$00
        ldx     $3153
        ldy     $3154
        jsr     L30EB
        lda     #$06
        jsr     L3115
        pla
        sta     $A4
        and     #$30
        eor     #$1C
        sta     $A3
        lda     #$06
        ldx     $314D
        ldy     $314E
        jmp     L30EB

        sta     $55
        stx     $56
        sty     $54
        rts

        jsr     L3187
        lda     $02FD
        sta     $02FB
        lda     $314D
        sta     $A5
        lda     $314E
        sta     $A6
        lda     #$00
        sta     $A3
        sta     $A4
        lda     #$06
        rts

        jsr     L318E
        ldy     #$11
        jmp     L3141

        jsr     L3187
        lda     #$06
        ldx     $02FD
        jmp     L3138

        rts

