; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-12-02 16:43:54
; Input file: hello.obj
; Page:       1


        .setcpu "6502"

L000A           := $000A
L2164           := $2164
L3003           := $3003
L3014           := $3014
L301B           := $301B
L301F           := $301F
L3054           := $3054
L306E           := $306E
L307B           := $307B
L3094           := $3094
L6F6C           := $6F6C
LE456           := $E456
        jmp     L3003

        jmp     L3014

        ora     $6548
        jmp     (L6F6C)

        bit     $7720
        .byte   $6F
        .byte   $72
        jmp     (L2164)

        ldx     #$30
        lda     #$06
        jsr     L3094
        jmp     L301B

        rts

        asl     a
        asl     a
        asl     a
        asl     a
        tax
        tya
        sta     $0342,x
        lda     $A3
        beq     LFF94
        sta     $034A,x
        lda     $A4
        sta     $034B,x
        lda     #$00
LFF94:  tay
        sta     $0349,x
        lda     ($A5),y
        sta     $0348,x
        beq     LFFB1
        clc
        lda     $A5
        adc     #$01
        sta     $0344,x
        lda     $A6
        adc     #$00
        sta     $0345,x
        jmp     LE456

LFFB1:  rts

        stx     $A5
        sty     $A6
        ldx     #$00
        stx     $A3
        ldy     #$09
        jsr     L301F
        bne     LFFCB
        lda     #$0B
        sta     $0342,x
        lda     #$9B
        jmp     LE456

LFFCB:  rts

        jmp     (L000A)

        tsx
        stx     $04C1
        ldy     #$80
        tya
        jmp     L306E

        bpl     LFFF1
        cpy     #$88
        beq     LFFE7
        tya
        cpy     #$80
        beq     LFFF5
        jmp     L306E

LFFE7:  txa
        lsr     a
        lsr     a
        lsr     a
        lsr     a
        tax
        tya
        sta     $05C0,x
LFFF1:  rts

        stx     $A1
        tax
LFFF5:  ldy     $A1
        lda     $B7
        jsr     L3054
        jmp     L307B

        rts

