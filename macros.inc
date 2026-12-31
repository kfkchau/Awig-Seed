/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE CORE's ONE MACRO SET (build 1, part F; design/95 G9 and G3 to G6) and, in it, the INLINE FORMS of
 * words 1 to 5 of design/79 section 3.1: AW_DISTINCTION (W01), AW_DOT (W02), AW_TAG (W03), AW_DIRECTION (W04), AW_BOUND (W05). The form of the core's code is the owner's decision of 21 Dec 2026: assembly with
 * our own macros. GNU as through gcc (the file is read by cpp, then by the assembler), AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 * A macro computes its word's answer from its inputs and decides nothing of the law (design/95 G2); it keeps no state (design/84 I6). Each is proved alone against its math function in tools/constitution/words.py
 * by tools/refound/piece_proof.py, through one wrapper a word in words_1_to_5.S (the wrapper's body is the macro and one `ret`).
 *
 * THE REGISTER CONTRACT (design/95 G9), WRITTEN ONCE: for each macro, the registers it reads, the registers it writes and the registers it leaves alone. A name in these lists that is a macro argument is the
 * register (or place) the user hands to that argument. A fixed register is named. The flags are written by every macro. No macro touches the stack. tests/test_awigos_core_macros.py reads this list against the
 * bodies: a register that a body or a macro it lays touches and this list does not name is a failure of that test.
 *   CONTRACT AW_DISTINCTION | reads: a b | writes: dst flags | leaves: every other register
 *   CONTRACT AW_DOT_CLASS | reads: thing list n marks | writes: %r10d %r11d flags and the mark words at marks | leaves: every other register
 *   CONTRACT AW_DOT_FIRST | reads: thing list n | writes: at wide %eax flags | leaves: every other register
 *   CONTRACT AW_DOT | reads: x other list n ask marks | writes: %eax %r10d %r11d flags and the mark words at marks | leaves: every other register
 *   CONTRACT AW_TAG | reads: x1 x2 q1 q2 | writes: %eax flags | leaves: every other register
 *   CONTRACT AW_DIRECTION | reads: x1 x2 q1 q2 | writes: %eax %r10d flags | leaves: every other register
 *   CONTRACT AW_BOUND | reads: x x1 x2 q1 q2 | writes: %eax %r10d %r11d flags | leaves: every other register
 *   CONTRACT AW_UNIT | reads: none | writes: dst | leaves: every other register
 *   CONTRACT AW_LINE | reads: start stop | writes: dst %r10d %r11d flags | leaves: every other register
 *   CONTRACT AW_DISTANCE | reads: a b | writes: dst %r10d %r11d flags | leaves: every other register
 *   CONTRACT AW_DIFFERENCE | reads: a b | writes: dst %r10d flags | leaves: every other register
 *   CONTRACT AW_SUM | reads: a b | writes: dst %r10d flags | leaves: every other register
 *   CONTRACT AW_COUNT | reads: n | writes: dst flags | leaves: every other register
 *   CONTRACT AW_NESTED | reads: pa pb | writes: dst %ecx %edx %r8d %r9d %r10d %r11d flags | leaves: every other register
 *   CONTRACT AW_REGION | reads: box n point | writes: dst %ecx %r8 %r9 %r10d %r11d flags | leaves: every other register
 *   CONTRACT AW_HOLDS | reads: frame | writes: dst %eax %ecx %edx %esi %rsi %rcx %rdx %r8 %r9 %r10 %r11 %r12 %r13 flags and the frame's state and marks (%r12 and %r13 are restored at exit) | leaves: every other register
 *   CONTRACT AW_BORN_BEFORE | reads: n k | writes: dst %r10d flags | leaves: every other register
 *   CONTRACT AW_FAMILY | reads: n | writes: dst flags | leaves: every other register
 *   CONTRACT AW_BIRTH_NUMBER | reads: at i | writes: dst %r10d %r11d flags | leaves: every other register
 * THE RULES OF THE SET (design/95 G9, the plan text of part F, section 3), each one checked by tests/test_awigos_core_macros.py on this file:
 *   1. every macro name carries the prefix AW_, so that no name meets an instruction's name (the trial's macro RET was refused by the assembler);
 *   2. a macro names no label of its user: a jump out of a macro goes to a label handed as an argument, and a label inside a macro is local (the assembler's \@). None of the six macros jumps out: each gives
 *      its refusal as the value AW_REFUSED in %eax, so no argument of this kind is needed yet;
 *   3. every constant comes from the one table, fixed_piece.inc (made by tools/refound/fixed_piece.py; fixed_piece.h is the C side of the same table): the only numbers in a macro's body are 0 and 1; every other
 *      number is a name, the table's or one of the answers and limits named below;
 *   4. an operand that the user names is never a register that the macro writes (the contract says which): an operand is a register, or, for the two operands of AW_DISTINCTION, a place of the layout that is
 *      THING_W bytes wide; the register that AW_DISTINCTION writes is not a register of its operand b.
 * EACH WORD's INLINE FORM covers the forms of input that the stick's acts hand to the word (the given distinction has one form, equality of thing numbers, THING_W bytes wide, family bit included: design/95
 * point 8; planning/evidence/AWIG-AFTER-THE-SWITCH-THE-CALLED-FUNCTIONS-OF-THE-DECIDING-HALF-BY-KIND-OF-CONDITION-2026-12-20/FINDINGS.md finding 10). A form of input that no place of a macro takes is not covered. */
.include "fixed_piece.inc"

/* the macros are written for a thing number of AW_WRITTEN_FOR_THING_W bytes (32-bit operands, the suffix l); the table naming another width stops the assembler, never a wrong piece */
.set AW_WRITTEN_FOR_THING_W, 4
.if THING_W != AW_WRITTEN_FOR_THING_W
.error "core/macros.inc is written for a thing number of AW_WRITTEN_FOR_THING_W bytes; fixed_piece.inc names another THING_W"
.endif

/* THE ANSWERS AND THE LIMITS (named; the proof harness reads this file and refuses to run when a value here differs from its own) */
.set AW_REFUSED, 0xFFFFFFFF          /* the one value REFUSED of the unsigned answers (design/95 G4): outside the answers of its type, so no unsigned answer is mistaken for it */
.set AW_REFUSED_SIGNED, 0x80000000   /* the one value REFUSED of the SIGNED answer, AW_DIFFERENCE's (design/95 G4; part G2 points P5 and R1): outside the answers of its type. AW_DIFFERENCE gives it for an input 0 (the empty mark, no position: R1). Two positions of the record's line (1 to NUM_MASK) differ by -(NUM_MASK - 1) to NUM_MASK - 1, never by 0x80000000 = -(NUM_MASK + 1) */
.set AW_SAME, 0                      /* W01: d(a, b) = 0 */
.set AW_DIFFERENT, 1                 /* W01: d(a, b) = 1 */
.set AW_SET_MAX, 512                 /* W02: the longest set (a counted list) the form takes; a longer list is REFUSED, nothing is cut short (design/95 G6, rule 9). ITS TWO SOURCES (build 1, part F2): the longest
                                      * set that any act of the stick hands to word 2, 95 members (planning/build/BOARD-EVENTS.log line 14067), and the longest member set of the record, 464 members (line 14086);
                                      * 512 is at or above both, and is a whole number of mark words (AW_SET_MAX / AW_MARK_BITS = 16). The marks of one class lie in the places 0 to AW_SET_MAX - 1 of the marks' place */
.set AW_MARK_BITS, 32                /* W02: the places that one mark word holds: the marks are laid in 32-bit words at the caller's place, bit i of the marks being place i of the list */
.set AW_MARK_W, 4                    /* W02: the bytes of one mark word (the scale of the marks' place) */
.set AW_REPORT_MAX, 1                /* W03: a report of the distinction 'chosen or not' is 0 or 1; another value is outside the inputs */
.set AW_UNCHOSEN, 0                  /* W03: tag(x1) = 0, x1 is the dot the other was chosen over */
.set AW_CHOSEN, 1                    /* W03: tag(x1) = 1, x1 is the chosen dot (the dot that reports 1) */
.set AW_PLUS, 1                      /* W04: dir = +1, from x1 toward x2 (tag(x1) = 1); a name, not a number */
.set AW_MINUS, 2                     /* W04: dir = -1, from x2 toward x1 (tag(x1) = 0); a name, not a number */
.set AW_START, 1                     /* W05: b(x) = start, the dot the direction leaves */
.set AW_STOP, 2                      /* W05: b(x) = stop, the dot the direction reaches */
/* THE ANSWERS OF WORDS 6 TO 8 (build 1, part G; mended by part G2, points P3 to P5 and ruling R1). AW_DIFFERENCE's answer is SIGNED: -1 is 0xFFFFFFFF, the bit pattern of AW_REFUSED, so the signed answer has
 * its own refusal value, AW_REFUSED_SIGNED (above). Word 8 refuses an input 0 (no position, R1): AW_DIFFERENCE with AW_REFUSED_SIGNED, AW_DISTANCE and AW_SUM with AW_REFUSED. */
.set AW_KIND_SEGMENT, 1              /* W06 (part G): AW_LINE's answer for a segment: both ends positions, the start at or before the stop (a one-dot segment too) */
.set AW_KIND_RAY, 2                  /* W06 (part G): AW_LINE's answer for a ray: one end the empty mark 0 */
.set AW_KIND_LINE, 3                 /* W06 (part G): AW_LINE's answer for the line: both ends the empty mark 0 */
/* THE ANSWERS OF WORD 9 (build 1, part H; design/79 section 3, word 9). The codes 0 to 7 are the proof harness's NESTED_NAMES order (tools/refound/piece_proof.py): ONE NS EM NSi EMi UR AD IN.
 * Every refused case of AW_NESTED gives AW_REFUSED, the one value REFUSED of the unsigned answers (design/95 G4), so that a caller tests one value: no answer of word 9 has a refusal value of its own.
 * AW_OPEN_STOP is the empty mark read as a stop, beyond every position: the compares read it, and no position has this value (the trial's INF, the family bit's value, NUM_MASK + 1). */
.set AW_NESTED_ONE, 0                 /* W09: the same dots (the identity: one segment, no word) */
.set AW_NESTED_NS, 1                  /* W09: A inside B, sharing an end of B */
.set AW_NESTED_EM, 2                  /* W09: A inside B, sharing no end of B */
.set AW_NESTED_NSI, 3                 /* W09: B inside A, sharing an end of A (the converse of NS) */
.set AW_NESTED_EMI, 4                 /* W09: B inside A, sharing no end of A (the converse of EM) */
.set AW_NESTED_UR, 5                  /* W09: no common dot */
.set AW_NESTED_AD, 6                  /* W09: exactly one common dot, and it is an end of each side */
.set AW_NESTED_IN, 7                  /* W09: common dots, neither side inside the other */
.set AW_OPEN_STOP, NUM_MASK + 1       /* W09: the empty mark as a stop, beyond every position (the compares only) */
/* THE ANSWER AND THE LAYOUT OF C11 (build 1, part I; design/79 C11; design/95 addenda 1 and 2). AW_REGION below is the point reading of a region. A BOX is a COUNTED LIST of axis records,
 * AW_REGION_REC_W bytes each: the kind at +0 (AW_REGION_SEG or AW_REGION_DOTS); for a SEGMENT the start at +AW_REGION_A_OFF and the stop at +AW_REGION_B_OFF (0 = an open end, a bound that bounds nothing);
 * for a LIST OF DOTS the count at +AW_REGION_A_OFF and the list's address (64 bits) at +AW_REGION_B_OFF. The point is one value per axis, in the box's order. THE ANSWER (design/95 G4, one value):
 * bit 0 is AW_REGION_HOLDS when the point is a member of the class on every axis; above it, 2 * the count of the axes where it is not a member. AW_REFUSED is the one refusal. */
.set AW_REGION_SEG, 1                 /* C11: an axis whose class is a segment */
.set AW_REGION_DOTS, 2                /* C11: an axis whose class is a counted list of dots */
.set AW_REGION_HOLDS, 1               /* C11: the answer's bit 0, the point is in the box */
.set AW_REGION_A_OFF, THING_W         /* C11: a record's start (a segment) or count (a list) */
.set AW_REGION_B_OFF, 2 * THING_W     /* C11: a record's stop (a segment) or the list's address (a 64-bit place) */
.set AW_REGION_REC_W, 4 * THING_W     /* C11: the bytes of one axis record */
.set AW_REGION_AXES_MAX, NUM_MASK     /* C11: a box of more axes is REFUSED (a count is a position: word 8's count, G6) */

/* THE ANSWER, THE KINDS AND THE FRAME OF THE KIND HOLDS (build 1, part M; design/95 G3, G4, G9 and points 7 and 9; the one predicate of tools/constitution/region_query.py holds). The answer is AW_HOLDS_YES (A holds B),
 * AW_HOLDS_NO (it does not) or AW_REFUSED (design/95 G4). A REGION is one record of AW_REGION_REC_W bytes, the layout of an axis record of C11: its kind at +0 is AW_HOLDS_NONE (no region: it holds nothing and is held by
 * nothing), AW_REGION_SEG (a segment or a point: its start at +AW_REGION_A_OFF, its stop at +AW_REGION_B_OFF), AW_REGION_DOTS (a set: its count at +AW_REGION_A_OFF, its list's address at +AW_REGION_B_OFF) or AW_HOLDS_BOX
 * (a box: its count of axes at +AW_REGION_A_OFF, its list's address at +AW_REGION_B_OFF; each axis is a record of kind AW_REGION_SEG or AW_REGION_DOTS, and an axis is named by its place in the list). THE FRAME is the one operand
 * of AW_HOLDS: region A at +0, region B at +AW_HOLDS_B_OFF, the marks' place of word 2 at +AW_HOLDS_MARKS_OFF (AW_HOLDS_MARK_WORDS words: one per AW_MARK_BITS places of AW_SET_MAX), the loop's state from +AW_HOLDS_ST_IA,
 * and the two words where %r12 and %r13 are saved at entry and restored at exit. */
.set AW_HOLDS_NONE, 0                 /* H: no region */
.set AW_HOLDS_BOX, 3                  /* H: a box, a counted list of axes */
.set AW_HOLDS_NO, 0                   /* H: A does not hold B */
.set AW_HOLDS_YES, 1                  /* H: A holds B */
.set AW_HOLDS_B_OFF, AW_REGION_REC_W  /* H: region B's record in the frame */
.set AW_HOLDS_MARKS_OFF, 2 * AW_REGION_REC_W          /* H: the marks' place (word 2's marks, AW_DOT) */
.set AW_HOLDS_MARK_WORDS, AW_SET_MAX / AW_MARK_BITS   /* H: the mark words that AW_SET_MAX places need */
.set AW_HOLDS_ST_IA, AW_HOLDS_MARKS_OFF + AW_HOLDS_MARK_WORDS * AW_MARK_W   /* H: the record of the current item of A (64 bits) */
.set AW_HOLDS_ST_IB, AW_HOLDS_ST_IA + 2 * AW_MARK_W   /* H: the record of the current item of B (64 bits) */
.set AW_HOLDS_ST_LEFT, AW_HOLDS_ST_IB + 2 * AW_MARK_W /* H: the items still to hold */
.set AW_HOLDS_ST_LACK, AW_HOLDS_ST_LEFT + AW_MARK_W   /* H: 1 when A names more axes than B */
.set AW_HOLDS_ST_NA, AW_HOLDS_ST_LACK + AW_MARK_W     /* H: the count of the set of A */
.set AW_HOLDS_ST_NB, AW_HOLDS_ST_NA + AW_MARK_W       /* H: the count of the set of B */
.set AW_HOLDS_SAVE_R12, AW_HOLDS_ST_NB + AW_MARK_W    /* H: %r12 at entry */
.set AW_HOLDS_SAVE_R13, AW_HOLDS_SAVE_R12 + 2 * AW_MARK_W   /* H: %r13 at entry */
.set AW_HOLDS_FRAME_W, AW_HOLDS_SAVE_R13 + 2 * AW_MARK_W    /* H: the bytes of one frame */

/* THE PROOF's PLANTS (design/95 G7): -DPLANT -DPLANT_WORD=n builds the macro of word n as a deliberately wrong macro and no other word's; the proof harness must name it by its first differing case */

/* AW_DISTINCTION dst, a, b: WORD 1, the given distinction as equality of two thing numbers. dst = d(a, b): AW_SAME or AW_DIFFERENT. After it ZF is set when the two are the same.
 * Built from: given. Total over every pair of thing-number words: no input is outside the formula's inputs, so this macro never gives AW_REFUSED. */
.macro AW_DISTINCTION dst, a, b
    movl \a, \dst
    xorl \b, \dst
#if defined(PLANT) && PLANT_WORD == 1
    andl $NUM_MASK, \dst              /* PLANTED: the family bit is not told apart */
#endif
    negl \dst
    sbbl \dst, \dst
    negl \dst
.endm

/* AW_DOT_CLASS thing, list, n, marks: the class of X/~ that holds `thing`, as marks over the places of the counted list, IN MEMORY (design/95 point 9; list = the address of place 0, a 64-bit register; n = the
 * count; marks = the address of the marks' place, a 64-bit register): bit i of the marks is 1 when place i holds a thing the same as `thing` (W01), the marks laid in 32-bit words of AW_MARK_BITS places,
 * word w holding the places w * AW_MARK_BITS to w * AW_MARK_BITS + AW_MARK_BITS - 1. It writes EVERY word that n places need ((n + AW_MARK_BITS - 1) / AW_MARK_BITS, each cleared before a bit is set) and no
 * other word. n is at most AW_SET_MAX here (AW_DOT checks it first). */
.macro AW_DOT_CLASS thing, list, n, marks
    xorl %r10d, %r10d
    xorl %r11d, %r11d
.Law_dotc_clear\@:
    cmpl \n, %r10d
    jae .Law_dotc_cleared\@
    movl $0, (\marks,%r11,AW_MARK_W)
    incl %r11d
    addl $AW_MARK_BITS, %r10d
    jmp .Law_dotc_clear\@
.Law_dotc_cleared\@:
    xorl %r10d, %r10d
.Law_dotc_loop\@:
    cmpl \n, %r10d
    jae .Law_dotc_done\@
    AW_DISTINCTION %r11d, \thing, "(\list,%r10,THING_W)"
    jnz .Law_dotc_next\@
    btsl %r10d, (\marks)
.Law_dotc_next\@:
    incl %r10d
    jmp .Law_dotc_loop\@
.Law_dotc_done\@:
.endm

/* AW_DOT_FIRST thing, list, n, at, wide: the first place of the counted list that holds a thing the same as `thing` (W01), in the register `at`; n when no place does. `wide` is the same register as `at`
 * under its 64-bit name (an address register of the list's place). Built from: 1. */
.macro AW_DOT_FIRST thing, list, n, at, wide
    xorl \at, \at
.Law_dotf_loop\@:
    cmpl \n, \at
    jae .Law_dotf_done\@
    AW_DISTINCTION %eax, \thing, "(\list,\wide,THING_W)"
    jz .Law_dotf_done\@
    incl \at
    jmp .Law_dotf_loop\@
.Law_dotf_done\@:
.endm

/* AW_DOT x, other, list, n, ask, marks: WORD 2, the dot (the class of X/~) that holds x; X is a counted list of thing numbers with no thing twice (a condition of the input, design/95 addendum 1 mark 2).
 * THE ANSWER'S FORM (design/95 points 9 and 10; build 1, part F2): the class of x is given as MARKS IN MEMORY, over the places of X: bit i of the marks is place i of the list, laid in 32-bit words (AW_MARK_BITS
 * places a word) at the caller's place `marks` (the address of its word 0, a 64-bit register), as many words as n places need and no more. The marks' place holds AW_SET_MAX / AW_MARK_BITS words at most.
 * %eax: without ask, 0; with ask (not 0), d of the two dots, taken as d of the member at the first place of each class (design/95 point 10): AW_SAME or AW_DIFFERENT. AW_REFUSED when n is beyond AW_SET_MAX
 * (design/95 G6: no place of the list is read and NO WORD of the marks' place is written) or, with ask, when x or other is the same as no member (a thing of no class names no dot: the marks' place then
 * holds the marks of x's class, none when x is the same as no member). Built from: 1. */
.macro AW_DOT x, other, list, n, ask, marks
    cmpl $AW_SET_MAX, \n
#if defined(PLANT) && PLANT_WORD == 2
    jae .Law_dot_refused\@            /* PLANTED: a list of exactly AW_SET_MAX is refused */
#else
    ja .Law_dot_refused\@
#endif
    AW_DOT_CLASS \x, \list, \n, \marks
    xorl %eax, %eax
    testl \ask, \ask
    jz .Law_dot_done\@
    AW_DOT_FIRST \x, \list, \n, %r10d, %r10
    cmpl \n, %r10d
    jae .Law_dot_refused\@
    AW_DOT_FIRST \other, \list, \n, %r11d, %r11
    cmpl \n, %r11d
    jae .Law_dot_refused\@
    AW_DISTINCTION %eax, "(\list,%r10,THING_W)", "(\list,%r11,THING_W)"
    jmp .Law_dot_done\@
.Law_dot_refused\@:
    movl $AW_REFUSED, %eax
.Law_dot_done\@:
.endm

/* AW_TAG x1, x2, q1, q2: WORD 3, the tag. x1 and x2 are two thing numbers; q1 and q2 are the reports of the distinction 'chosen or not' applied to them (1 reports chosen). The answer is tag(x1): AW_CHOSEN when
 * x1 is the chosen dot, AW_UNCHOSEN when x2 is; the ordered pair (chosen, other) is (x1, x2) in the first case and (x2, x1) in the second. AW_REFUSED when x1 and x2 are one dot, when a report is not 0 or 1,
 * or when the two reports are the same (q does not split the pair). Built from: 1, 2. The check of the math function that x1 and x2 are of the pair (W02 on the pair) holds by construction under
 * equality (a thing is in the list that holds it): it has no instruction here. */
.macro AW_TAG x1, x2, q1, q2
    AW_DISTINCTION %eax, \x1, \x2
    jz .Law_tag_refused\@
    cmpl $AW_REPORT_MAX, \q1
    ja .Law_tag_refused\@
    cmpl $AW_REPORT_MAX, \q2
    ja .Law_tag_refused\@
#if !(defined(PLANT) && PLANT_WORD == 3)
    AW_DISTINCTION %eax, \q1, \q2
    jz .Law_tag_refused\@
#endif
    movl \q1, %eax
    jmp .Law_tag_done\@
.Law_tag_refused\@:
    movl $AW_REFUSED, %eax
.Law_tag_done\@:
.endm

/* AW_DIRECTION x1, x2, q1, q2: WORD 4, the direction of the tagged pair: AW_PLUS when tag(x1) = 1 (from the chosen dot x1 toward x2), AW_MINUS when tag(x1) = 0 (from the chosen dot x2 toward x1). The dot
 * the direction leaves is the chosen dot and the dot it reaches is the other, so the pair (from, to) is (x1, x2) for AW_PLUS and (x2, x1) for AW_MINUS. AW_REFUSED where AW_TAG refuses. Built from: 2, 3
 * (W02 through AW_TAG). */
.macro AW_DIRECTION x1, x2, q1, q2
    AW_TAG \x1, \x2, \q1, \q2
    cmpl $AW_REFUSED, %eax
    je .Law_dir_done\@
    movl $AW_MINUS, %r10d
    cmpl $AW_CHOSEN, %eax
    movl $AW_PLUS, %eax
#if defined(PLANT) && PLANT_WORD == 4
    cmove %r10d, %eax                 /* PLANTED: the two directions are swapped */
#else
    cmovne %r10d, %eax
#endif
.Law_dir_done\@:
.endm

/* AW_BOUND x, x1, x2, q1, q2: WORD 5, the bound of the dot x in the tagged pair (x1, x2) with the direction of AW_DIRECTION: AW_START for the dot the direction leaves, AW_STOP for the dot it reaches.
 * AW_REFUSED where AW_DIRECTION refuses, and when x is neither end of the pair. Built from: 3, 4 (the direction through AW_DIRECTION; W01 on x and each end). The math function's check that its own
 * direction and tag disagree (a RuntimeError) cannot arise here: the dot the direction leaves is the chosen dot by construction. */
.macro AW_BOUND x, x1, x2, q1, q2
    AW_DIRECTION \x1, \x2, \q1, \q2
    cmpl $AW_REFUSED, %eax
    je .Law_bound_done\@
    movl \x1, %r11d
    movl \x2, %r10d
    cmpl $AW_PLUS, %eax
    cmovne \x2, %r11d
    cmovne \x1, %r10d
    AW_DISTINCTION %eax, \x, %r11d
    jz .Law_bound_start\@
    AW_DISTINCTION %eax, \x, %r10d
    jz .Law_bound_stop\@
    movl $AW_REFUSED, %eax
    jmp .Law_bound_done\@
.Law_bound_start\@:
#if defined(PLANT) && PLANT_WORD == 5
    movl $AW_STOP, %eax               /* PLANTED: start and stop are swapped */
#else
    movl $AW_START, %eax
#endif
    jmp .Law_bound_done\@
.Law_bound_stop\@:
#if defined(PLANT) && PLANT_WORD == 5
    movl $AW_START, %eax
#else
    movl $AW_STOP, %eax
#endif
.Law_bound_done\@:
.endm

/* THE FORMS OF WORDS 6 TO 8 (build 1, part G; design/95 G3, point 6, point 7; the plan text of part G, sections 2 to 4; part G2 points P3 to P5). The positions of the record's line are the whole numbers 1 to NUM_MASK;
 * the empty mark 0 is an open end in AW_LINE, and word 8 refuses it as an input (R1: no position). Words 6 and 8 drop the family bit of every position (design/95 point 3 and rule 3, as word 9 does): the ends of AW_LINE too (P3).
 * Word 8 reads the positions as the chip's subtraction and addition; the step count of AW_SUM is SIGNED (P4, two's complement). AW_UNIT is the step, the constant 1 of the rule (no table constant is the step: macros.inc rule 3 allows the 1). */

/* AW_UNIT dst: WORD 7, the step, one laying of the rule: the constant 1. Word 7's one input is the record's line, which the form does not read. Built from: 6. */
.macro AW_UNIT dst
    movl $1, \dst
#if defined(PLANT) && PLANT_WORD == 7
    addl $1, \dst                    /* PLANTED: the step is 2 */
#endif
.endm

/* AW_LINE dst, start, stop: WORD 6, the kind of one side of the record's line: AW_KIND_SEGMENT when both ends are positions and the start is at or before the stop, AW_KIND_RAY when one end is the
 * empty mark 0, AW_KIND_LINE when both are 0. The family bit of each end is dropped first (part G2 point P3: the two ends are one family, as word 9's). AW_REFUSED when a segment's start lies after its stop. Built from: 6. */
.macro AW_LINE dst, start, stop
    movl \start, %r10d
    andl $NUM_MASK, %r10d
    movl \stop, %r11d
    andl $NUM_MASK, %r11d
    testl %r10d, %r10d
    jz .Law_line_open_start\@
    testl %r11d, %r11d
    jz .Law_line_ray\@
#if !(defined(PLANT) && PLANT_WORD == 6)
    cmpl %r11d, %r10d
    ja .Law_line_refused\@
#endif
    movl $AW_KIND_SEGMENT, \dst
    jmp .Law_line_done\@
.Law_line_open_start\@:
    testl %r11d, %r11d
    jz .Law_line_whole\@
.Law_line_ray\@:
    movl $AW_KIND_RAY, \dst
    jmp .Law_line_done\@
.Law_line_whole\@:
    movl $AW_KIND_LINE, \dst
    jmp .Law_line_done\@
.Law_line_refused\@:
    movl $AW_REFUSED, \dst
.Law_line_done\@:
.endm

/* AW_DISTANCE dst, a, b: WORD 8, the distance dist(x_a, x_b) = |b - a| of two positions, the family bit dropped. An input 0 is no position (R1): AW_REFUSED. Built from: 6 (the laying of steps read as the subtraction). */
.macro AW_DISTANCE dst, a, b
    movl \b, %r10d
    andl $NUM_MASK, %r10d
    movl \a, %r11d
    andl $NUM_MASK, %r11d
    testl %r10d, %r10d
    jz .Law_dist_refused\@
    testl %r11d, %r11d
    jz .Law_dist_refused\@
    movl %r10d, \dst
    subl %r11d, \dst
    cmpl %r11d, %r10d
    jae .Law_dist_done\@
#if defined(PLANT) && PLANT_WORD == 8 && PLANT_OP == 1
    jmp .Law_dist_done\@
#endif
    movl %r11d, \dst
    subl %r10d, \dst
    jmp .Law_dist_done\@
.Law_dist_refused\@:
    movl $AW_REFUSED, \dst
.Law_dist_done\@:
.endm

/* AW_DIFFERENCE dst, a, b: WORD 8, the difference b - a with its sign, of two positions with the family bit dropped. An input 0 is no position (R1): AW_REFUSED_SIGNED. Two positions of the line never differ by
 * 0x80000000; -1 is 0xFFFFFFFF. Built from: 6. */
.macro AW_DIFFERENCE dst, a, b
    movl \b, %r10d
    andl $NUM_MASK, %r10d
    movl \a, \dst
    andl $NUM_MASK, \dst
    testl %r10d, %r10d
    jz .Law_diff_refused\@
    testl \dst, \dst
    jz .Law_diff_refused\@
    subl \dst, %r10d
#if defined(PLANT) && PLANT_WORD == 8 && PLANT_OP == 2
    negl %r10d
#endif
    movl %r10d, \dst
    jmp .Law_diff_done\@
.Law_diff_refused\@:
    movl $AW_REFUSED_SIGNED, \dst
.Law_diff_done\@:
.endm

/* AW_SUM dst, a, b: WORD 8, the far end a + b of b steps from x_a: a is a position (its family bit dropped); b is the step count, SIGNED (two's complement, part G2 point P4: its bit 31 is
 * its sign, the direction of the steps, so it is not masked). AW_REFUSED when a is 0 (no position, R1), when the far end lies below position 1 (0 included, R3) or beyond the layout's largest position (G6; design/95 addendum 1 point 1). A count of 0 is no position: 0 steps are valid.
 * The far end is formed mod 2^32: a negative far end wraps above NUM_MASK, so the one unsigned compare beyond the largest position takes it too. Built from: 6, 8. */
.macro AW_SUM dst, a, b
    movl \a, \dst
    andl $NUM_MASK, \dst
    testl \dst, \dst
    jz .Law_sum_refused\@
    movl \b, %r10d
    addl %r10d, \dst
#if !(defined(PLANT) && PLANT_WORD == 8 && PLANT_OP == 3)
    cmpl $NUM_MASK, \dst
    ja .Law_sum_refused\@
#endif
    testl \dst, \dst
    jz .Law_sum_refused\@
    jmp .Law_sum_done\@
.Law_sum_refused\@:
    movl $AW_REFUSED, \dst
.Law_sum_done\@:
.endm

/* AW_COUNT dst, n: WORD 8, the count of a counted list that holds no thing twice: the line position of its last filled slot is n. The list's places are not read (a list with no thing twice has n
 * members: the condition of the input). AW_REFUSED beyond the layout's largest position (G6). Built from: 8. */
.macro AW_COUNT dst, n
    movl \n, \dst
#if defined(PLANT) && PLANT_WORD == 8 && PLANT_OP == 4
    addl $1, \dst
#endif
    cmpl $NUM_MASK, \dst
    ja .Law_count_refused\@
    jmp .Law_count_done\@
.Law_count_refused\@:
    movl $AW_REFUSED, \dst
.Law_count_done\@:
.endm

/* AW_NESTED dst, pa, pb: WORD 9, nested (build 1, part H; design/79 section 3, word 9; design/95 G3, G4, G9 and point 7; the math function words.nested as the mend of addendum 5 point 1 left it).
 * The two sides A and B are read from the places that pa and pb point to, the layout's places (design/95 G5): the start at +0 and the stop at +THING_W, each a thing number whose family bit is dropped.
 * Each side is laid by AW_LINE (word 6); a segment's one-dot test is AW_DISTANCE (word 8). A side of one dot, and a segment whose start lies after its stop, are REFUSED: the answer is AW_REFUSED.
 * AN OPEN END IS NO END: the empty mark 0 is an open start (before every position) or an open stop (beyond every position, AW_OPEN_STOP in the compares). A shared end is an end that is a dot on
 * both sides, so two open ends never share one. Inside is asked before contact. The answer is in dst: AW_NESTED_ONE, AW_NESTED_NS, AW_NESTED_EM, AW_NESTED_NSI, AW_NESTED_EMI, AW_NESTED_UR,
 * AW_NESTED_AD or AW_NESTED_IN, or AW_REFUSED. Built from: 6, 8. It calls no function: the laid forms are inline (design/95 point 7). */
.macro AW_NESTED dst, pa, pb
    movl (\pa), %ecx                      /* a1: the start of A */
    movl THING_W(\pa), %edx               /* a2: the stop of A */
    movl (\pb), %r8d                      /* b1: the start of B */
    movl THING_W(\pb), %r9d               /* b2: the stop of B */
    AW_LINE \dst, %ecx, %edx
    cmpl $AW_REFUSED, \dst
    je .Law_nst_refused\@
    cmpl $AW_KIND_SEGMENT, \dst
    jne .Law_nst_line_b\@
    AW_DISTANCE \dst, %ecx, %edx          /* word 8: a one-dot segment is refused (read by membership, word 10) */
    testl \dst, \dst
    jz .Law_nst_refused\@
.Law_nst_line_b\@:
    AW_LINE \dst, %r8d, %r9d
    cmpl $AW_REFUSED, \dst
    je .Law_nst_refused\@
    cmpl $AW_KIND_SEGMENT, \dst
    jne .Law_nst_masked\@
    AW_DISTANCE \dst, %r8d, %r9d
    testl \dst, \dst
    jz .Law_nst_refused\@
.Law_nst_masked\@:
    andl $NUM_MASK, %ecx
    andl $NUM_MASK, %edx
    andl $NUM_MASK, %r8d
    andl $NUM_MASK, %r9d
    /* (0) the same dots: one segment, no word. Two open ends are equal, as the two infinities of the math are */
    cmpl %r8d, %ecx
    jne .Law_nst_not_same\@
    cmpl %r9d, %edx
    jne .Law_nst_not_same\@
    movl $AW_NESTED_ONE, \dst
    jmp .Law_nst_done\@
.Law_nst_not_same\@:
    /* an open stop reads beyond every position: r10d is a2 and r11d is b2, as the compares below read them */
    movl %edx, %r10d
    movl $AW_OPEN_STOP, \dst
    testl %edx, %edx
    cmovzl \dst, %r10d
    movl %r9d, %r11d
    movl $AW_OPEN_STOP, \dst
    testl %r9d, %r9d
    cmovzl \dst, %r11d
    /* (1) A inside B: b1 is not after a1, and a2 is not after b2 */
    cmpl %ecx, %r8d
    ja .Law_nst_not_a_in_b\@
    cmpl %r11d, %r10d
    ja .Law_nst_not_a_in_b\@
    cmpl %r8d, %ecx
    jne .Law_nst_a_stop\@
#if defined(PLANT) && PLANT_WORD == 9
    jmp .Law_nst_a_ns\@                   /* PLANTED: two open starts share an end (the reading before addendum 5 point 1) */
#else
    testl %ecx, %ecx
    jnz .Law_nst_a_ns\@
#endif
.Law_nst_a_stop\@:
    cmpl %r9d, %edx
    jne .Law_nst_a_em\@
    testl %edx, %edx
    jnz .Law_nst_a_ns\@
.Law_nst_a_em\@:
    movl $AW_NESTED_EM, \dst
    jmp .Law_nst_done\@
.Law_nst_a_ns\@:
    movl $AW_NESTED_NS, \dst
    jmp .Law_nst_done\@
.Law_nst_not_a_in_b\@:
    /* B inside A: a1 is not after b1, and b2 is not after a2 */
    cmpl %r8d, %ecx
    ja .Law_nst_not_b_in_a\@
    cmpl %r10d, %r11d
    ja .Law_nst_not_b_in_a\@
    cmpl %r8d, %ecx
    jne .Law_nst_b_stop\@
    testl %ecx, %ecx
    jnz .Law_nst_b_nsi\@
.Law_nst_b_stop\@:
    cmpl %r9d, %edx
    jne .Law_nst_b_emi\@
    testl %edx, %edx
    jnz .Law_nst_b_nsi\@
.Law_nst_b_emi\@:
    movl $AW_NESTED_EMI, \dst
    jmp .Law_nst_done\@
.Law_nst_b_nsi\@:
    movl $AW_NESTED_NSI, \dst
    jmp .Law_nst_done\@
.Law_nst_not_b_in_a\@:
    /* (2) lo is the later start, lo = max(a1, b1); hi is the earlier stop, hi = min(a2, b2) with the open stops read beyond every position */
    movl %ecx, \dst
    cmpl %r8d, \dst
    cmovbl %r8d, \dst
    cmpl %r11d, %r10d
    cmoval %r11d, %r10d
    cmpl \dst, %r10d
    jb .Law_nst_ur\@
    jne .Law_nst_in\@
    /* (3) hi = lo, one common dot: AD when it is an end of each side, else (4) IN */
    cmpl \dst, %ecx
    je .Law_nst_ad_a\@
    cmpl \dst, %edx
    jne .Law_nst_in\@
.Law_nst_ad_a\@:
    cmpl \dst, %r8d
    je .Law_nst_ad\@
    cmpl \dst, %r9d
    jne .Law_nst_in\@
.Law_nst_ad\@:
    movl $AW_NESTED_AD, \dst
    jmp .Law_nst_done\@
.Law_nst_in\@:
    movl $AW_NESTED_IN, \dst
    jmp .Law_nst_done\@
.Law_nst_ur\@:
    movl $AW_NESTED_UR, \dst
    jmp .Law_nst_done\@
.Law_nst_refused\@:
    movl $AW_REFUSED, \dst
.Law_nst_done\@:
.endm

/* AW_REGION dst, box, n, point: WORD C11, THE POINT READING OF A REGION (build 1, part I; design/79 C11; design/95 addenda 1 and 2). The math is words.region's point reading as the tree holds it:
 * a point is IN the box when its value is a member of the class on EVERY axis. A segment holds a value from its start to its stop by the order of the line (an open end bounds nothing); a list of dots
 * holds a value when it is one of the dots (AW_DISTINCTION, family bit included). Built from: 6 (the order of the line), 1 (membership of a dot), 2 (a list's membership, as AW_DOT) and 8 (the box's
 * count: a count above AW_REGION_AXES_MAX is refused in pass 1, word 8's count, G6). The count of the outside axes is a plain counter, at most the count of the axes. REFUSED (AW_REFUSED):
 * a segment whose start lies after its stop; a list of no dot, or of more than AW_SET_MAX dots (G6); a list that holds one dot twice (the math's order check refuses it); a box of more than
 * AW_REGION_AXES_MAX axes; an axis whose kind is neither AW_REGION_SEG nor AW_REGION_DOTS. It calls no function: the laid forms are inline (design/95 point 7). The record's layout is the head's. */
.macro AW_REGION dst, box, n, point
    /* PASS 1: the refusals of the inputs, axis by axis (%r9 the axis, %r8 its record) */
    cmpl $AW_REGION_AXES_MAX, \n
    ja .Law_reg_refused\@
    xorl %r9d, %r9d
.Law_reg_check\@:
    cmpl \n, %r9d
    jae .Law_reg_count\@
    imulq $AW_REGION_REC_W, %r9, %r8
    addq \box, %r8
    movl (%r8), %ecx
    cmpl $AW_REGION_SEG, %ecx
    je .Law_reg_check_seg\@
    cmpl $AW_REGION_DOTS, %ecx
    jne .Law_reg_refused\@
    movl AW_REGION_A_OFF(%r8), %ecx
    testl %ecx, %ecx
    jz .Law_reg_refused\@
    cmpl $AW_SET_MAX, %ecx
    ja .Law_reg_refused\@
    movq AW_REGION_B_OFF(%r8), %r8
    xorl %r10d, %r10d
.Law_reg_dup_a\@:
    cmpl %ecx, %r10d
    jae .Law_reg_check_next\@
    movl %r10d, %r11d
    incl %r11d
.Law_reg_dup_b\@:
    cmpl %ecx, %r11d
    jae .Law_reg_dup_next\@
    AW_DISTINCTION \dst, "(%r8,%r10,THING_W)", "(%r8,%r11,THING_W)"
    jz .Law_reg_refused\@
    incl %r11d
    jmp .Law_reg_dup_b\@
.Law_reg_dup_next\@:
    incl %r10d
    jmp .Law_reg_dup_a\@
.Law_reg_check_seg\@:
    movl AW_REGION_A_OFF(%r8), %ecx
    movl AW_REGION_B_OFF(%r8), %r10d
    testl %ecx, %ecx
    jz .Law_reg_check_next\@
    testl %r10d, %r10d
    jz .Law_reg_check_next\@
    cmpl %r10d, %ecx
    ja .Law_reg_refused\@
.Law_reg_check_next\@:
    incl %r9d
    jmp .Law_reg_check\@
    /* PASS 2: the count of the axes where the point is not a member (%r11d the count, %r9 the axis) */
.Law_reg_count\@:
    xorl %r9d, %r9d
    xorl %r11d, %r11d
.Law_reg_axis\@:
    cmpl \n, %r9d
    jae .Law_reg_answer\@
    imulq $AW_REGION_REC_W, %r9, %r8
    addq \box, %r8
    movl (%r8), %ecx
    cmpl $AW_REGION_SEG, %ecx
    jne .Law_reg_list\@
    movl (\point,%r9,THING_W), \dst
    movl AW_REGION_A_OFF(%r8), %ecx
    movl AW_REGION_B_OFF(%r8), %r10d
    testl %ecx, %ecx
    jz .Law_reg_stop\@
    cmpl %ecx, \dst
#if defined(PLANT) && PLANT_WORD == 11
    jbe .Law_reg_missed\@             /* PLANTED: a point at the start is outside */
#else
    jb .Law_reg_missed\@              /* the point lies before the start */
#endif
.Law_reg_stop\@:
    testl %r10d, %r10d
    jz .Law_reg_next\@
    cmpl %r10d, \dst
    ja .Law_reg_missed\@              /* the point lies after the stop */
    jmp .Law_reg_next\@
.Law_reg_list\@:
    movl AW_REGION_A_OFF(%r8), %ecx
    movq AW_REGION_B_OFF(%r8), %r8
    xorl %r10d, %r10d
.Law_reg_member\@:
    cmpl %ecx, %r10d
    jae .Law_reg_missed\@
    AW_DISTINCTION \dst, "(\point,%r9,THING_W)", "(%r8,%r10,THING_W)"
    jz .Law_reg_next\@
    incl %r10d
    jmp .Law_reg_member\@
.Law_reg_missed\@:
    incl %r11d
.Law_reg_next\@:
    incl %r9d
    jmp .Law_reg_axis\@
.Law_reg_answer\@:
    testl %r11d, %r11d
    jnz .Law_reg_counted\@
    movl $AW_REGION_HOLDS, \dst
    jmp .Law_reg_done\@
.Law_reg_counted\@:
    movl %r11d, \dst
    addl %r11d, \dst
    jmp .Law_reg_done\@
.Law_reg_refused\@:
    movl $AW_REFUSED, \dst
.Law_reg_done\@:
.endm

/* AW_HOLDS dst, frame: THE KIND HOLDS, THE ONE PREDICATE (build 1, part M; design/95 G3, G4, G9 and points 7 and 9; tools/constitution/region_query.py holds, as the tree holds it). A holds B when B is A or lies in A.
 * TWO SETS: A holds B when every member of B is a member of A, read by word 2's marks (AW_DOT) over the places of A's list, the marks in the frame. TWO SEGMENTS OR POINTS: a point B is held when it lies from A's start
 * to A's stop, by AW_REGION's segment test laid inline (an open end bounds nothing; a point A holds no other segment); two segments of two or more dots are held when word 9 (AW_NESTED) answers ONE, EMi or NSi.
 * TWO BOXES: A holds B when A names at least one axis and, on every axis A names, B names that axis (the same place) and holds it there; the axes are read in their order and the first one that fails, or that B lacks, decides.
 * NONE holds nothing and is held by nothing. REFUSED (AW_REFUSED): a set or a segment against a box; a set against a segment; a segment whose start lies after its stop (the family bit dropped on the ends of a segment, word 9's
 * rule; a point is read raw, as AW_REGION reads it); a set of more than AW_SET_MAX members (G6); an axis that is neither a segment nor a set.
 * THE FRAME: the one operand is the frame's address, %rdi, and it is never written. The two line pointers of AW_NESTED are %r12 and %r13, callee-saved: they are saved in the frame at entry and restored at exit, so the
 * caller sees them unchanged. The state of the loop is in the frame. BUILT FROM: 2 (AW_DOT, the marks in the frame) and 9 (AW_NESTED). It calls no function. */
.macro AW_HOLDS dst, frame
    movq %r12, AW_HOLDS_SAVE_R12(\frame)
    movq %r13, AW_HOLDS_SAVE_R13(\frame)
    /* PASS 0: NONE on either side answers NO; a box is held by a box only; a set or a segment is one item: the record of the frame itself */
    movl (\frame), %ecx
    movl AW_HOLDS_B_OFF(\frame), %edx
    cmpl $AW_HOLDS_NONE, %ecx
    je .Law_hol_no\@
    cmpl $AW_HOLDS_NONE, %edx
    je .Law_hol_no\@
    cmpl $AW_HOLDS_BOX, %ecx
    je .Law_hol_box\@
    cmpl $AW_HOLDS_BOX, %edx
    je .Law_hol_refused\@
    movq \frame, AW_HOLDS_ST_IA(\frame)
    leaq AW_HOLDS_B_OFF(\frame), %rcx
    movq %rcx, AW_HOLDS_ST_IB(\frame)
    movl $1, AW_HOLDS_ST_LEFT(\frame)
    movl $0, AW_HOLDS_ST_LACK(\frame)
    jmp .Law_hol_loop\@
.Law_hol_box\@:
    cmpl $AW_HOLDS_BOX, %edx
    jne .Law_hol_refused\@
    /* two boxes: the items are the axes, in their order; LEFT is the shorter count, LACK is 1 when A names more axes than B */
    movl AW_REGION_A_OFF(\frame), %ecx
    testl %ecx, %ecx
    jz .Law_hol_no\@
    movl AW_HOLDS_B_OFF+AW_REGION_A_OFF(\frame), %edx
    xorl %eax, %eax
    cmpl %edx, %ecx
    jbe .Law_hol_fit\@
    movl %edx, %ecx
    movl $1, %eax
#if defined(PLANT) && PLANT_WORD == 12
    xorl %eax, %eax                   /* PLANTED: a box that names more axes than the other is not told apart from one that names as many */
#endif
.Law_hol_fit\@:
    movl %ecx, AW_HOLDS_ST_LEFT(\frame)
    movl %eax, AW_HOLDS_ST_LACK(\frame)
    movq AW_REGION_B_OFF(\frame), %rcx
    movq %rcx, AW_HOLDS_ST_IA(\frame)
    movq AW_HOLDS_B_OFF+AW_REGION_B_OFF(\frame), %rcx
    movq %rcx, AW_HOLDS_ST_IB(\frame)
.Law_hol_loop\@:
    cmpl $0, AW_HOLDS_ST_LEFT(\frame)
    je .Law_hol_done\@
    movq AW_HOLDS_ST_IA(\frame), %rsi
    movq AW_HOLDS_ST_IB(\frame), %r8
    movl (%rsi), %ecx
    cmpl (%r8), %ecx
    jne .Law_hol_refused\@
    cmpl $AW_REGION_SEG, %ecx
    je .Law_hol_seg\@
    cmpl $AW_REGION_DOTS, %ecx
    je .Law_hol_dots\@
    jmp .Law_hol_refused\@
.Law_hol_seg\@:
    /* AW_LINE's refusal of each side: a start after a stop, the family bit dropped on the ends (an open end is 0); A, then B */
    movl AW_REGION_A_OFF(%rsi), %ecx
    movl AW_REGION_B_OFF(%rsi), %edx
    movl %ecx, %r11d
    andl $NUM_MASK, %r11d
    testl %r11d, %r11d
    jz .Law_hol_seg_a\@
    movl %edx, %eax
    andl $NUM_MASK, %eax
    testl %eax, %eax
    jz .Law_hol_seg_a\@
    cmpl %eax, %r11d
    ja .Law_hol_refused\@
.Law_hol_seg_a\@:
    movl AW_REGION_A_OFF(%r8), %r9d
    movl AW_REGION_B_OFF(%r8), %r10d
    movl %r9d, %r11d
    andl $NUM_MASK, %r11d
    testl %r11d, %r11d
    jz .Law_hol_seg_b\@
    movl %r10d, %eax
    andl $NUM_MASK, %eax
    testl %eax, %eax
    jz .Law_hol_seg_b\@
    cmpl %eax, %r11d
    ja .Law_hol_refused\@
.Law_hol_seg_b\@:
    /* B a point (its two ends one position, not the open end): AW_REGION's segment test, raw; an open end of A bounds nothing */
    cmpl %r10d, %r9d
    jne .Law_hol_seg_np\@
    testl %r9d, %r9d
    jz .Law_hol_seg_np\@
    testl %ecx, %ecx
    jz .Law_hol_seg_lo\@
    cmpl %ecx, %r9d
    jb .Law_hol_no\@
.Law_hol_seg_lo\@:
    testl %edx, %edx
    jz .Law_hol_next\@
    cmpl %edx, %r9d
    ja .Law_hol_no\@
    jmp .Law_hol_next\@
.Law_hol_seg_np\@:
    /* A a point and B no point: a point holds no other segment */
    cmpl %edx, %ecx
    jne .Law_hol_seg_nn\@
    testl %ecx, %ecx
    jz .Law_hol_seg_nn\@
    jmp .Law_hol_no\@
.Law_hol_seg_nn\@:
    /* two segments of two or more dots: word 9 (AW_NESTED) on the two ends; HOLDING is ONE, EMi and NSi */
    leaq AW_REGION_A_OFF(%rsi), %r12
    leaq AW_REGION_A_OFF(%r8), %r13
    AW_NESTED %eax, %r12, %r13
    cmpl $AW_REFUSED, %eax
    je .Law_hol_refused\@
    cmpl $AW_NESTED_ONE, %eax
    je .Law_hol_next\@
    cmpl $AW_NESTED_EMI, %eax
    je .Law_hol_next\@
    cmpl $AW_NESTED_NSI, %eax
    je .Law_hol_next\@
    jmp .Law_hol_no\@
.Law_hol_dots\@:
    /* two sets: a set of more than AW_SET_MAX members is REFUSED by name (G6); then every member of B must have a mark over A's places (word 2's marks, AW_DOT) */
    movl AW_REGION_A_OFF(%rsi), %eax
    cmpl $AW_SET_MAX, %eax
    ja .Law_hol_refused\@
    movl %eax, AW_HOLDS_ST_NA(\frame)
    movl AW_REGION_A_OFF(%r8), %eax
    cmpl $AW_SET_MAX, %eax
    ja .Law_hol_refused\@
    movl %eax, AW_HOLDS_ST_NB(\frame)
    movq AW_REGION_B_OFF(%rsi), %r9
    movq AW_REGION_B_OFF(%r8), %rcx
    xorl %r8d, %r8d
.Law_hol_member\@:
    cmpl AW_HOLDS_ST_NB(\frame), %r8d
    jae .Law_hol_next\@
    movl (%rcx,%r8,THING_W), %r12d
    xorl %esi, %esi
    leaq AW_HOLDS_MARKS_OFF(\frame), %rdx
    AW_DOT %r12d, %r12d, %r9, AW_HOLDS_ST_NA(\frame), %esi, %rdx
    xorl %r10d, %r10d
    xorl %r11d, %r11d
.Law_hol_mark\@:
    cmpl AW_HOLDS_ST_NA(\frame), %r10d
    jae .Law_hol_no\@
    cmpl $0, (%rdx,%r11,AW_MARK_W)
    jne .Law_hol_found\@
    incl %r11d
    addl $AW_MARK_BITS, %r10d
    jmp .Law_hol_mark\@
.Law_hol_found\@:
    incl %r8d
    jmp .Law_hol_member\@
.Law_hol_next\@:
    subl $1, AW_HOLDS_ST_LEFT(\frame)
    cmpl $0, AW_HOLDS_ST_LEFT(\frame)
    je .Law_hol_done\@
    addq $AW_REGION_REC_W, AW_HOLDS_ST_IA(\frame)
    addq $AW_REGION_REC_W, AW_HOLDS_ST_IB(\frame)
    jmp .Law_hol_loop\@
.Law_hol_done\@:
    cmpl $0, AW_HOLDS_ST_LACK(\frame)
    jne .Law_hol_no\@
    movl $AW_HOLDS_YES, \dst
    jmp .Law_hol_end\@
.Law_hol_no\@:
    movl $AW_HOLDS_NO, \dst
    jmp .Law_hol_end\@
.Law_hol_refused\@:
    movl $AW_REFUSED, \dst
.Law_hol_end\@:
    movq AW_HOLDS_SAVE_R12(\frame), %r12
    movq AW_HOLDS_SAVE_R13(\frame), %r13
.endm

/* THE KIND BORN (build 1, part N; design/93 I3; design/95 G3, G4, G9): THE THREE NAMED INLINE FORMS of the kind BORN, the answers of tools/constitution/births.py (born_before over first_births, the positions counted from 1).
 * A thing's number is the position of the row that brought it into the record (I3): the family bit (FAMILY_BIT, the top bit) and the birth number in the other 31 bits (NUM_MASK). The empty number 0 has no birth row.
 * The three macros read no row, call no function and keep no state. Each compares or adds only under the bound that keeps the sum below NUM_MASK, so no answer wraps. */

/* AW_BORN_BEFORE dst, n, k: 1 when the thing numbered n has a birth row strictly before the row k, else 0 (before(b, k) = b is not None and b < k). The birth number b is the 31 bits of n; b = 0 is no birth row, so the empty number 0 gives 0. Built from: none. */
.macro AW_BORN_BEFORE dst, n, k
    movl $0, \dst                     /* 0 unless a birth row stands before the row k */
    movl \n, %r10d
    andl $NUM_MASK, %r10d             /* b, the birth number: the family bit dropped */
    jz .Lborn_before_no\@             /* b = 0: no birth row */
    cmpl \k, %r10d                    /* b against k, unsigned */
#if defined(PLANT) && PLANT_WORD == 13
    ja .Lborn_before_no\@             /* PLANTED: a birth row AT the row k counts as before it */
#else
    jae .Lborn_before_no\@            /* b >= k: not strictly before */
#endif
    movl $1, \dst                     /* b < k: a birth row before the row k */
.Lborn_before_no\@:
.endm

/* AW_FAMILY dst, n: the family of the number n, its top bit: FAMILY_BIT for the family t., 0 for the family z. (and for the empty number 0). Built from: none. */
.macro AW_FAMILY dst, n
    movl \n, \dst
    andl $FAMILY_BIT, \dst
.endm

/* AW_BIRTH_NUMBER dst, at, i: the birth number of the i-th thing that the act at the line at bears, at + i (the positions count from 1; the act's rows land at at, at+1, ...). AW_REFUSED where at is 0 (no line: 0 is the empty number, so an act at 0 would bear the empty number), where at is beyond NUM_MASK, and where at + i is beyond NUM_MASK (compared, never summed, so no wrap). Built from: none. */
.macro AW_BIRTH_NUMBER dst, at, i
    movl \at, %r10d
    testl %r10d, %r10d
    jz .Lborn_number_refused\@        /* at 0: no line */
    cmpl $NUM_MASK, %r10d
    ja .Lborn_number_refused\@        /* at beyond the largest number */
    movl $NUM_MASK, %r11d
    subl %r10d, %r11d                 /* the room: NUM_MASK - at, the most that i may be */
    cmpl %r11d, \i
    ja .Lborn_number_refused\@        /* i beyond the room: at + i would pass NUM_MASK */
    movl %r10d, \dst
    addl \i, \dst                     /* at + i: no wrap, since i is within the room */
    jmp .Lborn_number_end\@
.Lborn_number_refused\@:
    movl $AW_REFUSED, \dst
.Lborn_number_end\@:
.endm
