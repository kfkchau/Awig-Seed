/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READER OF THE KIND DIMENSION (build 1, part L; design/95 G9). A reader answers one question of one kind of
 * condition from the rows of the record, laid as fixed pieces (tools/refound/fixed_piece.py: row k at (k - 1) x PIECE_SIZE). The question is the one that word 10 asks of the things of an axis at a line: as
 * tools/constitution/loop.py Record.dimension(axis, at) asks whether the axis is attached, and word 10's value check (the dimension's own d['value'](v), the text of the refusal 'not a thing'; also `v in Record.things(axis, at)`) asks whether v is one of its things. The macros keep no state and decide no law
 * (design/84 I1, I6). GNU as through gcc, AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_dimension_piece(const unsigned char *pieces, uint32_t nrows, uint32_t axis, uint32_t at, uint32_t value, const uint32_t *nums)
 *     pieces  the rows laid as fixed pieces, each thing field written as the canonical number of the thing (tools/refound/reader_proof.py dimension_pieces)
 *     nrows   the count of rows of the record
 *     axis    the axis's thing number, canonical; 0 names no axis
 *     at      the line position of the question, a whole number; the rows below it are the rows 1 to at - 1
 *     value   the thing number asked of, canonical; 0 names no thing
 *     nums    the numbers handed to the reader, uint32 each (the DIM_NUM_ places below)
 *   -> bit 0 (DIM_ATTACHED): the axis holds a thing at the line; bit 1 (DIM_MEMBER): the value is one of its things at the line, DIRECTLY (word 10's value check: the thing itself; the value's
 *      CHAIN, the nesting steps that Record.is_placed adds, is the kind MEMBER's work after design/100 P3, and the mentor's ruling of 22 Dec 2026, board :14226, leaves it out of this reader).
 *      Total: every input gives 0 to 3.
 * THE READING (loop.py Record.things, read as the rows stand below the line):
 *   a REGION row: its action is the region word and its one detail stands on the action with the axis's number (a thing number, kind THING, width THING_W); its target is the thing;
 *   a FOUNDING row: its action is a founding operation whose defining row (a CREATE-OP row with a mints input on its object) stands below it, and its object is born on it; the object is a thing of
 *     the object axis and of the target axis (the axes of a founding row);
 *   a BIRTH row: its action is CREATE-OP (the operation axis) or CREATE-ACTOR or CREATE-ACCOUNT (the actor axis), plain (no detail on the action), and its object is born on it.
 * THE NUMBERS (nums, uint32 each): DIM_NUM_* below; DIM_NUM_FOUNDING the count d of founding pairs, then d pairs (the founding operation's number, the line of its defining row).
 * THE PLANT (-DPLANT, the proof's check that a comparison can fail): a row AT the line is read as below it.
 * REGISTERS | in: %rdi pieces, %esi nrows, %edx axis, %ecx at, %r8d value, %r9 nums | used: %r10d k (the position), %r11 the piece's address, %r12d the axis, %r13d the limit, %r14d the value,
 *   %r15 the numbers, %ebx the flags, %eax the action (and the scratch of the macros), %ecx and %rdx scratch | saved and restored: %rbx %r12 %r13 %r14 %r15 | out: %eax
 * NON-GOAL: no offensive capability. Validate by running: python3 -I -B tools/refound/reader_proof.py --kind dimension (its A1 to A4).
 */
#include "readers.inc"

/* THE NUMBERS HANDED TO THE READER (uint32 places of nums, in bytes from nums) */
.set DIM_NUM_REGION, 0
.set DIM_NUM_OBJECT, 4
.set DIM_NUM_TARGET, 8
.set DIM_NUM_OPERATION, 12
.set DIM_NUM_ACTOR, 16
.set DIM_NUM_CREATE_OP, 20
.set DIM_NUM_CREATE_ACTOR, 24
.set DIM_NUM_CREATE_ACCOUNT, 28
.set DIM_NUM_FOUNDING, 32
.set DIM_NUM_PAIRS, 36
.set DIM_PAIR_W, 8                 /* a founding pair: the operation's number, then the line of its defining row */
.set DIM_PAIR_DEF, 4               /* the defining row's line, in the pair */

/* THE ANSWER (bits of %eax) */
.set DIM_ATTACHED, 1
.set DIM_MEMBER, 2

.code64
.text

.global aw_dimension_piece
.type aw_dimension_piece, @function
aw_dimension_piece:
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl %edx, %r12d                    /* %r12d = axis */
    movl %r8d, %r14d                    /* %r14d = value */
    movq %r9, %r15                      /* %r15 = the numbers */
    xorl %ebx, %ebx                     /* %ebx = the flags */
    testl %ecx, %ecx
    je 99f                              /* line 0: no row is below it */
    movl %ecx, %r13d
#ifndef PLANT
    decl %r13d                          /* the rows below the line: 1 to at - 1 */
#endif
    cmpl %esi, %r13d
    jbe 1f
    movl %esi, %r13d                    /* the limit: at most nrows */
1:
    movl $1, %r10d                      /* k = 1 */
2:
    cmpl %r13d, %r10d
    ja 3f
    AW_PIECE_AT %r11, %r11d, %r10d, %rdi
    movl OFF_ACTION(%r11), %eax
    testl %eax, %eax
    je 9f                               /* an empty action names no act */
    AW_JE_EQ %eax, DIM_NUM_REGION(%r15), 10f
    AW_JE_WHICH %r11, WHICH_ACTION, 9f /* a birth or a founding row carries no detail on its action */
    AW_JNE_BIRTH %r11, %r10d, %ecx, 9f  /* and its object is born on this row */
    AW_JE_EQ %eax, DIM_NUM_CREATE_OP(%r15), 20f
    AW_JE_EQ %eax, DIM_NUM_CREATE_ACTOR(%r15), 21f
    AW_JE_EQ %eax, DIM_NUM_CREATE_ACCOUNT(%r15), 21f
    AW_JE_EQ %r12d, DIM_NUM_OBJECT(%r15), 30f
    AW_JE_EQ %r12d, DIM_NUM_TARGET(%r15), 30f
    jmp 9f

    /* REGION row: the one detail on the action is the axis (kind THING, width THING_W); the target is the thing */
10:
    AW_JNE_WHICH %r11, WHICH_ACTION, 9f
    cmpb $CLS_THING, OFF_DETAIL+DETAIL_KIND(%r11)
    jne 9f
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r11)
    jne 9f
    movl OFF_DETAIL+DETAIL_VALUE(%r11), %ecx
    cmpl %r12d, %ecx
    jne 9f                              /* a region of another axis */
    orl $DIM_ATTACHED, %ebx
    movl OFF_TARGET(%r11), %ecx
    cmpl %r14d, %ecx
    jne 9f
    orl $DIM_MEMBER, %ebx
    jmp 9f

    /* BIRTH rows: CREATE-OP is a thing of the operation axis; CREATE-ACTOR and CREATE-ACCOUNT of the actor axis */
20:
    AW_JE_EQ %r12d, DIM_NUM_OPERATION(%r15), 22f
    jmp 9f
21:
    AW_JE_EQ %r12d, DIM_NUM_ACTOR(%r15), 22f
    jmp 9f
22:
    orl $DIM_ATTACHED, %ebx
    AW_JNE_OBJECT %r11, %r14d, 9f
    orl $DIM_MEMBER, %ebx
    jmp 9f

    /* FOUNDING rows: the action is a founding operation defined below this row; the object is a thing of the object and target axes */
30:
    movl DIM_NUM_FOUNDING(%r15), %ecx
    leaq DIM_NUM_PAIRS(%r15), %rdx      /* the first pair: the operation's number, the line of its defining row */
31:
    testl %ecx, %ecx
    je 9f
    AW_JE_EQ %eax, (%rdx), 32f
    addq $DIM_PAIR_W, %rdx
    decl %ecx
    jmp 31b
32:
    movl DIM_PAIR_DEF(%rdx), %ecx
    cmpl %ecx, %r10d
    jbe 9f                              /* the defining row is not below this row: not yet a founding operation */
    orl $DIM_ATTACHED, %ebx
    AW_JNE_OBJECT %r11, %r14d, 9f
    orl $DIM_MEMBER, %ebx
    jmp 9f

9:
    incl %r10d
    jmp 2b
3:
    testl %r14d, %r14d
    jne 4f
    andl $DIM_ATTACHED, %ebx            /* value 0 names no thing: never a member */
4:
    movl %ebx, %eax
    jmp 98f
99:
    xorl %eax, %eax
98:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    ret
.size aw_dimension_piece, . - aw_dimension_piece

.section .note.GNU-stack,"",@progbits
