# Xevion Core instruction set (v0.1)

Xevion Core is a tiny 8-bit educational virtual machine. All values and addresses are one byte. It has four 8-bit general-purpose registers (R0–R3), 256 bytes of memory, a program counter and a zero flag. Multi-byte instructions encode operands immediately after the opcode.

| Opcode | Mnemonic | Bytes | Meaning |
|---|---|---:|---|
| 00 | HALT | 1 | Stop execution |
| 10 | LDI reg, imm | 3 | Load immediate byte into register |
| 20 | ADD dst, src | 3 | Add registers, wrapping at 8 bits |
| 21 | SUB dst, src | 3 | Subtract registers, wrapping at 8 bits |
| 30 | LOAD reg, addr | 3 | Load memory byte |
| 31 | STORE reg, addr | 3 | Store register byte |
| 40 | JMP addr | 2 | Absolute jump |
| 41 | JZ addr | 2 | Jump if zero flag is set |
| 50 | OUT reg | 2 | Print register value to host stdout |

The emulator is a learning project and has no hardware execution mode, privilege levels, interrupts, memory protection or Linux ABI.
