ca65 V2.18 - Fedora 2.19-15.fc44
Main file   : instruction_nop.asm
Current file: instruction_nop.asm

000000r 1               .CODE
000000r 1               
000000r 1               
000000r 1               .proc main
000000r 1  EA                   nop                      ; standardní instrukc NOP
000001r 1  60           	rts
000002r 1               end:
000002r 1               .endproc
000002r 1               
000002r 1               
000002r 1               .segment "EXEHDR"
000000r 1  FF FF        .word   $ffff                   ; uvodni sekvence bajtu v souboru XEX
000002r 1  rr rr        .word   main                    ; zacatek kodoveho segmentu
000004r 1  rr rr        .word   main::end - 1           ; konec kodoveho segmentu
000006r 1               
000006r 1               
000006r 1               .segment "AUTOSTRT"             ; segment s pocatecni adresou
000000r 1  E2 02        .word   $02E2                   ; naplni se pouze adresy RUNAD a RUNAD+1
000002r 1  E3 02        .word   $02E3
000004r 1  rr rr        .word   main                    ; adresa vstupniho bodu do programu
000006r 1               
000006r 1               ; finito
000006r 1               
