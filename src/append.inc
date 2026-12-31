/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE APPEND (build 2, part C): the macros of aw_append (append.S), which lays the rows of one
 * allowed act as pieces at the record's next lines, each row as its fixed piece (fixed_piece.inc, part B's form) and its written text by part A's half (piece_text.S, aw_piece_text_piece).
 * The thing numbers come in as numbers (the core reads no name): a thing the act itself births is told as NEW(i), 'the thing born by the act's row i', and it is filled with the number of row i's
 * line, which is the first line of the write plus i (design/93 I3). A told number that names no laid thing is refused by name; a refused write lays nothing.
 * Read by cpp (append.S includes it), then by the assembler. Every number of a macro body is 0 or 1 or a name in this file, fixed_piece.inc or codec.inc.
 * NON-GOAL: no offensive capability. */

/* THE FRAME of aw_append (one writable frame; %rbx holds its address for the whole form, %r12 the row, %r13 the row's piece, %r14 the row's input record; %r12 to %r15 and %rbx are kept by the
 * part A form and saved and restored by aw_append at entry and exit). The caller fills the fields marked in; the form writes RESULT (the count of rows laid, or AW_REFUSED), WHY and WHICH. */
.set AW_AP_FR_RECORD, 0         /* in: the record's pieces: the piece of line L is at RECORD + (L - 1) * PIECE_SIZE */
.set AW_AP_FR_CAP, 8            /* in: the last line the layout holds (the lines 1 to CAP) */
.set AW_AP_FR_NEXT, 16          /* in/out: the next line (the first line of the write); moved by the count of rows when the write is laid */
.set AW_AP_FR_AREA, 24          /* in: the value area's address; a place is an offset from it */
.set AW_AP_FR_ALEN, 32          /* in/out: the value area's length in bytes; moved to the staged end when the write is laid */
.set AW_AP_FR_AREACAP, 40       /* in: the value area's capacity in bytes */
.set AW_AP_FR_NROWS, 48         /* in: the count of rows of the write */
.set AW_AP_FR_ROWS, 56          /* in: the rows' input records, AW_AP_RI_BYTES each */
.set AW_AP_FR_POOL, 64          /* in: the bytes of the payloads and of the text values */
.set AW_AP_FR_POOLLEN, 72       /* in: the pool's length in bytes */
.set AW_AP_FR_OUT, 80           /* in: the output buffer of the written texts */
.set AW_AP_FR_OCAP, 88          /* in: the output buffer's capacity in bytes */
.set AW_AP_FR_TLENS, 96         /* in: an array of AW_AP_FR_NROWS qwords; out: the length of each row's written text */
.set AW_AP_FR_WHY, 104          /* out: the refusal's number (AW_AP_WHY_*), 0 when the write is laid */
.set AW_AP_FR_WHICH, 112        /* out: the row that refused */
.set AW_AP_FR_RESULT, 120       /* out: the count of rows laid, or AW_REFUSED */
.set AW_AP_FR_CUR, 128          /* scratch: the value area's staged end */
.set AW_AP_FR_OLEN, 136         /* scratch: the output bytes written so far */
.set AW_AP_FR_STAGED, 144       /* scratch: the count of pieces staged so far (a refused write gives these back) */
.set AW_AP_FR_DW, 152           /* scratch: the detail's WHICH */
.set AW_AP_FR_DC, 160           /* scratch: the detail's class (CLS_*) */
.set AW_AP_FR_DK, 168           /* scratch: the detail's kind byte (class, and K_INPUT when an input is named) */
.set AW_AP_FR_DI, 176           /* scratch: the detail's input word (0 when none) */
.set AW_AP_FR_DVP, 184          /* scratch: the address of the detail's value bytes */
.set AW_AP_FR_DVL, 192          /* scratch: the detail's value length in bytes */
.set AW_AP_FR_DVB, 200          /* scratch: one qword for a word or a number value */
.set AW_AP_FR_PT, 208           /* the text's frame of part A (aw_piece_text_piece): AW_PT_FR_BYTES bytes, from this offset */
.set AW_AP_FR_BYTES, AW_AP_FR_PT + AW_PT_FR_BYTES

/* THE INPUT RECORD OF ONE ROW (AW_AP_RI_BYTES bytes). A told word is a thing number as the piece holds it (the family in bit 31, the birth number in bits 0 to 30; 0 is no thing),
 * or NEW(i): bit AW_AP_NEW_INDEX set, bits 0 to 15 the row i of this write, bit 31 the family of the new thing. */
.set AW_AP_RI_ACTOR, 0          /* told word: the actor (required) */
.set AW_AP_RI_ACTION, 8         /* told word: the action (required) */
.set AW_AP_RI_OBJECT, 16        /* told word: the object (0: none) */
.set AW_AP_RI_TARGET, 24        /* told word: the target (0: none) */
.set AW_AP_RI_RULE, 32          /* told word: the rule cited (0: none) */
.set AW_AP_RI_TMIN0, 40         /* the whole minutes of the record time */
.set AW_AP_RI_TMIN1, 48         /* the whole minutes of the submission time */
.set AW_AP_RI_TMIN2, 56         /* the whole minutes of the occurrence time */
.set AW_AP_RI_TNAN0, 64         /* the nanoseconds of the minute of the record time */
.set AW_AP_RI_TNAN1, 72         /* the nanoseconds of the minute of the submission time */
.set AW_AP_RI_TNAN2, 80         /* the nanoseconds of the minute of the occurrence time */
.set AW_AP_RI_PAYFLAG, 88       /* 1 when the row carries a payload (a content's hash), else 0 */
.set AW_AP_RI_PAYOFF, 96        /* the payload's offset in the pool (32 bytes) */
.set AW_AP_RI_ND, 104           /* the count of details: 0, 1 or 2 */
.set AW_AP_RI_D1, 112           /* the first detail (AW_AP_D_BYTES bytes) */
.set AW_AP_RI_D2, 160           /* the second detail (AW_AP_D_BYTES bytes) */
.set AW_AP_RI_BYTES, 208

/* THE FIELDS OF ONE DETAIL (at AW_AP_RI_D1 or AW_AP_RI_D2) */
.set AW_AP_D_WHICH, 0           /* the column the detail stands on: WHICH_ACTOR to WHICH_TARGET */
.set AW_AP_D_CLS, 8             /* the value's class: CLS_TEXT, CLS_THING, CLS_HASH or CLS_NUMBER */
.set AW_AP_D_INP, 16            /* told word of the input (0: none) */
.set AW_AP_D_VLEN, 24           /* text: the value's length in bytes */
.set AW_AP_D_VVAL, 32           /* thing: the told word of the value; number: the signed value */
.set AW_AP_D_VPOOL, 40          /* hash and text: the value's offset in the pool */
.set AW_AP_D_BYTES, 48

/* THE TOLD WORD AND THE COUNTS */
.set AW_AP_NEW_INDEX, 63        /* bit 63 of a told word: NEW(i) */
.set AW_AP_ROW_MASK, 0xffff     /* bits 0 to 15 of NEW(i): the row i */
.set AW_AP_MAX_ROWS, 0x10000    /* the most rows of one write (the row mask's range) */
.set AW_AP_MAX_DETAILS, 2       /* the most details of one row: the piece has two places */
.set AW_AP_WORD_BITS, 32        /* the bits of a thing word in a told word */
.set AW_AP_WHICH_SPAN, WHICH_TARGET - WHICH_ACTOR
.set AW_AP_QSHIFT, 3            /* a qword is eight bytes: the shift of an index */
.set AW_AP_TEXT_RUN, 1          /* the pass that writes the texts follows the pass that writes the pieces */

/* THE REFUSALS (AW_AP_FR_WHY). Each one is named from the oracle's own refusal where it has one (tools/refound/line_form.py, fixed_piece.py) and in the words of the oracle otherwise. */
.set AW_AP_WHY_NONE, 0
.set AW_AP_WHY_LAYOUT, 1        /* the write's last line passes the last line the layout holds (no oracle name: named layout-holds-no-more) */
.set AW_AP_WHY_UNBORN, 2        /* a told number names no laid thing and is no NEW (oracle UNBORN_NAME: unborn-name) */
.set AW_AP_WHY_NEW, 3           /* NEW(i): row i is no birth row of this write (named new-without-birth-row) */
.set AW_AP_WHY_REQUIRED, 4      /* the actor or the action is empty (oracle REQUIRED_EMPTY: required-piece-empty) */
.set AW_AP_WHY_WHICH, 5         /* a detail stands on no column of WHICH (oracle detail-in-rule: the rule takes no detail) */
.set AW_AP_WHY_KIND, 6          /* the value's class is no class of the form (oracle bad-kind) */
.set AW_AP_WHY_LENGTH, 7        /* a value longer than the length place (oracle detail-longer-than-length-place) */
.set AW_AP_WHY_THIRD, 8         /* a third detail (oracle third-detail) */
.set AW_AP_WHY_TIME_MIN, 9      /* the minutes of a time over 32 bits (oracle time-minutes-over-32-bits) */
.set AW_AP_WHY_TIME_NAN, 10     /* the nanoseconds of a time over a minute (oracle time-nanoseconds-over-a-minute) */
.set AW_AP_WHY_WORD, 11         /* a thing word over 32 bits, the number 0 in a place, or a value that is no thing (oracle thing-number-over-width, bad-thing-number) */
.set AW_AP_WHY_TEXT, 12         /* part A refused the row's text (oracle from_piece refusal) */
.set AW_AP_WHY_AREA, 13         /* the value area has no room (a fault: named area-full) */
.set AW_AP_WHY_OUT, 14          /* the output buffer has no room (a fault: named out-full) */
.set AW_AP_WHY_FRAME, 15        /* the frame holds a count, a line or a capacity out of range (a fault: named frame-out-of-range) */
.set AW_AP_WHY_POOL, 16         /* a pool offset is outside the pool (a fault: named pool-out-of-range) */

/* ------------------------------------------------------------------------------------------------ the frame and the row */

/* AW_AP_FRAME refuse: the counts, the lines and the capacity are in range; the write fits the layout (its last line is NEXT + NROWS - 1, and NEXT + NROWS is at most CAP + 1). */
.macro AW_AP_FRAME refuse
    movq AW_AP_FR_NROWS(%rbx), %rax
    cmpq $AW_AP_MAX_ROWS, %rax
    ja .Lap_fframe_\@
    movq AW_AP_FR_NEXT(%rbx), %rax
    testq %rax, %rax
    jz .Lap_fframe_\@
    movq AW_AP_FR_CAP(%rbx), %rcx
    cmpq $NUM_MASK, %rcx
    ja .Lap_fframe_\@
    addq AW_AP_FR_NROWS(%rbx), %rax
    incq %rcx
    cmpq %rcx, %rax
    ja .Lap_flayout_\@
    jmp .Lap_fok_\@
.Lap_fframe_\@:
    movq $AW_AP_WHY_FRAME, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_flayout_\@:
    movq $AW_AP_WHY_LAYOUT, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_fok_\@:
.endm

/* AW_AP_ROW_SETUP: %r13 is the piece of the row %r12 (line NEXT + %r12), %r14 its input record; the piece is cleared; the row is counted as staged. */
.macro AW_AP_ROW_SETUP
    movq AW_AP_FR_NEXT(%rbx), %r13
    addq %r12, %r13
    decq %r13
    imulq $PIECE_SIZE, %r13, %r13
    addq AW_AP_FR_RECORD(%rbx), %r13
    movq %r12, %r14
    imulq $AW_AP_RI_BYTES, %r14, %r14
    addq AW_AP_FR_ROWS(%rbx), %r14
    movq %r12, %rax
    incq %rax
    movq %rax, AW_AP_FR_STAGED(%rbx)
    movq %r13, %rdi
    movl $PIECE_SIZE, %ecx
    xorl %eax, %eax
    rep stosb
.endm

/* AW_AP_TOLD tfield, refuse: the told word at (%r14 + tfield) as a piece word, into %rax (zero-extended). A NEW(i) gives the number of row i's line: the first line of the write plus i,
 * and its family bit; it is refused when row i is no birth row of this write (its object is not the same NEW(i)). A thing word is laid when its number is a line before the next line
 * and the piece of that line is born with that same word (its object is its own number). Clobbers %rcx, %rdx, %r8, flags. */
.macro AW_AP_TOLD tfield, refuse
    movq \tfield(%r14), %rax
    btq $AW_AP_NEW_INDEX, %rax
    jnc .Lap_num_\@
    movq %rax, %rcx
    andq $AW_AP_ROW_MASK, %rcx
    cmpq AW_AP_FR_NROWS(%rbx), %rcx
    jae .Lap_newfail_\@
    movq %rcx, %rdx
    imulq $AW_AP_RI_BYTES, %rdx, %rdx
    addq AW_AP_FR_ROWS(%rbx), %rdx
    movq AW_AP_RI_OBJECT(%rdx), %r8
    cmpq %rax, %r8
    jne .Lap_newfail_\@
    movq AW_AP_FR_NEXT(%rbx), %rdx
    addq %rcx, %rdx
#if defined(PLANT)
    addq $1, %rdx
#endif
    movq %rax, %r8
    shrq $AW_FAMILY_SHIFT, %r8
    andq $1, %r8
    shlq $AW_FAMILY_SHIFT, %r8
    orq %r8, %rdx
    movq %rdx, %rax
    jmp .Lap_toldok_\@
.Lap_newfail_\@:
    movq $AW_AP_WHY_NEW, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_num_\@:
    movq %rax, %rdx
    shrq $AW_AP_WORD_BITS, %rdx
    jnz .Lap_wordfail_\@
    testl %eax, %eax
    jz .Lap_toldok_\@
    movl %eax, %ecx
    andl $NUM_MASK, %ecx
    jz .Lap_wordfail_\@
    cmpq AW_AP_FR_NEXT(%rbx), %rcx
    jae .Lap_unborn_\@
    decq %rcx
    imulq $PIECE_SIZE, %rcx, %rcx
    addq AW_AP_FR_RECORD(%rbx), %rcx
    cmpl %eax, OFF_OBJECT(%rcx)
    jne .Lap_unborn_\@
    jmp .Lap_toldok_\@
.Lap_wordfail_\@:
    movq $AW_AP_WHY_WORD, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_unborn_\@:
    movq $AW_AP_WHY_UNBORN, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_toldok_\@:
.endm

/* AW_AP_COL_OPT tfield, pofs, refuse: a column that may be empty; its word goes to the piece at pofs. */
.macro AW_AP_COL_OPT tfield, pofs, refuse
    AW_AP_TOLD \tfield, \refuse
    movl %eax, \pofs(%r13)
.endm

/* AW_AP_COL_REQ tfield, pofs, refuse: a column that is never empty (the actor, the action). */
.macro AW_AP_COL_REQ tfield, pofs, refuse
    AW_AP_TOLD \tfield, \refuse
    testl %eax, %eax
    jz .Lap_req_\@
    movl %eax, \pofs(%r13)
    jmp .Lap_reqok_\@
.Lap_req_\@:
    movq $AW_AP_WHY_REQUIRED, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_reqok_\@:
.endm

/* AW_AP_TIME tmin, tnan, omin, onan, refuse: one time of the row: the minutes (32 bits) and the nanoseconds of the minute (at most AW_NANOS_MAX). */
.macro AW_AP_TIME tmin, tnan, omin, onan, refuse
    movq \tmin(%r14), %rax
    movq %rax, %rdx
    shrq $AW_AP_WORD_BITS, %rdx
    jnz .Lap_tmin_\@
    movl %eax, \omin(%r13)
    jmp .Lap_tminok_\@
.Lap_tmin_\@:
    movq $AW_AP_WHY_TIME_MIN, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_tminok_\@:
    movq \tnan(%r14), %rax
    movabsq $AW_NANOS_MAX, %rdx
    cmpq %rdx, %rax
    ja .Lap_tnan_\@
    movq %rax, \onan(%r13)
    jmp .Lap_tnanok_\@
.Lap_tnan_\@:
    movq $AW_AP_WHY_TIME_NAN, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_tnanok_\@:
.endm

/* AW_AP_PAYLOAD refuse: a row with a payload (a content's hash, 32 bytes from the pool) sets the payload's flag in the mark and its bytes in the piece. */
.macro AW_AP_PAYLOAD refuse
    cmpq $0, AW_AP_RI_PAYFLAG(%r14)
    je .Lap_nopay_\@
    movq AW_AP_RI_PAYOFF(%r14), %rax
    leaq HASH_W(%rax), %rdx
    cmpq AW_AP_FR_POOLLEN(%rbx), %rdx
    ja .Lap_paypool_\@
    movq AW_AP_FR_POOL(%rbx), %rsi
    addq %rax, %rsi
    leaq OFF_PAYLOAD(%r13), %rdi
    movl $HASH_W, %ecx
    rep movsb
    movb $FLAG_PAYLOAD, OFF_MARK(%r13)
    jmp .Lap_nopay_\@
.Lap_paypool_\@:
    movq $AW_AP_WHY_POOL, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_nopay_\@:
.endm

/* AW_AP_DETAIL dbase, is_first, refuse: one detail of the row. The first detail (is_first 1) is written into the piece's detail place, its value over VALUE_W bytes into the value area
 * (the place is then the area's offset, and the kind takes K_LONG); the second detail (is_first 0) is written whole into the value area, its place in the piece's second detail place.
 * The area is staged from AW_AP_FR_CUR; it moves to the record only when the write is laid. */
.macro AW_AP_DETAIL dbase, is_first, refuse
    movq \dbase+AW_AP_D_WHICH(%r14), %rax
    leaq -WHICH_ACTOR(%rax), %rdx
    cmpq $AW_AP_WHICH_SPAN, %rdx
    ja .Lap_dwhich_\@
    movq %rax, AW_AP_FR_DW(%rbx)
    movq \dbase+AW_AP_D_CLS(%r14), %rax
    cmpq $CLS_NUMBER, %rax
    ja .Lap_dkind_\@
    movq %rax, AW_AP_FR_DC(%rbx)
    movq %rax, AW_AP_FR_DK(%rbx)
    AW_AP_TOLD \dbase+AW_AP_D_INP, \refuse
    movq %rax, AW_AP_FR_DI(%rbx)
    testq %rax, %rax
    jz .Lap_dnoin_\@
    orq $K_INPUT, AW_AP_FR_DK(%rbx)
.Lap_dnoin_\@:
    movq AW_AP_FR_DC(%rbx), %rax
    cmpq $CLS_THING, %rax
    je .Lap_dthing_\@
    cmpq $CLS_HASH, %rax
    je .Lap_dhash_\@
    cmpq $CLS_NUMBER, %rax
    je .Lap_dnum_\@
    movq \dbase+AW_AP_D_VLEN(%r14), %rcx
    cmpq $LEN_MAX, %rcx
    ja .Lap_dlen_\@
    movq \dbase+AW_AP_D_VPOOL(%r14), %rax
    leaq (%rax,%rcx,1), %rdx
    cmpq AW_AP_FR_POOLLEN(%rbx), %rdx
    ja .Lap_dpool_\@
    movq AW_AP_FR_POOL(%rbx), %rdx
    addq %rax, %rdx
    movq %rdx, AW_AP_FR_DVP(%rbx)
    movq %rcx, AW_AP_FR_DVL(%rbx)
    jmp .Lap_dval_\@
.Lap_dhash_\@:
    movq \dbase+AW_AP_D_VPOOL(%r14), %rax
    leaq HASH_W(%rax), %rdx
    cmpq AW_AP_FR_POOLLEN(%rbx), %rdx
    ja .Lap_dpool_\@
    movq AW_AP_FR_POOL(%rbx), %rdx
    addq %rax, %rdx
    movq %rdx, AW_AP_FR_DVP(%rbx)
    movq $HASH_W, AW_AP_FR_DVL(%rbx)
    jmp .Lap_dval_\@
.Lap_dnum_\@:
    movq \dbase+AW_AP_D_VVAL(%r14), %rax
    movq %rax, AW_AP_FR_DVB(%rbx)
    leaq AW_AP_FR_DVB(%rbx), %rdx
    movq %rdx, AW_AP_FR_DVP(%rbx)
    movq $NUMBER_W, AW_AP_FR_DVL(%rbx)
    jmp .Lap_dval_\@
.Lap_dthing_\@:
    AW_AP_TOLD \dbase+AW_AP_D_VVAL, \refuse
    testq %rax, %rax
    jz .Lap_dword_\@
    movq %rax, AW_AP_FR_DVB(%rbx)
    leaq AW_AP_FR_DVB(%rbx), %rdx
    movq %rdx, AW_AP_FR_DVP(%rbx)
    movq $THING_W, AW_AP_FR_DVL(%rbx)
.Lap_dval_\@:
    movq AW_AP_FR_CUR(%rbx), %rax
    addq AW_AP_FR_DVL(%rbx), %rax
    addq $AW_D2_VALUE, %rax
    cmpq AW_AP_FR_AREACAP(%rbx), %rax
    ja .Lap_darea_\@
.if \is_first
    leaq OFF_DETAIL(%r13), %rdi
    movq AW_AP_FR_DW(%rbx), %rax
    movb %al, DETAIL_WHICH(%rdi)
    movq AW_AP_FR_DVL(%rbx), %rcx
    movq AW_AP_FR_DK(%rbx), %rax
    cmpq $VALUE_W, %rcx
    jbe .Lap_dshort_\@
    orq $K_LONG, %rax
.Lap_dshort_\@:
    movb %al, DETAIL_KIND(%rdi)
    movw %cx, DETAIL_LENGTH(%rdi)
    movq AW_AP_FR_DI(%rbx), %rax
    movl %eax, DETAIL_INPUT(%rdi)
    movq AW_AP_FR_DVL(%rbx), %rcx
    cmpq $VALUE_W, %rcx
    ja .Lap_dlong_\@
    leaq DETAIL_VALUE(%rdi), %rdi
    movq AW_AP_FR_DVP(%rbx), %rsi
    rep movsb
    jmp .Lap_dend_\@
.Lap_dlong_\@:
    movq AW_AP_FR_CUR(%rbx), %rax
    movl %eax, DETAIL_VALUE(%rdi)
    movq AW_AP_FR_AREA(%rbx), %rdi
    addq AW_AP_FR_CUR(%rbx), %rdi
    movq AW_AP_FR_DVP(%rbx), %rsi
    rep movsb
    movq AW_AP_FR_DVL(%rbx), %rax
    addq %rax, AW_AP_FR_CUR(%rbx)
    jmp .Lap_dend_\@
.else
    movq AW_AP_FR_CUR(%rbx), %rax
    movl %eax, OFF_SECOND_DETAIL_PLACE(%r13)
    movq AW_AP_FR_AREA(%rbx), %rdi
    addq AW_AP_FR_CUR(%rbx), %rdi
    movq AW_AP_FR_DW(%rbx), %rax
    movb %al, AW_D2_WHICH(%rdi)
    movq AW_AP_FR_DK(%rbx), %rax
    movb %al, AW_D2_KIND(%rdi)
    movq AW_AP_FR_DVL(%rbx), %rcx
    movw %cx, AW_D2_LENGTH(%rdi)
    movq AW_AP_FR_DI(%rbx), %rax
    movl %eax, AW_D2_INPUT(%rdi)
    leaq AW_D2_VALUE(%rdi), %rdi
    movq AW_AP_FR_DVP(%rbx), %rsi
    rep movsb
    movq AW_AP_FR_DVL(%rbx), %rax
    addq $AW_D2_VALUE, %rax
    addq %rax, AW_AP_FR_CUR(%rbx)
.endif
    jmp .Lap_dend_\@
.Lap_dwhich_\@:
    movq $AW_AP_WHY_WHICH, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_dkind_\@:
    movq $AW_AP_WHY_KIND, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_dlen_\@:
    movq $AW_AP_WHY_LENGTH, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_dpool_\@:
    movq $AW_AP_WHY_POOL, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_dword_\@:
    movq $AW_AP_WHY_WORD, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_darea_\@:
    movq $AW_AP_WHY_AREA, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_dend_\@:
.endm

/* AW_AP_DETAILS refuse: the row's count of details (at most two), then each detail in its order. */
.macro AW_AP_DETAILS refuse
    movq AW_AP_RI_ND(%r14), %rax
    cmpq $AW_AP_MAX_DETAILS, %rax
    ja .Lap_third_\@
    testq %rax, %rax
    jz .Lap_nodet1_\@
    AW_AP_DETAIL AW_AP_RI_D1, 1, \refuse
.Lap_nodet1_\@:
    cmpq $AW_AP_MAX_DETAILS, AW_AP_RI_ND(%r14)
    jb .Lap_nodet2_\@
    AW_AP_DETAIL AW_AP_RI_D2, 0, \refuse
.Lap_nodet2_\@:
    jmp .Lap_detok_\@
.Lap_third_\@:
    movq $AW_AP_WHY_THIRD, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_detok_\@:
.endm

/* AW_AP_ROW_FIELDS refuse: every field of the row %r12 into its piece (columns, times, payload, details). */
.macro AW_AP_ROW_FIELDS refuse
    AW_AP_COL_REQ AW_AP_RI_ACTOR, OFF_ACTOR, \refuse
    AW_AP_COL_REQ AW_AP_RI_ACTION, OFF_ACTION, \refuse
    AW_AP_COL_OPT AW_AP_RI_OBJECT, OFF_OBJECT, \refuse
    AW_AP_COL_OPT AW_AP_RI_TARGET, OFF_TARGET, \refuse
    AW_AP_COL_OPT AW_AP_RI_RULE, OFF_RULE, \refuse
    AW_AP_TIME AW_AP_RI_TMIN0, AW_AP_RI_TNAN0, OFF_TIME_RECORD_MINUTES, OFF_TIME_RECORD_NANOS, \refuse
    AW_AP_TIME AW_AP_RI_TMIN1, AW_AP_RI_TNAN1, OFF_TIME_SUBMISSION_MINUTES, OFF_TIME_SUBMISSION_NANOS, \refuse
    AW_AP_TIME AW_AP_RI_TMIN2, AW_AP_RI_TNAN2, OFF_TIME_OCCURRENCE_MINUTES, OFF_TIME_OCCURRENCE_NANOS, \refuse
    AW_AP_PAYLOAD \refuse
    AW_AP_DETAILS \refuse
.endm

/* AW_AP_TEXT refuse: part A's half writes the text of the row %r12 from its piece, into the output after the texts so far; its length goes to TLENS. */
.macro AW_AP_TEXT refuse
    movq AW_AP_FR_OLEN(%rbx), %rax
    cmpq AW_AP_FR_OCAP(%rbx), %rax
    ja .Lap_tout_\@
    movq AW_AP_FR_NEXT(%rbx), %rax
    addq %r12, %rax
    decq %rax
    imulq $PIECE_SIZE, %rax, %rax
    addq AW_AP_FR_RECORD(%rbx), %rax
    leaq AW_AP_FR_PT(%rbx), %rdi
    movq %rax, AW_PT_FR_PIECE(%rdi)
    movq $PIECE_SIZE, AW_PT_FR_PLEN(%rdi)
    movq $0, AW_PT_FR_CHAIN(%rdi)
    movq AW_AP_FR_AREA(%rbx), %rax
    movq %rax, AW_PT_FR_AREA(%rdi)
    movq AW_AP_FR_CUR(%rbx), %rax
    movq %rax, AW_PT_FR_ALEN(%rdi)
    movq AW_AP_FR_OUT(%rbx), %rax
    addq AW_AP_FR_OLEN(%rbx), %rax
    movq %rax, AW_PT_FR_OUT(%rdi)
    movq AW_AP_FR_OCAP(%rbx), %rax
    subq AW_AP_FR_OLEN(%rbx), %rax
    movq %rax, AW_PT_FR_OCAP(%rdi)
    call aw_piece_text_piece
    movq AW_AP_FR_PT + AW_PT_FR_RESULT(%rbx), %rax
    movl $AW_REFUSED, %edx
    cmpq %rdx, %rax
    je .Lap_ttext_\@
    movq %r12, %rcx
    shlq $AW_AP_QSHIFT, %rcx
    addq AW_AP_FR_TLENS(%rbx), %rcx
    movq %rax, (%rcx)
    addq %rax, AW_AP_FR_OLEN(%rbx)
    jmp .Lap_tok_\@
.Lap_tout_\@:
    movq $AW_AP_WHY_OUT, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_ttext_\@:
    movq $AW_AP_WHY_TEXT, AW_AP_FR_WHY(%rbx)
    jmp \refuse
.Lap_tok_\@:
.endm

/* AW_AP_UNDO: a refused write gives back what it staged: the pieces it cleared and wrote beyond the next line, and the value area beyond its length. */
.macro AW_AP_UNDO
    movq $0, %r15
.Lap_undo_\@:
    cmpq AW_AP_FR_STAGED(%rbx), %r15
    jae .Lap_undoarea_\@
    movq AW_AP_FR_NEXT(%rbx), %rdi
    addq %r15, %rdi
    decq %rdi
    imulq $PIECE_SIZE, %rdi, %rdi
    addq AW_AP_FR_RECORD(%rbx), %rdi
    movl $PIECE_SIZE, %ecx
    xorl %eax, %eax
    rep stosb
    incq %r15
    jmp .Lap_undo_\@
.Lap_undoarea_\@:
    movq AW_AP_FR_CUR(%rbx), %rcx
    subq AW_AP_FR_ALEN(%rbx), %rcx
    jbe .Lap_undodone_\@
    movq AW_AP_FR_AREA(%rbx), %rdi
    addq AW_AP_FR_ALEN(%rbx), %rdi
    xorl %eax, %eax
    rep stosb
.Lap_undodone_\@:
.endm
