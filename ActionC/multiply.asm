; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: multiply.obj
; Page:       1


        .setcpu "6502"

L3008           := $3008
L3065           := $3065
L3069           := $3069
L307A           := $307A
L309E           := $309E
L30C0           := $30C0
        brk
        brk
        brk
        brk
        brk
        jmp     L3008

        lda     #$2A
        sta     $3000
        ldy     #$00
        sty     $3002
        lda     #$2A
        sta     $3001
        sty     $3004
        lda     #$2A
        sta     $3003
        lda     #$00
        sta     $85
        lda     #$05
        sta     $84
        lda     $3000
        ldx     #$00
        jsr     L30C0
        sta     $3000
        lda     #$00
        sta     $85
        lda     #$05
        sta     $84
        lda     $3002
        tax
        lda     $3001
        jsr     L30C0
        sta     $3001
        txa
        sta     $3002
        lda     #$00
        sta     $85
        lda     #$05
        sta     $84
        lda     $3004
        tax
        lda     $3003
        jsr     L30C0
        sta     $3003
        txa
        sta     $3004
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
        jsr     L3069
LFF8D:  sta     $82
        stx     $83
        lda     $85
        bpl     LFFA3
        tax
        eor     $D3
        sta     $D3
        lda     $84
        jsr     L3069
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

        jsr     L307A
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
        jsr     L309E
        lda     $83
        ldx     $84
        jsr     L309E
        jmp     L3065

        rts

