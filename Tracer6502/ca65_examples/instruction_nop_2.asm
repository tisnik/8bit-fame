.CODE


.proc main
        nop                     ; standardní instrukc NOP
        .byte $04               ; neoficiální instrukce NOP
        .byte $14               ; neoficiální instrukce NOP
        .byte $34               ; neoficiální instrukce NOP
        .byte $44               ; neoficiální instrukce NOP
        .byte $54               ; neoficiální instrukce NOP
        .byte $64               ; neoficiální instrukce NOP
        .byte $74               ; neoficiální instrukce NOP
        .byte $d4               ; neoficiální instrukce NOP
        .byte $f4               ; neoficiální instrukce NOP
        .byte $0C               ; neoficiální instrukce NOP
        .byte $1C               ; neoficiální instrukce NOP
        .byte $3C               ; neoficiální instrukce NOP
        .byte $5C               ; neoficiální instrukce NOP
        .byte $7C               ; neoficiální instrukce NOP
        .byte $DC               ; neoficiální instrukce NOP
        .byte $FC               ; neoficiální instrukce NOP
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
