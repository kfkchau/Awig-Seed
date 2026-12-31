/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READER OF THE KIND IN-FORCE (build 1, part K; design/95 G9). A reader answers one question of one kind of
 * condition from the rows of the record, laid as fixed pieces (tools/refound/fixed_piece.py: row k at (k - 1) x PIECE_SIZE). The question is the one that tools/constitution/region_query.py in_force answers
 * over the rows of one rule, as tools/constitution/loop.py Record.in_force_row asks it: from which row the rule is in force at a line. The macros keep no state and decide no law (design/84 I1, I6).
 * GNU as through gcc, AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_in_force_piece(const unsigned char *pieces, uint32_t nrows, uint32_t rule, uint32_t at, uint32_t cut, const uint32_t *nums)
 *     pieces  the rows laid as fixed pieces (tools/refound/fixed_piece.py lay): row k at (k - 1) x PIECE_SIZE
 *     nrows   the count of rows of the record
 *     rule    the rule's thing number, family bit included; 0 names no rule
 *     at      the line position of the question, a whole number
 *     cut     the line position of the cut; 0 when the record has none (no row stands at the position 0)
 *     nums    the numbers handed to the reader, uint32 each, taken by the proof tool from the copy's names table and the decider's constants:
 *               nums[0]               the existence parameter's number; 0 when the record births none
 *               nums[1] to nums[4]    the scope, outcome, cite and narrows acts' numbers (region_query and loop.py REGION_ROWS); 0 when the record names no such act
 *               nums[5]               the draft-rule act's number; 0 when none
 *               nums[6]               the count d of the decision acts' numbers (region_query.DECIDE_NAMES)
 *               nums[7] to nums[6 + d] the decision acts' numbers
 *             A row whose action is 0 is of no kind; a number 0 matches no row.
 *   -> the line position of the row the rule is in force FROM at `at`, or 0 when it is not in force there. Total: every input gives a whole number.
 * THE KINDS OF THE RULE'S ROWS, as the decider keys them (loop.py Record.read_row; owner-line of the mentor's marked addendum 1 to the plan, R1 and R2). The rows are the pieces whose OBJECT is the rule; each
 *   is of one kind by its ACTION and by the field its ONE detail place stands on (WHICH: the piece holds the first detail in its place):
 *     REGION  a scope act whose ACTION carries a detail (the axis); or an outcome, cite or narrows act whose ACTION carries no detail; and in both the OBJECT carries no detail
 *     DRAFT   the draft-rule act, its ACTION and its OBJECT carrying no detail
 *     DECIDE  a decision act (approve-rule) whose ACTION carries no detail: a DECIDE row, or a RETIRE row when its OBJECT's detail names the existence parameter with the value 0 (an end row)
 *   A row whose OBJECT carries a detail is keyed under that detailed object by the decider, so it is NO row of the plain rule (region and draft rows). A decision row keeps the plain rule (the decider reads
 *   obj.value), and its end is read on the OBJECT's detail only: a detail on the action makes it no decision row at all, and a detail on the target or the actor never makes it an end.
 * THE READING (region_query.segments_in_force, asked at one point):
 *   DECIDED: some DECIDE row. The LAST life row (DECIDE or RETIRE) strictly below `at` decides: a DECIDE row with a REGION row before it is the answer; any other gives 0.
 *   NO DECIDE ROW: a DRAFT row of the rule gives 0. Else the LAST REGION row before the cut (every REGION row when the cut is 0) is the answer when `at` lies from that row to the first
 *     life row after it (each one is a RETIRE row here; that row included), or on as a ray when none stands after it; else 0.
 * THE PLANT (-DPLANT, the proof's check that a comparison can fail): an end row is read as a decide row (as no end).
 * ONE PASS over the rows, in line order, keeps the state of the reading in a frame of seven 4-byte places (ST_ below).
 * THE LIMIT OF THE PIECE (named; the plan's stop condition (c)): a row that carries TWO details holds the second in the value area, which the reader is not handed; the reader reads the first detail place only.
 * REGISTERS | in: %rdi pieces, %esi nrows, %edx rule, %ecx at, %r8d cut, %r9 nums | used: %rbp the pieces, %rbx the numbers, %r12d the rule, %r13d nrows, %r14d at, %r15d cut, %r10d the row k,
 *   %r11 the piece's address, %eax the action (and the scratch of AW_IS_END), %ecx and %rdx the decision list's count and pointer, %edi the kind of a life row, %r8d the existence parameter |
 *   saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax
 * NON-GOAL: no offensive capability. Validate by running: python3 -I -B tools/refound/reader_proof.py --kind in-force (its A1 to A4).
 */
#include "readers.inc"

/* THE NUMBERS HANDED TO THE READER (uint32 places of nums, in bytes from nums) */
.set IF_NUM_EXISTENCE, 0
.set IF_NUM_SCOPE, 4
.set IF_NUM_OUTCOME, 8
.set IF_NUM_CITE, 12
.set IF_NUM_NARROWS, 16
.set IF_NUM_DRAFT, 20
.set IF_NUM_DECIDE_COUNT, 24
.set IF_NUM_DECIDE, 28

/* THE STATE OF THE READING, in the frame (4-byte places, from %rsp) */
.set IF_FRAME, 32
.set ST_RMIN, 0                  /* the first REGION row of the rule, 0 while none */
.set ST_LB, 4                    /* the last REGION row before the cut, 0 while none */
.set ST_PSTAR, 8                 /* the last life row strictly below the line, 0 while none */
.set ST_PKIND, 12                /* its kind: AW_LAST_DECIDE or AW_LAST_RETIRE */
.set ST_DRAFT, 16                /* 1 when the rule has a DRAFT row */
.set ST_DECIDE, 20               /* 1 when the rule has a DECIDE row */
.set ST_ENDAFTER, 24             /* the first life row after ST_LB, 0 while none (read only when no DECIDE row stands: each life row is then a RETIRE row) */

.code64
.text

.global aw_in_force_piece
.type aw_in_force_piece, @function
aw_in_force_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $IF_FRAME, %rsp
    movq %rdi, %rbp                     /* %rbp = the pieces */
    movq %r9, %rbx                      /* %rbx = the numbers */
    movl %edx, %r12d                    /* %r12d = rule */
    movl %esi, %r13d                    /* %r13d = nrows */
    movl %ecx, %r14d                    /* %r14d = at */
    movl %r8d, %r15d                    /* %r15d = cut */
    xorl %eax, %eax
    testl %r12d, %r12d
    je 90f                              /* rule 0 names no rule */
    movl $0, ST_RMIN(%rsp)
    movl $0, ST_LB(%rsp)
    movl $0, ST_PSTAR(%rsp)
    movl $AW_LAST_NONE, ST_PKIND(%rsp)
    movl $0, ST_DRAFT(%rsp)
    movl $0, ST_DECIDE(%rsp)
    movl $0, ST_ENDAFTER(%rsp)

    /* the pass: the rows of the rule, by kind, in line order */
    movl $1, %r10d                      /* k = 1 */
1:
    cmpl %r13d, %r10d
    ja 2f
    AW_PIECE_AT %r11, %r11d, %r10d, %rbp
    AW_JNE_OBJECT %r11, %r12d, 3f       /* a row of another object */
    movl OFF_ACTION(%r11), %eax
    testl %eax, %eax
    je 3f                               /* an empty action is of no kind */
    AW_JE_EQ %eax, IF_NUM_SCOPE(%rbx), 30f
    AW_JE_EQ %eax, IF_NUM_OUTCOME(%rbx), 31f
    AW_JE_EQ %eax, IF_NUM_CITE(%rbx), 31f
    AW_JE_EQ %eax, IF_NUM_NARROWS(%rbx), 31f
    AW_JE_EQ %eax, IF_NUM_DRAFT(%rbx), 32f
    movl IF_NUM_DECIDE_COUNT(%rbx), %ecx
    leaq IF_NUM_DECIDE(%rbx), %rdx
6:
    testl %ecx, %ecx
    je 3f                               /* no decision act has this number */
    AW_JE_EQ %eax, (%rdx), 33f
    addq $THING_W, %rdx
    decl %ecx
    jmp 6b
30:
    AW_JNE_WHICH %r11, WHICH_ACTION, 3f /* a scope row is a region row when its action carries the axis; its object then carries no (visible) detail */
    jmp 4f
31:
    AW_JE_WHICH %r11, WHICH_ACTION, 3f  /* an outcome, cite or narrows row with a detail on its action is no region row */
    AW_JE_WHICH %r11, WHICH_OBJECT, 3f  /* a row whose object carries a detail is keyed under that detailed object: no row of the plain rule */
    jmp 4f
32:
    AW_JE_WHICH %r11, WHICH_ACTION, 3f  /* a draft row with a detail on its action is no draft row */
    AW_JE_WHICH %r11, WHICH_OBJECT, 3f  /* a draft row whose object carries a detail is keyed under that detailed object (the decider's keying, mentor's R1) */
    jmp 5f
33:
    AW_JE_WHICH %r11, WHICH_ACTION, 3f  /* a decision row whose action carries a detail is no decision row */
    movl IF_NUM_EXISTENCE(%rbx), %r8d
#ifdef PLANT
    jmp 8f                              /* PLANT: an end row is read as no end */
#endif
    AW_JNE_WHICH %r11, WHICH_OBJECT, 8f /* the end detail is read on the object's detail only */
    AW_IS_END %r11, %r8d, 8f            /* falls through for an end row */
    movl $AW_LAST_RETIRE, %edi
    jmp 9f
8:
    movl $AW_LAST_DECIDE, %edi
    movl $1, ST_DECIDE(%rsp)
9:
    movl ST_LB(%rsp), %ecx
    testl %ecx, %ecx
    je 12f
    movl ST_ENDAFTER(%rsp), %ecx
    testl %ecx, %ecx
    jne 12f
    movl %r10d, ST_ENDAFTER(%rsp)       /* the first life row after the last region row so far */
12:
    cmpl %r14d, %r10d
    jae 3f                              /* the row is not below the line */
    movl %r10d, ST_PSTAR(%rsp)
    movl %edi, ST_PKIND(%rsp)
    jmp 3f
4:
    movl ST_RMIN(%rsp), %ecx
    testl %ecx, %ecx
    jne 10f
    movl %r10d, ST_RMIN(%rsp)           /* the first region row (rows are read in line order) */
10:
    testl %r15d, %r15d
    je 11f                              /* no cut: every region row is before it */
    cmpl %r15d, %r10d
    jae 3f                              /* the row is not before the cut */
11:
    movl %r10d, ST_LB(%rsp)             /* the last region row before the cut */
    movl $0, ST_ENDAFTER(%rsp)          /* an end row counts from the last region row on */
    jmp 3f
5:
    movl $1, ST_DRAFT(%rsp)
3:
    incl %r10d
    jmp 1b
2:
    /* the reading: a decision row in the rule decides; else a draft row, or the asserted stretch */
    movl ST_DECIDE(%rsp), %eax
    testl %eax, %eax
    je 20f
    movl ST_PSTAR(%rsp), %edx
    testl %edx, %edx
    je 90f                              /* no life row below the line */
    cmpl $AW_LAST_DECIDE, ST_PKIND(%rsp)
    jne 90f                             /* the last life row below the line is an end row */
    movl ST_RMIN(%rsp), %ecx
    testl %ecx, %ecx
    je 90f
    cmpl %edx, %ecx
    jae 90f                             /* no region row stands before that decision row */
    movl %edx, %eax
    jmp 99f
20:
    cmpl $0, ST_DRAFT(%rsp)
    jne 90f                             /* a draft row and no decision row: never in force */
    movl ST_LB(%rsp), %edx
    testl %edx, %edx
    je 90f                              /* no region row before the cut */
    cmpl %r14d, %edx
    ja 90f                              /* the line is before that region row */
    movl ST_ENDAFTER(%rsp), %ecx
    testl %ecx, %ecx
    je 26f                              /* no end row after it: on as a ray */
    cmpl %ecx, %r14d
    ja 90f                              /* the line is after that end row */
26:
    movl %edx, %eax
    jmp 99f
90:
    xorl %eax, %eax
99:
    addq $IF_FRAME, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_in_force_piece, . - aw_in_force_piece

.section .note.GNU-stack,"",@progbits
