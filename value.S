/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE WRAPPER of the named inline form of word 10's value check (build 1, part R): one function whose body is the
 * form's macro of value.inc (AW_VALUE) and one `ret`, so that the proof harness (tools/refound/piece_proof.py, --word value --form asm --src tools/refound/core) can call the form alone and count its instructions and
 * bytes. The arguments are the System V AMD64 registers: %rdi the input block (AW_VAL_BLOCK_W bytes, value.inc), %rsi the choices (AW_VAL_N thing numbers); the answer is in %eax (0, or AW_REFUSED).
 *   uint32_t aw_value_piece(const uint32_t *blk, const uint32_t *chs)     AW_VALUE: 0 when the value lies inside its definition or the definition reads nothing, else AW_REFUSED
 * NON-GOAL: no offensive capability. */
#include "macros.inc"
#include "value.inc"
.code64
.text

.global aw_value_piece
.type aw_value_piece, @function
aw_value_piece:
    AW_VALUE %eax, %rdi, %rsi
    ret
.size aw_value_piece, . - aw_value_piece

.section .note.GNU-stack,"",@progbits
