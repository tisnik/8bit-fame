ca65 V2.18 - Fedora 2.19-15.fc44
Main file   : instruction_nop_3.asm
Current file: instruction_nop_3.asm

000000r 1               .CODE
000000r 1               
000000r 1               
000000r 1               .proc main
000000r 1  EA                   nop                     ; standardní instrukc NOP
000001r 1  04                   .byte $04               ; neoficiální instrukce NOP     zeropage        2
000002r 1  00                   .byte $00               ; výplň
000003r 1  14                   .byte $14               ; neoficiální instrukce NOP     zeropage,X      2
000004r 1  00                   .byte $00               ; výplň
000005r 1  34                   .byte $34               ; neoficiální instrukce NOP     zeropage,X      2
000006r 1  00                   .byte $00               ; výplň
000007r 1  44                   .byte $44               ; neoficiální instrukce NOP     zeropage        2
000008r 1  00                   .byte $00               ; výplň
000009r 1  54                   .byte $54               ; neoficiální instrukce NOP     zeropage,X      2
00000Ar 1  00                   .byte $00               ; výplň
00000Br 1  64                   .byte $64               ; neoficiální instrukce NOP     zeropage        2
00000Cr 1  00                   .byte $00               ; výplň
00000Dr 1  74                   .byte $74               ; neoficiální instrukce NOP     zeropage,X      2
00000Er 1  00                   .byte $00               ; výplň
00000Fr 1  D4                   .byte $d4               ; neoficiální instrukce NOP     zeropage,X      2
000010r 1  00                   .byte $00               ; výplň
000011r 1  F4                   .byte $f4               ; neoficiální instrukce NOP     zeropage,X      2
000012r 1  00                   .byte $00               ; výplň
000013r 1  0C                   .byte $0C               ; neoficiální instrukce NOP     absolute        3
000014r 1  00 00                .word $0000             ; výplň
000016r 1  1C                   .byte $1C               ; neoficiální instrukce NOP     absolute,X      3
000017r 1  00 00                .word $0000             ; výplň
000019r 1  3C                   .byte $3C               ; neoficiální instrukce NOP     absolute,X      3
00001Ar 1  00 00                .word $0000             ; výplň
00001Cr 1  5C                   .byte $5C               ; neoficiální instrukce NOP     absolute,X      3
00001Dr 1  00 00                .word $0000             ; výplň
00001Fr 1  7C                   .byte $7C               ; neoficiální instrukce NOP     absolute,X      3
000020r 1  00 00                .word $0000             ; výplň
000022r 1  DC                   .byte $DC               ; neoficiální instrukce NOP     absolute,X      3
000023r 1  00 00                .word $0000             ; výplň
000025r 1  FC                   .byte $FC               ; neoficiální instrukce NOP     absolute,X      3
000026r 1  00 00                .word $0000             ; výplň
000028r 1  60                   rts
000029r 1               end:
000029r 1               .endproc
000029r 1               
000029r 1               
000029r 1               .segment "EXEHDR"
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
