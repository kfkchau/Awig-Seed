/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READER OF THE KIND EXISTS (build 1, part J): does the thing exist at the line `at`? It answers as
 * tools/constitution/region_query.py existence_at (its reading _exists_reading) asked of the thing's first row and its decision rows, as tools/constitution/reader.py Record.exists_at does.
 *   uint32_t aw_exists_piece(const unsigned char *pieces, uint32_t nrows, uint32_t thing, uint32_t at, uint32_t existence, const uint32_t *decide)
 *     pieces     the rows laid as fixed pieces (tools/refound/fixed_piece.py lay): row k at (k - 1) x PIECE_SIZE
 *     nrows      the count of rows of the record
 *     thing      the thing's number, family bit included; 0 names no thing
 *     at         the line position, a whole number (the line of the answer)
 *     existence  the number of the existence parameter (region_query.EXISTENCE_NAME, handed as a number: design/95 R2); 0 when the record births none, so no decision row is an end
 *     decide     the decision operations' numbers (region_query.DECIDE_NAMES, handed as numbers): decide[0] is the count, decide[1] to decide[count] the numbers
 *   -> 1 when the thing exists at the line, 0 when it does not. Total: every input gives 0 or 1.
 * THE READING (region_query._exists_reading): the first row of the thing is the first piece, up to the line, that names the thing as its object and has an actor and an action; no first row, or a line before
 * it: 0. Else the LAST decision row strictly between the first row and the line decides: an end row gives 0, a back row gives 1, and no decision row gives 1.
 * THE PLANT (-DPLANT, the proof's check that a comparison can fail): an end row is read as a back row.
 * THE PIECE READ: the object, action and actor fields of a piece (fixed_piece.inc OFF_OBJECT, OFF_ACTION, OFF_ACTOR); the one detail place (OFF_DETAIL and its DETAIL_ parts). The registers are in
 * tools/refound/core/readers.inc (the contract of its macros) and in the register list below.
 *   REGISTERS | in: %rdi pieces, %esi nrows, %edx thing, %ecx at, %r8d existence, %r9 decide | used: %ebp the mode (EX_MODE_*), %r10d k (the position), %r11 the piece's address, %r12d first, %r13d the limit, %r14d at,
 *     %r15 the decision list pointer, %ebx the last state, %eax and %ecx as scratch | saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax
 * NON-GOAL: no offensive capability. Validate by running: python3 -I -B tools/refound/reader_proof.py (its A1 to A4).
 */
#include "readers.inc"

.set EX_MODE_EXISTS, 0                /* the mode of the common body (%ebp): the thing exists at the line */
.set EX_MODE_STANDS, 1                /* the name stands at the line: born strictly below it (part LOOP-2) */

.code64
.text

.global aw_exists_piece
.type aw_exists_piece, @function
aw_exists_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    xorl %ebp, %ebp                     /* %ebp = EX_MODE_EXISTS: the first row may stand AT the line */
    jmp ex_body
.size aw_exists_piece, . - aw_exists_piece

/* aw_stands_piece: THE NAME THAT STANDS at the line `at` (build 1, part LOOP-2; loop.py Record.own_stands, line 1227, the reading of the names that an act's own birth rows bear): the thing is born BELOW the line (its first row is a row strictly below `at`, not at it) and the last decision row of the thing below the line is no end row.
 * The same arguments and the same reading as aw_exists_piece, but for the line: the first row is read up to at - 1 and not up to at, so a thing born AT the line does not stand (a name born at the line is the act's own birth, not a standing name). at 0 stands for nothing.
 *   uint32_t aw_stands_piece(const unsigned char *pieces, uint32_t nrows, uint32_t thing, uint32_t at, uint32_t existence, const uint32_t *decide)
 *   -> 1 when the name stands, 0 when it does not. Total. REGISTERS as aw_exists_piece. */
.global aw_stands_piece
.type aw_stands_piece, @function
aw_stands_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movl $EX_MODE_STANDS, %ebp
ex_body:
    movl %ecx, %r14d                    /* %r14d = at */
    testl %edx, %edx
    je 90f                              /* thing 0 names no thing */
    cmpl $EX_MODE_STANDS, %ebp
    jne 20f
    testl %r14d, %r14d
    je 90f                              /* no line below line 0: nothing stands */
20:

    /* the first row: the first piece up to the limit min(at, nrows) (min(at - 1, nrows) for the name that stands) that names the thing as object, with an actor and an action */
    movl %r14d, %r13d
    cmpl $EX_MODE_STANDS, %ebp
    jne 21f
    decl %r13d                          /* the name that stands is born strictly below the line */
21:
    cmpl %esi, %r13d
    jbe 1f
    movl %esi, %r13d
1:
    xorl %r12d, %r12d                   /* %r12d = first, 0 while none */
    movl $1, %r10d                      /* k = 1 */
2:
    cmpl %r13d, %r10d
    ja 3f
    AW_PIECE_AT %r11, %r11d, %r10d, %rdi
    AW_JNE_OBJECT %r11, %edx, 4f
    AW_JE_ZERO_FIELD %r11, OFF_ACTOR, 4f
    AW_JE_ZERO_FIELD %r11, OFF_ACTION, 4f
    movl %r10d, %r12d
    jmp 3f
4:
    incl %r10d
    jmp 2b
3:
    testl %r12d, %r12d
    je 90f                              /* no row names the thing at or below the line */

    /* the decision rows strictly between the first row and the line: k from first + 1 to min(at - 1, nrows) */
    movl %r14d, %r13d
    decl %r13d
    cmpl %esi, %r13d
    jbe 5f
    movl %esi, %r13d
5:
    xorl %ebx, %ebx                     /* last = AW_LAST_NONE */
    movl %r12d, %r10d
    incl %r10d
6:
    cmpl %r13d, %r10d
    ja 7f
    AW_PIECE_AT %r11, %r11d, %r10d, %rdi
    AW_JNE_OBJECT %r11, %edx, 12f
    AW_JE_ZERO_FIELD %r11, OFF_ACTOR, 12f
    movl OFF_ACTION(%r11), %eax
    testl %eax, %eax
    je 12f                              /* an empty action is no decision */
    movl (%r9), %ecx                    /* the count of decision numbers */
    movq %r9, %r15
    addq $THING_W, %r15                 /* -> the first decision number */
8:
    testl %ecx, %ecx
    je 12f                              /* the action is no decision operation */
    cmpl (%r15), %eax
    je 9f
    addq $THING_W, %r15
    decl %ecx
    jmp 8b
9:
    AW_IS_END %r11, %r8d, 10f           /* falls through for an end row */
#ifdef PLANT
    movl $AW_LAST_DECIDE, %ebx          /* PLANT: an end row read as a back row */
#else
    movl $AW_LAST_RETIRE, %ebx
#endif
    jmp 12f
10:
    movl $AW_LAST_DECIDE, %ebx          /* a back row (or a row with no end detail) */
12:
    incl %r10d
    jmp 6b
7:
    cmpl $AW_LAST_RETIRE, %ebx
    je 90f
    movl $AW_YES, %eax
    jmp 99f
90:
    xorl %eax, %eax
99:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_stands_piece, . - aw_stands_piece

.section .note.GNU-stack,"",@progbits
