#pragma once

#include <stdint.h>

int read_file(const char *path, unsigned char **data, long *size);
int read_xex_file_into_memory(const char *filename);
void disassemble(uint16_t PC);
void trace(void);
