/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE APPEND OF THE CORE (build 2, part C): one function, aw_append, that lays the rows of one allowed act
 * as pieces at the record's next lines, in order; each row is its fixed piece (fixed_piece.inc, the layout of part B) and its written text is part A's half (aw_piece_text_piece in piece_text.S), byte for byte
 * as tools/refound/fixed_piece.py to_piece reads the one writer's line. A thing the act births is told as NEW(i) and is filled with the number of row i's line. A write is laid whole or not at all:
 * when any row refuses, the pieces and the value area are given back and the next line does not move.
 * The macros are in core/append.inc (read by cpp, then by the assembler), with core/codec.inc and core/macros.inc before them. Proved by tools/refound/writer_proof.py.
 *   uint64_t aw_append(uint8_t *frame)   the frame of append.inc (AW_AP_FR_BYTES bytes): the answer is the count of rows laid, or AW_REFUSED with the refusal in the frame (AW_AP_FR_WHY).
 * NON-GOAL: no offensive capability. */
#include "macros.inc"
#include "codec.inc"
#include "append.inc"
.code64
.text

.global aw_append
.type aw_append, @function
aw_append:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbx
    movq $0, AW_AP_FR_WHY(%rbx)
    movq $0, AW_AP_FR_WHICH(%rbx)
    movq $0, AW_AP_FR_OLEN(%rbx)
    movq $0, AW_AP_FR_STAGED(%rbx)
    movq AW_AP_FR_ALEN(%rbx), %rax
    movq %rax, AW_AP_FR_CUR(%rbx)
    AW_AP_FRAME .Lap_refuse
    xorl %r12d, %r12d
.Lap_pass1:
    cmpq AW_AP_FR_NROWS(%rbx), %r12
    jae .Lap_pass2_init
    movq %r12, AW_AP_FR_WHICH(%rbx)
    AW_AP_ROW_SETUP
    AW_AP_ROW_FIELDS .Lap_refuse
    incq %r12
    jmp .Lap_pass1
.Lap_pass2_init:
    movq AW_AP_FR_NROWS(%rbx), %rax
    movq %rax, AW_AP_FR_STAGED(%rbx)
    xorl %r12d, %r12d
.Lap_pass2:
    cmpq AW_AP_FR_NROWS(%rbx), %r12
    jae .Lap_commit
    movq %r12, AW_AP_FR_WHICH(%rbx)
    AW_AP_TEXT .Lap_refuse
    incq %r12
    jmp .Lap_pass2
.Lap_commit:
    movq AW_AP_FR_NROWS(%rbx), %rax
    addq %rax, AW_AP_FR_NEXT(%rbx)
    movq AW_AP_FR_CUR(%rbx), %rax
    movq %rax, AW_AP_FR_ALEN(%rbx)
    movq AW_AP_FR_NROWS(%rbx), %rax
    movq %rax, AW_AP_FR_RESULT(%rbx)
    jmp .Lap_done
.Lap_refuse:
    AW_AP_UNDO
    movl $AW_REFUSED, %eax
    movq %rax, AW_AP_FR_RESULT(%rbx)
.Lap_done:
    movq AW_AP_FR_RESULT(%rbx), %rax
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.size aw_append, . - aw_append

.section .note.GNU-stack,"",@progbits
