/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READER OF THE INPUTS OF AN OPERATION BELOW A LINE, AND OF ITS DEFAULTS (build 1, part P;
 * design/95 G9; lane C's fifth reader: the kind INPUTS and the kind DEFAULTS, the mentor's form of section 2 of the part's plan). A reader answers one question of one kind of condition from the
 * rows of the record, laid as fixed pieces (tools/refound/fixed_piece.py: row k at (k - 1) x PIECE_SIZE). The macros keep no state and decide no law (design/84 I1, I6). GNU as through gcc, AT&T
 * syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_inputs_piece(const unsigned char *pieces, uint32_t nrows, uint32_t object, uint32_t bound, uint32_t input, const uint32_t *nums)
 *     -> the flags of the input (or of the stamped field) `input` of the operation `object` at the line `bound`, read from the rows strictly before the line:
 *        bit 0 (IN_F_DECLARED)   the input is declared below the line: a declare row names it;
 *        bits 1 to 8             the landing mask: bit 1 + i for the landing word i of INPUT_LANDINGS (loop.py), from the declare rows of the input below the line;
 *        bit 9 (IN_F_OPTIONAL)   an optional row names the input below the line, and the input is declared below the line (the mark counts for a declared input only);
 *        bit 10 (IN_F_DEFAULT)   a default row names the input below the line, and the input is declared below the line;
 *        bit 11 (IN_F_STAMPED)   a stamp row below the line names `input` as its field (no declaration needed: the stamped fields are the decider's own set).
 *     `object` 0 or `input` 0 names nothing: the answer is 0.
 *   uint32_t aw_inputs_view_piece(the six of aw_inputs_piece, in %rax the VIEW of the pairs and landings, 0 for none)   (build 3, part PLAIN)
 *     -> the same flags, reading a DECLARE or OPTIONAL row's target and landing from the view where the row is in it (the asker's one view of identity numbers by row, tools/refound/call_asker.py ru_view_bytes; the same view that reader_rules.S reads),
 *        and from the piece for nothing the view holds. aw_inputs_piece is aw_inputs_view_piece with no view.
 *   uint32_t aw_inputs_default_piece(const unsigned char *pieces, uint32_t nrows, uint32_t object, uint32_t input, const uint32_t *nums)
 *     -> the value word of the default of `input` of the operation `object`: the value of the LAST default row of the record (the decider's defaults_of reads the whole line), 0 when none.
 *   nums: IN_NUM_COUNT uint32 places (the IN_NUM_ places below): the act CREATE-RELATIONSHIP, the act op:CREATE-RELATIONSHIP (0 when the record spells it no way), the act CREATE-OP,
 *     the attribute word optional, the value word yes, the attribute word stamp_actor, the target word field-default, and the eight landing codes (IN_NUM_LAND, the codes of INPUT_LANDINGS in order).
 *     The words are the canonical numbers of the names table; a landing code is a number that no thing holds (the proof tool writes the landing TEXTS of a record as their codes).
 * THE KEYING, as loop.py Record.read_inputs_row reads it (the decider's own keying governs where the text differs):
 *   a DECLARE row: its action is a relationship act (IN_NUM_REL0 or IN_NUM_REL1); its OBJECT is the operation and carries NO detail (an object that carries a detail is keyed under the
 *     detailed object, so it is no row of the plain operation); its one detail stands on the TARGET (an action that carries a detail is no row of the plain act); the target is the input;
 *     the detail is a plain thing (kind CLS_THING, no input named, length THING_W) whose value is a landing code.
 *   an OPTIONAL row: the same, but the detail is a pair (kind CLS_THING with K_INPUT, its input the word optional, its value the word yes).
 *   a DEFAULT row: its action is CREATE-OP; its OBJECT is the operation and carries the one detail, a pair (its input the attribute, its value the default's value); its TARGET is
 *     field-default; the attribute is the input. A STAMP row: the same, the attribute is stamp_actor and the target is not field-default; the value is the stamped field.
 * THE CAPS (named):
 *   (1) a row holds ONE detail in its piece; a second detail is in the value area, which this reader is not handed. A row whose object carries a pair (default and stamp rows) and whose target
 *       also carries a detail is read with no target detail. The made copy holds no such row (its 198 two-detail rows carry a plain text on the object, and no form reads one of them).
 *   (2) two input things of one operation that share a base name are one input to the decider (loop.py inputs_at keys by the base name); the proof tool refuses such a record by name,
 *       and the made copy holds none.
 *   (3) a pair's value is read as its first four bytes (the thing number), which holds for every pair the made copy holds (its values are thing ids).
 * THE PLANT (-DPLANT, the proof's check that a comparison can fail): the optional and default marks are kept for an input that is not declared below the line.
 * REGISTERS | aw_inputs_piece in: %rdi pieces, %esi nrows, %edx object, %ecx bound, %r8d input, %r9 nums | used: %rbx nums, %rbp pieces, %r10d the row k, %r11 the row's address,
 *   %r12d object, %r13d input, %r14d the flags, %r15d the last row read, %eax %ecx %edx %esi the scratch | saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax
 * REGISTERS | aw_inputs_default_piece in: %rdi pieces, %esi nrows, %edx object, %ecx input, %r8 nums | used: %rbx nums, %rbp pieces, %r10d the row k, %r11 the row's address,
 *   %r12d object, %r13d input, %eax %edx the scratch | saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax
 * Validate by running: python3 -I -B tools/refound/reader_proof.py --kind inputs and --kind defaults (their A1 to A4).
 */
#include "readers.inc"

/* THE NUMBERS HANDED TO THE READER (uint32 places of nums, in bytes from nums) */
.set IN_NUM_REL0, 0                  /* the act CREATE-RELATIONSHIP */
.set IN_NUM_REL1, 4                  /* the act op:CREATE-RELATIONSHIP (0 names none) */
.set IN_NUM_OP, 8                    /* the act CREATE-OP */
.set IN_NUM_OPTIONAL, 12             /* the attribute word optional */
.set IN_NUM_YES, 16                  /* the value word yes */
.set IN_NUM_STAMP, 20                /* the attribute word stamp_actor */
.set IN_NUM_DEFAULT, 24              /* the target word field-default */
.set IN_NUM_LAND, 28                 /* the eight landing codes, in the order of INPUT_LANDINGS */
.set IN_LANDINGS, 8
.set IN_NUM_COUNT, 15

/* THE VIEW (build 3, part PLAIN; the layout of reader_rules.S RU_VIEW_*, held equal to it by tests/test_awigos_core_reader_inputs.py): a count of rows, then RV_ROW bytes for each row: for a declare or an optional row the CANONICAL number of its target (the input)
 * and its landing code (a declare row) or IN_VIEW_OPT (an optional row: the pair stands in the piece); (0, 0): the row is not in the view, its piece is read. */
.set IN_VIEW_COUNT, 0
.set IN_VIEW_HEAD, 8
.set IN_VIEW_ROW, 8
.set IN_VIEW_IN, 0
.set IN_VIEW_VAL, 4
.set IN_VIEW_OPT, 0xFFFFFFFD
.set IN_VIEW_SLOT, 8                /* the view's place on the stack */

/* THE ANSWER'S BITS */
.set IN_F_DECLARED, 1
.set IN_F_OPTIONAL, 512
.set IN_F_DEFAULT, 1024
.set IN_F_STAMPED, 2048

.code64
.text

.global aw_inputs_piece
.type aw_inputs_piece, @function
aw_inputs_piece:
    xorl %eax, %eax                     /* no view laid */
.global aw_inputs_view_piece
.type aw_inputs_view_piece, @function
aw_inputs_view_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    pushq %rax                          /* (%rsp) = the view, 0 when none */
    movq %rdi, %rbp                     /* %rbp = the pieces */
    movq %r9, %rbx                      /* %rbx = the numbers */
    movl %edx, %r12d                    /* %r12d = the operation */
    movl %r8d, %r13d                    /* %r13d = the input */
    xorl %r14d, %r14d                   /* %r14d = the flags */
    testl %r12d, %r12d
    je 90f                              /* object 0 names no thing */
    testl %r13d, %r13d
    je 90f                              /* input 0 names no thing */
    testl %ecx, %ecx
    je 90f                              /* bound 0: no row lies strictly before it */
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
    movl IN_NUM_REL0(%rbx), %edx
    cmpl %edx, %eax
    je 4f
    movl IN_NUM_REL1(%rbx), %edx
    cmpl %edx, %eax
    je 4f
    movl IN_NUM_OP(%rbx), %edx
    cmpl %edx, %eax
    je 6f
    jmp 9f

4:  /* a relationship row: a declare row or an optional row of the input, its one detail on the target */
    AW_JNE_OBJECT %r11, %r12d, 9f
    AW_JNE_WHICH %r11, WHICH_TARGET, 9f
    movq (%rsp), %rax
    testq %rax, %rax
    je 47f                              /* no view: the piece's own target and detail */
    cmpl IN_VIEW_COUNT(%rax), %r10d
    ja 47f                              /* a row past the view */
    leal -1(%r10), %ecx
    movl IN_VIEW_HEAD+IN_VIEW_IN(%rax,%rcx,IN_VIEW_ROW), %edx
    testl %edx, %edx
    je 47f                              /* the row is not in the view */
    cmpl %r13d, %edx
    jne 9f                              /* in the view: its target is not the input */
    movl IN_VIEW_HEAD+IN_VIEW_VAL(%rax,%rcx,IN_VIEW_ROW), %edx
    cmpl $IN_VIEW_OPT, %edx
    je 41f                              /* an optional row: its pair is read in the piece */
    xorl %ecx, %ecx
    jmp 42f                             /* a declare row: the landing code from the view */
47:
    AW_JNE_TARGET %r11, %r13d, 9f
    cmpb $CLS_THING, OFF_DETAIL+DETAIL_KIND(%r11)
    je 40f
    cmpb $(CLS_THING + K_INPUT), OFF_DETAIL+DETAIL_KIND(%r11)
    je 41f
    jmp 9f

40: /* a declare row: the detail is a plain thing whose value is a landing code */
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r11)
    jne 9f
    movl OFF_DETAIL+DETAIL_VALUE(%r11), %edx
    xorl %ecx, %ecx
42: cmpl $IN_LANDINGS, %ecx
    jae 9f                              /* no landing code: no declare row */
    cmpl IN_NUM_LAND(%rbx,%rcx,4), %edx
    je 43f
    incl %ecx
    jmp 42b
43: incl %ecx                           /* the bit of the landing i is 1 + i */
    movl $1, %esi
    shll %cl, %esi
    orl %esi, %r14d
    orl $IN_F_DECLARED, %r14d
    jmp 9f

41: /* an optional row: the detail is the pair (optional, yes) */
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r11)
    jne 9f
    movl IN_NUM_OPTIONAL(%rbx), %edx
    cmpl %edx, OFF_DETAIL+DETAIL_INPUT(%r11)
    jne 9f
    movl IN_NUM_YES(%rbx), %edx
    cmpl %edx, OFF_DETAIL+DETAIL_VALUE(%r11)
    jne 9f
    orl $IN_F_OPTIONAL, %r14d
    jmp 9f

6:  /* a CREATE-OP row: a default row (target field-default) or a stamp row (attribute stamp_actor); its one detail is the pair on the object */
    AW_JNE_OBJECT %r11, %r12d, 9f
    AW_JNE_WHICH %r11, WHICH_OBJECT, 9f
    cmpb $(CLS_THING + K_INPUT), OFF_DETAIL+DETAIL_KIND(%r11)
    jne 9f
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r11)
    jne 9f
    movl IN_NUM_DEFAULT(%rbx), %edx
    cmpl %edx, OFF_TARGET(%r11)
    je 60f
    movl IN_NUM_STAMP(%rbx), %edx
    cmpl %edx, OFF_DETAIL+DETAIL_INPUT(%r11)
    jne 9f
    movl OFF_DETAIL+DETAIL_VALUE(%r11), %edx
    cmpl %r13d, %edx
    jne 9f
    orl $IN_F_STAMPED, %r14d
    jmp 9f
60: /* a default row: the attribute is the input */
    cmpl %r13d, OFF_DETAIL+DETAIL_INPUT(%r11)
    jne 9f
    orl $IN_F_DEFAULT, %r14d

9:
    incl %r10d
    jmp 2b

80: /* the marks count for a declared input only (the plant keeps them) */
#ifndef PLANT
    testl $IN_F_DECLARED, %r14d
    jne 81f
    andl $(~(IN_F_OPTIONAL + IN_F_DEFAULT)), %r14d
81:
#endif
    movl %r14d, %eax
    jmp 98f
90:
    xorl %eax, %eax
98:
    addq $IN_VIEW_SLOT, %rsp            /* the view */
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_inputs_piece, . - aw_inputs_piece
.size aw_inputs_view_piece, . - aw_inputs_view_piece

.global aw_inputs_default_piece
.type aw_inputs_default_piece, @function
aw_inputs_default_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    movq %rdi, %rbp                     /* %rbp = the pieces */
    movq %r8, %rbx                      /* %rbx = the numbers */
    movl %edx, %r12d                    /* %r12d = the operation */
    movl %ecx, %r13d                    /* %r13d = the input */
    xorl %eax, %eax
    testl %r12d, %r12d
    je 98f
    testl %r13d, %r13d
    je 98f
    movl %esi, %r10d                    /* k = nrows: the last row first, so the first default row met is the last one */
21:
    testl %r10d, %r10d
    je 98f
    AW_PIECE_AT %r11, %r11d, %r10d, %rbp
    movl OFF_ACTION(%r11), %edx
    cmpl IN_NUM_OP(%rbx), %edx
    jne 22f
    AW_JNE_OBJECT %r11, %r12d, 22f
    AW_JNE_WHICH %r11, WHICH_OBJECT, 22f
    cmpb $(CLS_THING + K_INPUT), OFF_DETAIL+DETAIL_KIND(%r11)
    jne 22f
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r11)
    jne 22f
    cmpl %r13d, OFF_DETAIL+DETAIL_INPUT(%r11)
    jne 22f
    movl IN_NUM_DEFAULT(%rbx), %edx
    cmpl %edx, OFF_TARGET(%r11)
    jne 22f
    movl OFF_DETAIL+DETAIL_VALUE(%r11), %eax
    jmp 98f
22:
    decl %r10d
    jmp 21b
98:
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_inputs_default_piece, . - aw_inputs_default_piece

.section .note.GNU-stack,"",@progbits
