/*
 * Tracer6502 -- MOS 6502 Tracer
 *
 * Copyright © 2026 Pavel Tišnovský
 *
 * This file is licensed under the terms of the 2-clause BSD license. Please
 * see the LICENSE file in the root project directory for the full text.
 */

#include <errno.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

#include "fake6502.h"
#include "tracer6502.h"

#define MEM_SIZE 65536

/* Memory accessible by MOS6502, filled by zeros automatically */
uint8_t memory[MEM_SIZE];

/* Reads one byte from emulated memory */
/* Required by fake6502 */
uint8_t read6502(uint16_t address) {
    return memory[address];
}

/* Write one byte into emulated memory */
/* Required by fake6502 */
void write6502(uint16_t address, uint8_t value) {
    memory[address] = value;
}

/* Reads an entire binary file into a newly allocated buffer */
int read_file(const char *path, unsigned char **data, long *size) {
    FILE *f = fopen(path, "rb");
    if (!f) {
        return 1;
    }

    if (fseek(f, 0, SEEK_END) != 0) {
        fclose(f);
        return -1;
    }
    long length = ftell(f);
    if (length < 0 || fseek(f, 0, SEEK_SET) != 0) {
        fclose(f);
        return 1;
    }

    unsigned char *buffer = malloc(length ? (size_t)length : 1);
    if (!buffer) {
        fclose(f);
        return -1;
    }

    size_t n = fread(buffer, 1, (size_t)length, f);
    if (n != (size_t)length || ferror(f)) {
        free(buffer);
        fclose(f);
        return 1;
    }

    fclose(f);
    *data = buffer;
    *size = length;
    return 0;
}

/* Loads an Atari XEX file's segments into emulated memory. */
/* Expects the XEX file to begin with the two-byte `$FF $FF` header. Each */
/* segment contains a little-endian start address, end address, and the bytes */
/* to copy into that address range. */
int read_xex_file_into_memory(const char *filename) {
    unsigned char *bytes = NULL;
    long           size = 0;

    int status = read_file(filename, &bytes, &size);
    if (status != 0) {
        puts("Error reading XEX file");
        return 1;
    }
    printf("Read XEX file of size %ld bytes\n", size);

    if (size < 2) {
        puts("Missing XEX header");
        free(bytes);
        return 1;
    }

    if (bytes[0] != 0xff || bytes[1] != 0xff) {
        puts("Broken XEX header, should be $ff $ff");
        free(bytes);
        return 1;
    }

    if (size < 6) {
        puts("Missing the first segment");
        free(bytes);
        return 1;
    }

    long index = 2;

    while (index < size) {
        printf("\nCurrent index in XEX file: %ld\n", index);

        /* skip optional $FF $FF headers that may precede any segment */
        /* note: the might be more such headers used (unlikely) */
        while (size - index >= 2 && bytes[index] == 0xff && bytes[index + 1] == 0xff) {
            index += 2;
        }

        if (index >= size) {
            puts("Segment is longer that it's declared size");
            free(bytes);
            return 1;
        }

        if (size - index < 4) {
            puts("Incomplete segment header");
            free(bytes);
            return 1;
        }

        uint16_t segment_start_address, segment_end_address;
        segment_start_address = (uint16_t)bytes[index] + (bytes[index + 1] << 8);
        segment_end_address = (uint16_t)bytes[index + 2] + (bytes[index + 3] << 8);
        index += 4;

        printf("Segment start address: $%04x\n", segment_start_address);
        printf("Segment end address:   $%04x\n", segment_end_address);

        if (segment_end_address < segment_start_address) {
            puts("Invalid segment address range");
            free(bytes);
            return 1;
        }

        /* must be long: to be able to read segment with 65536 bytes (unlikely) */
        long length = segment_end_address - segment_start_address + 1;

        /* check if the XEX file is truncated */
        if (length > size - index) {
            puts("Incomplete segment payload");
            free(bytes);
            return 1;
        }

        memcpy(memory + segment_start_address, bytes + index, length);
        printf("Copied segment (%ld bytes) into memory block $%04x..$%04x\n", length, segment_start_address, segment_end_address);

        index += length;
    }

    printf("\nAtari memory has been initialized\n");

    free(bytes);
    return 0;
}

/* All addressing modes used on MOS 6502 */
typedef enum {
    IMP,
    ACC,
    IMM,
    ZP,
    ZPX,
    ZPY,
    ABS,
    ABSX,
    ABSY,
    IND,
    INDX,
    INDY,
    REL,
    INVALID
} AddressMode;

/* Mnemonic (instruction name) and addressing mode for one opcode */
typedef struct {
    const char *name;
    AddressMode mode;
} Op;

/**
 * Opcode metadata table indexed by the 8-bit opcode.
 *
 * Entries not explicitly initialized have a NULL name and `IMP` as their
 * zero-initialized mode; the disassembler treats NULL names as unsupported.
 */
static const Op ops[256] = {
    /* 00 */
    [0x00] = {"BRK", IMP},
    [0x01] = {"ORA", INDX},
    [0x04] = {"NOP (!)", ZP},
    [0x05] = {"ORA", ZP},
    [0x06] = {"ASL", ZP},
    [0x08] = {"PHP", IMP},
    [0x09] = {"ORA", IMM},
    [0x0A] = {"ASL", ACC},
    [0x0B] = {"ANC (!)", IMM},
    [0x0C] = {"NOP (!)", ABS},
    [0x0D] = {"ORA", ABS},
    [0x0E] = {"ASL", ABS},

    /* 10 */
    [0x10] = {"BPL", REL},
    [0x11] = {"ORA", INDY},
    [0x14] = {"NOP (!)", ZPX},
    [0x15] = {"ORA", ZPX},
    [0x16] = {"ASL", ZPX},
    [0x18] = {"CLC", IMP},
    [0x19] = {"ORA", ABSY},
    [0x1A] = {"NOP (!)", IMP},
    [0x1C] = {"NOP (!)", ABSX},
    [0x1D] = {"ORA", ABSX},
    [0x1E] = {"ASL", ABSX},

    /* 20 */
    [0x20] = {"JSR", ABS},
    [0x21] = {"AND", INDX},
    [0x23] = {"RLA (!)", INDX},
    [0x24] = {"BIT", ZP},
    [0x25] = {"AND", ZP},
    [0x26] = {"ROL", ZP},
    [0x27] = {"RLA (!)", ZP},
    [0x28] = {"PLP", IMP},
    [0x29] = {"AND", IMM},
    [0x2A] = {"ROL", ACC},
    [0x2C] = {"BIT", ABS},
    [0x2D] = {"AND", ABS},
    [0x2E] = {"ROL", ABS},
    [0x2F] = {"RLA (!)", ABS},

    /* 30 */
    [0x30] = {"BMI", REL},
    [0x31] = {"AND", INDY},
    [0x33] = {"RLA (!)", INDY},
    [0x34] = {"NOP (!)", ZPX},
    [0x35] = {"AND", ZPX},
    [0x36] = {"ROL", ZPX},
    [0x37] = {"RLA (!)", ZPX},
    [0x38] = {"SEC", IMP},
    [0x39] = {"AND", ABSY},
    [0x3B] = {"RLA (!)", ABSY},
    [0x3A] = {"NOP (!)", IMP},
    [0x3C] = {"NOP (!)", ABSX},
    [0x3D] = {"AND", ABSX},
    [0x3E] = {"ROL", ABSX},
    [0x3F] = {"RLA (!)", ABSX},

    /* 40 */
    [0x40] = {"RTI", IMP},
    [0x41] = {"EOR", INDX},
    [0x44] = {"NOP (!)", ZP},
    [0x45] = {"EOR", ZP},
    [0x46] = {"LSR", ZP},
    [0x48] = {"PHA", IMP},
    [0x49] = {"EOR", IMM},
    [0x4A] = {"LSR", ACC},
    [0x4C] = {"JMP", ABS},
    [0x4D] = {"EOR", ABS},
    [0x4E] = {"LSR", ABS},

    /* 50 */
    [0x50] = {"BVC", REL},
    [0x51] = {"EOR", INDY},
    [0x54] = {"NOP (!)", ZPX},
    [0x55] = {"EOR", ZPX},
    [0x56] = {"LSR", ZPX},
    [0x58] = {"CLI", IMP},
    [0x59] = {"EOR", ABSY},
    [0x5A] = {"NOP (!)", IMP},
    [0x5C] = {"NOP (!)", ABSX},
    [0x5D] = {"EOR", ABSX},
    [0x5E] = {"LSR", ABSX},

    /* 60 */
    [0x60] = {"RTS", IMP},
    [0x61] = {"ADC", INDX},
    [0x64] = {"NOP (!)", ZP},
    [0x65] = {"ADC", ZP},
    [0x66] = {"ROR", ZP},
    [0x68] = {"PLA", IMP},
    [0x69] = {"ADC", IMM},
    [0x6A] = {"ROR", ACC},
    [0x6C] = {"JMP", IND},
    [0x6D] = {"ADC", ABS},
    [0x6E] = {"ROR", ABS},

    /* 70 */
    [0x70] = {"BVS", REL},
    [0x71] = {"ADC", INDY},
    [0x74] = {"NOP (!)", ZPX},
    [0x75] = {"ADC", ZPX},
    [0x76] = {"ROR", ZPX},
    [0x78] = {"SEI", IMP},
    [0x79] = {"ADC", ABSY},
    [0x7A] = {"NOP (!)", IMP},
    [0x7C] = {"NOP (!)", ABSX},
    [0x7D] = {"ADC", ABSX},
    [0x7E] = {"ROR", ABSX},

    /* 80 */
    [0x80] = {"NOP (!)", IMM},
    [0x81] = {"STA", INDX},
    [0x82] = {"NOP (!)", IMM},
    [0x83] = {"SAX (!)", INDX},
    [0x84] = {"STY", ZP},
    [0x85] = {"STA", ZP},
    [0x86] = {"STX", ZP},
    [0x87] = {"SAX (!)", ZP},
    [0x88] = {"DEY", IMP},
    [0x89] = {"NOP (!)", IMM},
    [0x8A] = {"TXA", IMP},
    [0x8C] = {"STY", ABS},
    [0x8D] = {"STA", ABS},
    [0x8E] = {"STX", ABS},
    [0x8F] = {"SAX (!)", ABS},

    /* 90 */
    [0x90] = {"BCC", REL},
    [0x91] = {"STA", INDY},
    [0x94] = {"STY", ZPX},
    [0x95] = {"STA", ZPX},
    [0x96] = {"STX", ZPY},
    [0x97] = {"SAX (!)", ZPY},
    [0x98] = {"TYA", IMP},
    [0x99] = {"STA", ABSY},
    [0x9A] = {"TXS", IMP},
    [0x9D] = {"STA", ABSX},

    /* A0 */
    [0xA0] = {"LDY", IMM},
    [0xA1] = {"LDA", INDX},
    [0xA2] = {"LDX", IMM},
    [0xA3] = {"LAX (!)", INDX},
    [0xA4] = {"LDY", ZP},
    [0xA5] = {"LDA", ZP},
    [0xA6] = {"LDX", ZP},
    [0xA7] = {"LAX (!)", ZP},
    [0xA8] = {"TAY", IMP},
    [0xA9] = {"LDA", IMM},
    [0xAA] = {"TAX", IMP},
    [0xAC] = {"LDY", ABS},
    [0xAD] = {"LDA", ABS},
    [0xAE] = {"LDX", ABS},
    [0xAF] = {"LAX (!)", ABS},

    /* B0 */
    [0xB0] = {"BCS", REL},
    [0xB1] = {"LDA", INDY},
    [0xB3] = {"LAX (!)", INDY},
    [0xB4] = {"LDY", ZPX},
    [0xB5] = {"LDA", ZPX},
    [0xB6] = {"LDX", ZPY},
    [0xB7] = {"LAX (!)", ZPY},
    [0xB8] = {"CLV", IMP},
    [0xB9] = {"LDA", ABSY},
    [0xBA] = {"TSX", IMP},
    [0xBC] = {"LDY", ABSX},
    [0xBD] = {"LDA", ABSX},
    [0xBE] = {"LDX", ABSY},
    [0xBF] = {"LAX (!)", ABSY},

    /* C0 */
    [0xC0] = {"CPY", IMM},
    [0xC1] = {"CMP", INDX},
    [0xC2] = {"NOP (!)", IMM},
    [0xC4] = {"CPY", ZP},
    [0xC5] = {"CMP", ZP},
    [0xC6] = {"DEC", ZP},
    [0xC8] = {"INY", IMP},
    [0xC9] = {"CMP", IMM},
    [0xCA] = {"DEX", IMP},
    [0xCC] = {"CPY", ABS},
    [0xCD] = {"CMP", ABS},
    [0xCE] = {"DEC", ABS},

    /* D0 */
    [0xD0] = {"BNE", REL},
    [0xD1] = {"CMP", INDY},
    [0xD4] = {"NOP (!)", ZPX},
    [0xD5] = {"CMP", ZPX},
    [0xD6] = {"DEC", ZPX},
    [0xD8] = {"CLD", IMP},
    [0xD9] = {"CMP", ABSY},
    [0xDA] = {"NOP (!)", IMP},
    [0xDC] = {"NOP (!)", ABSX},
    [0xDD] = {"CMP", ABSX},
    [0xDE] = {"DEC", ABSX},

    /* E0 */
    [0xE0] = {"CPX", IMM},
    [0xE1] = {"SBC", INDX},
    [0xE2] = {"NOP (!)", IMM},
    [0xE4] = {"CPX", ZP},
    [0xE5] = {"SBC", ZP},
    [0xE6] = {"INC", ZP},
    [0xE8] = {"INX", IMP},
    [0xE9] = {"SBC", IMM},
    [0xEA] = {"NOP", IMP},
    [0xEC] = {"CPX", ABS},
    [0xED] = {"SBC", ABS},
    [0xEE] = {"INC", ABS},

    /* F0 */
    [0xF0] = {"BEQ", REL},
    [0xF1] = {"SBC", INDY},
    [0xF4] = {"NOP (!)", ZPX},
    [0xF5] = {"SBC", ZPX},
    [0xF6] = {"INC", ZPX},
    [0xF8] = {"SED", IMP},
    [0xF9] = {"SBC", ABSY},
    [0xFA] = {"NOP (!)", IMP},
    [0xFC] = {"NOP (!)", ABSX},
    [0xFD] = {"SBC", ABSX},
    [0xFE] = {"INC", ABSX}};

/* Returns the encoded length of an instruction */
static int instruction_length(AddressMode m) {
    switch (m) {
    case IMP:
    case ACC:
        return 1;
    case ABS:
    case ABSX:
    case ABSY:
    case IND:
        return 3;
    case IMM:
    case ZP:
    case ZPX:
    case ZPY:
    case INDX:
    case INDY:
    case REL:
        return 2;
    default:
        return 0;
    }
}

/**
 * Prints a human-readable disassembly of the instruction at PC.
 *
 * The instruction bytes are read from the global emulated memory array.
 * Relative branch operands are displayed as their calculated destination.
 */
void disassemble(uint16_t PC) {
    unsigned char opcode = read6502(PC);

    const Op op = ops[opcode];
    int      len = instruction_length(op.mode);

    if (!op.name || len == 0) {
        printf("%04X  .byte $%02X  ; unknown/unsupported opcode\n",
               PC, opcode);
        return;
    }
    /* one byte after opcode: constant or relative offset */
    uint8_t lo = read6502(PC + 1);

    /* two bytes after opcode: address */
    uint16_t addr = lo | ((uint16_t)read6502(PC + 2) << 8);

    printf("%04X  %-3s", PC, op.name);

    switch (op.mode) {
    case IMP:
        break;
    case ACC:
        printf(" A");
        break;
    case IMM:
        printf(" #$%02X", lo);
        break;
    case ZP:
        printf(" $%02X", lo);
        break;
    case ZPX:
        printf(" $%02X,X", lo);
        break;
    case ZPY:
        printf(" $%02X,Y", lo);
        break;
    case ABS:
        printf(" $%04X", addr);
        break;
    case ABSX:
        printf(" $%04X,X", addr);
        break;
    case ABSY:
        printf(" $%04X,Y", addr);
        break;
    case IND:
        printf(" ($%04X)", addr);
        break;
    case INDX:
        printf(" ($%02X,X)", lo);
        break;
    case INDY:
        printf(" ($%02X),Y", lo);
        break;
    case REL: {
        int8_t   offset = (int8_t)lo;
        uint16_t target = (uint16_t)(PC + 2 + offset);
        printf(" $%04X", target);
        break;
    }
    default:
        break;
    }
    putchar('\n');
}

/**
 * Runs the emulator while printing a register and instruction trace.
 *
 * Reads the program start address from the Atari INITAD vector at `$02E2`,
 * resets the CPU, sets the program counter to that address, then repeatedly
 * steps the processor and prints its state. Tracing stops when the stack
 * pointer reaches the current termination threshold.
 */
void trace(void) {
    const uint16_t INIT_AD = 0x02e2;
    uint16_t       start_address = read6502(INIT_AD) + (read6502(INIT_AD + 1) << 8);
    printf("Start address: $%04x\n", start_address);

    reset6502();
    PC = start_address;
    printf("PC=%04X ", PC);
    printf("SP=01%02X ", SP);
    printf("A=%02X X=%02X Y=%02X ", A, X, Y);
    printf("P=%02X initial state\n", getP());

    long int total_cycles = 0;
    while (1) {
        uint16_t oldPC = PC;
        int      cycles = step6502();
        total_cycles += cycles;
        printf("PC=%04X ", PC);
        printf("SP=01%02X ", SP);
        printf("A=%02X X=%02X Y=%02X ", A, X, Y);
        printf("P=%02X ", getP());
        printf("cycles=%d ", cycles);
        disassemble(oldPC);

        // stack underflow detection
        // (happen on the last RTS instruction)
        if (SP >= 254) {
            break;
        }
    }
    printf("Total cycles: %ld\n", total_cycles);
}

/**
 * Prints a hexadecimal memory dump.
 *
 * Each output row shows up to 16 bytes, their offsets from the start of
 * data.
 * The range is half-open: bytes from from up to, but not
 * including, to are printed.
 *
 * @param data   Pointer to the byte buffer; must not be NULL.
 * @param length Size of the buffer in bytes.
 * @param from   Starting byte offset, inclusive.
 * @param to     Ending byte offset, inclusive.
 *
 * If the pointer or range is invalid, prints an error to stderr and returns.
 * An empty valid range produces no output.
 */
static void hexdump(const unsigned char *data, size_t length,
                    size_t from, size_t to) {
    if (data == NULL) {
        fprintf(stderr, "Atari memory was not initialized\n");
    }

    if (from > to || to >= length) {
        fprintf(stderr, "Invalid range\n");
        return;
    }

    /* exclusive end; safe because to < length */
    size_t end = to + 1;
    printf("Address range: %04zx - %04zx\n", from, to);

    for (size_t i = from; i < end; ) {
        /* last row might be shorter than 16 bytes */
        size_t count = end - i < 16 ? end - i : 16;
        size_t row_end = i + count;

        /* address */
        printf("%04zx  ", i);

        /* print bytes on a row */
        for (size_t j = i; j < row_end; ++j) {
            printf("%02x ", data[j]);
        }

        /* for last row, print (optional) placeholders */
        for (size_t j = count; j < 16; ++j) {
            printf("   ");
        }
        putchar('\n');
        i = row_end;
    }
    putchar('\n');
}

/* command line options */
typedef struct {
    const char *input_file;
    int         have_before;
    int         have_after;
    uint16_t    before_from, before_to;
    uint16_t    after_from, after_to;
} Options;

/* Parse a hexadecimal "from:to" address range.
 * Returns 1 on success and stores the values in *from and *to;
 * returns 0 if the text is malformed or the range is out of bounds.
 */
static int parse_hex_address_range(const char *input_text, uint16_t *from, uint16_t *to) {
    char         *end;
    unsigned long first, last;

    /* parse the first address, stopping at the colon. */
    errno = 0;
    first = strtoul(input_text, &end, 16);
    if (errno != 0 || end == input_text || *end != ':') {
        fprintf(stderr, "unable to parse start address from given range: %s\n", input_text);
        return 0;
    }

    /* parse the second address, which must end at the string terminator. */
    const char *second_text = end + 1;
    errno = 0;
    last = strtoul(second_text, &end, 16);
    if (errno || end == second_text || *end != '\0') {
        fprintf(stderr, "unable to parse end address from given range: %s\n", input_text);
        return 0;
    }

    /* ensure both addresses fit in 16 bits and the range is in ascending order. */
    if (first > 0xFFFF || last > 0xFFFF || first > last) {
        fprintf(stderr, "start address is larger that end address\n");
        return 0;
    }

    /* store the validated addresses in the caller's output variables. */
    *from = (uint16_t)first;
    *to = (uint16_t)last;
    return 1;
}

/* Print the command-line syntax and the expected address format. */
static void display_usage(const char *program) {
    fprintf(stderr,
            "Usage: %s name_of_xex_file "
            "[--mem-dump-before from:to] "
            "[--mem-dump-after from:to]\n"
            "Addresses are hexadecimal 16-bit values; for example, 1000:1FFF.\n",
            program);
}

/* Parse command-line arguments and fill the supplied Options structure.
 * Returns EXIT_SUCCESS on success or EXIT_FAILURE if an argument is invalid.
 */
static int parse_cli_options(int argc, char *argv[], Options *opts) {
    /* start after the program name; advance by one or two arguments per option. */
    for (int i = 1; i < argc;) {
        /* both memory-dump options take an address range as their value. */
        if (strcmp(argv[i], "--mem-dump-before") == 0 ||
            strcmp(argv[i], "--mem-dump-after") == 0) {

            /* remember which option was provided so its range can be stored. */
            int is_before = strcmp(argv[i], "--mem-dump-before") == 0;
            if (i + 1 >= argc) {
                fprintf(stderr, "Missing address range after %s\n", argv[i]);
                display_usage(argv[0]);
                return EXIT_FAILURE;
            }

            /* parse and validate the range that follows the option. */
            uint16_t from, to;
            if (!parse_hex_address_range(argv[i + 1], &from, &to)) {
                fprintf(stderr, "Invalid address range: %s\n", argv[i + 1]);
                display_usage(argv[0]);
                return EXIT_FAILURE;
            }

            /* reject duplicate options; otherwise save the selected range. */
            if (is_before) {
                if (opts->have_before) {
                    fprintf(stderr, "--mem-dump-before specified more than once\n");
                    return EXIT_FAILURE;
                }
                opts->have_before = 1;
                opts->before_from = from;
                opts->before_to = to;
            } else {
                if (opts->have_after) {
                    fprintf(stderr, "--mem-dump-after specified more than once\n");
                    return EXIT_FAILURE;
                }
                opts->have_after = 1;
                opts->after_from = from;
                opts->after_to = to;
            }

            /* consume the option and its range argument. */
            i += 2;
        } else if (argv[i][0] == '-') {
            /* any unrecognized argument beginning with '-' is treated as an option. */
            fprintf(stderr, "Unknown option: %s\n", argv[i]);
            display_usage(argv[0]);
            return EXIT_FAILURE;
        } else {
            /* accept one positional input filename and reject additional ones. */
            if (opts->input_file) {
                fprintf(stderr, "Unexpected extra argument: %s\n", argv[i]);
                display_usage(argv[0]);
                return EXIT_FAILURE;
            }
            opts->input_file = argv[i++];
        }
    }

    /* an input filename is required. */
    if (!opts->input_file) {
        display_usage(argv[0]);
        return EXIT_FAILURE;
    }
    return EXIT_SUCCESS;
}

/**
 * Loads the configured XEX file and traces its execution.
 *
 * @param argc Number of command-line arguments
 * @param argv Command-line arguments
 * @return `0` on success; a nonzero status if loading or initialization fails.
 */
int main(int argc, char **argv) {
    /* initialize all option fields to zero, then parse the command line. */
    Options opts = {0};
    int     result = parse_cli_options(argc, argv, &opts);

    /* stop if parsing failed. */
    if (result != EXIT_SUCCESS) {
        return result;
    }

    const char *filename = opts.input_file;

    int status = read_xex_file_into_memory(filename);

    if (status != 0) {
        puts("Read/init error");
        return status;
    }

    if (opts.have_before) {
        puts("\nMemory dump before tracing");
        hexdump(memory, MEM_SIZE, opts.before_from, opts.before_to);
    }

    trace();

    if (opts.have_after) {
        puts("\nMemory dump after tracing");
        hexdump(memory, MEM_SIZE, opts.after_from, opts.after_to);
    }

    return EXIT_SUCCESS;
}
