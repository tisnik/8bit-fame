.CODE


.proc main
	lda #$f1                 ; maska
	ldx #$1f                 ; maska

        .byte $8f                ; maskování A & X -> [1234]
	.word 1234

        ldy 1234                 ; otestování, co je uloženo v paměti na adrese [1234]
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
