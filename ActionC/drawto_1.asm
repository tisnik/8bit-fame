; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-02 16:43:54
; Input file: drawto_1.obj
; Page:       1


        .setcpu "6502"

L000A           := $000A
L3003           := $3003
L3020           := $3020
L3038           := $3038
L306D           := $306D
L3076           := $3076
L3083           := $3083
L309C           := $309C
L30C6           := $30C6
L30CC           := $30CC
L30E9           := $30E9
L30F2           := $30F2
L310A           := $310A
L3138           := $3138
L313F           := $313F
L315B           := $315B
L3163           := $3163
LE456           := $E456
        jmp     L3003

        lda     #$07
        jsr     L310A
        ldy     #$01
        sty     $02FD
        ldy     #$00
        ldx     #$00
        lda     #$0A
        jsr     L3163
        ldy     #$4F
        ldx     #$00
        lda     #$0A
        jsr     L315B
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
        jmp     L3038

        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L3076

        bpl     LFF2C
        cpy     #$88
        beq     LFF22
        tya
        cpy     #$80
        beq     LFF30
        jmp     L3076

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
        jsr     L306D
        jmp     L3083

        jsr     L3020
        jmp     L3083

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
        jmp     L3083

        stx     $A1
        ldy     $A1
        ldx     #$0B
        jmp     L30CC

        jsr     L3038
        jmp     L3083

        .byte   $02
        .byte   $53
        .byte   $3A
        .byte   $02
        eor     $3A
        sed
LFF90:  bmi     LFF90
        bmi     LFF94
LFF94:  brk
        .byte   $FB
        bmi     LFF9C
        and     ($00),y
        brk
        pha
LFF9C:  lda     #$00
        jsr     L30C6
        lda     #$0C
        sta     $A3
        lda     #$00
        ldx     $3104
        ldy     $3105
        jsr     L309C
        lda     #$06
        jsr     L30C6
        pla
        sta     $A4
        and     #$30
        eor     #$1C
        sta     $A3
        lda     #$06
        ldx     $30FE
        ldy     $30FF
        jmp     L309C

        sta     $55
        stx     $56
        sty     $54
        rts

        jsr     L3138
        lda     $02FD
        sta     $02FB
        lda     $30FE
        sta     $A5
        lda     $30FF
        sta     $A6
        lda     #$00
        sta     $A3
        sta     $A4
        lda     #$06
        rts

        jsr     L313F
        ldy     #$11
        jmp     L30F2

        jsr     L3138
        lda     #$06
        ldx     $02FD
        jmp     L30E9

        rts

