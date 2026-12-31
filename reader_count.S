/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READERS OF THE COUNT OF ACTS AND OF AN ORDERING (build 1, part Q; design/95 G9;
 * lane C's sixth reader, the kinds COUNT and ORDER, the mentor's form of section 2 of the part's plan). A reader answers one question of one kind of condition from the rows of the record, laid as
 * fixed pieces (tools/refound/fixed_piece.py: row k at (k - 1) x PIECE_SIZE). The macros keep no state and decide no law (design/84 I1, I6). GNU as through gcc, AT&T syntax, x86_64.
 * NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_count_piece(const unsigned char *pieces, uint32_t nrows, uint32_t bound, const uint32_t *nums)
 *     nums    the numbers of the question (the CT_NUM_ places below): the action, the field, the field's roles, the value
 *     -> the acts of the action whose field took the value, the act's setting row lying strictly before the line `bound`; 0 when the action or the field is 0, or the bound is 0.
 *   uint32_t aw_order_number(int64_t value, uint32_t op, int64_t bound)
 *     -> 1 when value OP bound holds, OP being the operator of index op in the closed list of derivation_reader.py OPERATORS: > >= < <= == !=; 0 when it does not hold, and
 *        0 for an index outside the list.
 * THE ACTS, as the decider groups them (derivation_reader.py RecordSource.store, _row_parts, ActStore.add_row and set_field; the decider's keying governs where the text differs):
 *   a row is a row of the action when its ACTION (the plain action, a detail on it does not change it) is the action; its key is its ACTOR, its OBJECT and its TARGET, the plain names.
 *   its DETAIL is the input pair the row carries on the action, the object or the target (the first of those three that is a pair): a plain value with no input is no detail.
 *   a row with no detail opens an act; a row with a detail opens an act when no earlier row of the action has its key, and otherwise joins the act of the latest row of its key.
 *   an act's field takes the first value it is given: the act's OBJECT when the field has the object role, else its TARGET when the field has the target role (the roles are handed in
 *   CT_NUM_ROLES, bit 0 the object role, bit 1 the target role); otherwise the value of the first pair of the act that names the field. The setting row is the opening row of the act for a
 *   role value, and the pair's row otherwise.
 * THE NUMBERS are the canonical numbers of the names table (a thing's number), or the code the proof tool gives a text that names no thing; the reader compares four bytes only.
 * THE CAPS (named): (1) a row holds ONE detail in its piece; a second detail is in the value area, which this reader is not handed (the proof tool counts the rows it affects on the made
 *   copy); (2) the actor is keyed plain: a row whose actor carries a detail is keyed raw by the decider, and the proof tool refuses such a record by name.
 * THE PLANT (-DPLANT, the proof's check that a comparison can fail): a later pair on the field in the act counts as well as the first (the first-value rule is not read); for the ORDER
 *   reader the operator >= is read as >.
 * REGISTERS | aw_count_piece in: %rdi pieces, %esi nrows, %edx bound, %rcx nums | used: %rbp the pieces, %r14 the numbers, %r15d the last row read, %ebx the count, %r12d the action,
 *   %r13d the field, %r10d the row k, %r11 the row's address, %rsi %r8d the scan of the earlier rows, %ecx the roles, %edx the role value and the value, %eax the scratch of the macros |
 *   saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax
 * REGISTERS | aw_order_number in: %rdi value, %esi op, %rdx bound | used: %ecx %r8d %r9d %eax | out: %eax
 * Validate by running: python3 -I -B tools/refound/reader_proof.py --kind count and --kind order (their A1 to A4).
 */
#include "readers.inc"

/* THE NUMBERS HANDED TO THE COUNT (uint32 places of nums, in bytes from nums) */
.set CT_NUM_ACT, 0                   /* the action: the operation's canonical number; 0 names none */
.set CT_NUM_FIELD, 4                 /* the field: the input's canonical number; 0 names none */
.set CT_NUM_ROLES, 8                 /* the field's roles: bit 0 the object role, bit 1 the target role (CT_ROLE_OBJECT, CT_ROLE_TARGET) */
.set CT_NUM_VALUE, 12                /* the value: a thing's canonical number, or the code of a text that names no thing */
.set CT_NUM_COUNT, 4
.set CT_ROLE_OBJECT, 1
.set CT_ROLE_TARGET, 2

/* THE ORDER: the six operators as the bits of their relations (GT 1, EQ 2, LT 4); operator i holds the relations of its three bits, packed from bit 3 x i */
.set OD_COUNT, 6
.set OD_REL_GT, 1
.set OD_REL_EQ, 2
.set OD_REL_LT, 4
#ifdef PLANT
.set OD_MASK_GE, 1                   /* PLANT: >= read as > */
#else
.set OD_MASK_GE, 3
#endif
.set OD_MASKS, (1 | (OD_MASK_GE << 3) | (4 << 6) | (6 << 9) | (2 << 12) | (5 << 15))

.code64
.text

.global aw_count_piece
.type aw_count_piece, @function
aw_count_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbp                     /* %rbp = the pieces */
    movl %esi, %r15d                    /* %r15d = nrows */
    movq %rcx, %r14                     /* %r14 = the numbers */
    xorl %ebx, %ebx                     /* %ebx = the acts counted */
    movl CT_NUM_ACT(%r14), %r12d        /* %r12d = the action */
    movl CT_NUM_FIELD(%r14), %r13d      /* %r13d = the field */
    testl %r12d, %r12d
    je 90f                              /* action 0 names none */
    testl %r13d, %r13d
    je 90f                              /* field 0 names none */
    testl %edx, %edx
    je 90f                              /* bound 0: no row lies strictly before it */
    decl %edx                           /* the last row read is the row before the bound ... */
    cmpl %r15d, %edx
    jbe 1f
    movl %r15d, %edx                    /* ... and at most nrows */
1:
    movl %edx, %r15d                    /* %r15d = the last row read */
    movl $1, %r10d                      /* k = 1 */
2:
    cmpl %r15d, %r10d
    ja 80f                              /* every row before the bound is read */
    AW_PIECE_AT %r11, %r11d, %r10d, %rbp
    cmpl %r12d, OFF_ACTION(%r11)
    jne 9f                              /* a row of another action is no row of this one */
    movl CT_NUM_ROLES(%r14), %ecx
    xorl %edx, %edx                     /* %edx = the role value of this row's act: 0 when the field takes none from it */
    testl $CT_ROLE_OBJECT, %ecx
    je 3f
    movl OFF_OBJECT(%r11), %edx
    testl %edx, %edx
    jne 4f
3:
    testl $CT_ROLE_TARGET, %ecx
    je 5f
    movl OFF_TARGET(%r11), %edx
    testl %edx, %edx
    je 5f
4:
    /* a role-valued field: the act takes the role value when it opens, so the act counts at its opening row, when that value is the one asked */
    cmpl CT_NUM_VALUE(%r14), %edx
    jne 9f
    AW_JNE_PAIR %r11, %eax, 40f         /* no detail: this row opens an act */
    movl %r10d, %r8d
    decl %r8d                           /* a row with a detail opens an act only when no earlier row of the action has its key */
41:
    testl %r8d, %r8d
    je 40f
    AW_PIECE_AT %rsi, %esi, %r8d, %rbp
    cmpl %r12d, OFF_ACTION(%rsi)
    jne 42f
    AW_JNE_KEY %rsi, %r11, %eax, 42f
    jmp 9f                              /* an earlier row of its key: this row joins that act */
42:
    decl %r8d
    jmp 41b
40:
    incl %ebx
    jmp 9f
5:
    /* a detail-valued field: the pair counts when it is the first pair on the field in its act, that is, when no earlier row of the act's segment names the field */
    AW_JNE_PAIR %r11, %eax, 9f
    movl CT_NUM_VALUE(%r14), %edx
    AW_JNE_PAIR_VALUE %r11, %r13d, %edx, 9f
    movl %r10d, %r8d
    decl %r8d
51:
    testl %r8d, %r8d
    je 52f                              /* no earlier row of the key: the act opens at this row's first pair */
    AW_PIECE_AT %rsi, %esi, %r8d, %rbp
    cmpl %r12d, OFF_ACTION(%rsi)
    jne 53f
    AW_JNE_KEY %rsi, %r11, %eax, 53f
    AW_JNE_PAIR %rsi, %eax, 52f         /* the act's opening row, which carries no detail: no earlier pair in this act */
#ifndef PLANT
    cmpl %r13d, OFF_DETAIL+DETAIL_INPUT(%rsi)
    je 9f                               /* an earlier pair on the field in this act: that one stands */
#endif
53:
    decl %r8d
    jmp 51b
52:
    incl %ebx
9:
    incl %r10d
    jmp 2b
80:
    movl %ebx, %eax
    jmp 98f
90:
    xorl %eax, %eax
98:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_count_piece, . - aw_count_piece

.global aw_order_number
.type aw_order_number, @function
aw_order_number:
    xorl %eax, %eax
    cmpl $OD_COUNT, %esi
    jae 9f                              /* no operator of that index: 0 */
    movl %esi, %ecx
    leaq (%rcx,%rcx,2), %rcx            /* %ecx = 3 x the operator: the three bits of its relations */
    movl $OD_MASKS, %r8d
    shrl %cl, %r8d                      /* %r8d = the relations the operator holds, one bit each */
    cmpq %rdx, %rdi                     /* the value against the bound */
    movl $OD_REL_LT, %r9d
    jl 1f
    movl $OD_REL_EQ, %r9d
    je 1f
    movl $OD_REL_GT, %r9d
1:
    testl %r9d, %r8d
    setne %al
9:
    ret
.size aw_order_number, . - aw_order_number

.section .note.GNU-stack,"",@progbits
