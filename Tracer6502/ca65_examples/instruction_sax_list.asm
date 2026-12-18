ca65 V2.18 - Fedora 2.19-15.fc44
Main file   : instruction_sax.asm
Current file: instruction_sax.asm

000000r 1               .CODE
000000r 1               
000000r 1               
000000r 1               .proc main
000000r 1  A9 F1        	lda #$f1                 ; maska
000002r 1  A2 1F        	ldx #$1f                 ; maska
000004r 1               
000004r 1  8F                   .byte $8f                ; maskování A & X -> [1234]
000005r 1  D2 04        	.word 1234
000007r 1               
000007r 1  AC D2 04             ldy 1234                 ; otestování, co je uloženo v paměti na adrese [1234]
00000Ar 1  60           	rts
00000Br 1               end:
00000Br 1               .endproc
00000Br 1               
00000Br 1               
00000Br 1               .segment "EXEHDR"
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
