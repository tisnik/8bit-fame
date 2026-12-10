# Tracer6502

MOS 6502 Tracer written in C.

## Features

- read machine code stored in XEX format
- start tracing from address stored in INIT_AD
- displays each instruction, together with number of cycles, and register values
- after RTS, the stack underflows: this marks the end of the program

## TODO

- ability to specify breakpoint(s)

## Credits

The fake6502.c is a heavily bug-fixed and extended continuation of Fake6502 by Mike Chambers, Copyright © 2011-2013.
All new code made in fake6502.c is Copyright © 2024 by Ivo van poorten.
License is BSD 2-Clause.
