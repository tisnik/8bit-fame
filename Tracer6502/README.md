# Tracer6502

MOS 6502 Tracer written in C.

## Features

- read machine code stored in XEX format
- start tracing from address stored in INIT_AD
- displays each instruction, together with number of cycles, and register values
- after RTS, the stack underflows: this marks the end of the program
- it is possible to show memory dump before and/or after tracing

## Usage

./tracer6502 name_of_xex_file [--mem-dump-before from:to] [--mem-dump-after from:to]

Addresses are hexadecimal 16-bit values; for example, 1000:1FFF.

### Usage example

./tracer6502 fill_screen_9.xex --mem-dump-before 3000:3020 --mem-dump-after 3000:3020


## TODO

- ability to specify breakpoint(s)

## Credits

The fake6502.c is a heavily bug-fixed and extended continuation of Fake6502 by Mike Chambers, Copyright © 2011-2013.
All new code made in fake6502.c is Copyright © 2024 by Ivo van poorten.
License is BSD 2-Clause.
