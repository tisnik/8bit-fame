; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-30 23:02:40
; Input file: inc_long.obj
; Page:       1


        .setcpu "6502"

L3010           := $3010
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        brk
        jmp     L3010

        ldy     #$01
        sty     $3000
        lda     #$EA
        sta     $3002
        lda     #$60
        sta     $3001
        lda     #$75
        sta     $3004
        lda     #$30
        sta     $3003
        lda     #$05
        sta     $AE
        lda     #$30
        sta     $AF
        lda     $AF
        pha
        lda     $AE
        pha
        lda     #$40
        sta     $C4
        lda     #$42
        sta     $C5
        lda     #$0F
        sta     $C6
        lda     #$00
        sta     $C7
        pla
        sta     $AE
        pla
        sta     $AF
        lda     $C4
        dey
        sta     ($AE),y
        lda     $C5
        iny
        sta     ($AE),y
        lda     $C6
        iny
        sta     ($AE),y
        lda     $C7
        iny
        sta     ($AE),y
        lda     #$09
        sta     $AE
        lda     #$30
        sta     $AF
        lda     $AF
        pha
        lda     $AE
        pha
        lda     #$40
        sta     $C4
        lda     #$42
        sta     $C5
        lda     #$0F
        sta     $C6
        lda     #$00
        sta     $C7
        pla
        sta     $AE
        pla
        sta     $AF
        lda     $C4
        ldy     #$00
        sta     ($AE),y
        lda     $C5
        iny
        sta     ($AE),y
        lda     $C6
        iny
        sta     ($AE),y
        lda     $C7
        iny
        sta     ($AE),y
        inc     $3000
        inc     $3001
        bne     LFED4
        inc     $3002
LFED4:  inc     $3003
        bne     LFEDC
        inc     $3004
LFEDC:  lda     #$05
        sta     $AE
        lda     #$30
        sta     $AF
        lda     $AF
        pha
        lda     $AE
        pha
        lda     $3005
        pha
        lda     $3006
        pha
        lda     $3007
        pha
        lda     $3008
        pha
        pla
        sta     $C7
        pla
        sta     $C6
        pla
        sta     $C5
        pla
        sta     $C4
        lda     $C4
        pha
        lda     $C5
        pha
        lda     $C6
        pha
        lda     $C7
        pha
        ldy     #$01
        sty     $C4
        lda     #$00
        sta     $C5
        sta     $C6
        sta     $C7
        lda     $C4
        sta     $C0
        lda     $C5
        sta     $C1
        lda     $C6
        sta     $C2
        lda     $C7
        sta     $C3
        pla
        sta     $85
        pla
        sta     $84
        pla
        sta     $83
        pla
        sta     $82
        clc
        lda     $82
        adc     $C0
        sta     $C4
        lda     $83
        adc     $C1
        sta     $C5
        lda     $84
        adc     $C2
        sta     $C6
        lda     $85
        adc     $C3
        sta     $C7
        pla
        sta     $AE
        pla
        sta     $AF
        lda     $C4
        dey
        sta     ($AE),y
        lda     $C5
        iny
        sta     ($AE),y
        lda     $C6
        iny
        sta     ($AE),y
        lda     $C7
        iny
        sta     ($AE),y
        lda     #$09
        sta     $AE
        lda     #$30
        sta     $AF
        lda     $AF
        pha
        lda     $AE
        pha
        lda     $3009
        pha
        lda     $300A
        pha
        lda     $300B
        pha
        lda     $300C
        pha
        pla
        sta     $C7
        pla
        sta     $C6
        pla
        sta     $C5
        pla
        sta     $C4
        lda     $C4
        pha
        lda     $C5
        pha
        lda     $C6
        pha
        lda     $C7
        pha
        ldy     #$01
        sty     $C4
        lda     #$00
        sta     $C5
        sta     $C6
        sta     $C7
        lda     $C4
        sta     $C0
        lda     $C5
        sta     $C1
        lda     $C6
        sta     $C2
        lda     $C7
        sta     $C3
        pla
        sta     $85
        pla
        sta     $84
        pla
        sta     $83
        pla
        sta     $82
        clc
        lda     $82
        adc     $C0
        sta     $C4
        lda     $83
        adc     $C1
        sta     $C5
        lda     $84
        adc     $C2
        sta     $C6
        lda     $85
        adc     $C3
        sta     $C7
        pla
        sta     $AE
        pla
        sta     $AF
        lda     $C4
        dey
        sta     ($AE),y
        lda     $C5
        iny
        sta     ($AE),y
        lda     $C6
        iny
        sta     ($AE),y
        lda     $C7
        iny
        sta     ($AE),y
        rts

        rts

