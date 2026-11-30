; da65 V2.18 - Fedora 2.19-15.fc44
; Created:    2026-11-29 20:59:40
; Input file: lsh.obj
; Page:       1


        .setcpu "6502"

L3008           := $3008
        brk
        brk
        brk
        brk
        brk
        jmp     L3008

        ldy     #$01
        sty     $3000
        ldy     #$00
        sty     $3002
        iny
        sty     $3001
        ldy     #$00
        sty     $3004
        iny
        sty     $3003
        lda     $3000
        asl     a
        asl     a
        asl     a
        asl     a
        asl     a
        sta     $3000
        asl     $3001
        rol     $3002
        asl     $3001
        rol     $3002
        asl     $3001
        rol     $3002
        asl     $3001
        rol     $3002
        asl     $3001
        rol     $3002
        asl     $3003
        rol     $3004
        asl     $3003
        rol     $3004
        asl     $3003
        rol     $3004
        asl     $3003
        rol     $3004
        asl     $3003
        rol     $3004
        rts

        rts

