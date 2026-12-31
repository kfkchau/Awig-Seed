/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE CORE's NAMED INLINE FORM of word 10's value check (build 1, part R, lane B): does a detail's value lie
 * inside its parameter's definition (kind, shape, range, choices), as Record.value_reason of tools/constitution/loop.py decides it with words.dimension (tools/constitution/words.py). The numbers come as inputs:
 * the piece reads no row and no name (the harness hands it the definition's numbers; lane C's R2). AW_VALUE gives 0 when the value lies inside, or when the definition reads nothing, and AW_REFUSED when the
 * value lies outside its definition, for each refusal of value_reason (the reasons are named in tools/refound/piece_proof.py, the closed list). A macro computes its answer from its inputs and decides nothing
 * of the law (design/95 G2); it keeps no state. GNU as through gcc, AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 * THE INPUT BLOCK (read only, seven 32-bit words, named below; the harness builds it per case):
 *   AW_VAL_KIND  (+0)   the kind: AW_KIND_NONE (no kind), AW_KIND_TWO_CHOICES, AW_KIND_LINE_OF_NUMBERS, AW_KIND_ORDER, AW_KIND_CLASSES, AW_KIND_INJECTIVE_VALUES, AW_KIND_OTHER (a kind word 10 does not hold)
 *   AW_VAL_SHAPE (+4)   the shape: AW_SHAPE_NONE, AW_SHAPE_ONE_DOT, AW_SHAPE_OTHER (a shape this check does not read)
 *   AW_VAL_RANGE (+8)   1 when the range is 'not stated', 0 otherwise
 *   AW_VAL_TAG   (+12)  the value: AW_VTAG_NONE (no number and no thing), AW_VTAG_THING (a thing number, in AW_VAL_NUM), AW_VTAG_WHOLE (a whole number, in AW_VAL_NUM)
 *   AW_VAL_NUM   (+16)  the thing number or the whole number of the value (a whole number outside 0 and 1 is handed as any number outside them)
 *   AW_VAL_DOTS  (+20)  the count of dots of the value's text (the id tokens between hyphens; 1 otherwise)
 *   AW_VAL_N     (+24)  the count of choices, duplicates kept, in their order; the choices are the thing numbers at the second argument, AW_VAL_N words
 * THE REGISTER CONTRACT (design/95 G9, written once here): AW_VALUE dst, blk, chs | reads: blk chs | writes: dst %r10d %r11d flags | leaves: every other register. No macro touches the stack and no frame
 * is written: the form takes no writable frame, because the one scan of the choices needs only the index and the value (r10d, r11d) and the bound (dst, which holds the answer at the end).
 * THE CLOSED LIST OF ANSWERS: 0 (inside, or the definition reads nothing) and AW_REFUSED (outside). One refusal value, as the core's other forms (macros.inc, AW_REFUSED).
 * RULE OF THE FILE: the only numbers in the body are 0 and 1; every other number is one of the names below (the field offsets, the codes of the closed lists).
 */

.set AW_VAL_KIND, 0
.set AW_VAL_SHAPE, 4
.set AW_VAL_RANGE, 8
.set AW_VAL_TAG, 12
.set AW_VAL_NUM, 16
.set AW_VAL_DOTS, 20
.set AW_VAL_N, 24
.set AW_VAL_BLOCK_W, 28

.set AW_KIND_NONE, 0
.set AW_KIND_TWO_CHOICES, 1
.set AW_KIND_LINE_OF_NUMBERS, 2
.set AW_KIND_ORDER, 3
.set AW_KIND_CLASSES, 4
.set AW_KIND_INJECTIVE_VALUES, 5
.set AW_KIND_OTHER, 6

.set AW_SHAPE_NONE, 0
.set AW_SHAPE_ONE_DOT, 1
.set AW_SHAPE_OTHER, 2

.set AW_RANGE_NOT_STATED, 1

.set AW_VTAG_NONE, 0
.set AW_VTAG_THING, 1
.set AW_VTAG_WHOLE, 2

/* AW_VALUE dst, blk, chs: the answer in dst (0 or AW_REFUSED). blk: the input block (AW_VAL_BLOCK_W bytes, read only). chs: the choices (AW_VAL_N thing numbers, read only; not read when AW_VAL_N is 0). */
.macro AW_VALUE dst, blk, chs
    /* 1. the shape: one dot refuses a value of more dots; any shape but none and one dot reads nothing */
    cmpl $AW_SHAPE_ONE_DOT, AW_VAL_SHAPE(\blk)
    jne AW_VALUE_NOT_ONE_\@
    cmpl $1, AW_VAL_DOTS(\blk)
    jne AW_VALUE_REFUSE_\@
    jmp AW_VALUE_KIND_\@
AW_VALUE_NOT_ONE_\@:
    cmpl $AW_SHAPE_NONE, AW_VAL_SHAPE(\blk)
    jne AW_VALUE_INSIDE_\@
AW_VALUE_KIND_\@:
    /* 2. the kind: two choices, order, classes and injective values are read; none, a line of numbers and any other kind read nothing */
    movl AW_VAL_KIND(\blk), %r10d
    cmpl $AW_KIND_TWO_CHOICES, %r10d
    je AW_VALUE_TWO_\@
    cmpl $AW_KIND_ORDER, %r10d
    je AW_VALUE_SET_\@
    cmpl $AW_KIND_CLASSES, %r10d
    je AW_VALUE_SET_\@
    cmpl $AW_KIND_INJECTIVE_VALUES, %r10d
    je AW_VALUE_SET_\@
    jmp AW_VALUE_INSIDE_\@
AW_VALUE_SET_\@:
    /* 3. order, classes, injective values: the value is a choice (a thing number equal to one of the choices); found in dst, bound in dst while scanning */
    cmpl $AW_VTAG_THING, AW_VAL_TAG(\blk)
    jne AW_VALUE_NONE_\@
    movl AW_VAL_NUM(\blk), %r11d
    movl AW_VAL_N(\blk), \dst
#ifdef PLANT
    /* PLANT (a deliberately wrong piece, the proof's own check): the last choice is read as no choice */
    cmpl $0, \dst
    je AW_VALUE_PLANT_OK_\@
    decl \dst
AW_VALUE_PLANT_OK_\@:
#endif
    xorl %r10d, %r10d
AW_VALUE_SCAN_\@:
    cmpl \dst, %r10d
    jae AW_VALUE_NONE_\@
    cmpl (\chs,%r10,4), %r11d
    je AW_VALUE_MEMBER_\@
    incl %r10d
    jmp AW_VALUE_SCAN_\@
AW_VALUE_NONE_\@:
    movl $0, \dst
    jmp AW_VALUE_DECIDE_\@
AW_VALUE_MEMBER_\@:
    movl $1, \dst
AW_VALUE_DECIDE_\@:
    /* a choice lies inside; a value that is no choice lies inside only when the range is 'not stated' (nothing is read); any other no-choice value is refused */
    testl \dst, \dst
    jnz AW_VALUE_INSIDE_\@
    cmpl $AW_RANGE_NOT_STATED, AW_VAL_RANGE(\blk)
    je AW_VALUE_INSIDE_\@
    jmp AW_VALUE_REFUSE_\@
AW_VALUE_TWO_\@:
    /* 4. two choices: the value is the whole number 0 or the whole number 1; any other value is refused */
    cmpl $AW_VTAG_WHOLE, AW_VAL_TAG(\blk)
    jne AW_VALUE_REFUSE_\@
    movl AW_VAL_NUM(\blk), %r10d
    cmpl $0, %r10d
    je AW_VALUE_INSIDE_\@
    cmpl $1, %r10d
    je AW_VALUE_INSIDE_\@
    jmp AW_VALUE_REFUSE_\@
AW_VALUE_INSIDE_\@:
    movl $0, \dst
    jmp AW_VALUE_END_\@
AW_VALUE_REFUSE_\@:
    movl $AW_REFUSED, \dst
AW_VALUE_END_\@:
.endm
