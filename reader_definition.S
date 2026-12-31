/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READER OF THE DEFINITION OF A PARAMETER BELOW A LINE (build 1, part S; lane C's reader of
 * the rows of one parameter's definition: its kind, its shape, its range and its choices, read from the parameter's own rows). A reader answers one question of one kind of condition from the rows
 * of the record, laid as fixed pieces (tools/refound/fixed_piece.py: row k at (k - 1) x PIECE_SIZE). The macros keep no state and decide no law (design/84 I1, I6). GNU as through gcc, AT&T
 * syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_definition_piece(const unsigned char *pieces, uint32_t nrows, uint32_t parameter, uint32_t bound, const uint32_t *nums, uint32_t *out)
 *     -> 0 when no definition row of the parameter stands strictly before the line `bound` (NONE), 1 when one does. The answer is also written to out (DF_OUT_WORDS uint32 places):
 *        out[DF_OUT_DEFINED]  the same flag (0 or 1);
 *        out[DF_OUT_KIND], out[DF_OUT_SHAPE], out[DF_OUT_RANGE]  the target of the last kind, shape and range row of the parameter before the line (0 where none stands);
 *        out[DF_OUT_COUNT]    the count of the choices of the parameter below the line, a choice may stand twice;
 *        out[DF_OUT_CHOICES + i] the thing number of choice i, in line order (the kind rows empty the choices).
 *     DF_REFUSED (the one refusal value, AW_REFUSED of macros.inc) when the choices would pass DF_CAP.
 *   nums: DF_NUM_COUNT uint32 places (the DF_NUM_ places below), the words of the decider: the act CREATE-RELATIONSHIP, the act op:CREATE-RELATIONSHIP (0 when the record spells it no way),
 *     the words field-kind, field-shape, field-range, NS and EM. The words are the canonical numbers of the names table; a word with no birth is a code the proof tool writes.
 * THE KEYING, as loop.py Record.read_inputs_row reads it (the decider's own keying governs where the text differs):
 *   a DEFINITION row: its action is a relationship act; its OBJECT is the parameter and carries NO detail (an object that carries a detail is keyed under the detailed object, so it is no
 *     row of the plain parameter); its one detail stands on the TARGET as a plain word (kind CLS_THING with no input named, length THING_W) whose value is field-kind, field-shape or
 *     field-range; the target is the definition's value (the kind, the shape or the range).
 *   a CHOICE row: its action is a relationship act; its TARGET is the parameter; its one detail stands on the target as a plain word NS or EM; its OBJECT is a thing that is not the target;
 *     and the parameter holds a definition row strictly before this row (loop.py param_rows: a choice counts only once a definition row stands). A choice before any definition row is no choice.
 *   an action that carries a detail is no row of the plain act (the one detail stands on the object or the action, so the target carries none: no row here).
 * THE FOLD (strictly before the line, in line order): the first definition row makes the definition (NONE before it); a kind row sets the kind and empties the choices; a shape row sets
 * the shape; a range row sets the range; a choice adds its object to the choices. The decider's collection is param_rows (loop.py definition_of).
 * THE CAPS (named):
 *   (1) a row holds ONE detail in its piece; a second detail is in the value area, which this reader is not handed. The row's target carries the one detail this reader reads.
 *   (2) the value of a definition row is handed as its thing number (the tool canonicalises it, a value that names no birth as its code); the value check of the value is part R's input, not this reader's.
 *   (3) the answer holds DF_CAP choices of one parameter at most; the choice that would be the (DF_CAP + 1)-th refuses the answer with DF_REFUSED.
 *   (4) a row with no object is no row (the decider reads an object as a text only).
 * THE PLANT (-DPLANT, the proof's check that a comparison can fail): a kind row does not empty the choices.
 * REGISTERS | in: %rdi pieces, %esi nrows, %edx parameter, %ecx bound, %r8 nums, %r9 out | used: %rbx nums, %rbp pieces, %r12d the parameter, %r13 out, %r14d the definition held
 *   (1 once a definition row of the parameter stands below the line), %r15d the last row read, %r10d the row k, %r11 the row's address, %eax %ecx %edx %esi the scratch |
 *   saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax (0, 1 or DF_REFUSED)
 * Validate by running: python3 -I -B tools/refound/reader_proof.py --kind definition (its A1 to A4).
 */
#include "readers.inc"

/* THE NUMBERS HANDED TO THE READER (uint32 places of nums, in bytes from nums) */
.set DF_NUM_REL0, 0                  /* the act CREATE-RELATIONSHIP */
.set DF_NUM_REL1, 4                  /* the act op:CREATE-RELATIONSHIP (0 names none) */
.set DF_NUM_FK, 8                    /* the word field-kind */
.set DF_NUM_FS, 12                   /* the word field-shape */
.set DF_NUM_FR, 16                   /* the word field-range */
.set DF_NUM_NS, 20                   /* the word NS (nested at the edge) */
.set DF_NUM_EM, 24                   /* the word EM (nested in the core) */
.set DF_NUM_COUNT, 7

/* THE ANSWER'S PLACES (uint32 places of out, in bytes from out) */
.set DF_OUT_DEFINED, 0
.set DF_OUT_KIND, 4
.set DF_OUT_SHAPE, 8
.set DF_OUT_RANGE, 12
.set DF_OUT_COUNT, 16
.set DF_OUT_CHOICES, 20              /* the choices: DF_CAP uint32 places from here */
.set DF_CAP, 32
.set DF_OUT_WORDS, 37                /* DF_OUT_CHOICES / 4 + DF_CAP */
.set DF_REFUSED, 0xFFFFFFFF          /* the one refusal value: AW_REFUSED of macros.inc */

.code64
.text

.global aw_definition_piece
.type aw_definition_piece, @function
aw_definition_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbp                     /* %rbp = the pieces */
    movq %r8, %rbx                      /* %rbx = the numbers */
    movl %edx, %r12d                    /* %r12d = the parameter */
    movq %r9, %r13                      /* %r13 = the answer */
    movl $0, DF_OUT_DEFINED(%r13)
    movl $0, DF_OUT_KIND(%r13)
    movl $0, DF_OUT_SHAPE(%r13)
    movl $0, DF_OUT_RANGE(%r13)
    movl $0, DF_OUT_COUNT(%r13)
    xorl %r14d, %r14d                   /* %r14d = 0: no definition row of the parameter stands below the line yet */
    testl %r12d, %r12d
    je 80f                              /* parameter 0 names nothing */
    testl %ecx, %ecx
    je 80f                              /* bound 0: no row lies strictly before it */
    movl %ecx, %r15d
    decl %r15d                          /* the last row read is the row before the bound ... */
    cmpl %esi, %r15d
    jbe 1f
    movl %esi, %r15d                    /* ... and at most nrows */
1:
    movl $1, %r10d                      /* k = 1 */
2:
    cmpl %r15d, %r10d
    ja 80f                              /* past the last row read */
    AW_PIECE_AT %r11, %r11d, %r10d, %rbp
    movl OFF_ACTION(%r11), %eax
    testl %eax, %eax
    je 9f                               /* an empty action is of no kind */
    movl DF_NUM_REL0(%rbx), %edx
    cmpl %edx, %eax
    je 3f
    movl DF_NUM_REL1(%rbx), %edx
    cmpl %edx, %eax
    jne 9f
3:  /* a relationship row: its one detail is a plain word on the target, and its object is a thing */
    AW_JNE_WHICH %r11, WHICH_TARGET, 9f
    cmpb $CLS_THING, OFF_DETAIL+DETAIL_KIND(%r11)
    jne 9f
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r11)
    jne 9f
    movl OFF_OBJECT(%r11), %edx
    testl %edx, %edx
    je 9f                               /* a row with no object is no row */
    movl OFF_DETAIL+DETAIL_VALUE(%r11), %esi    /* %esi = the word of the detail */
    movl DF_NUM_FK(%rbx), %edx
    cmpl %edx, %esi
    je 10f
    movl DF_NUM_FS(%rbx), %edx
    cmpl %edx, %esi
    je 11f
    movl DF_NUM_FR(%rbx), %edx
    cmpl %edx, %esi
    je 12f
    jmp 5f                              /* no definition word: a choice may stand */
10: /* a kind row of the parameter: the kind; the choices start again (the plant keeps them) */
    AW_JNE_OBJECT %r11, %r12d, 9f
    movl $1, %r14d
    movl OFF_TARGET(%r11), %edx
    movl %edx, DF_OUT_KIND(%r13)
#ifndef PLANT
    movl $0, DF_OUT_COUNT(%r13)
#endif
    jmp 9f
11: /* a shape row of the parameter */
    AW_JNE_OBJECT %r11, %r12d, 9f
    movl $1, %r14d
    movl OFF_TARGET(%r11), %edx
    movl %edx, DF_OUT_SHAPE(%r13)
    jmp 9f
12: /* a range row of the parameter */
    AW_JNE_OBJECT %r11, %r12d, 9f
    movl $1, %r14d
    movl OFF_TARGET(%r11), %edx
    movl %edx, DF_OUT_RANGE(%r13)
    jmp 9f
5:  /* a choice: the word NS or EM on the target, the target is the parameter, the object is not the target, and the parameter holds a definition row before this row */
    movl DF_NUM_NS(%rbx), %edx
    cmpl %edx, %esi
    je 6f
    movl DF_NUM_EM(%rbx), %edx
    cmpl %edx, %esi
    jne 9f
6:
    AW_JNE_TARGET %r11, %r12d, 9f
    testl %r14d, %r14d
    je 9f                               /* no definition row of the parameter stands before this row */
    movl OFF_OBJECT(%r11), %ecx
    cmpl OFF_TARGET(%r11), %ecx
    je 9f                               /* an object that is its own target is no choice */
    movl DF_OUT_COUNT(%r13), %edx
    cmpl $DF_CAP, %edx
    jae 97f                             /* the answer holds DF_CAP choices at most */
    movl %ecx, DF_OUT_CHOICES(%r13,%rdx,4)
    incl %edx
    movl %edx, DF_OUT_COUNT(%r13)
9:
    incl %r10d
    jmp 2b
80:
    movl %r14d, DF_OUT_DEFINED(%r13)
    movl %r14d, %eax
    jmp 98f
97:
    movl $DF_REFUSED, %eax
    jmp 98f
98:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_definition_piece, . - aw_definition_piece

.section .note.GNU-stack,"",@progbits
