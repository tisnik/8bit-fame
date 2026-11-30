; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: fill_screen_1.obj
; Page:       1


        .setcpu "6502"

L3009           := $3009
L3051           := $3051
L3084           := $3084
L3088           := $3088
L3092           := $3092
L3096           := $3096
L30A7           := $30A7
L30CB           := $30CB
L30ED           := $30ED
        brk
        brk
        brk
        brk
        brk
        brk
        jmp     L3009

        lda     $59
        sta     $3001
        lda     $58
        sta     $3000
        lda     #$00
        sta     $85
        lda     #$05
        sta     $84
        lda     #$28
        ldx     #$00
        jsr     L30ED
        sta     $AC
        txa
        sta     $AD
        clc
        lda     $AC
        adc     $3000
        sta     $AC
        lda     $AD
        adc     $3001
        sta     $AD
        sec
        lda     $AC
        sbc     #$01
        sta     $3002
        lda     $AD
        sbc     #$00
        sta     $3003
        lda     $3001
        sta     $3005
        lda     $3000
        sta     $3004
        lda     $3002
        cmp     $3004
        lda     $3003
        sbc     $3005
        bcs     LFF3F
        jmp     L3084

LFF3F:  ldy     #$21
        ldx     $3005
        lda     $3004
        jsr     L3088
        lda     #$FE
        cmp     $3004
        lda     #$FF
        sbc     $3005
        bcc     LFF61
        inc     $3004
        bne     LFF5E
        inc     $3005
LFF5E:  jmp     L3051

LFF61:  jmp     L3084

        rts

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
        jsr     L3096
LFF8D:  sta     $82
        stx     $83
        lda     $85
        bpl     LFFA3
        tax
        eor     $D3
        sta     $D3
        lda     $84
        jsr     L3096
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

        jsr     L30A7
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
        jsr     L30CB
        lda     $83
        ldx     $84
        jsr     L30CB
        jmp     L3092

        rts

