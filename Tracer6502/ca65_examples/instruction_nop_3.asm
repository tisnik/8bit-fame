.CODE


.proc main
        nop                     ; standardní instrukc NOP
        .byte $04               ; neoficiální instrukce NOP     zeropage        2
        .byte $00               ; výplň
        .byte $14               ; neoficiální instrukce NOP     zeropage,X      2
        .byte $00               ; výplň
        .byte $34               ; neoficiální instrukce NOP     zeropage,X      2
        .byte $00               ; výplň
        .byte $44               ; neoficiální instrukce NOP     zeropage        2
        .byte $00               ; výplň
        .byte $54               ; neoficiální instrukce NOP     zeropage,X      2
        .byte $00               ; výplň
        .byte $64               ; neoficiální instrukce NOP     zeropage        2
        .byte $00               ; výplň
        .byte $74               ; neoficiální instrukce NOP     zeropage,X      2
        .byte $00               ; výplň
        .byte $d4               ; neoficiální instrukce NOP     zeropage,X      2
        .byte $00               ; výplň
        .byte $f4               ; neoficiální instrukce NOP     zeropage,X      2
        .byte $00               ; výplň
        .byte $0C               ; neoficiální instrukce NOP     absolute        3
        .word $0000             ; výplň
        .byte $1C               ; neoficiální instrukce NOP     absolute,X      3
        .word $0000             ; výplň
        .byte $3C               ; neoficiální instrukce NOP     absolute,X      3
        .word $0000             ; výplň
        .byte $5C               ; neoficiální instrukce NOP     absolute,X      3
        .word $0000             ; výplň
        .byte $7C               ; neoficiální instrukce NOP     absolute,X      3
        .word $0000             ; výplň
        .byte $DC               ; neoficiální instrukce NOP     absolute,X      3
        .word $0000             ; výplň
        .byte $FC               ; neoficiální instrukce NOP     absolute,X      3
        .word $0000             ; výplň
        rts
end:
.endproc


.segment "EXEHDR"
.word   $ffff                   ; uvodni sekvence bajtu v souboru XEX
.word   main                    ; zacatek kodoveho segmentu
.word   main::end - 1           ; konec kodoveho segmentu


.segment "AUTOSTRT"             ; segment s pocatecni adresou
.word   $02E2                   ; naplni se pouze adresy RUNAD a RUNAD+1
.word   $02E3
.word   main                    ; adresa vstupniho bodu do programu

; finito
