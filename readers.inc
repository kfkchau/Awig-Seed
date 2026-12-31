/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READERS' MACROS of the core (build 1, part J; design/95 G9; part K adds AW_JE_EQ, AW_JE_WHICH and AW_JNE_WHICH for the reader of the kind IN-FORCE; part L adds AW_JNE_BIRTH for the reader of the kind DIMENSION; part U adds AW_JNE_PAIR_INPUT for the readers of the kinds RULES and LPK). A reader answers one question of one kind of
 * condition from the rows of the record, laid as fixed pieces (tools/refound/fixed_piece.py: row k at (k - 1) x PIECE_SIZE). The constants come from fixed_piece.inc, which this file includes. The macros keep no
 * state and decide no law (design/84 I1, I6). GNU as through gcc, AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 * THE REGISTER CONTRACT (design/95 G9), WRITTEN ONCE: for each macro, the registers it reads, the registers it writes and the registers it leaves alone. A name in these lists that is a macro argument is the
 * register, label or place the user hands to that argument. The flags are written by every macro. No macro touches the stack.
 *   CONTRACT AW_PIECE_AT | reads: idx32 base | writes: dst dst32 flags | leaves: every other register
 *   CONTRACT AW_JNE_OBJECT | reads: piece thing32 | writes: flags | leaves: every register; jumps to label when the object of the piece is not thing32
 *   CONTRACT AW_JE_ZERO_FIELD | reads: piece | writes: flags | leaves: every register; jumps to label when the 4-byte field of the piece is 0
 *   CONTRACT AW_IS_END | reads: piece existence32 | writes: %eax flags | leaves: every other register; falls through when the piece's one detail names the existence parameter with the value 0 (an end row);
 *                        jumps to label otherwise
 *   CONTRACT AW_JE_EQ | reads: reg32 operand | writes: flags | leaves: every other register; jumps to label when the operand (a register or a place the user names) equals reg32
 *   CONTRACT AW_JE_WHICH | reads: piece | writes: flags | leaves: every register; jumps to label when the piece's one detail place stands on the field which (a WHICH_ constant)
 *   CONTRACT AW_JNE_WHICH | reads: piece | writes: flags | leaves: every register; jumps to label when the piece's one detail place does not stand on the field which (a WHICH_ constant)
 *   CONTRACT AW_JNE_BIRTH | reads: piece pos32 | writes: scratch32 flags | leaves: every other register; jumps to label when the object's birth number (the object's thing number without its family bit) is not pos32
 *   CONTRACT AW_JNE_TARGET | reads: piece thing32 | writes: flags | leaves: every register; jumps to label when the target of the piece is not thing32 (part O)
 *   CONTRACT AW_JNE_THING_DETAIL | reads: piece thing32 | writes: flags | leaves: every register; jumps to label unless the piece's one detail is a plain thing (kind THING, no input, length THING_W) whose value is thing32 (part O)
 *   CONTRACT AW_JNE_WHICH_R | reads: piece reg8 | writes: flags | leaves: every register; jumps to label when the piece's one detail place does not stand on the field whose WHICH number reg8 holds (the register form of AW_JNE_WHICH; part O)
 *   CONTRACT AW_JNE_PAIR | reads: piece | writes: scratch32 flags | leaves: every other register; jumps to label unless the piece's one detail is an input pair on the action, the object or the target (part Q)
 *   CONTRACT AW_JNE_PAIR_VALUE | reads: piece field32 value32 | writes: flags | leaves: every register; jumps to label unless the piece's one detail is the input pair of field32 with the value value32 (part Q)
 *   CONTRACT AW_JNE_KEY | reads: piece other | writes: scratch32 flags | leaves: every other register; jumps to label unless the two pieces hold the same actor, object and target (part Q)
 *   CONTRACT AW_JNE_PAIR_INPUT | reads: piece field32 | writes: flags | leaves: every register; jumps to label unless the piece's one detail (an input pair, AW_JNE_PAIR) names the input field32 (part U)
 * THE RULES OF THE SET (design/95 G9), each read on this file by tests/test_awigos_core_reader_exists.py:
 *   1. every macro name carries the prefix AW_, so that no name meets an instruction's name;
 *   2. a macro names no label of its user: a jump out of a macro goes to a label handed as an argument;
 *   3. every constant comes from fixed_piece.inc: the only bare numbers in a macro body are 0 and 1;
 *   4. an operand the user names is a register that the contract names as read, or a register that it names as written.
 */
.include "fixed_piece.inc"

/* THE ANSWERS AND THE STATES OF A READER (names, so that no body carries a bare answer) */
.set AW_NO, 0
.set AW_YES, 1
.set AW_LAST_NONE, 0                 /* no decision row below the line yet */
.set AW_LAST_DECIDE, 1               /* the last decision row below the line is a back row: the thing exists */
.set AW_LAST_RETIRE, 2               /* the last decision row below the line is an end row: the thing does not exist */

/* AW_PIECE_AT: the address of the piece of the row whose 1-based position is idx32 (row k at (k - 1) x PIECE_SIZE from base) */
.macro AW_PIECE_AT dst, dst32, idx32, base
    movl \idx32, \dst32
    decl \dst32
    imulq $PIECE_SIZE, \dst, \dst
    addq \base, \dst
.endm

/* AW_JNE_OBJECT: jumps to label when the object's thing number of the piece is not thing32 */
.macro AW_JNE_OBJECT piece, thing32, label
    cmpl \thing32, OFF_OBJECT(\piece)
    jne \label
.endm

/* AW_JE_ZERO_FIELD: jumps to label when the 4-byte field (an offset of the piece) is the empty mark, 0 */
.macro AW_JE_ZERO_FIELD piece, field, label
    cmpl $0, \field(\piece)
    je \label
.endm

/* AW_IS_END: the piece's one detail is the existence parameter (existence32, the number of region_query.EXISTENCE_NAME; 0 when the record births none) with the value 0:
 * the detail stands on the action, the object or the target (the fields that region_query's existence reading reads); its kind is a number with an input named, its length
 * the number's width and its value 0. Falls through when it is an end row; jumps to label otherwise. */
.macro AW_IS_END piece, existence32, label
    movzbl OFF_DETAIL+DETAIL_WHICH(\piece), %eax
    subl $WHICH_ACTION, %eax
    cmpl $(WHICH_TARGET - WHICH_ACTION), %eax
    ja \label
    cmpl $0, \existence32
    je \label
    cmpb $(CLS_NUMBER + K_INPUT), OFF_DETAIL+DETAIL_KIND(\piece)
    jne \label
    cmpw $NUMBER_W, OFF_DETAIL+DETAIL_LENGTH(\piece)
    jne \label
    cmpl \existence32, OFF_DETAIL+DETAIL_INPUT(\piece)
    jne \label
    cmpq $0, OFF_DETAIL+DETAIL_VALUE(\piece)
    jne \label
.endm

/* AW_JE_EQ: jumps to label when the operand equals the 4-byte register reg32; the operand is a register or a place the user names (a memory place of a number of the reader's own numbers) */
.macro AW_JE_EQ reg32, operand, label
    cmpl \operand, \reg32
    je \label
.endm

/* AW_JE_WHICH: jumps to label when the piece's one detail place stands on the field `which` (WHICH_ACTOR to WHICH_TARGET of fixed_piece.inc); a piece with no detail stands on none (the place holds 0) */
.macro AW_JE_WHICH piece, which, label
    cmpb $\which, OFF_DETAIL+DETAIL_WHICH(\piece)
    je \label
.endm

/* AW_JNE_WHICH: jumps to label when the piece's one detail place does not stand on the field `which` (WHICH_ACTOR to WHICH_TARGET of fixed_piece.inc) */
.macro AW_JNE_WHICH piece, which, label
    cmpb $\which, OFF_DETAIL+DETAIL_WHICH(\piece)
    jne \label
.endm

/* AW_JNE_BIRTH: the object's birth number is the object's thing number without its family bit (NUM_MASK of fixed_piece.inc); a row whose object is born on that row holds the position of that row
 * (a thing is born once: its birth row is the first row whose object it is). Jumps to label when the object's birth number is not pos32; the scratch register holds the number on the way. */
.macro AW_JNE_BIRTH piece, pos32, scratch32, label
    movl OFF_OBJECT(\piece), \scratch32
    andl $NUM_MASK, \scratch32
    cmpl \pos32, \scratch32
    jne \label
.endm

/* AW_JNE_TARGET (part O): jumps to label when the target of the piece is not thing32 (the thing number, family bit included) */
.macro AW_JNE_TARGET piece, thing32, label
    cmpl \thing32, OFF_TARGET(\piece)
    jne \label
.endm

/* AW_JNE_THING_DETAIL (part O): jumps to label unless the piece's one detail is a plain thing: kind THING with no input (the kind byte is CLS_THING exactly), length THING_W,
 * and the value's four bytes equal thing32 (the value area's bytes after the four are zero, as the piece holds them) */
.macro AW_JNE_THING_DETAIL piece, thing32, label
    cmpb $CLS_THING, OFF_DETAIL+DETAIL_KIND(\piece)
    jne \label
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(\piece)
    jne \label
    cmpl \thing32, OFF_DETAIL+DETAIL_VALUE(\piece)
    jne \label
.endm

/* AW_JNE_WHICH_R (part O): the register form of AW_JNE_WHICH: jumps to label when the piece's one detail place does not stand on the field whose WHICH number is in reg8 */
.macro AW_JNE_WHICH_R piece, reg8, label
    cmpb \reg8, OFF_DETAIL+DETAIL_WHICH(\piece)
    jne \label
.endm

/* AW_JNE_PAIR (part Q): jumps to label unless the piece's one detail is an input pair on the action, the object or the target (WHICH_ACTION to WHICH_TARGET): its kind is CLS_THING with
 * K_INPUT (the kind byte is exactly CLS_THING + K_INPUT) and its length THING_W. The decider reads a detail of a row only where it is a pair (derivation_reader.py _row_parts). scratch32 is written. */
.macro AW_JNE_PAIR piece, scratch32, label
    movzbl OFF_DETAIL+DETAIL_WHICH(\piece), \scratch32
    subl $WHICH_ACTION, \scratch32
    cmpl $(WHICH_TARGET - WHICH_ACTION), \scratch32
    ja \label
    cmpb $(CLS_THING + K_INPUT), OFF_DETAIL+DETAIL_KIND(\piece)
    jne \label
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(\piece)
    jne \label
.endm

/* AW_JNE_PAIR_VALUE (part Q): jumps to label unless the piece's one detail (an input pair, AW_JNE_PAIR) names the input field32 and has the value value32 (its four value bytes) */
.macro AW_JNE_PAIR_VALUE piece, field32, value32, label
    cmpl \field32, OFF_DETAIL+DETAIL_INPUT(\piece)
    jne \label
    cmpl \value32, OFF_DETAIL+DETAIL_VALUE(\piece)
    jne \label
.endm

/* AW_JNE_KEY (part Q): jumps to label unless the two pieces hold the same key of an act: the actor, the object and the target (the decider's key, derivation_reader.py add_row).
 * scratch32 is written. */
.macro AW_JNE_KEY piece, other, scratch32, label
    movl OFF_ACTOR(\piece), \scratch32
    cmpl OFF_ACTOR(\other), \scratch32
    jne \label
    movl OFF_OBJECT(\piece), \scratch32
    cmpl OFF_OBJECT(\other), \scratch32
    jne \label
    movl OFF_TARGET(\piece), \scratch32
    cmpl OFF_TARGET(\other), \scratch32
    jne \label
.endm

/* AW_JNE_PAIR_INPUT (part U): jumps to label unless the piece's one detail (an input pair, AW_JNE_PAIR) names the input field32 (the input's canonical number); the value is not read */
.macro AW_JNE_PAIR_INPUT piece, field32, label
    cmpl \field32, OFF_DETAIL+DETAIL_INPUT(\piece)
    jne \label
.endm
