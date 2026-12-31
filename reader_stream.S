/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READER OF AN ACTION's RECORD STREAM (build 1, part X; design/95 G9; lane C's eighth reader; the mentor's
 * addendum 3 point S4). A reader answers one question of one kind of condition from the rows of the record, laid as fixed pieces (tools/refound/fixed_piece.py: row k at (k - 1) x PIECE_SIZE).
 * The macros keep no state and decide no law (design/84 I1, I6). GNU as through gcc, AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_stream_piece(const unsigned char *pieces, uint32_t nrows, uint32_t bound, const uint32_t *nums, uint32_t *out)
 *     nums    the numbers of the question (the SM_NUM_ places below): the number of the word of an operation's definition row (CREATE-OP), the number of the input that names a record stream
 *             (record_stream), the action
 *     out     SM_CAP numbers of 4 bytes: the operations of the stream, the action first, then each operation whose definition row names the action as its stream, in the order of those rows
 *     -> the number of operations written (at least 1: the action), or SM_OVER when the stream holds more than SM_CAP; only the rows strictly before the line `bound` are read; 1 (the action alone)
 *        where the definition word, the stream input or the bound is 0.
 * THE STREAM, as the decider reads it (derivation_reader.py RecordSource.stream, lines 469 to 480; the decider's keying governs where the text differs):
 *   a row of the definition word whose one detail is the input pair record_stream = the action, and that is the FIRST pair on that input in its act (an act's field takes the first value it is given),
 *   names an operation: the OBJECT of the latest act that OPENS at that row or before it (an act of the definition word opens at a row with no detail, or with a detail and no earlier row of its key:
 *   the actor, the object and the target). An operation that is the action, or is named before, is named once; an object that names no thing (0) names none.
 * THE CAPS (named): (1) a row holds ONE detail in its piece; a second detail is in the value area, which this reader is not handed (the proof tool counts the rows it affects on the made copy); (2) the
 *   actor is keyed plain, as reader_count.S keys it; (3) the input record_stream takes no role on the definition word (its pair stands on the action, the object or the target: the proof tool refuses a record in
 *   which it has a role, by name).
 * THE PLANT (-DPLANT, the proof's check that a comparison can fail): the row AT the line is read as well (the bound is counted inclusive).
 * REGISTERS | aw_stream_piece in: %rdi pieces, %esi nrows, %edx bound, %rcx nums, %r8 out | used: %rbp the pieces, %r13d the last row read, %r14 the numbers, %r15 the out places, %r12d the definition word,
 *   %ebx the count, %r10d the row k, %r11 the row's address, %r9d the opening row sought, %rsi %r8d the scan of the earlier rows, %rdi the opening row's address, %ecx %edx the input and the action |
 *   saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax
 * sm_opens | in: %rdi the piece of the row, %r9d the row's number, %r12d the definition word, %rbp the pieces | out: %eax 1 when the row opens an act, 0 when it joins one | clobbers: %rax %rcx %rsi
 * Validate by running: python3 -I -B tools/refound/reader_proof.py --kind stream (its A1 to A4).
 */
#include "readers.inc"

/* THE NUMBERS HANDED TO THE STREAM (uint32 places of nums, in bytes from nums) */
.set SM_NUM_OP, 0                    /* the word of an operation's definition row: its canonical number; 0 names none */
.set SM_NUM_FIELD, 4                 /* the input that names a record stream: its canonical number; 0 names none */
.set SM_NUM_ACTION, 8                /* the action whose stream is read */
.set SM_CAP, 8                       /* the operations that out holds */
.set SM_OVER, SM_CAP + 1             /* the answer for a stream beyond SM_CAP */

.code64
.text

sm_opens:
    AW_JNE_PAIR %rdi, %eax, 3f          /* no detail: the row opens an act */
    movl %r9d, %ecx
    decl %ecx
1:
    testl %ecx, %ecx
    je 3f                               /* no earlier row of the key: the row opens an act */
    AW_PIECE_AT %rsi, %esi, %ecx, %rbp
    cmpl %r12d, OFF_ACTION(%rsi)
    jne 2f
    AW_JNE_KEY %rsi, %rdi, %eax, 2f
    xorl %eax, %eax                     /* an earlier row of its key: the row joins that act */
    ret
2:
    decl %ecx
    jmp 1b
3:
    movl $1, %eax
    ret

.global aw_stream_piece
.type aw_stream_piece, @function
aw_stream_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbp                     /* %rbp = the pieces */
    movl %esi, %r13d                    /* %r13d = nrows */
    movq %rcx, %r14                     /* %r14 = the numbers */
    movq %r8, %r15                      /* %r15 = out */
    movl SM_NUM_OP(%r14), %r12d         /* %r12d = the definition word */
    movl SM_NUM_ACTION(%r14), %eax
    movl %eax, (%r15)                   /* the action is the first of its stream */
    movl $1, %ebx                       /* %ebx = the operations written */
    testl %r12d, %r12d
    je 90f                              /* no definition word: the action alone */
    cmpl $0, SM_NUM_FIELD(%r14)
    je 90f
    testl %edx, %edx
    je 90f                              /* bound 0: no row lies strictly before it */
#ifndef PLANT
    decl %edx                           /* the last row read is the row before the bound ... */
#endif
    cmpl %r13d, %edx
    jbe 1f
    movl %r13d, %edx                    /* ... and at most nrows */
1:
    movl %edx, %r13d                    /* %r13d = the last row read */
    movl $1, %r10d                      /* k = 1 */
2:
    cmpl %r13d, %r10d
    ja 90f                              /* every row before the bound is read */
    AW_PIECE_AT %r11, %r11d, %r10d, %rbp
    cmpl %r12d, OFF_ACTION(%r11)
    jne 9f                              /* a row of another word names no stream */
    AW_JNE_PAIR %r11, %eax, 9f          /* no detail: no pair */
    movl SM_NUM_FIELD(%r14), %ecx
    movl SM_NUM_ACTION(%r14), %edx
    AW_JNE_PAIR_VALUE %r11, %ecx, %edx, 9f
    movl %r10d, %r8d
    decl %r8d
51:
    testl %r8d, %r8d
    je 52f                              /* no earlier row of the key: the pair is the first on the input in its act */
    AW_PIECE_AT %rsi, %esi, %r8d, %rbp
    cmpl %r12d, OFF_ACTION(%rsi)
    jne 53f
    AW_JNE_KEY %rsi, %r11, %eax, 53f
    AW_JNE_PAIR %rsi, %eax, 52f         /* the act's opening row, which carries no detail: no earlier pair in this act */
    cmpl %ecx, OFF_DETAIL+DETAIL_INPUT(%rsi)
    je 9f                               /* an earlier pair on the input in this act: that one stands */
53:
    decl %r8d
    jmp 51b
52:
    movl %r10d, %r9d                    /* the latest act opened at this row or before it: %r9d the row sought */
71:
    AW_PIECE_AT %rdi, %edi, %r9d, %rbp
    cmpl %r12d, OFF_ACTION(%rdi)
    jne 72f
    call sm_opens
    testl %eax, %eax
    jne 73f
72:
    decl %r9d
    jne 71b
    jmp 9f                              /* no act opened at or before the row: no operation */
73:
    movl OFF_OBJECT(%rdi), %edx
    testl %edx, %edx
    je 9f                               /* an object that names no thing */
    xorl %ecx, %ecx
74:
    cmpl %ebx, %ecx
    jae 75f
    cmpl %edx, (%r15,%rcx,4)
    je 9f                               /* named before (the action itself included) */
    incl %ecx
    jmp 74b
75:
    cmpl $SM_CAP, %ebx
    jae 91f                             /* a stream beyond the cap */
    movl %edx, (%r15,%rbx,4)
    incl %ebx
9:
    incl %r10d
    jmp 2b
90:
    movl %ebx, %eax
    jmp 98f
91:
    movl $SM_OVER, %eax
98:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_stream_piece, . - aw_stream_piece

.section .note.GNU-stack,"",@progbits
