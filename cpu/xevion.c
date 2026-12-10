/*
 * Xevion Core — educational virtual CPU, version 0.1
 * This is a software emulator, not a physical CPU or a Linux kernel port.
 * Program files are whitespace-separated hexadecimal byte values.
 */
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define MEM_SIZE 256
#define REG_COUNT 4

enum { OP_HALT=0x00, OP_LDI=0x10, OP_ADD=0x20, OP_SUB=0x21,
       OP_LOAD=0x30, OP_STORE=0x31, OP_JMP=0x40, OP_JZ=0x41,
       OP_OUT=0x50 };
typedef struct {
    uint8_t r[REG_COUNT], mem[MEM_SIZE], pc, zero, halted;
    unsigned steps;
} CPU;

static int step(CPU *c) {
    uint8_t op, a, b;
    if (c->halted) return 0;
    op = c->mem[c->pc++];
    switch (op) {
    case OP_HALT:
        c->halted = 1;
        break;
    case OP_LDI:
        a = c->mem[c->pc++]; b = c->mem[c->pc++];
        if (a >= REG_COUNT) return -1;
        c->r[a] = b; c->zero = (b == 0);
        break;
    case OP_ADD: case OP_SUB:
        a = c->mem[c->pc++]; b = c->mem[c->pc++];
        if (a >= REG_COUNT || b >= REG_COUNT) return -1;
        c->r[a] = (uint8_t)(op == OP_ADD ? c->r[a] + c->r[b] : c->r[a] - c->r[b]);
        c->zero = (c->r[a] == 0);
        break;
    case OP_LOAD: case OP_STORE:
        a = c->mem[c->pc++]; b = c->mem[c->pc++];
        if (a >= REG_COUNT) return -1;
        if (op == OP_LOAD) c->r[a] = c->mem[b]; else c->mem[b] = c->r[a];
        c->zero = (c->r[a] == 0);
        break;
    case OP_JMP:
        c->pc = c->mem[c->pc];
        break;
    case OP_JZ:
        a = c->mem[c->pc++];
        if (c->zero) c->pc = a;
        break;
    case OP_OUT:
        a = c->mem[c->pc++];
        if (a >= REG_COUNT) return -1;
        printf("R%u = %u (0x%02X)\n", a, c->r[a], c->r[a]);
        break;
    default:
        fprintf(stderr, "Xevion Core: invalid opcode 0x%02X at %u\n", op, (unsigned)(c->pc - 1));
        return -1;
    }
    c->steps++;
    return 0;
}

int main(int argc, char **argv) {
    CPU cpu = {0};
    FILE *f;
    unsigned value;
    size_t n = 0;
    const unsigned limit = 10000;
    if (argc != 2) {
        fprintf(stderr, "Usage: %s program.xvm\n", argv[0]);
        return 2;
    }
    f = fopen(argv[1], "r");
    if (!f) { perror(argv[1]); return 2; }
    while (fscanf(f, "%x", &value) == 1) {
        if (value > 0xff || n >= MEM_SIZE) {
            fprintf(stderr, "Invalid byte or program too large\n");
            fclose(f); return 2;
        }
        cpu.mem[n++] = (uint8_t)value;
    }
    if (ferror(f)) { perror("read"); fclose(f); return 2; }
    fclose(f);
    if (n == 0) { fprintf(stderr, "Empty program\n"); return 2; }
    while (!cpu.halted && cpu.steps < limit) {
        if (step(&cpu) < 0) return 1;
    }
    if (!cpu.halted) { fprintf(stderr, "Execution limit reached\n"); return 1; }
    printf("Xevion Core halted after %u instructions.\n", cpu.steps);
    return 0;
}
