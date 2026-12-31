/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE CODEC'S WRITER HALF (build 2, part A; design/93 v0.2, the fixed piece): the macros that write one row's
 * written text from its fixed piece, byte for byte as tools/refound/fixed_piece.py from_piece does (the oracle). Read after macros.inc (AW_REFUSED and the table fixed_piece.inc come from it).
 * GNU as through gcc (the file is read by cpp, then by the assembler), AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 * THE FORM TAKES ONE WRITABLE FRAME. The macros need more than rdi and rsi, so the form takes one frame: %rdi holds the address of AW_PT_FR_BYTES writable bytes. The caller writes the inputs
 * into the frame (the piece and its length, the chain piece or 0, the value area and its length, the output buffer and its capacity); the form writes the answer, the text's length or AW_REFUSED, into
 * AW_PT_FR_RESULT and returns it in %rax. No macro touches the stack (design/95 G9): the frame, the output buffer and the tables of piece_text.S are the only memory the form uses.
 *
 * THE REGISTER CONTRACT (design/95 G9), WRITTEN ONCE: for each macro, the registers it reads, the registers it writes and the registers it leaves alone. %rdi (the frame) and %rsi (the piece) are never
 * written by a macro below; %rsi is set once, by AW_PT_INIT. The flags are written by every macro. A name in these lists that is a macro argument is the register or place the user hands to it.
 *   CONTRACT AW_PT_PUT | reads: %al, frame | writes: %r11, flags, the output byte, OPOS | leaves: every other register
 *   CONTRACT AW_PT_PUT_RANGE | reads: src, len | writes: %rcx, %rax, %r11, flags, the output bytes, OPOS | leaves: every other register
 *   CONTRACT AW_PT_B62_DIGITS | reads: %rax | writes: %rax, %rcx, %rdx, %r10, %r11, flags, DIG, DIGN | leaves: every other register
 *   CONTRACT AW_PT_B62_EMIT | reads: DIG, DIGN | writes: %rax, %rcx, %r9, %r11, flags, the output bytes, OPOS | leaves: every other register
 *   CONTRACT AW_PT_PUT_ID | reads: %rax | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags, SCR, DIG, DIGN, the output bytes, OPOS | leaves: every other register
 *   CONTRACT AW_PT_HEX | reads: src | writes: %rax, %rcx, %rdx, %r10, %r11, flags, the output bytes, OPOS | leaves: every other register
 *   CONTRACT AW_PT_UTF8 | reads: vp, len | writes: %rax, %rcx, %rdx, %r10, %r11, flags | leaves: every other register
 *   CONTRACT AW_PT_CLASS_LEN | reads: kind, len | writes: %rax, flags | leaves: every other register
 *   CONTRACT AW_PT_CLEAR_REC | reads: none | writes: rec | leaves: every register
 *   CONTRACT AW_PT_CHECK_PIECE | reads: PLEN, piece | writes: %rax, %rcx, flags | leaves: every other register
 *   CONTRACT AW_PT_READ_D1 | reads: piece, area, ALEN | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags, D1 | leaves: every other register
 *   CONTRACT AW_PT_READ_D2 | reads: piece, area, ALEN | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags, D2 | leaves: every other register
 *   CONTRACT AW_PT_CHECK_REC | reads: rec | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags | leaves: every other register
 *   CONTRACT AW_PT_CHECK_REC_IF | reads: rec | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags | leaves: every other register
 *   CONTRACT AW_PT_CHECK_DETAILS | reads: D1, D2 | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags | leaves: every other register
 *   CONTRACT AW_PT_SEP | reads: frame | writes: %al, %r11, flags, the output byte, OPOS | leaves: every other register
 *   CONTRACT AW_PT_COLUMN | reads: piece, D1, D2 | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags, SCR, DIG, DIGN, the output bytes, OPOS | leaves: %rdi, %rsi
 *   CONTRACT AW_PT_COLUMN_PLAIN | reads: piece | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags, SCR, DIG, DIGN, the output bytes, OPOS | leaves: %rdi, %rsi
 *   CONTRACT AW_PT_DETAIL_TEXT | reads: rec | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags, SCR, DIG, DIGN, the output bytes, OPOS | leaves: %rdi, %rsi
 *   CONTRACT AW_PT_TIME | reads: piece | writes: %rax, %rcx, %rdx, %r9, %r10, %r11, flags, DIG, DIGN, the output bytes, OPOS | leaves: %rdi, %rsi
 *   CONTRACT AW_PT_CHAIN_SIG | reads: CHAIN | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags, the output bytes, OPOS | leaves: %rdi, %rsi
 *   CONTRACT AW_PT_CHAIN | reads: CHAIN, piece | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags, the output bytes, OPOS | leaves: %rdi, %rsi
 *   CONTRACT AW_PT_PAYLOAD | reads: piece | writes: %rax, %rcx, %rdx, %r8, %r9, %r10, %r11, flags, the output bytes, OPOS | leaves: %rdi, %rsi
 *   CONTRACT AW_PT_INIT | reads: PIECE | writes: %rsi, %rax, %rcx, flags, OPOS | leaves: %rdi
 *   CONTRACT AW_PT_FINISH | reads: OPOS | writes: %rax, RESULT | leaves: every other register
 *   CONTRACT AW_PT_REFUSE | reads: none | writes: %rax, RESULT | leaves: every other register
 *   CONTRACT AW_ST_INIT | reads: the frame's LINE, LLEN, ALEN, ACAP | writes: %rsi, %rax, %rcx, flags, the frame's TABPOS, NP, ND, FLAGS | leaves: %rdi, %rdx, %r8-%r11
 *   CONTRACT AW_ST_UTF8 | reads: %rsi, the frame's LLEN | writes: %r9, %rax, %rcx, %rdx, %r10, %r11, flags | leaves: %rdi, %rsi, %r8
 *   CONTRACT AW_ST_SCAN | reads: %rsi, the frame's LLEN and TABPOS | writes: %r9, %rcx, %rax, flags, the frame's TABPOS | leaves: %rdi, %rsi, %rdx, %r8, %r10, %r11
 *   CONTRACT AW_ST_HEAD | reads: %rsi, the frame's TABPOS | writes: %r8-%r11, %rcx, %rdx, flags, the frame's PST, PLN, NP | leaves: %rdi, %rsi
 *   CONTRACT AW_ST_PAYLOAD | reads: %rsi, the frame's TABPOS and LLEN | writes: %rcx, %r8, %r9, %rax, %rdx, %r10, flags | leaves: %rdi, %rsi, %r11
 *   CONTRACT AW_ST_TEXT_CHECK | reads: the registers ptr and len, the table of the prefix | writes: %rax, %rcx, %rdx, %r10, flags | leaves: every other register, ptr and len included
 *   CONTRACT AW_ST_SEALED | reads: %rsi, the frame's NP, PST and PLN of the pieces 8 to 11 | writes: %rax, %r8, %r9, %rcx, %rdx, %r10, flags | leaves: %rdi, %rsi, %r11
 *   CONTRACT AW_ST_B62RUN | reads: %r8 (the text), the marks from start to end | writes: acc, %rax, %rcx, %rdx, %r10, flags | leaves: %r8, %rdi, %rsi, every other register
 *   CONTRACT AW_ST_TIME | reads: %rsi, the frame's pst and pln | writes: %rax, %rcx, %rdx, %r8-%r11, flags, the frame's tl and tr | leaves: %rdi, %rsi
 *   CONTRACT AW_ST_IDWORD | reads: %r8 (the text), %r9 (its length) | writes: %rax, %rcx, %rdx, %r10, %r11, flags | leaves: %r8, %r9, %rdi, %rsi
 *   CONTRACT AW_ST_INTVAL | reads: %r8 (the text), %r9 (its length) | writes: %rax, %rcx, %rdx, %r10, %r11, flags, the frame's SCR | leaves: %r8, %r9, %rdi, %rsi
 *   CONTRACT AW_ST_HEXDEC | reads: src (the marks), n | writes: dst (the bytes), %rax, %rcx, %rdx, %r10, flags | leaves: src, dst, %rdi, %rsi, %r8, %r9, %r11
 *   CONTRACT AW_ST_COPY | reads: src, count | writes: dst (the bytes), %rax, %rcx, flags | leaves: dst, src, count, %rdi, %rsi, every other register
 *   CONTRACT AW_ST_DETAIL | reads: the frame's DPTR, DLEN, WHICH, ND | writes: every register except %rdi and %rsi, the frame's detail fields and ND | leaves: %rdi, %rsi
 *   CONTRACT AW_ST_COLUMN | reads: %rsi, the frame's pst and pln | writes: %rax, %rcx, %rdx, %r8-%r11, flags, the frame's SCR, cw and detail fields | leaves: %rdi, %rsi
 *   CONTRACT AW_ST_ZERO_PIECE | reads: the frame's PIECE | writes: %r8, %rcx, flags, the piece's bytes | leaves: %rdi, %rsi, %rax, %rdx, %r9-%r11
 *   CONTRACT AW_ST_WRITE_COL | reads: the frame's cw, %r8 | writes: %rax, flags, the piece's bytes | leaves: every other register
 *   CONTRACT AW_ST_WRITE_TIME | reads: the frame's tl and tr, %r8 | writes: %rax, flags, the piece's bytes | leaves: every other register
 *   CONTRACT AW_ST_WRITE_TIME_SWAPPED | reads: the frame's tl and tr, %r8 | writes: %rax, flags, the piece's bytes | leaves: every other register
 *   CONTRACT AW_ST_WRITE_PAYLOAD | reads: %rsi, the frame's TABPOS and LLEN, %r8 | writes: %rcx, %r9, %r11, %rax, %rdx, %r10, flags, the piece's payload bytes, the frame's FLAGS | leaves: %rdi, %rsi, %r8
 *   CONTRACT AW_ST_WRITE_CHAIN | reads: %rsi, the frame's NP, PST and CHAIN | writes: %rax, %r9, %r11, %rcx, %rdx, %r10, flags, the chain buffer, the frame's FLAGS | leaves: %rdi, %rsi, %r8
 *   CONTRACT AW_ST_WRITE_MARK | reads: the frame's FLAGS, %r8 | writes: %rax, flags, the piece's mark byte | leaves: every other register
 *   CONTRACT AW_ST_WRITE_DETAILS | reads: the frame's ALEN, ND, the two slots, AREA | writes: %rax, %rcx, %rdx, %r9-%r11, flags, the piece's detail place, the area's bytes, the frame's BASE, PEND, RESULT, ALEN | leaves: %rdi, %rsi, %r8
 *   CONTRACT AW_ST_REFUSE | reads: none | writes: %rax, the frame's RESULT | leaves: every other register
 *
 * THE RULES OF THE SET (design/95 G9; each one is checked by tests/test_awigos_core_piece_text.py on this file):
 *   1. every macro name carries the prefix AW_;
 *   2. a macro names no label of its user: each jump out of a macro goes to a label handed as an argument (the refusal label of the form), and every other label is local (the assembler's \@);
 *   3. every constant comes from the one table, fixed_piece.inc, or is named below and checked against its oracle by the proof (tools/refound/piece_proof.py, --word piece-text): the only numbers in a
 *      macro's body are 0 and 1; every other number is a name;
 *   4. an operand that the user names is never a register that the macro writes.
 *
 * THE LAYOUT OF THE FRAME (bytes from its start; a qword each unless noted). The caller fills the first seven fields; the form uses the rest as scratch. */
.include "fixed_piece.inc"

.set AW_PT_FR_PIECE, 0          /* in: the piece's address */
.set AW_PT_FR_PLEN, 8           /* in: the piece's length in bytes (a piece of another size is refused) */
.set AW_PT_FR_CHAIN, 16         /* in: the chain piece's address (CHAIN_SIZE bytes), or 0: the row has none */
.set AW_PT_FR_AREA, 24          /* in: the value area's address */
.set AW_PT_FR_ALEN, 32          /* in: the value area's length in bytes */
.set AW_PT_FR_OUT, 40           /* in: the output buffer's address */
.set AW_PT_FR_OCAP, 48          /* in: the output buffer's capacity in bytes (a text longer than it is refused) */
.set AW_PT_FR_RESULT, 56        /* out: the text's length in bytes, or AW_REFUSED */
.set AW_PT_FR_OPOS, 64          /* scratch: the bytes written so far */
.set AW_PT_FR_SCR, 72           /* scratch: one qword, for a word held across a macro */
.set AW_PT_FR_DIGN, 80          /* scratch: the count of digits in AW_PT_FR_DIG */
.set AW_PT_FR_DIG, 88           /* scratch: 32 bytes, the digits of one number, least significant first */
.set AW_PT_FR_D1, 120           /* scratch: the first detail's record (AW_REC_BYTES bytes) */
.set AW_PT_FR_D2, 168           /* scratch: the second detail's record (AW_REC_BYTES bytes) */
.set AW_PT_FR_BYTES, 224        /* the frame's size: the caller hands this many writable bytes */

/* the fields of one detail's record (the scratch of AW_PT_FR_D1 and AW_PT_FR_D2) */
.set AW_REC_WHICH, 0            /* the field the detail stands on (WHICH_*), or 0: no detail */
.set AW_REC_CLS, 8              /* the class of the value (CLS_*) */
.set AW_REC_INP, 16             /* nonzero when an input is named (K_INPUT) */
.set AW_REC_IVAL, 24            /* the input's thing number (0 when none) */
.set AW_REC_VP, 32              /* the value's address: inside the piece, or inside the value area */
.set AW_REC_VLEN, 40            /* the value's length in bytes */
.set AW_REC_BYTES, 48

/* the second detail's bytes in the value area (written by to_piece; not a place of the table) */
.set AW_D2_WHICH, 0
.set AW_D2_KIND, 1
.set AW_D2_LENGTH, 2
.set AW_D2_INPUT, 4
.set AW_D2_VALUE, 8

/* the written text's named constants (each is checked against its oracle by the proof: time_codec.py, line_form.py) */
.set AW_BASE62, 62              /* line_form.BASE: the digits of an id and of a time */
.set AW_BASE10, 10              /* the digits of a number value */
.set AW_NO_PAD, 0               /* a number with no zeros before it */
.set AW_LEFT_WIDTH, 6           /* time_codec.LEFT_WIDTH: the marks of the whole minutes */
.set AW_RIGHT_WIDTH, 7          /* time_codec.RIGHT_WIDTH: the marks of the nanoseconds of the minute */
.set AW_NANOS_MAX, 59999999999  /* time_codec.MAX_RIGHT: the most nanoseconds a minute's time holds */
.set AW_FAMILY_SHIFT, 31        /* the family bit is bit 31 of a thing number */
.set AW_FAMILY_TEXT_LEN, 2      /* the family's text: 'z.' or 't.' */
.set AW_SHA_TEXT_LEN, 7         /* 'sha256:' */
.set AW_SIG_TEXT_LEN, 6         /* 'sig64:' */
.set AW_NIBBLE_BITS, 4
.set AW_NIBBLE_MASK, 15
.set AW_CH_ZERO, 0x30           /* '0', the mark of the digit 0 (padding) */
.set AW_CH_SPACE, 0x20          /* the space between two pieces */
.set AW_CH_TAB, 0x09            /* the tab before a payload */
.set AW_CH_DETAIL, 0x3a         /* line_form.DETAIL, ':' */
.set AW_CH_JOIN, 0x2d           /* line_form.JOIN, '-' (the input's join, and the sign of a number) */
.set AW_CH_EMPTY, 0x5f          /* line_form.EMPTY, '_' */

/* the strict UTF-8 check of a text value (the same acceptance as Python's strict decoder) */
.set AW_UTF8_ASCII_MAX, 0x7f
.set AW_UTF8_LEAD2_MIN, 0xc2
.set AW_UTF8_LEAD2_MAX, 0xdf
.set AW_UTF8_E0, 0xe0
.set AW_UTF8_ED, 0xed
.set AW_UTF8_LEAD3_MAX, 0xef
.set AW_UTF8_F0, 0xf0
.set AW_UTF8_F4, 0xf4
.set AW_UTF8_CONT_LO, 0x80
.set AW_UTF8_CONT_HI, 0xbf
.set AW_UTF8_LO_A0, 0xa0
.set AW_UTF8_HI_9F, 0x9f
.set AW_UTF8_LO_90, 0x90
.set AW_UTF8_HI_8F, 0x8f
.set AW_UTF8_NEED1, 1
.set AW_UTF8_NEED2, 2
.set AW_UTF8_NEED3, 3

/* ------------------------------------------------------------------------------------------------ the output and the numbers */

/* AW_PT_PUT refuse: writes the byte in %al at the output's end, or jumps to refuse when the output is full. */
.macro AW_PT_PUT refuse
    movq AW_PT_FR_OPOS(%rdi), %r11
    cmpq AW_PT_FR_OCAP(%rdi), %r11
    jae \refuse
    addq AW_PT_FR_OUT(%rdi), %r11
    movb %al, (%r11)
    incq %r11
    subq AW_PT_FR_OUT(%rdi), %r11
    movq %r11, AW_PT_FR_OPOS(%rdi)
.endm

/* AW_PT_PUT_RANGE src, len, refuse: writes len bytes from the address src. */
.macro AW_PT_PUT_RANGE src, len, refuse
    xorl %ecx, %ecx
.Lpt_rg_\@:
    cmpq \len, %rcx
    jae .Lpt_rg_end_\@
    movb (\src,%rcx,1), %al
    AW_PT_PUT \refuse
    incq %rcx
    jmp .Lpt_rg_\@
.Lpt_rg_end_\@:
.endm

/* AW_PT_B62_DIGITS base: the digits of %rax in the given base, least significant first, into DIG; the count into DIGN. */
.macro AW_PT_B62_DIGITS base
    xorl %ecx, %ecx
.Lpt_dg_\@:
    xorl %edx, %edx
    movq $\base, %r10
    divq %r10
    leaq aw_pt_alphabet(%rip), %r11
    movzbl (%r11,%rdx,1), %edx
    movb %dl, AW_PT_FR_DIG(%rdi,%rcx,1)
    incq %rcx
    testq %rax, %rax
    jnz .Lpt_dg_\@
    movq %rcx, AW_PT_FR_DIGN(%rdi)
.endm

/* AW_PT_B62_EMIT pad, refuse: writes the digits of DIG most significant first, after zeros up to pad marks. */
.macro AW_PT_B62_EMIT pad, refuse
    movq AW_PT_FR_DIGN(%rdi), %rcx
    movq $\pad, %r9
    cmpq %rcx, %r9
    jbe .Lpt_em_zend_\@
.Lpt_em_z_\@:
    movb $AW_CH_ZERO, %al
    AW_PT_PUT \refuse
    decq %r9
    cmpq %rcx, %r9
    ja .Lpt_em_z_\@
.Lpt_em_zend_\@:
.Lpt_em_d_\@:
    testq %rcx, %rcx
    jz .Lpt_em_end_\@
    decq %rcx
    movb AW_PT_FR_DIG(%rdi,%rcx,1), %al
    AW_PT_PUT \refuse
    jmp .Lpt_em_d_\@
.Lpt_em_end_\@:
.endm

/* AW_PT_PUT_ID refuse: the id text of the thing number in %rax: the family's text, then the birth number in base 62 (its family bit is bit AW_FAMILY_SHIFT). */
.macro AW_PT_PUT_ID refuse
    movq %rax, AW_PT_FR_SCR(%rdi)
    movq AW_PT_FR_SCR(%rdi), %r8
    shrq $AW_FAMILY_SHIFT, %r8
    imulq $AW_FAMILY_TEXT_LEN, %r8, %r8
    leaq aw_pt_family_text(%rip), %r9
    addq %r8, %r9
    movl $AW_FAMILY_TEXT_LEN, %r10d
    AW_PT_PUT_RANGE %r9, %r10, \refuse
    movq AW_PT_FR_SCR(%rdi), %rax
    andq $NUM_MASK, %rax
    AW_PT_B62_DIGITS AW_BASE62
    AW_PT_B62_EMIT AW_NO_PAD, \refuse
.endm

/* AW_PT_HEX src, n, refuse: the lower-case hexadecimal text of the n bytes at src (src is not written). */
.macro AW_PT_HEX src, n, refuse
    xorl %ecx, %ecx
.Lpt_hx_\@:
    cmpq $\n, %rcx
    jae .Lpt_hx_end_\@
    movzbl (\src,%rcx,1), %edx
    movl %edx, %eax
    shrl $AW_NIBBLE_BITS, %eax
    leaq aw_pt_hexdigits(%rip), %r10
    movzbl (%r10,%rax,1), %eax
    AW_PT_PUT \refuse
    movl %edx, %eax
    andl $AW_NIBBLE_MASK, %eax
    leaq aw_pt_hexdigits(%rip), %r10
    movzbl (%r10,%rax,1), %eax
    AW_PT_PUT \refuse
    incq %rcx
    jmp .Lpt_hx_\@
.Lpt_hx_end_\@:
.endm

/* AW_PT_UTF8 vp, len, refuse: jumps to refuse unless the len bytes at vp are well-formed UTF-8 (no overlong form, no surrogate, nothing past U+10FFFF). */
.macro AW_PT_UTF8 vp, len, refuse
    xorl %ecx, %ecx
.Lpt_u8_top_\@:
    cmpq \len, %rcx
    jae .Lpt_u8_done_\@
    movzbl (\vp,%rcx,1), %eax
    cmpl $AW_UTF8_ASCII_MAX, %eax
    ja .Lpt_u8_lead_\@
    incq %rcx
    jmp .Lpt_u8_top_\@
.Lpt_u8_lead_\@:
    movl $AW_UTF8_CONT_LO, %r10d
    movl $AW_UTF8_CONT_HI, %r11d
    cmpl $AW_UTF8_LEAD2_MIN, %eax
    jb \refuse
    cmpl $AW_UTF8_LEAD2_MAX, %eax
    jbe .Lpt_u8_n1_\@
    cmpl $AW_UTF8_E0, %eax
    jne .Lpt_u8_not_e0_\@
    movl $AW_UTF8_LO_A0, %r10d
    jmp .Lpt_u8_n2_\@
.Lpt_u8_not_e0_\@:
    cmpl $AW_UTF8_ED, %eax
    jne .Lpt_u8_not_ed_\@
    movl $AW_UTF8_HI_9F, %r11d
    jmp .Lpt_u8_n2_\@
.Lpt_u8_not_ed_\@:
    cmpl $AW_UTF8_LEAD3_MAX, %eax
    jbe .Lpt_u8_n2_\@
    cmpl $AW_UTF8_F0, %eax
    jne .Lpt_u8_not_f0_\@
    movl $AW_UTF8_LO_90, %r10d
    jmp .Lpt_u8_n3_\@
.Lpt_u8_not_f0_\@:
    cmpl $AW_UTF8_F4, %eax
    ja \refuse
    jne .Lpt_u8_n3_\@
    movl $AW_UTF8_HI_8F, %r11d
    jmp .Lpt_u8_n3_\@
.Lpt_u8_n1_\@:
    movl $AW_UTF8_NEED1, %edx
    jmp .Lpt_u8_cont_\@
.Lpt_u8_n2_\@:
    movl $AW_UTF8_NEED2, %edx
    jmp .Lpt_u8_cont_\@
.Lpt_u8_n3_\@:
    movl $AW_UTF8_NEED3, %edx
.Lpt_u8_cont_\@:
.Lpt_u8_cb_\@:
    incq %rcx
    cmpq \len, %rcx
    jae \refuse
    movzbl (\vp,%rcx,1), %eax
    cmpl %r10d, %eax
    jb \refuse
    cmpl %r11d, %eax
    ja \refuse
    movl $AW_UTF8_CONT_LO, %r10d
    movl $AW_UTF8_CONT_HI, %r11d
    decl %edx
    jnz .Lpt_u8_cb_\@
    incq %rcx
    jmp .Lpt_u8_top_\@
.Lpt_u8_done_\@:
.endm

/* AW_PT_CLASS_LEN kind, len, refuse: the length a value of its class must have (a thing number THING_W bytes, a hash HASH_W, a number NUMBER_W; a text any length). */
.macro AW_PT_CLASS_LEN kind, len, refuse
    movl \kind, %eax
    andl $CLS_NUMBER, %eax
    cmpl $CLS_THING, %eax
    jne .Lpt_cl1_\@
    cmpq $THING_W, \len
    jne \refuse
    jmp .Lpt_clx_\@
.Lpt_cl1_\@:
    cmpl $CLS_HASH, %eax
    jne .Lpt_cl2_\@
    cmpq $HASH_W, \len
    jne \refuse
    jmp .Lpt_clx_\@
.Lpt_cl2_\@:
    cmpl $CLS_NUMBER, %eax
    jne .Lpt_clx_\@
    cmpq $NUMBER_W, \len
    jne \refuse
.Lpt_clx_\@:
.endm

/* AW_PT_CLEAR_REC rec: the record is empty (no field stands on it). */
.macro AW_PT_CLEAR_REC rec
    movq $0, \rec+AW_REC_WHICH(%rdi)
    movq $0, \rec+AW_REC_CLS(%rdi)
    movq $0, \rec+AW_REC_INP(%rdi)
    movq $0, \rec+AW_REC_IVAL(%rdi)
    movq $0, \rec+AW_REC_VP(%rdi)
    movq $0, \rec+AW_REC_VLEN(%rdi)
.endm

/* ------------------------------------------------------------------------------------------------ the piece, read */

/* AW_PT_CHECK_PIECE refuse: the piece is of PIECE_SIZE bytes, its rounding bytes are empty, and its mark holds the two flags only. */
.macro AW_PT_CHECK_PIECE refuse
    movq AW_PT_FR_PLEN(%rdi), %rax
    cmpq $PIECE_SIZE, %rax
    jne \refuse
    movq $CONTENT_END, %rcx
.Lpt_cp_rd_\@:
    cmpq $PIECE_SIZE, %rcx
    jae .Lpt_cp_fl_\@
    cmpb $0, (%rsi,%rcx,1)
    jne \refuse
    incq %rcx
    jmp .Lpt_cp_rd_\@
.Lpt_cp_fl_\@:
    movzbl OFF_MARK(%rsi), %eax
    testl $(~(FLAG_PAYLOAD | FLAG_CHAIN)), %eax
    jnz \refuse
.endm

/* AW_PT_READ_D1 refuse: the first detail of the piece (the detail place) into AW_PT_FR_D1; a value that stands in the value area is read from there. */
.macro AW_PT_READ_D1 refuse
    movzbl OFF_DETAIL+DETAIL_WHICH(%rsi), %eax
    testl %eax, %eax
    jnz .Lpt_d1p_\@
    movq $OFF_DETAIL, %rcx
.Lpt_d1z_\@:
    cmpq $(OFF_DETAIL+DETAIL_SIZE), %rcx
    jae .Lpt_d1c_\@
    cmpb $0, (%rsi,%rcx,1)
    jne \refuse
    incq %rcx
    jmp .Lpt_d1z_\@
.Lpt_d1c_\@:
    AW_PT_CLEAR_REC AW_PT_FR_D1
    jmp .Lpt_d1e_\@
.Lpt_d1p_\@:
    cmpl $WHICH_TARGET, %eax
    ja \refuse
    movq %rax, AW_PT_FR_D1+AW_REC_WHICH(%rdi)
    movzbl OFF_DETAIL+DETAIL_KIND(%rsi), %r11d
    movzwl OFF_DETAIL+DETAIL_LENGTH(%rsi), %edx
    movl OFF_DETAIL+DETAIL_INPUT(%rsi), %r8d
    leaq (OFF_DETAIL+DETAIL_VALUE)(%rsi), %r9
    testl $K_LONG, %r11d
    jz .Lpt_d1i_\@
    movq $AREA_PLACE_W, %rcx
.Lpt_d1lz_\@:
    cmpq $VALUE_W, %rcx
    jae .Lpt_d1lzd_\@
    cmpb $0, (OFF_DETAIL+DETAIL_VALUE)(%rsi,%rcx,1)
    jne \refuse
    incq %rcx
    jmp .Lpt_d1lz_\@
.Lpt_d1lzd_\@:
    movl (%r9), %r10d
    cmpq $AREA_HEAD, %r10
    jb \refuse
    leaq (%r10,%rdx,1), %rcx
    cmpq AW_PT_FR_ALEN(%rdi), %rcx
    ja \refuse
    movq AW_PT_FR_AREA(%rdi), %r9
    addq %r10, %r9
    andl $(~K_LONG), %r11d
    jmp .Lpt_d1k_\@
.Lpt_d1i_\@:
    cmpq $VALUE_W, %rdx
    ja \refuse
    movq %rdx, %rcx
.Lpt_d1iz_\@:
    cmpq $VALUE_W, %rcx
    jae .Lpt_d1k_\@
    cmpb $0, (OFF_DETAIL+DETAIL_VALUE)(%rsi,%rcx,1)
    jne \refuse
    incq %rcx
    jmp .Lpt_d1iz_\@
.Lpt_d1k_\@:
    testl $(~(CLS_NUMBER | K_INPUT)), %r11d
    jnz \refuse
    AW_PT_CLASS_LEN %r11d, %rdx, \refuse
    movq %r11, %rax
    andq $CLS_NUMBER, %rax
    movq %rax, AW_PT_FR_D1+AW_REC_CLS(%rdi)
    movq %r11, %rax
    andq $K_INPUT, %rax
    movq %rax, AW_PT_FR_D1+AW_REC_INP(%rdi)
    movq %r8, AW_PT_FR_D1+AW_REC_IVAL(%rdi)
    movq %r9, AW_PT_FR_D1+AW_REC_VP(%rdi)
    movq %rdx, AW_PT_FR_D1+AW_REC_VLEN(%rdi)
.Lpt_d1e_\@:
.endm

/* AW_PT_READ_D2 refuse: the second detail, from the value area (its place is in the piece); its kind byte is read as it stands (K_LONG is not a kind of it). */
.macro AW_PT_READ_D2 refuse
    movl OFF_SECOND_DETAIL_PLACE(%rsi), %eax
    testl %eax, %eax
    jnz .Lpt_d2p_\@
    AW_PT_CLEAR_REC AW_PT_FR_D2
    jmp .Lpt_d2e_\@
.Lpt_d2p_\@:
    cmpq $AREA_HEAD, %rax
    jb \refuse
    leaq AW_D2_VALUE(%rax), %rcx
    cmpq AW_PT_FR_ALEN(%rdi), %rcx
    ja \refuse
    movq AW_PT_FR_AREA(%rdi), %r11
    movzbl AW_D2_WHICH(%r11,%rax,1), %ecx
    testl %ecx, %ecx
    jz \refuse
    cmpl $WHICH_TARGET, %ecx
    ja \refuse
    movq %rcx, AW_PT_FR_D2+AW_REC_WHICH(%rdi)
    movzbl AW_D2_KIND(%r11,%rax,1), %r8d
    movzwl AW_D2_LENGTH(%r11,%rax,1), %edx
    movl AW_D2_INPUT(%r11,%rax,1), %r9d
    leaq AW_D2_VALUE(%r11,%rax,1), %r10
    leaq AW_D2_VALUE(%rax,%rdx,1), %rcx
    cmpq AW_PT_FR_ALEN(%rdi), %rcx
    ja \refuse
    testl $(~(CLS_NUMBER | K_INPUT)), %r8d
    jnz \refuse
    AW_PT_CLASS_LEN %r8d, %rdx, \refuse
    movq %r8, %rax
    andq $CLS_NUMBER, %rax
    movq %rax, AW_PT_FR_D2+AW_REC_CLS(%rdi)
    movq %r8, %rax
    andq $K_INPUT, %rax
    movq %rax, AW_PT_FR_D2+AW_REC_INP(%rdi)
    movq %r9, AW_PT_FR_D2+AW_REC_IVAL(%rdi)
    movq %r10, AW_PT_FR_D2+AW_REC_VP(%rdi)
    movq %rdx, AW_PT_FR_D2+AW_REC_VLEN(%rdi)
.Lpt_d2e_\@:
.endm

/* AW_PT_CHECK_REC rec, refuse: an input is a thing number that is not empty, and none stands when no input is named; a thing value is not empty; a text value is well-formed UTF-8. */
.macro AW_PT_CHECK_REC rec, refuse
    cmpq $0, \rec+AW_REC_INP(%rdi)
    je .Lpt_ck0_\@
    movq \rec+AW_REC_IVAL(%rdi), %rax
    andq $NUM_MASK, %rax
    jz \refuse
    jmp .Lpt_ck1_\@
.Lpt_ck0_\@:
    cmpq $0, \rec+AW_REC_IVAL(%rdi)
    jne \refuse
.Lpt_ck1_\@:
    cmpq $CLS_THING, \rec+AW_REC_CLS(%rdi)
    jne .Lpt_ck2_\@
    movq \rec+AW_REC_VP(%rdi), %r8
    movl (%r8), %eax
    andl $NUM_MASK, %eax
    jz \refuse
    jmp .Lpt_ckx_\@
.Lpt_ck2_\@:
    cmpq $CLS_TEXT, \rec+AW_REC_CLS(%rdi)
    jne .Lpt_ckx_\@
    movq \rec+AW_REC_VP(%rdi), %r8
    movq \rec+AW_REC_VLEN(%rdi), %r9
    AW_PT_UTF8 %r8, %r9, \refuse
.Lpt_ckx_\@:
.endm

/* AW_PT_CHECK_REC_IF rec, refuse: AW_PT_CHECK_REC when a detail stands on the record. */
.macro AW_PT_CHECK_REC_IF rec, refuse
    cmpq $0, \rec+AW_REC_WHICH(%rdi)
    je .Lpt_cri_\@
    AW_PT_CHECK_REC \rec, \refuse
.Lpt_cri_\@:
.endm

/* AW_PT_CHECK_DETAILS refuse: a second detail needs a first; the two details stand on two fields; each is checked. */
.macro AW_PT_CHECK_DETAILS refuse
    cmpq $0, AW_PT_FR_D1+AW_REC_WHICH(%rdi)
    jne .Lpt_cd1_\@
    cmpq $0, AW_PT_FR_D2+AW_REC_WHICH(%rdi)
    jne \refuse
    jmp .Lpt_cd2_\@
.Lpt_cd1_\@:
    movq AW_PT_FR_D1+AW_REC_WHICH(%rdi), %rax
    cmpq AW_PT_FR_D2+AW_REC_WHICH(%rdi), %rax
    je \refuse
.Lpt_cd2_\@:
    AW_PT_CHECK_REC_IF AW_PT_FR_D1, \refuse
    AW_PT_CHECK_REC_IF AW_PT_FR_D2, \refuse
.endm

/* ------------------------------------------------------------------------------------------------ the written text */

/* AW_PT_SEP refuse: the space between two pieces. */
.macro AW_PT_SEP refuse
    movb $AW_CH_SPACE, %al
    AW_PT_PUT \refuse
.endm

/* AW_PT_DETAIL_TEXT rec, refuse: ':' then, when an input is named, the input's id and '-', then the value's text by its class. */
.macro AW_PT_DETAIL_TEXT rec, refuse
    movb $AW_CH_DETAIL, %al
    AW_PT_PUT \refuse
    cmpq $0, \rec+AW_REC_INP(%rdi)
    je .Lpt_dt_v_\@
    movq \rec+AW_REC_IVAL(%rdi), %rax
    AW_PT_PUT_ID \refuse
    movb $AW_CH_JOIN, %al
    AW_PT_PUT \refuse
.Lpt_dt_v_\@:
    cmpq $CLS_THING, \rec+AW_REC_CLS(%rdi)
    jne .Lpt_dt_h_\@
    movq \rec+AW_REC_VP(%rdi), %r8
    movl (%r8), %eax
    AW_PT_PUT_ID \refuse
    jmp .Lpt_dt_e_\@
.Lpt_dt_h_\@:
    cmpq $CLS_HASH, \rec+AW_REC_CLS(%rdi)
    jne .Lpt_dt_n_\@
    leaq aw_pt_sha_text(%rip), %r8
    movl $AW_SHA_TEXT_LEN, %r9d
    AW_PT_PUT_RANGE %r8, %r9, \refuse
    movq \rec+AW_REC_VP(%rdi), %r8
    AW_PT_HEX %r8, HASH_W, \refuse
    jmp .Lpt_dt_e_\@
.Lpt_dt_n_\@:
    cmpq $CLS_NUMBER, \rec+AW_REC_CLS(%rdi)
    jne .Lpt_dt_t_\@
    movq \rec+AW_REC_VP(%rdi), %r8
    movq (%r8), %rax
    testq %rax, %rax
    jns .Lpt_dt_np_\@
    movq %rax, AW_PT_FR_SCR(%rdi)
    movb $AW_CH_JOIN, %al
    AW_PT_PUT \refuse
    movq AW_PT_FR_SCR(%rdi), %rax
    negq %rax
.Lpt_dt_np_\@:
    AW_PT_B62_DIGITS AW_BASE10
    AW_PT_B62_EMIT AW_NO_PAD, \refuse
    jmp .Lpt_dt_e_\@
.Lpt_dt_t_\@:
    movq \rec+AW_REC_VP(%rdi), %r8
    movq \rec+AW_REC_VLEN(%rdi), %r9
    AW_PT_PUT_RANGE %r8, %r9, \refuse
.Lpt_dt_e_\@:
.endm

/* AW_PT_COLUMN which, off, refuse: one field: '_' when its thing number is empty (and no detail stands on it), else the id and its detail. */
.macro AW_PT_COLUMN which, off, refuse
    movl \off(%rsi), %eax
    testl %eax, %eax
    jnz .Lpt_co_f_\@
    cmpq $\which, AW_PT_FR_D1+AW_REC_WHICH(%rdi)
    je \refuse
    cmpq $\which, AW_PT_FR_D2+AW_REC_WHICH(%rdi)
    je \refuse
    movb $AW_CH_EMPTY, %al
    AW_PT_PUT \refuse
    jmp .Lpt_co_e_\@
.Lpt_co_f_\@:
    movl %eax, %ecx
    andl $NUM_MASK, %ecx
    jz \refuse
    AW_PT_PUT_ID \refuse
    cmpq $\which, AW_PT_FR_D1+AW_REC_WHICH(%rdi)
    jne .Lpt_co_d2_\@
    AW_PT_DETAIL_TEXT AW_PT_FR_D1, \refuse
    jmp .Lpt_co_e_\@
.Lpt_co_d2_\@:
    cmpq $\which, AW_PT_FR_D2+AW_REC_WHICH(%rdi)
    jne .Lpt_co_e_\@
    AW_PT_DETAIL_TEXT AW_PT_FR_D2, \refuse
.Lpt_co_e_\@:
.endm

/* AW_PT_COLUMN_PLAIN off, refuse: a field no detail stands on (the rule): '_' when empty, else the id. */
.macro AW_PT_COLUMN_PLAIN off, refuse
    movl \off(%rsi), %eax
    testl %eax, %eax
    jnz .Lpt_cp2_f_\@
    movb $AW_CH_EMPTY, %al
    AW_PT_PUT \refuse
    jmp .Lpt_cp2_e_\@
.Lpt_cp2_f_\@:
    movl %eax, %ecx
    andl $NUM_MASK, %ecx
    jz \refuse
    AW_PT_PUT_ID \refuse
.Lpt_cp2_e_\@:
.endm

/* AW_PT_TIME minutes, nanos, refuse: one record time: the minutes in AW_LEFT_WIDTH marks, the nanoseconds in AW_RIGHT_WIDTH marks, zero-padded. A nanosecond count over a minute is refused. */
.macro AW_PT_TIME minutes, nanos, refuse
    movq \nanos(%rsi), %rax
    movabsq $AW_NANOS_MAX, %r10
    cmpq %r10, %rax
    ja \refuse
    movl \minutes(%rsi), %eax
    AW_PT_B62_DIGITS AW_BASE62
    AW_PT_B62_EMIT AW_LEFT_WIDTH, \refuse
    movq \nanos(%rsi), %rax
    AW_PT_B62_DIGITS AW_BASE62
    AW_PT_B62_EMIT AW_RIGHT_WIDTH, \refuse
.endm

/* AW_PT_CHAIN_SIG off, refuse: a separator, then 'sig64:' and the 64 bytes of the signature at the chain piece's offset off. */
.macro AW_PT_CHAIN_SIG off, refuse
    movb $AW_CH_SPACE, %al
    AW_PT_PUT \refuse
    leaq aw_pt_sig_text(%rip), %r9
    movl $AW_SIG_TEXT_LEN, %r10d
    AW_PT_PUT_RANGE %r9, %r10, \refuse
    movq AW_PT_FR_CHAIN(%rdi), %r8
    leaq \off(%r8), %r8
    AW_PT_HEX %r8, SIG_W, \refuse
.endm

/* AW_PT_CHAIN refuse: the four chain pieces when the mark says the row has them (a missing chain piece is refused), none otherwise (an unexpected one is refused). */
.macro AW_PT_CHAIN refuse
    movq AW_PT_FR_CHAIN(%rdi), %r8
    movzbl OFF_MARK(%rsi), %eax
    testl $FLAG_CHAIN, %eax
    jz .Lpt_ch_no_\@
    testq %r8, %r8
    jz \refuse
    movb $AW_CH_SPACE, %al
    AW_PT_PUT \refuse
    leaq aw_pt_sha_text(%rip), %r9
    movl $AW_SHA_TEXT_LEN, %r10d
    AW_PT_PUT_RANGE %r9, %r10, \refuse
    movq AW_PT_FR_CHAIN(%rdi), %r8
    leaq CHAIN_PREVIOUS_HASH(%r8), %r8
    AW_PT_HEX %r8, HASH_W, \refuse
    AW_PT_CHAIN_SIG CHAIN_SIGNATURE_ACTOR, \refuse
    AW_PT_CHAIN_SIG CHAIN_SIGNATURE_STORE, \refuse
    AW_PT_CHAIN_SIG CHAIN_SIGNATURE_SYSTEM, \refuse
    jmp .Lpt_ch_end_\@
.Lpt_ch_no_\@:
    testq %r8, %r8
    jnz \refuse
.Lpt_ch_end_\@:
.endm

/* AW_PT_PAYLOAD refuse: a tab and 'sha256:' and the payload's hash when the mark says so; otherwise the payload place must be empty. */
.macro AW_PT_PAYLOAD refuse
    movzbl OFF_MARK(%rsi), %eax
    testl $FLAG_PAYLOAD, %eax
    jz .Lpt_py_no_\@
    movb $AW_CH_TAB, %al
    AW_PT_PUT \refuse
    leaq aw_pt_sha_text(%rip), %r9
    movl $AW_SHA_TEXT_LEN, %r10d
    AW_PT_PUT_RANGE %r9, %r10, \refuse
    leaq OFF_PAYLOAD(%rsi), %r8
    AW_PT_HEX %r8, HASH_W, \refuse
    jmp .Lpt_py_end_\@
.Lpt_py_no_\@:
    movq $OFF_PAYLOAD, %rcx
.Lpt_py_z_\@:
    cmpq $(OFF_PAYLOAD+HASH_W), %rcx
    jae .Lpt_py_end_\@
    cmpb $0, (%rsi,%rcx,1)
    jne \refuse
    incq %rcx
    jmp .Lpt_py_z_\@
.Lpt_py_end_\@:
.endm

/* AW_PT_INIT refuse: the piece's address into %rsi, the output empty, the piece checked. */
.macro AW_PT_INIT refuse
    movq AW_PT_FR_PIECE(%rdi), %rsi
    movq $0, AW_PT_FR_OPOS(%rdi)
    AW_PT_CHECK_PIECE \refuse
.endm

/* AW_PT_FINISH: the answer is the number of bytes written. */
.macro AW_PT_FINISH
    movq AW_PT_FR_OPOS(%rdi), %rax
    movq %rax, AW_PT_FR_RESULT(%rdi)
.endm

/* AW_PT_REFUSE: the answer is AW_REFUSED. */
.macro AW_PT_REFUSE
    movl $AW_REFUSED, %eax
    movq %rax, AW_PT_FR_RESULT(%rdi)
.endm

/* ------------------------------------------------------------------------------------------------ THE START'S HALF (build 2, part B): one written row to its fixed piece */

/* THE FRAME OF THE START'S HALF (build 2, part B): one writable frame of AW_ST_FR_BYTES bytes, the fields AW_ST_FR_* (qwords). The caller fills LINE, LLEN, PIECE, CHAIN, AREA, ALEN and ACAP;
 * the form writes RESULT (the bytes the row appends to the value area, or AW_REFUSED) and, on success, the new ALEN. The rest is the form's scratch.
 * The piece is PIECE_SIZE bytes, the chain piece CHAIN_SIZE bytes (written when the piece's mark says the row has one); the area's bytes are written from ALEN on.
 * The area room is checked first: ACAP must hold ALEN + 2 x LLEN + AW_ST_TAIL bytes, the most a row appends (a row over that is refused by name, buffer-too-short). */
.set AW_ST_FR_LINE, 0
.set AW_ST_FR_LLEN, 8
.set AW_ST_FR_PIECE, 16
.set AW_ST_FR_CHAIN, 24
.set AW_ST_FR_AREA, 32
.set AW_ST_FR_ALEN, 40
.set AW_ST_FR_ACAP, 48
.set AW_ST_FR_RESULT, 56
.set AW_ST_FR_TABPOS, 64
.set AW_ST_FR_NP, 72
.set AW_ST_FR_ND, 80
.set AW_ST_FR_PST, 88
.set AW_ST_FR_PLN, 184
.set AW_ST_FR_CW, 280
.set AW_ST_FR_TL, 320
.set AW_ST_FR_TR, 344
.set AW_ST_FR_DET, 368
.set AW_ST_FR_SCR, 512
.set AW_ST_FR_SLOTP, 520
.set AW_ST_FR_DPTR, 528
.set AW_ST_FR_DLEN, 536
.set AW_ST_FR_WHICH, 544
.set AW_ST_FR_VPTR, 552
.set AW_ST_FR_VLEN, 560
.set AW_ST_FR_INP, 568
.set AW_ST_FR_HASIN, 576
.set AW_ST_FR_CLS, 584
.set AW_ST_FR_BASE, 592
.set AW_ST_FR_PEND, 600
.set AW_ST_FR_FLAGS, 608
.set AW_ST_FR_BYTES, 616
.set AW_ST_PST_0, 88
.set AW_ST_PST_1, 96
.set AW_ST_PST_2, 104
.set AW_ST_PST_3, 112
.set AW_ST_PST_4, 120
.set AW_ST_PST_5, 128
.set AW_ST_PST_6, 136
.set AW_ST_PST_7, 144
.set AW_ST_PST_8, 152
.set AW_ST_PST_9, 160
.set AW_ST_PST_10, 168
.set AW_ST_PST_11, 176
.set AW_ST_PLN_0, 184
.set AW_ST_PLN_1, 192
.set AW_ST_PLN_2, 200
.set AW_ST_PLN_3, 208
.set AW_ST_PLN_4, 216
.set AW_ST_PLN_5, 224
.set AW_ST_PLN_6, 232
.set AW_ST_PLN_7, 240
.set AW_ST_PLN_8, 248
.set AW_ST_PLN_9, 256
.set AW_ST_PLN_10, 264
.set AW_ST_PLN_11, 272
.set AW_ST_CW_0, 280
.set AW_ST_CW_1, 288
.set AW_ST_CW_2, 296
.set AW_ST_CW_3, 304
.set AW_ST_CW_4, 312
.set AW_ST_TL_0, 320
.set AW_ST_TL_1, 328
.set AW_ST_TL_2, 336
.set AW_ST_TR_0, 344
.set AW_ST_TR_1, 352
.set AW_ST_TR_2, 360
.set AW_ST_DET0, 368
.set AW_ST_DET1, 440

/* one detail's slot (AW_ST_DET0, AW_ST_DET1): the field, the kind, the value's length, the input, the value's address, the value's bytes (for a thing number, a hash or a number) */
.set AW_ST_DET_BYTES, 72
.set AW_ST_D_WHICH, 0
.set AW_ST_D_KIND, 8
.set AW_ST_D_VLEN, 16
.set AW_ST_D_INP, 24
.set AW_ST_D_VP, 32
.set AW_ST_D_VBUF, 40

/* the named constants of the start's half (each is a name here, so that no macro body holds a bare number) */
.set AW_ST_TWO, 2
.set AW_ST_THREE, 3
.set AW_ST_TAIL, 41
.set AW_ST_ID_MIN, 3
.set AW_ST_INPUT_MIN, 4
.set AW_ST_INPUT_OFF, 3
.set AW_ST_INT_DIGITS, 18
.set AW_ST_DEC_MAX, 9
.set AW_ST_BAD, 255
.set AW_ST_PIECES_PLAIN, 8
.set AW_ST_PIECES_SEALED, 12
.set AW_ST_TIME_LEN, 13
.set AW_ST_TIME_LEFT, 6
.set AW_ST_LEFT_MAX, 0xffffffff
.set AW_ST_HASH_HEX, 2*HASH_W
.set AW_ST_HASH_TEXT_LEN, AW_SHA_TEXT_LEN+AW_ST_HASH_HEX
.set AW_ST_SIG_HEX, 2*SIG_W
.set AW_ST_SIG_TEXT_LEN, AW_SIG_TEXT_LEN+AW_ST_SIG_HEX
.set AW_ST_CH_LF, 0x0a
.set AW_ST_CH_CR, 0x0d
.set AW_ST_CH_Z, 0x7a
.set AW_ST_CH_T, 0x74
.set AW_ST_CH_DOT, 0x2e

/* AW_ST_INIT refuse: the row's address into %rsi; the area room (ACAP holds ALEN + 2 x LLEN + AW_ST_TAIL); TABPOS is LLEN (no tab yet); NP, ND, FLAGS are zero. */
.macro AW_ST_INIT refuse
    movq AW_ST_FR_LINE(%rdi), %rsi
    movq AW_ST_FR_LLEN(%rdi), %rcx
    addq %rcx, %rcx
    addq $AW_ST_TAIL, %rcx
    addq AW_ST_FR_ALEN(%rdi), %rcx
    cmpq AW_ST_FR_ACAP(%rdi), %rcx
    ja \refuse
    movq AW_ST_FR_LLEN(%rdi), %rax
    movq %rax, AW_ST_FR_TABPOS(%rdi)
    movq $0, AW_ST_FR_NP(%rdi)
    movq $0, AW_ST_FR_ND(%rdi)
    movq $0, AW_ST_FR_FLAGS(%rdi)
.endm

/* AW_ST_UTF8 refuse: the whole row is well-formed UTF-8 (the strict decoder of the text, as parse_row's decode). */
.macro AW_ST_UTF8 refuse
    movq AW_ST_FR_LLEN(%rdi), %r9
    AW_PT_UTF8 %rsi, %r9, \refuse
.endm

/* AW_ST_SCAN refuse: no carriage return and no new line anywhere in the row; TABPOS is the row's first tab (LLEN when there is none). */
.macro AW_ST_SCAN refuse
    movq AW_ST_FR_LLEN(%rdi), %r9
    xorl %ecx, %ecx
.Lpt_st_sc_top_\@:
    cmpq %r9, %rcx
    jae .Lpt_st_sc_end_\@
    movzbl (%rsi,%rcx,1), %eax
    cmpl $AW_ST_CH_LF, %eax
    je \refuse
    cmpl $AW_ST_CH_CR, %eax
    je \refuse
    cmpl $AW_CH_TAB, %eax
    jne .Lpt_st_sc_next_\@
    cmpq %r9, AW_ST_FR_TABPOS(%rdi)
    jne .Lpt_st_sc_next_\@
    movq %rcx, AW_ST_FR_TABPOS(%rdi)
.Lpt_st_sc_next_\@:
    incq %rcx
    jmp .Lpt_st_sc_top_\@
.Lpt_st_sc_end_\@:
.endm

/* AW_ST_HEAD refuse: the head (the row before its first tab) splits on its spaces into pieces, each of them not empty; their count is AW_ST_PIECES_PLAIN or AW_ST_PIECES_SEALED. */
.macro AW_ST_HEAD refuse
    movq AW_ST_FR_TABPOS(%rdi), %r9
    xorl %r8d, %r8d
    xorl %r10d, %r10d
    xorl %ecx, %ecx
.Lpt_st_hd_top_\@:
    cmpq %r9, %rcx
    jae .Lpt_st_hd_end_\@
    cmpb $AW_CH_SPACE, (%rsi,%rcx,1)
    jne .Lpt_st_hd_next_\@
    movq %rcx, %rdx
    subq %r8, %rdx
    jz \refuse
    cmpq $AW_ST_PIECES_SEALED, %r10
    jae \refuse
    movq %r10, %r11
    shlq $AW_ST_THREE, %r11
    movq %r8, AW_ST_FR_PST(%rdi,%r11,1)
    movq %rdx, AW_ST_FR_PLN(%rdi,%r11,1)
    incq %r10
    movq %rcx, %r8
    incq %r8
.Lpt_st_hd_next_\@:
    incq %rcx
    jmp .Lpt_st_hd_top_\@
.Lpt_st_hd_end_\@:
    movq %r9, %rdx
    subq %r8, %rdx
    jz \refuse
    cmpq $AW_ST_PIECES_SEALED, %r10
    jae \refuse
    movq %r10, %r11
    shlq $AW_ST_THREE, %r11
    movq %r8, AW_ST_FR_PST(%rdi,%r11,1)
    movq %rdx, AW_ST_FR_PLN(%rdi,%r11,1)
    incq %r10
    movq %r10, AW_ST_FR_NP(%rdi)
    cmpq $AW_ST_PIECES_PLAIN, %r10
    je .Lpt_st_hd_ok_\@
    cmpq $AW_ST_PIECES_SEALED, %r10
    jne \refuse
.Lpt_st_hd_ok_\@:
.endm

/* AW_ST_TEXT_CHECK ptr, len, prefix, plen, hlen, refuse: the len bytes at ptr are the prefix (a table of prefix bytes) and hlen lower-case hexadecimal marks, and len is plen + hlen. A text that fails jumps to refuse.
 * ptr and len are kept; clobbers rax, rcx, rdx, r10. */
.macro AW_ST_TEXT_CHECK ptr, len, prefix, plen, hlen, refuse
    cmpq $(\plen+\hlen), \len
    jne \refuse
    leaq \prefix(%rip), %r10
    xorl %ecx, %ecx
.Lpt_st_tc_p_\@:
    cmpq $\plen, %rcx
    jae .Lpt_st_tc_h_\@
    movzbl (\ptr,%rcx,1), %eax
    movzbl (%r10,%rcx,1), %edx
    cmpl %edx, %eax
    jne \refuse
    incq %rcx
    jmp .Lpt_st_tc_p_\@
.Lpt_st_tc_h_\@:
    leaq aw_st_hex(%rip), %r10
.Lpt_st_tc_hl_\@:
    cmpq $(\plen+\hlen), %rcx
    jae .Lpt_st_tc_end_\@
    movzbl (\ptr,%rcx,1), %eax
    movzbl (%r10,%rax,1), %eax
    cmpl $AW_ST_BAD, %eax
    je \refuse
    incq %rcx
    jmp .Lpt_st_tc_hl_\@
.Lpt_st_tc_end_\@:
.endm

/* AW_ST_PAYLOAD refuse: a row with a tab has its payload after the first tab, and the payload is the content's hash text, exactly (parse_row). A row with no tab has no payload. */
.macro AW_ST_PAYLOAD refuse
    movq AW_ST_FR_TABPOS(%rdi), %rcx
    movq AW_ST_FR_LLEN(%rdi), %r9
    cmpq %r9, %rcx
    je .Lpt_st_py_none_\@
    incq %rcx
    leaq (%rsi,%rcx,1), %r8
    subq %rcx, %r9
    AW_ST_TEXT_CHECK %r8, %r9, aw_st_sha, AW_SHA_TEXT_LEN, AW_ST_HASH_HEX, \refuse
.Lpt_st_py_none_\@:
.endm

/* AW_ST_SEALED refuse: a row with twelve pieces carries the chain pieces: the previous hash (piece 8) and the three signatures (pieces 9 to 11), each in its text form. */
.macro AW_ST_SEALED refuse
    cmpq $AW_ST_PIECES_SEALED, AW_ST_FR_NP(%rdi)
    jne .Lpt_st_se_end_\@
    movq AW_ST_PST_8(%rdi), %rax
    leaq (%rsi,%rax,1), %r8
    movq AW_ST_PLN_8(%rdi), %r9
    AW_ST_TEXT_CHECK %r8, %r9, aw_st_sha, AW_SHA_TEXT_LEN, AW_ST_HASH_HEX, \refuse
    movq AW_ST_PST_9(%rdi), %rax
    leaq (%rsi,%rax,1), %r8
    movq AW_ST_PLN_9(%rdi), %r9
    AW_ST_TEXT_CHECK %r8, %r9, aw_st_sig, AW_SIG_TEXT_LEN, AW_ST_SIG_HEX, \refuse
    movq AW_ST_PST_10(%rdi), %rax
    leaq (%rsi,%rax,1), %r8
    movq AW_ST_PLN_10(%rdi), %r9
    AW_ST_TEXT_CHECK %r8, %r9, aw_st_sig, AW_SIG_TEXT_LEN, AW_ST_SIG_HEX, \refuse
    movq AW_ST_PST_11(%rdi), %rax
    leaq (%rsi,%rax,1), %r8
    movq AW_ST_PLN_11(%rdi), %r9
    AW_ST_TEXT_CHECK %r8, %r9, aw_st_sig, AW_SIG_TEXT_LEN, AW_ST_SIG_HEX, \refuse
.Lpt_st_se_end_\@:
.endm

/* AW_ST_B62RUN start, end, acc, refuse: the base-62 value of the marks from start up to end (not including end) of the text at %r8, into acc. A mark outside the alphabet jumps to refuse.
 * Clobbers rax, rcx, rdx, r10; keeps %r8. */
.macro AW_ST_B62RUN start, end, acc, refuse
    xorq \acc, \acc
    leaq aw_st_b62(%rip), %r10
    movq $\start, %rcx
    movq $\end, %rdx
.Lpt_st_br_\@:
    cmpq %rdx, %rcx
    jae .Lpt_st_br_end_\@
    movzbl (%r8,%rcx,1), %eax
    movzbl (%r10,%rax,1), %eax
    cmpl $AW_ST_BAD, %eax
    je \refuse
    imulq $AW_BASE62, \acc, \acc
    addq %rax, \acc
    incq %rcx
    jmp .Lpt_st_br_\@
.Lpt_st_br_end_\@:
.endm

/* AW_ST_TIME pst, pln, tl, tr, refuse: one record time of the row (its piece at pst, length at pln): thirteen base-62 marks, the whole minutes (six marks, at most 32 bits) and the nanoseconds of
 * the minute (seven marks, at most AW_NANOS_MAX). The two parts are kept in the frame at tl and tr. Clobbers rax, rcx, rdx, r8, r9, r10, r11. */
.macro AW_ST_TIME pst, pln, tl, tr, refuse
    movq \pln(%rdi), %rcx
    cmpq $AW_ST_TIME_LEN, %rcx
    jne \refuse
    movq \pst(%rdi), %rax
    leaq (%rsi,%rax,1), %r8
    AW_ST_B62RUN 0, AW_ST_TIME_LEFT, %r9, \refuse
    movabsq $AW_ST_LEFT_MAX, %rax
    cmpq %rax, %r9
    ja \refuse
    movq %r9, \tl(%rdi)
    AW_ST_B62RUN AW_ST_TIME_LEFT, AW_ST_TIME_LEN, %r11, \refuse
    movabsq $AW_NANOS_MAX, %rax
    cmpq %rax, %r11
    ja \refuse
    movq %r11, \tr(%rdi)
.endm

/* AW_ST_IDWORD fail: the thing number of the id text at %r8 (%r9 bytes): its family (z. or t.) in the top bit, its birth number in base 62 with no leading zero and at most NUM_MASK.
 * The answer is in %rax; a text that is no id jumps to fail. Keeps %r8 and %r9; clobbers rax, rcx, rdx, r10, r11. */
.macro AW_ST_IDWORD fail
    cmpq $AW_ST_ID_MIN, %r9
    jb \fail
    movzbl (%r8), %eax
    xorl %edx, %edx
    cmpl $AW_ST_CH_Z, %eax
    je .Lpt_st_id_fam_\@
    cmpl $AW_ST_CH_T, %eax
    jne \fail
    movl $FAMILY_BIT, %edx
.Lpt_st_id_fam_\@:
    cmpb $AW_ST_CH_DOT, 1(%r8)
    jne \fail
    movzbl AW_ST_TWO(%r8), %eax
    cmpl $AW_CH_ZERO, %eax
    je \fail
    movq $AW_ST_TWO, %rcx
    leaq aw_st_b62(%rip), %r10
    xorl %r11d, %r11d
.Lpt_st_id_dig_\@:
    cmpq %r9, %rcx
    jae .Lpt_st_id_end_\@
    movzbl (%r8,%rcx,1), %eax
    movzbl (%r10,%rax,1), %eax
    cmpl $AW_ST_BAD, %eax
    je \fail
    imulq $AW_BASE62, %r11, %r11
    addq %rax, %r11
    cmpq $NUM_MASK, %r11
    ja \fail
    incq %rcx
    jmp .Lpt_st_id_dig_\@
.Lpt_st_id_end_\@:
    orq %rdx, %r11
    movq %r11, %rax
.endm

/* AW_ST_INTVAL fail: the value of the decimal text at %r8 (%r9 bytes) when it is an integer in the canonical form (0, or an optional '-' and a first digit 1 to 9, at most 18 digits in all); the answer is in %rax as a signed 8-byte integer. Other text jumps to fail. Keeps %r8 and %r9. */
.macro AW_ST_INTVAL fail
    cmpq $1, %r9
    jne .Lpt_st_iv_m_\@
    cmpb $AW_CH_ZERO, (%r8)
    jne .Lpt_st_iv_m_\@
    xorl %eax, %eax
    jmp .Lpt_st_iv_end_\@
.Lpt_st_iv_m_\@:
    xorl %ecx, %ecx
    movq $0, AW_ST_FR_SCR(%rdi)
    cmpb $AW_CH_JOIN, (%r8)
    jne .Lpt_st_iv_go_\@
    movq $1, AW_ST_FR_SCR(%rdi)
    movq $1, %rcx
.Lpt_st_iv_go_\@:
    movq %r9, %rdx
    subq %rcx, %rdx
    jz \fail
    cmpq $AW_ST_INT_DIGITS, %rdx
    ja \fail
    leaq aw_st_b62(%rip), %r10
    movzbl (%r8,%rcx,1), %eax
    movzbl (%r10,%rax,1), %eax
    cmpl $AW_ST_DEC_MAX, %eax
    ja \fail
    testl %eax, %eax
    jz \fail
    xorl %r11d, %r11d
.Lpt_st_iv_dig_\@:
    cmpq %r9, %rcx
    jae .Lpt_st_iv_done_\@
    movzbl (%r8,%rcx,1), %eax
    movzbl (%r10,%rax,1), %eax
    cmpl $AW_ST_DEC_MAX, %eax
    ja \fail
    imulq $AW_BASE10, %r11, %r11
    addq %rax, %r11
    incq %rcx
    jmp .Lpt_st_iv_dig_\@
.Lpt_st_iv_done_\@:
    cmpq $0, AW_ST_FR_SCR(%rdi)
    je .Lpt_st_iv_pos_\@
    negq %r11
.Lpt_st_iv_pos_\@:
    movq %r11, %rax
.Lpt_st_iv_end_\@:
.endm

/* AW_ST_HEXDEC src, dst, n: the n bytes that the 2n lower-case hexadecimal marks at src are, written at dst from its first byte. src and dst are registers the macro keeps;
 * clobbers rax, rcx, rdx, r10. */
.macro AW_ST_HEXDEC src, dst, n
    leaq aw_st_hex(%rip), %r10
    xorl %ecx, %ecx
.Lpt_st_hx_\@:
    cmpq $\n, %rcx
    jae .Lpt_st_hx_end_\@
    movq %rcx, %rdx
    addq %rdx, %rdx
    movzbl (\src,%rdx,1), %eax
    movzbl (%r10,%rax,1), %eax
    shlq $AW_NIBBLE_BITS, %rax
    movzbl 1(\src,%rdx,1), %edx
    movzbl (%r10,%rdx,1), %edx
    orq %rdx, %rax
    movb %al, (\dst,%rcx,1)
    incq %rcx
    jmp .Lpt_st_hx_\@
.Lpt_st_hx_end_\@:
.endm

/* AW_ST_COPY dst, src, count: count bytes from src to dst (both registers the macro keeps); clobbers rax, rcx. */
.macro AW_ST_COPY dst, src, count
    xorl %ecx, %ecx
.Lpt_st_cp_\@:
    cmpq \count, %rcx
    jae .Lpt_st_cp_end_\@
    movb (\src,%rcx,1), %al
    movb %al, (\dst,%rcx,1)
    incq %rcx
    jmp .Lpt_st_cp_\@
.Lpt_st_cp_end_\@:
.endm

/* AW_ST_DETAIL refuse: one detail of the row, read from AW_ST_FR_DPTR (AW_ST_FR_DLEN bytes) of the field AW_ST_FR_WHICH, into the slot AW_ST_FR_ND (a third detail is refused).
 * The input is an id and '-' ahead of the value (when the id is a thing number). The value is a thing number, a hash, an integer or text, by its canonical form; any other text is text.
 * A value of more than LEN_MAX bytes is refused. Clobbers every register of the form except %rdi and %rsi. */
.macro AW_ST_DETAIL refuse
    movq AW_ST_FR_ND(%rdi), %rax
    cmpq $AW_ST_TWO, %rax
    jae \refuse
    imulq $AW_ST_DET_BYTES, %rax, %rax
    leaq AW_ST_DET0(%rdi,%rax,1), %rax
    movq %rax, AW_ST_FR_SLOTP(%rdi)
    movq AW_ST_FR_DPTR(%rdi), %r8
    movq AW_ST_FR_DLEN(%rdi), %r9
    movq %r8, AW_ST_FR_VPTR(%rdi)
    movq %r9, AW_ST_FR_VLEN(%rdi)
    movq $0, AW_ST_FR_INP(%rdi)
    movq $0, AW_ST_FR_HASIN(%rdi)
    cmpq $AW_ST_INPUT_MIN, %r9
    jb .Lpt_st_dn_v_\@
    movzbl (%r8), %eax
    cmpl $AW_ST_CH_Z, %eax
    je .Lpt_st_dn_f_\@
    cmpl $AW_ST_CH_T, %eax
    jne .Lpt_st_dn_v_\@
.Lpt_st_dn_f_\@:
    cmpb $AW_ST_CH_DOT, 1(%r8)
    jne .Lpt_st_dn_v_\@
    movq $AW_ST_INPUT_OFF, %rcx
    leaq aw_st_b62(%rip), %r10
.Lpt_st_dn_s_\@:
    cmpq %r9, %rcx
    jae .Lpt_st_dn_v_\@
    movzbl (%r8,%rcx,1), %eax
    movzbl (%r10,%rax,1), %eax
    cmpl $AW_ST_BAD, %eax
    je .Lpt_st_dn_t_\@
    incq %rcx
    jmp .Lpt_st_dn_s_\@
.Lpt_st_dn_t_\@:
    cmpb $AW_CH_JOIN, (%r8,%rcx,1)
    jne .Lpt_st_dn_v_\@
    movq %rcx, AW_ST_FR_SCR(%rdi)
    movq %rcx, %r9
    AW_ST_IDWORD .Lpt_st_dn_v_\@
    movq %rax, AW_ST_FR_INP(%rdi)
    movq $1, AW_ST_FR_HASIN(%rdi)
    movq AW_ST_FR_SCR(%rdi), %rcx
    incq %rcx
    movq AW_ST_FR_DLEN(%rdi), %rdx
    subq %rcx, %rdx
    movq %rdx, AW_ST_FR_VLEN(%rdi)
    movq AW_ST_FR_DPTR(%rdi), %rdx
    addq %rcx, %rdx
    movq %rdx, AW_ST_FR_VPTR(%rdi)
.Lpt_st_dn_v_\@:
    movq AW_ST_FR_VPTR(%rdi), %r8
    movq AW_ST_FR_VLEN(%rdi), %r9
    AW_ST_IDWORD .Lpt_st_dn_nt_\@
    movq AW_ST_FR_SLOTP(%rdi), %rdx
    movl %eax, AW_ST_D_VBUF(%rdx)
    movq $CLS_THING, AW_ST_FR_CLS(%rdi)
    movq $THING_W, AW_ST_FR_VLEN(%rdi)
    jmp .Lpt_st_dn_done_\@
.Lpt_st_dn_nt_\@:
    movq AW_ST_FR_VPTR(%rdi), %r8
    movq AW_ST_FR_VLEN(%rdi), %r9
    AW_ST_TEXT_CHECK %r8, %r9, aw_st_sha, AW_SHA_TEXT_LEN, AW_ST_HASH_HEX, .Lpt_st_dn_nh_\@
    movq AW_ST_FR_SLOTP(%rdi), %r11
    leaq AW_ST_D_VBUF(%r11), %r11
    leaq AW_SHA_TEXT_LEN(%r8), %r9
    AW_ST_HEXDEC %r9, %r11, HASH_W
    movq $CLS_HASH, AW_ST_FR_CLS(%rdi)
    movq $HASH_W, AW_ST_FR_VLEN(%rdi)
    jmp .Lpt_st_dn_done_\@
.Lpt_st_dn_nh_\@:
    movq AW_ST_FR_VPTR(%rdi), %r8
    movq AW_ST_FR_VLEN(%rdi), %r9
    AW_ST_INTVAL .Lpt_st_dn_text_\@
    movq AW_ST_FR_SLOTP(%rdi), %rdx
    movq %rax, AW_ST_D_VBUF(%rdx)
    movq $CLS_NUMBER, AW_ST_FR_CLS(%rdi)
    movq $NUMBER_W, AW_ST_FR_VLEN(%rdi)
    jmp .Lpt_st_dn_done_\@
.Lpt_st_dn_text_\@:
    movq $CLS_TEXT, AW_ST_FR_CLS(%rdi)
.Lpt_st_dn_done_\@:
    cmpq $LEN_MAX, AW_ST_FR_VLEN(%rdi)
    ja \refuse
    movq AW_ST_FR_SLOTP(%rdi), %rdx
    movq AW_ST_FR_WHICH(%rdi), %rax
    movq %rax, AW_ST_D_WHICH(%rdx)
    movq AW_ST_FR_CLS(%rdi), %rax
    cmpq $0, AW_ST_FR_HASIN(%rdi)
    je .Lpt_st_dn_k_\@
    orq $K_INPUT, %rax
.Lpt_st_dn_k_\@:
    movq %rax, AW_ST_D_KIND(%rdx)
    movq AW_ST_FR_VLEN(%rdi), %rax
    movq %rax, AW_ST_D_VLEN(%rdx)
    movq AW_ST_FR_INP(%rdi), %rax
    movq %rax, AW_ST_D_INP(%rdx)
    movq AW_ST_FR_VPTR(%rdi), %rax
    cmpq $CLS_TEXT, AW_ST_FR_CLS(%rdi)
    je .Lpt_st_dn_vp_\@
    leaq AW_ST_D_VBUF(%rdx), %rax
.Lpt_st_dn_vp_\@:
    movq %rax, AW_ST_D_VP(%rdx)
    incq AW_ST_FR_ND(%rdi)
.endm

/* AW_ST_COLUMN which, pst, pln, cw, detok, refuse: one of the five columns of the head. An empty piece ('_') is thing 0. Else the id before the first ':' is the thing number cw;
 * a ':' stands a detail: AW_ST_DETAIL reads it when detok is 1, and the rule's column (detok 0) takes none. */
.macro AW_ST_COLUMN which, pst, pln, cw, detok, refuse
    movq \pst(%rdi), %rax
    leaq (%rsi,%rax,1), %r8
    movq \pln(%rdi), %r9
    cmpq $1, %r9
    jne .Lpt_st_co_full_\@
    cmpb $AW_CH_EMPTY, (%r8)
    jne .Lpt_st_co_full_\@
    movq $0, \cw(%rdi)
    jmp .Lpt_st_co_end_\@
.Lpt_st_co_full_\@:
    xorl %ecx, %ecx
.Lpt_st_co_find_\@:
    cmpq %r9, %rcx
    jae .Lpt_st_co_found_\@
    cmpb $AW_CH_DETAIL, (%r8,%rcx,1)
    je .Lpt_st_co_found_\@
    incq %rcx
    jmp .Lpt_st_co_find_\@
.Lpt_st_co_found_\@:
    movq %rcx, AW_ST_FR_SCR(%rdi)
    movq %rcx, %r9
    AW_ST_IDWORD \refuse
    movq %rax, \cw(%rdi)
    movq AW_ST_FR_SCR(%rdi), %rcx
    movq \pln(%rdi), %rdx
    cmpq %rdx, %rcx
    jae .Lpt_st_co_end_\@
    .if \detok
    leaq 1(%r8,%rcx,1), %rax
    movq %rax, AW_ST_FR_DPTR(%rdi)
    movq %rdx, %rax
    subq %rcx, %rax
    decq %rax
    jz \refuse
    movq %rax, AW_ST_FR_DLEN(%rdi)
    movq $\which, AW_ST_FR_WHICH(%rdi)
    AW_ST_DETAIL \refuse
    .else
    jmp \refuse
    .endif
.Lpt_st_co_end_\@:
.endm

/* AW_ST_ZERO_PIECE: the piece (AW_ST_FR_PIECE, PIECE_SIZE bytes) is zero; %r8 is the piece's address and is kept. */
.macro AW_ST_ZERO_PIECE
    movq AW_ST_FR_PIECE(%rdi), %r8
    xorl %ecx, %ecx
.Lpt_st_zp_\@:
    cmpq $PIECE_SIZE, %rcx
    jae .Lpt_st_zp_end_\@
    movb $0, (%r8,%rcx,1)
    incq %rcx
    jmp .Lpt_st_zp_\@
.Lpt_st_zp_end_\@:
.endm

/* AW_ST_WRITE_COL cw, off: one thing number (four bytes) of the piece at off, from the frame's cw; %r8 is the piece. */
.macro AW_ST_WRITE_COL cw, off
    movq \cw(%rdi), %rax
    movl %eax, \off(%r8)
.endm

/* AW_ST_WRITE_TIME tl, tr, min, nanos: one record time: the whole minutes (four bytes at min) and the nanoseconds of the minute (eight bytes at nanos). */
.macro AW_ST_WRITE_TIME tl, tr, min, nanos
    movq \tl(%rdi), %rax
    movl %eax, \min(%r8)
    movq \tr(%rdi), %rax
    movq %rax, \nanos(%r8)
.endm

/* AW_ST_WRITE_TIME_SWAPPED tl, tr, min, nanos: the planted wrong copy of AW_ST_WRITE_TIME (built with -DPLANT, PLANT_WORD 15): the minutes and the nanoseconds of one time swapped. */
.macro AW_ST_WRITE_TIME_SWAPPED tl, tr, min, nanos
    movq \tr(%rdi), %rax
    movl %eax, \min(%r8)
    movq \tl(%rdi), %rax
    movq %rax, \nanos(%r8)
.endm

/* AW_ST_WRITE_PAYLOAD: a row with a tab has the payload's hash (thirty-two bytes at the payload's place) and the flag FLAG_PAYLOAD. %r8 is the piece and is kept. */
.macro AW_ST_WRITE_PAYLOAD
    movq AW_ST_FR_TABPOS(%rdi), %rcx
    movq AW_ST_FR_LLEN(%rdi), %r9
    cmpq %r9, %rcx
    je .Lpt_st_wp_none_\@
    incq %rcx
    leaq AW_SHA_TEXT_LEN(%rsi,%rcx,1), %r9
    leaq OFF_PAYLOAD(%r8), %r11
    AW_ST_HEXDEC %r9, %r11, HASH_W
    orq $FLAG_PAYLOAD, AW_ST_FR_FLAGS(%rdi)
.Lpt_st_wp_none_\@:
.endm

/* AW_ST_WRITE_CHAIN: a sealed row (twelve pieces) has its chain piece in the chain buffer (AW_ST_FR_CHAIN): the previous hash, then the actor's, the store's and the system's
 * signature, and the flag FLAG_CHAIN. %r8 is the piece and is kept. */
.macro AW_ST_WRITE_CHAIN
    cmpq $AW_ST_PIECES_SEALED, AW_ST_FR_NP(%rdi)
    jne .Lpt_st_wc_none_\@
    orq $FLAG_CHAIN, AW_ST_FR_FLAGS(%rdi)
    movq AW_ST_PST_8(%rdi), %rax
    leaq AW_SHA_TEXT_LEN(%rsi,%rax,1), %r9
    movq AW_ST_FR_CHAIN(%rdi), %r11
    leaq CHAIN_PREVIOUS_HASH(%r11), %r11
    AW_ST_HEXDEC %r9, %r11, HASH_W
    movq AW_ST_PST_9(%rdi), %rax
    leaq AW_SIG_TEXT_LEN(%rsi,%rax,1), %r9
    movq AW_ST_FR_CHAIN(%rdi), %r11
    leaq CHAIN_SIGNATURE_ACTOR(%r11), %r11
    AW_ST_HEXDEC %r9, %r11, SIG_W
    movq AW_ST_PST_10(%rdi), %rax
    leaq AW_SIG_TEXT_LEN(%rsi,%rax,1), %r9
    movq AW_ST_FR_CHAIN(%rdi), %r11
    leaq CHAIN_SIGNATURE_STORE(%r11), %r11
    AW_ST_HEXDEC %r9, %r11, SIG_W
    movq AW_ST_PST_11(%rdi), %rax
    leaq AW_SIG_TEXT_LEN(%rsi,%rax,1), %r9
    movq AW_ST_FR_CHAIN(%rdi), %r11
    leaq CHAIN_SIGNATURE_SYSTEM(%r11), %r11
    AW_ST_HEXDEC %r9, %r11, SIG_W
.Lpt_st_wc_none_\@:
.endm

/* AW_ST_WRITE_MARK: the mark byte is the frame's flags (FLAG_PAYLOAD, FLAG_CHAIN); %r8 is the piece and is kept. */
.macro AW_ST_WRITE_MARK
    movq AW_ST_FR_FLAGS(%rdi), %rax
    movb %al, OFF_MARK(%r8)
.endm

/* AW_ST_WRITE_DETAILS: the row's details, from the slots (AW_ST_DET0, AW_ST_DET1) into the piece's detail place (the first) and the value area from ALEN on (a long value and the second
 * detail's record, in that order, as to_piece lays them). The answer RESULT is the bytes appended; ALEN is the area's new length. %r8 is the piece and is kept. */
.macro AW_ST_WRITE_DETAILS
    movq AW_ST_FR_ALEN(%rdi), %rax
    movq %rax, AW_ST_FR_BASE(%rdi)
    movq $0, AW_ST_FR_PEND(%rdi)
    cmpq $1, AW_ST_FR_ND(%rdi)
    jb .Lpt_st_wd_done_\@
    movq AW_ST_DET0+AW_ST_D_VLEN(%rdi), %rdx
    movq AW_ST_DET0+AW_ST_D_KIND(%rdi), %rax
    cmpq $VALUE_W, %rdx
    jbe .Lpt_st_wd_short_\@
    orq $K_LONG, %rax
.Lpt_st_wd_short_\@:
    movb %al, OFF_DETAIL+DETAIL_KIND(%r8)
    movq AW_ST_DET0+AW_ST_D_WHICH(%rdi), %rax
    movb %al, OFF_DETAIL+DETAIL_WHICH(%r8)
    movq %rdx, %rax
    movw %ax, OFF_DETAIL+DETAIL_LENGTH(%r8)
    movq AW_ST_DET0+AW_ST_D_INP(%rdi), %rax
    movl %eax, OFF_DETAIL+DETAIL_INPUT(%r8)
    movq AW_ST_DET0+AW_ST_D_VP(%rdi), %r9
    cmpq $VALUE_W, %rdx
    ja .Lpt_st_wd_long_\@
    leaq (OFF_DETAIL+DETAIL_VALUE)(%r8), %r10
    AW_ST_COPY %r10, %r9, %rdx
    jmp .Lpt_st_wd_second_\@
.Lpt_st_wd_long_\@:
    movq AW_ST_FR_BASE(%rdi), %rax
    addq AW_ST_FR_PEND(%rdi), %rax
    movl %eax, (OFF_DETAIL+DETAIL_VALUE)(%r8)
    movq AW_ST_FR_AREA(%rdi), %r10
    addq %rax, %r10
    AW_ST_COPY %r10, %r9, %rdx
    addq %rdx, AW_ST_FR_PEND(%rdi)
.Lpt_st_wd_second_\@:
    cmpq $AW_ST_TWO, AW_ST_FR_ND(%rdi)
    jb .Lpt_st_wd_done_\@
    movq AW_ST_FR_BASE(%rdi), %rax
    addq AW_ST_FR_PEND(%rdi), %rax
    movl %eax, OFF_SECOND_DETAIL_PLACE(%r8)
    movq AW_ST_FR_AREA(%rdi), %r10
    addq %rax, %r10
    movq AW_ST_DET1+AW_ST_D_WHICH(%rdi), %rax
    movb %al, AW_D2_WHICH(%r10)
    movq AW_ST_DET1+AW_ST_D_KIND(%rdi), %rax
    movb %al, AW_D2_KIND(%r10)
    movq AW_ST_DET1+AW_ST_D_VLEN(%rdi), %rdx
    movq %rdx, %rax
    movw %ax, AW_D2_LENGTH(%r10)
    movq AW_ST_DET1+AW_ST_D_INP(%rdi), %rax
    movl %eax, AW_D2_INPUT(%r10)
    movq AW_ST_DET1+AW_ST_D_VP(%rdi), %r9
    leaq AW_D2_VALUE(%r10), %r10
    AW_ST_COPY %r10, %r9, %rdx
    addq $AW_D2_VALUE, AW_ST_FR_PEND(%rdi)
    addq %rdx, AW_ST_FR_PEND(%rdi)
.Lpt_st_wd_done_\@:
    movq AW_ST_FR_PEND(%rdi), %rax
    movq %rax, AW_ST_FR_RESULT(%rdi)
    addq AW_ST_FR_BASE(%rdi), %rax
    movq %rax, AW_ST_FR_ALEN(%rdi)
.endm

/* AW_ST_REFUSE: the answer is AW_REFUSED. */
.macro AW_ST_REFUSE
    movl $AW_REFUSED, %eax
    movq %rax, AW_ST_FR_RESULT(%rdi)
.endm
