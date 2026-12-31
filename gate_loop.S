/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE GATE's LOOP, FIRST PART (build 1, part LOOP-1; the plan list's marked addendum 3: one library, the loop with words 1 to 5 inline and the other called words as pieces; design/95 G9): the rules in force in their order,
 * each rule's scope at its in-force row, and the point in the region. The question is the last half of tools/constitution/loop.py decide (line 2383, from `point = ` to its end), with region_holds (line 2345) and the parts of verdict_line (line 2431): for each rule of the decider's order (record.rules, line 520), in force at the act's
 * line or skipped (Record.in_force, line 1735, by part K's reader), its scope at its in-force row (Record.scope_at and scope_of, lines 1699 and 1730), each axis of the act's point read by the reader of membership (reader_member.S) or, on a situation axis whose class follows the succession acts (C20), by chain_stands (line 840); then each
 * situation axis of the scope that the point lacks, by chain_stands; the first rule whose answers are all IN is ALLOWED and cited, else the act is REFUSED citing L4 (LAW_DEFAULT, line 50). GNU as through gcc, AT&T syntax, x86_64. The piece keeps no state and decides no law (design/84 I1, I6). NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_gate_rules(const uint32_t *views, const uint32_t *vindex, const unsigned char *pieces, uint32_t *ask, uint32_t *scratch, uint32_t *out)
 *     views    the views V11 of the axes, one after the other (reader_member.S: the header MB_V_*, then the tables), laid by the asker; vindex: the count of views, then for each its place in `views` (in words) and the axis's number (the member kind's VINDEX). THE INDEX IS THE VIEWS: the tables that are
 *              the same on every axis (SCOPES, GIVES, the table of class forms) are read from the FIRST view; the membership of an axis is read from the view of that axis.
 *     pieces   the rows as fixed pieces (fixed_piece.inc: row k at (k - 1) x PIECE_SIZE), read by part K's reader (aw_in_force_piece) for each rule.
 *     ask      THE ASK, words: the member ask (MB_A_WORDS = 30 words: x and the class, which this piece writes for each question; the branch, 0; the line `at`; the act's own links and births, laid by the asker, as reader_member.S takes them), then GT_A_*: NROWS, CUT (0: none), L4 (the number of LAW_DEFAULT),
 *              NRULES and O_RULES (the rules in the decider's order: the view V9, laid by the asker, in words from the ask), NPOINT and O_POINT (the act's point, in the decider's order: (axis, value) pairs), NSITAX and O_SITAX (the numbers of the situation axes: the prefix of the decider's SITUATION is a text, the core reads numbers),
 *              O_NUMS (the numbers handed to aw_in_force_piece), OUTCAP (the capacity of `out`, in words). The ask is WORKING SPACE: this piece writes x, the class and the branch of its member ask.
 *     scratch  MB_V_CAP numbers of the largest view (the chain of reader_member.S)
 *     out      THE ANSWER, words: GT_R_VERDICT (GT_ALLOW or GT_REFUSE), GT_R_CITE (the rule's number, or the number of L4), GT_R_NENT (the entries below), GT_R_WORDS (the words used, the four above included); then ONE ENTRY for each rule visited, in the decider's order, up to the first that holds:
 *              a rule that is not in force at the line: (the rule, GT_SKIP); else (the rule, the count of answers, then the answers as (the axis, 1 for IN or 0 for OUT) pairs, in the decider's order: the point's axes, then the situation axes of the scope that the point lacks, in the scope's order).
 *   -> GT_OK (0) with `out` laid; GT_E_NOVIEW (no views, or a point axis has no view: out[2] the axis), GT_E_FORMS (no table of class forms in the first view, or a slot of the figure C20 with fewer parts than its form), GT_E_MEMBER (the reader of membership answers neither MEMBER nor NOT: out[1] its answer, out[2] the axis, out[3] the rule),
 *      GT_E_OVER (`out` is too small for the next rule, or a rule's scope names more than GT_SCOPE_MAX axes); on an error out[0] is 0 and out[1] to out[3] name it (the answer, the axis, the rule). The cite and the list read are numbers; the text of 'detail' is the asker's (the plan list's marked addendum 11, Q3).
 * THE READING (loop.py decide, lines 2408 to 2428; the decider's keying governs where this text differs):
 *   the scope of a rule at its in-force row (scope_of): the latest scope row of each axis at or before that row (the table SCOPES of the view: (line, rule, axis, class), by rule then line), the axes in the order of each axis's FIRST such row (a later row of an axis changes its class and not its place). THIS IS THE ONE READING OF THE SCOPE, named in
 *   the close: part M2B's table, and not part O's reader.
 *   the answer of a point axis: its class in the scope; none: a situation axis is not read, an act axis answers OUT; a situation axis whose class is of the form C20 (the slot of the table of class forms, the figure C20): chain_stands, the standing value of the class's dimension exists at the line (the class's own start, the where-dimension that must stand ONE), read by reader_member.S's own C20 branch, ONE reading, called here (aw_standing_piece: the marked addendum 1 of part LOOP-2; the first sitting of this part read it again here, gt_stand, gt_standing and gt_start_of, now dropped); any other class: aw_member_piece. A situation axis of the scope that the point does not carry: chain_stands (a class that is no class of the form C20: not standing).
 *   the verdict: every answer IN (region_holds: no answer at all holds). The numbers are compared by the numbers of the views, whole (the class of the scope and the axis are the numbers of SCOPES and of the point); the standing value and the start are compared by birth number (NUM_MASK).
 * THE PLANTS (-DPLANT=n, the proof's check that a comparison can fail): 1 the rules read in the order of their numbers; 2 a scope row after the in-force row read; 3 a situation axis that the scope does not name read as OUT; 4 the second rule that holds cited; 5 the axis of a later scope row takes the place of its last row;
 *   6 an act axis that the scope does not name not read; 7 a situation axis of the scope that the point lacks not read; 8 a rule not in force read (every rule in force, with all its scope rows).
 * REGISTERS | in: %rdi views, %rsi vindex, %rdx pieces, %rcx ask, %r8 scratch, %r9 out | used: %r12 views, %r13 ask, %r14 out, %r15 pieces, %ebx the rule step, %rbp the frame (GF_*), caller-saved scratch | saved and restored: %rbx %rbp %r12 to %r15 | out: %eax
 * The local functions (gt_lb, gt_view_of, gt_in_list, gt_sit, gt_inpoint, gt_scope_find, gt_scope_build, gt_member) are not global: each states its registers above its label. The piece calls aw_in_force_piece (part K), aw_member_piece (parts M1 to M3) and aw_standing_piece (reader_member.S, the value that stands) and nothing else.
 * Validate by running: python3 -I -B tools/refound/reader_proof.py --kind gate (its A1 to A3).
 */
#include "readers.inc"

/* THE ANSWERS (the piece's own) */
.set GT_OK, 0
.set GT_E_NOVIEW, 1
.set GT_E_FORMS, 2
.set GT_E_MEMBER, 3
.set GT_E_OVER, 4
.set GT_ALLOW, 1
.set GT_REFUSE, 2
.set GT_SKIP, 0xFFFFFFFF             /* the count of answers of a rule that is not in force at the line: no answer was read */
.set GT_SCOPE_MAX, 32                /* the axes of one rule's scope that the piece holds */
.set GT_STAND_NOT, 0                 /* GT_STAND: the class is no class of the form C20 (MB_STAND_NOT of reader_member.S) */
.set GT_STAND_YES, 1                 /* the class is of the form C20 (the value that stands in %edx, 0: none) */
.set GT_STAND_BAD, 2                 /* the class's slot holds fewer parts than its form: the table is read wrongly */
.set GT_STAND_VALUE_SHIFT, 32        /* aw_standing_piece answers the code in the low 32 bits and the value that stands in the high 32 */

/* THE OUT PLACES (bytes from out) */
.set GT_R_VERDICT, 0
.set GT_R_CITE, 4
.set GT_R_NENT, 8
.set GT_R_WORDS, 12
.set GT_R_HEAD, 4                    /* the words before the first entry */

/* THE ASK (bytes from ask): the member ask of reader_member.S first (MB_A_*), then the places of this piece */
.set GT_MA_X, 0
.set GT_MA_CLASS, 4
.set GT_MA_BRANCH, 8
.set GT_MA_AT, 12
.set GT_MA_WORDS, 30
.set GT_A_NROWS, 120
.set GT_A_CUT, 124
.set GT_A_L4, 128
.set GT_A_NRULES, 132
.set GT_A_O_RULES, 136               /* in words from the ask */
.set GT_A_NPOINT, 140
.set GT_A_O_POINT, 144
.set GT_A_NSITAX, 148
.set GT_A_O_SITAX, 152
.set GT_A_O_NUMS, 156
.set GT_A_OUTCAP, 160
.set GT_A_WORDS, 41

/* THE PLACES OF reader_member.S that this piece reads (the proof holds each equal to the reader's own, by name) */
.set GT_MV_FORMS, 96
.set GT_MV_FIG_STANDS, 116
.set GT_MV_N_SCOPES, 128
.set GT_MV_O_SCOPES, 132
.set GT_MV_N_GIVES, 164
.set GT_MV_O_GIVES, 168
.set GT_MV_ONE, 200
.set GT_MV_CAP, 204
.set GT_MFT_WIDTH, 0
.set GT_MFT_SLOTS, 4
.set GT_MFT_HEADER_WORDS, 5
.set GT_MFS_NUM, 0
.set GT_MFS_FIG, 4
.set GT_MFS_NPARTS, 8
.set GT_MFS_PART2, 16
.set GT_MFS_PART3, 20
.set GT_MFS_PART4, 24
.set GT_MSTANDS_PARTS, 4
.set GT_MEMBER, 1                    /* MB_MEMBER */
.set GT_NOT, 2                       /* MB_NOT */
.set GT_STRIDE, 16                   /* MB_STRIDE */
.set GT_STRIDE_SHIFT, 4
.set GT_KEY_SHIFT, 32                /* MB_KEY_SHIFT */
.set GT_E_W1, 4                      /* MB_E_W1 */
.set GT_E_W2, 8
.set GT_E_W3, 12
.set GT_ENTRY_SHIFT, 3               /* an entry of the scope list or a pair of the point: 8 bytes */
.set GT_ANS_HEAD, 2                  /* the words of an entry before its answers: the rule and the count */

/* THE FRAME (bytes from %rbp) */
.set GF_VINDEX, 0                    /* 8 */
.set GF_SCRATCH, 8                   /* 8 */
.set GF_RULES, 16                    /* 8 */
.set GF_NUMS, 24                     /* 8 */
.set GF_V0, 32                       /* 8: the first view */
.set GF_SCB, 40                      /* 8: the base of SCOPES */
.set GF_CUR, 48                      /* the next word of out */
.set GF_RULE, 52
.set GF_ROW, 56                      /* the in-force row of the rule (0: not in force) */
.set GF_NSCOPE, 60
.set GF_I, 64
.set GF_J, 68
.set GF_NANS, 72
.set GF_C0, 76                       /* the word of out where the rule's entry begins */
.set GF_HOLD, 80
.set GF_NENT, 84
.set GF_ERR, 88
.set GF_RAW, 92
.set GF_AX, 96
.set GF_CLS, 100
.set GF_X, 104
.set GF_FIRST, 108                   /* plant 4 */
.set GF_PREV, 112                    /* plant 1 */
.set GF_K, 116
.set GF_SCN, 120
.set GF_STV, 124
.set GF_WH, 128
.set GF_VAL, 132
.set GF_VERD, 136
.set GF_CITE, 140
.set GF_SCOPE, 144                   /* GT_SCOPE_MAX pairs (axis, class): 256 bytes */
.set GF_FRAME, 400

/* ================================================================ PART LOOP-2: THE ACT's FORM BEFORE THE RULES (aw_gate) ================================================================ */
/* THE ASK's second block (bytes from ask, from GT_A_WORDS words on; arrays are laid after it, by words from the ask) */
.set GA_FLAGS, 164                   /* bit 0 (GA_F_OWN): the act is told FORM_OWN (a member row of its own: loop.py decide's `form`) */
.set GA_NKEYS, 168                   /* the keys of the act, in the act's own order */
.set GA_O_KEYS, 172                  /* words from the ask: the keys, GA_KEY_W bytes each: the key's axis number, its kind (GA_K_*), its value's number (0: none or empty) */
.set GA_ACTAX, 176                   /* four words: the numbers of the axes actor, operation, object, target (loop.py ACT_AXES, in that order) */
.set GA_NOWNB, 192                   /* the names that the act's own rows birth (loop.py own_births): their count, */
.set GA_O_OWNB, 196                  /* and their numbers, words from the ask */
.set GA_NOWNF, 200                   /* the things that the act's own rows found (loop.py own_founded, Placed.born): count, */
.set GA_O_OWNF, 204                  /* numbers */
.set GA_O_DNUMS, 208                 /* words from the ask: the numbers handed to part L's reader (reader_dimension.S DIM_NUM_*) */
.set GA_O_CS, 212                    /* words from the ask: the case of part T's reader (the act's details: reader_details.S DT_CS_*) */
.set GA_O_DTNUMS, 216                /* words from the ask: the numbers handed to part T's reader (DT_NUM_COUNT) */
.set GA_O_DTOUT, 220                 /* words from the ask: the place where part T's reader writes the field code of its refusal (one word) */
.set GA_NSETS, 224                   /* the entries of SETS (the index's table of the terms with a region row on some axis: index_chain.S IX_N_SETS), read at the 7th argument */
.set GA_PROGRAM, 228                 /* the number of the class CAT.program (0: the record holds none) */
.set GA_MTB, 232                     /* the number of the word members-told-by (0: none); its link rows are FACTS of the first view */
.set GA_N_UNKNOWN, 236               /* the numbers of the refusals' names, the closed list of loop.py read_form, read_value and name_stands: unknown-coordinate, */
.set GA_N_MISSING, 240               /* missing-coordinate, */
.set GA_N_UNATTACHED, 244            /* unattached-dimension, */
.set GA_N_NOT_A_THING, 248           /* not-a-thing-of-the-axis, */
.set GA_N_NAME_STANDS, 252           /* name-stands, */
.set GA_N_DETAILS, 256               /* then the six of read_details, in the order of DT_R_1 to DT_R_6 (24 bytes): undeclared-input, stamped-field-supplied, made-input-told, input-on-wrong-field, input-value-outside-parameter, required-input-missing */
.set GA_NCHK, 280                    /* THE CHECKS (part LOOP-3; the handed answer of part LOOP-2 left): the instances of the operation's check plan, in the operation's order: their count, */
.set GA_O_CHK, 284                   /* and their records (GA_CK_W bytes each), words from the ask: the instance's axis number, its class (GA_CK_*), the number of the cite that check_cite gives (laid by the asker: the core makes no text), the plan's place (words from the ask), */
.set GA_N_CHKUNREAD, 288             /* and the number of the refusal's name check-unread (the cite of a refusal by form of the checks) */
.set GA_CK_W, 16                    /* bytes of one instance's record */
.set GA_CK_AXIS, 0
.set GA_CK_CLASS, 4
.set GA_CK_CITE, 8
.set GA_CK_O_PLAN, 12
.set GA_CK_WALK, 1                   /* the classes of an instance (the closed list): a plan that the walk reads (reader_walk.S), */
.set GA_CK_NOREAD, 2                 /* a check that the decider itself values no reading (a kind with no link of the derivations, no plan, a plan that is no list, an ambiguous definition, an act whose object is no name), */
.set GA_CK_STATE, 3                  /* the state of a key (key_state_reader.py: the core has no reader of it), */
.set GA_CK_DRAFT, 4                  /* a draft axis (loop.py draft_check_value: the core has no reader of it) */
.set GT_CK_SHIFT, 4                  /* log2 of GA_CK_W */
.set GT_NONE, 0xFFFFFFFF
.set GT_CK_TAIL, 8                   /* the words of a refusal of the checks besides the unread axes: the six, the count and the cause */
.set GT_CHK_MAX, 32                  /* the instances of one operation that the piece holds */
.set GT_WK_PASSES, 1                 /* the answers of reader_walk.S that this piece reads (the proof holds each equal to the walk's own, by name) */
.set GT_WK_FAILS, 2
.set GT_WK_UNREAD, 3
.set GT_WK_ANS_NOT_BUILT, 0x903      /* WK_ANS_NOT_BUILT: UNREAD, the cause NOT-BUILT in the byte above */
.set GT_WK_LEVEL_SHIFT, 16
.set GT_WK_CITE_SHIFT, 32
.set GT_LACK_STATE, 0x21             /* the codes of the kinds that the core lacks, in the byte of the level (the walk's own levels are 1 to 8): the state of a key, */
.set GT_LACK_DRAFT, 0x22             /* and a draft axis */
.set GT_R_LIST, 24                   /* a refusal of the checks: the count of the unread axes follows the six words of the answer (bytes from out), then the axes, then the cause: the walk's answer of the instance that decides (0 for a refusal by check) */
.set GA_WORDS, 73                    /* GT_A_WORDS + 32: the words of the ask before the arrays */
.set GA_F_OWN, 1
.set GA_KEY_W, 12
.set GA_K_ACT, 1                     /* the kinds of a key (the closed list): an axis of ACT_AXES, */
.set GA_K_SIT, 2                     /* a situation key (the prefix sit.), */
.set GA_K_OTHER, 3                   /* 'at' or 'details' (read by no step of the form), */
.set GA_K_UNKNOWN, 4                 /* any other key: unknown-coordinate */
/* THE ANSWER OF aw_gate (words of out): the four of aw_gate_rules, then GT_R2_BY and GT_R2_AXIS, then the entries (as aw_gate_rules lays them) */
.set GT_R2_BY, 16
.set GT_R2_AXIS, 20
.set GT_R2_HEAD, 6
.set GT_R2_EXTRA, 2                   /* the two words (by, axis) that aw_gate puts before the entries of aw_gate_rules, which begin at the sixth word of out */
.set GT_NACTAX, 4                    /* the axes of ACT_AXES */
.set GT_BY_FORM, 1                   /* `by` of the decider: form, */
.set GT_BY_CHECK, 2                  /* check, */
.set GT_BY_MEMBERSHIP, 3             /* membership */
.set GT_E_DETAILS, 6                 /* part T's reader passes a cap of its own (DT_REFUSED): out[1] its answer */
.set GT_E_NOT_BUILT, 5               /* THE STEP THAT IS NOT BUILT, named (loop.py decide's open_at, region_query.open_at): out[1] the step (GT_STEP_OPEN), out[2] the actor axis */
.set GT_STEP_OPEN, 1
.set DT_REFUSED_ANS, 0xFFFFFFFF      /* DT_REFUSED of reader_details.S */
.set GG_DIM_PIECES, 0                /* the dim struct of aw_placed_piece (MB_D_*), in the frame of aw_gate */
.set GG_DIM_NUMS, 8
.set GG_DIM_NROWS, 16
.set GG_DIM_AXIS, 20
/* the frame of aw_gate: GF_VINDEX (0), GF_SCRATCH (8), GF_V0 (32) are those of aw_gate_rules so that gt_view_of and gt_sit are the same two functions; the places below are its own */
.set GG_SETS, 48
.set GG_DIM, 56                      /* 24 bytes */
.set GG_AX, 80
.set GG_VAL, 84
.set GG_I, 88
.set GG_TMP, 92
.set GG_VIEW, 96                     /* 8 */
.set GG_CODE, 104
.set GG_CHKA, 128                    /* GT_CHK_MAX answers of the walk, 8 bytes each (the answer in the low 32 bits, the cite's number in the high 32) */
.set GG_NU, 384
.set GG_J, 388
.set GG_N, 392
.set GG_FRAME, 416
.set GT_DIM_ATTACHED, 1             /* DIM_ATTACHED of reader_dimension.S: the axis holds a thing at the line */
.set GT_DTN_REL0, 0                  /* the numbers handed to part T's reader that this piece reads: the acts CREATE-RELATIONSHIP and op:CREATE-RELATIONSHIP (DT_NUM_REL0, DT_NUM_REL1: loop.py REL_NAMES) */
.set GT_DTN_REL1, 4
.set GT_MV_N_FACTS, 120              /* FACTS of reader_member.S (the link rows of the word members-told-by are rows of FACTS where the word is handed as a fact word) */
.set GT_MV_O_FACTS, 124
.set GT_NUM_EXISTENCE, 0             /* the numbers handed to part K (GT_A_O_NUMS): the existence parameter first, the count of decision acts at word 6 and the decision acts after it (reader_exists.S: decide[0] the count) */
.set GT_NUM_DECIDE, 24

/* GG_REFUSE: the form refuses by the name at the byte `noff` of the ask, on the axis in GG_AX (.Lgg_form_refusal lays the answer) */
.macro GG_REFUSE noff
    movl \noff(%r13), %ecx
    jmp .Lgg_form_refusal
.endm

/* GT_PUT: the word in the 32-bit register src joins out (%r14) at the cursor | clobbers %r10 */
.macro GT_PUT src32
    movl GF_CUR(%rbp), %r10d
    movl \src32, (%r14,%r10,4)
    incl %r10d
    movl %r10d, GF_CUR(%rbp)
.endm

/* GT_STAND: chain_stands' reading of the class %edi at the line asked (loop.py chain_stands, line 840: the class is of the form C20 and its list is not empty), read by reader_member.S's own C20 branch (aw_standing_piece, the marked addendum 1 of part LOOP-2: ONE reading of the value that stands; this piece holds none) |
 * out: %eax GT_STAND_NOT (no class of the form C20), GT_STAND_YES with %edx the value that stands (0: none stands), or GT_STAND_BAD | clobbers: the caller-saved registers; writes the class into the member ask (GT_MA_CLASS) */
.macro GT_STAND
    movl %edi, GT_MA_CLASS(%r13)
    movq GF_V0(%rbp), %rdi
    movq %r13, %rsi
    call aw_standing_piece
    movq %rax, %rdx
    shrq $GT_STAND_VALUE_SHIFT, %rdx
.endm

.code64
.text

/* gt_lb: the first entry whose first two words, as one number (word 1 above, word 0 below), are not below the key | in: %rsi base, %ecx count, %rdx key | out: %rax the entry's address, %r8d its index (equal to %ecx: none) | clobbers: %r8 %r9 %r10 %rax; keeps %rsi %rcx %rdx */
gt_lb:
    xorl %r8d, %r8d
    movl %ecx, %r10d
1:
    cmpl %r10d, %r8d
    jae 3f
    movl %r8d, %r9d
    addl %r10d, %r9d
    shrl $1, %r9d
    movq %r9, %rax
    shlq $GT_STRIDE_SHIFT, %rax
    addq %rsi, %rax
    cmpq %rdx, (%rax)
    jae 2f
    leal 1(%r9), %r8d
    jmp 1b
2:
    movl %r9d, %r10d
    jmp 1b
3:
    movq %r8, %rax
    shlq $GT_STRIDE_SHIFT, %rax
    addq %rsi, %rax
    ret

/* gt_view_of: the view of the axis %edi | out: %rax the view's address, 0 where the axis has no view | clobbers: %rax %rcx %rdx %rsi */
gt_view_of:
    movq GF_VINDEX(%rbp), %rsi
    movl (%rsi), %ecx
    xorl %edx, %edx
1:
    cmpl %ecx, %edx
    jae 2f
    cmpl %edi, 8(%rsi,%rdx,8)
    je 3f
    incl %edx
    jmp 1b
2:
    xorl %eax, %eax
    ret
3:
    movl 4(%rsi,%rdx,8), %eax
    leaq (%r12,%rax,4), %rax
    ret

/* gt_in_list: whether the number %edi is in the list of %ecx numbers at %rsi | out: %eax 1 or 0 | clobbers: %rax %rdx */
gt_in_list:
    xorl %edx, %edx
1:
    cmpl %ecx, %edx
    jae 2f
    cmpl %edi, (%rsi,%rdx,4)
    je 3f
    incl %edx
    jmp 1b
2:
    xorl %eax, %eax
    ret
3:
    movl $AW_YES, %eax
    ret

/* gt_sit: whether the axis %edi is a situation axis (the asker's list) | out: %eax 1 or 0 | clobbers: %rax %rcx %rdx %rsi */
gt_sit:
    movl GT_A_NSITAX(%r13), %ecx
    movl GT_A_O_SITAX(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    jmp gt_in_list

/* gt_inpoint: whether the axis %edi is an axis of the act's point | out: %eax 1 or 0 | clobbers: %rax %rcx %rdx %rsi */
gt_inpoint:
    movl GT_A_NPOINT(%r13), %ecx
    movl GT_A_O_POINT(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    xorl %edx, %edx
1:
    cmpl %ecx, %edx
    jae 2f
    cmpl %edi, (%rsi,%rdx,8)
    je 3f
    incl %edx
    jmp 1b
2:
    xorl %eax, %eax
    ret
3:
    movl $AW_YES, %eax
    ret

/* gt_scope_find: the entry of the axis %edi in the scope list | out: %rax the entry's address (axis, class), 0 where the scope has no row of the axis | clobbers: %rax %rcx %rdx %rsi */
gt_scope_find:
    movl GF_NSCOPE(%rbp), %ecx
    leaq GF_SCOPE(%rbp), %rsi
    xorl %edx, %edx
1:
    cmpl %ecx, %edx
    jae 2f
    cmpl %edi, (%rsi,%rdx,8)
    je 3f
    incl %edx
    jmp 1b
2:
    xorl %eax, %eax
    ret
3:
    leaq (%rsi,%rdx,8), %rax
    ret

/* gt_scope_build: the scope of the rule GF_RULE at its in-force row GF_ROW: the latest scope row of each axis at or before the row, the axes in the order of each axis's first row (loop.py scope_of) | out: %eax GT_OK, GT_E_OVER where the scope names more than GT_SCOPE_MAX axes |
 * clobbers: the caller-saved registers, GF_K, GF_AX, GF_CLS */
gt_scope_build:
    movl $0, GF_NSCOPE(%rbp)
    movq GF_V0(%rbp), %r11
    movl GT_MV_N_SCOPES(%r11), %ecx
    movl %ecx, GF_SCN(%rbp)
    movl GT_MV_O_SCOPES(%r11), %esi
    leaq (%r11,%rsi,4), %rsi
    movq %rsi, GF_SCB(%rbp)
    movl GF_RULE(%rbp), %edx
    shlq $GT_KEY_SHIFT, %rdx
    call gt_lb                          /* the first entry of the rule: the key is the rule above, the line 0 below */
    movl %r8d, GF_K(%rbp)
.Lsb_loop:
    movl GF_K(%rbp), %r8d
    cmpl GF_SCN(%rbp), %r8d
    jae .Lsb_done
    movq GF_SCB(%rbp), %rsi
    movq %r8, %rax
    shlq $GT_STRIDE_SHIFT, %rax
    addq %rsi, %rax
    movl GF_RULE(%rbp), %ecx
    cmpl %ecx, GT_E_W1(%rax)
    jne .Lsb_done                       /* the rows of another rule begin */
#if PLANT != 2
    movl GF_ROW(%rbp), %ecx
    cmpl %ecx, (%rax)
    ja .Lsb_done                        /* a scope row after the in-force row is not read (the rows of a rule are in line order) */
#endif
    movl GT_E_W2(%rax), %edi
    movl GT_E_W3(%rax), %edx
    movl %edx, GF_CLS(%rbp)
    movl %edi, GF_AX(%rbp)
    call gt_scope_find
    testq %rax, %rax
    je .Lsb_new
#if PLANT == 5
    leaq GF_SCOPE(%rbp), %rsi
    movq %rax, %rcx
    subq %rsi, %rcx
    shrq $GT_ENTRY_SHIFT, %rcx
    movl GF_NSCOPE(%rbp), %edx
    decl %edx
.Lsb_shift:
    cmpl %edx, %ecx
    jae .Lsb_put
    movq 8(%rsi,%rcx,8), %rax
    movq %rax, (%rsi,%rcx,8)
    incl %ecx
    jmp .Lsb_shift
.Lsb_put:
    movl GF_AX(%rbp), %eax
    movl %eax, (%rsi,%rdx,8)
    movl GF_CLS(%rbp), %eax
    movl %eax, 4(%rsi,%rdx,8)
    jmp .Lsb_next
#else
    movl GF_CLS(%rbp), %edx
    movl %edx, 4(%rax)                  /* a later row of an axis: the latest class stands, the axis keeps the place of its first row */
    jmp .Lsb_next
#endif
.Lsb_new:
    movl GF_NSCOPE(%rbp), %ecx
    cmpl $GT_SCOPE_MAX, %ecx
    jae .Lsb_over
    leaq GF_SCOPE(%rbp), %rsi
    movl GF_AX(%rbp), %eax
    movl %eax, (%rsi,%rcx,8)
    movl GF_CLS(%rbp), %eax
    movl %eax, 4(%rsi,%rcx,8)
    incl GF_NSCOPE(%rbp)
.Lsb_next:
    incl GF_K(%rbp)
    jmp .Lsb_loop
.Lsb_done:
    movl $GT_OK, %eax
    ret
.Lsb_over:
    movl $GT_E_OVER, %eax
    ret

/* gt_member: the reader of membership asked of the value %edi in the class %esi on the view %rdx | out: %eax its answer | clobbers: the caller-saved registers */
gt_member:
    movl %edi, GT_MA_X(%r13)
    movl %esi, GT_MA_CLASS(%r13)
    movl $0, GT_MA_BRANCH(%r13)         /* a class that the reader reads: the branch 0 (the table of class forms names each form) */
    movq %rdx, %rdi
    movq %r13, %rsi
    movq GF_SCRATCH(%rbp), %rdx
    call aw_member_piece
    ret

#if PLANT == 1
/* gt_next_by_number: the plant 1: the rule of the view with the least number above the last one read | out: %eax the rule, 0 where none is left | clobbers: %rax %rcx %rdx %rsi %r8 %r9 */
gt_next_by_number:
    movq GF_RULES(%rbp), %rsi
    movl GT_A_NRULES(%r13), %ecx
    movl GF_PREV(%rbp), %r8d
    xorl %eax, %eax
    xorl %edx, %edx
1:
    cmpl %ecx, %edx
    jae 3f
    movl (%rsi,%rdx,4), %r9d
    cmpl %r8d, %r9d
    jbe 2f
    testl %eax, %eax
    je 4f
    cmpl %eax, %r9d
    jae 2f
4:
    movl %r9d, %eax
2:
    incl %edx
    jmp 1b
3:
    movl %eax, GF_PREV(%rbp)
    ret
#endif

.global aw_gate_rules
.type aw_gate_rules, @function
aw_gate_rules:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $GF_FRAME, %rsp
    movq %rsp, %rbp
    movq %rdi, %r12
    movq %rcx, %r13
    movq %r9, %r14
    movq %rdx, %r15
    movq %rsi, GF_VINDEX(%rbp)
    movq %r8, GF_SCRATCH(%rbp)
    movl $GT_R_HEAD, GF_CUR(%rbp)
    movl $0, GF_NENT(%rbp)
    movl $0, GF_FIRST(%rbp)
    movl $0, GF_PREV(%rbp)
    movl $0, GF_AX(%rbp)
    movl $0, GF_RULE(%rbp)
    movl $0, GF_RAW(%rbp)
    cmpl $0, (%rsi)
    je .Lg_noview
    movl 4(%rsi), %eax
    leaq (%r12,%rax,4), %rax
    movq %rax, GF_V0(%rbp)
    cmpl $0, GT_MV_FORMS(%rax)
    je .Lg_forms
    movl GT_A_O_RULES(%r13), %eax
    leaq (%r13,%rax,4), %rax
    movq %rax, GF_RULES(%rbp)
    movl GT_A_O_NUMS(%r13), %eax
    leaq (%r13,%rax,4), %rax
    movq %rax, GF_NUMS(%rbp)
    xorl %ebx, %ebx
.Lg_next:
    cmpl GT_A_NRULES(%r13), %ebx
    jae .Lg_end
    movl GT_A_NPOINT(%r13), %eax        /* out holds the next rule's entry whole: the rule, the count, and at most the point's answers and the scope's */
    addl $GT_SCOPE_MAX, %eax
    shll $1, %eax
    addl $GT_ANS_HEAD, %eax
    addl GF_CUR(%rbp), %eax
    cmpl GT_A_OUTCAP(%r13), %eax
    ja .Lg_over
#if PLANT == 1
    call gt_next_by_number
    testl %eax, %eax
    je .Lg_end
#else
    movq GF_RULES(%rbp), %rax
    movl (%rax,%rbx,4), %eax
#endif
    movl %eax, GF_RULE(%rbp)
    movq %r15, %rdi
    movl GT_A_NROWS(%r13), %esi
    movl %eax, %edx
    movl GT_MA_AT(%r13), %ecx
    movl GT_A_CUT(%r13), %r8d
    movq GF_NUMS(%rbp), %r9
    call aw_in_force_piece              /* the in-force row of the rule at the line, 0: not in force (part K) */
#if PLANT == 8
    movl $GT_SKIP, %eax
#endif
    movl %eax, GF_ROW(%rbp)
    incl GF_NENT(%rbp)
    movl GF_CUR(%rbp), %eax
    movl %eax, GF_C0(%rbp)
    movl GF_RULE(%rbp), %r11d
    GT_PUT %r11d
    movl $0, %r11d
    GT_PUT %r11d
    cmpl $0, GF_ROW(%rbp)
    jne .Lg_inforce
    movl GF_C0(%rbp), %eax
    movl $GT_SKIP, 4(%r14,%rax,4)       /* not in force at the line: skipped */
    incl %ebx
    jmp .Lg_next
.Lg_inforce:
    call gt_scope_build
    testl %eax, %eax
    jne .Lg_fail_code
    movl $1, GF_HOLD(%rbp)
    movl $0, GF_NANS(%rbp)
    movl $0, GF_I(%rbp)
.Lg_point:
    movl GF_I(%rbp), %eax
    cmpl GT_A_NPOINT(%r13), %eax
    jae .Lg_scope_only
    movl GT_A_O_POINT(%r13), %ecx
    leaq (%r13,%rcx,4), %rcx
    movl (%rcx,%rax,8), %edi
    movl 4(%rcx,%rax,8), %esi
    movl %edi, GF_AX(%rbp)
    movl %esi, GF_X(%rbp)
    call gt_scope_find
    testq %rax, %rax
    je .Lg_unnamed
    movl 4(%rax), %eax
    movl %eax, GF_CLS(%rbp)
    movl GF_AX(%rbp), %edi
    call gt_sit
    testl %eax, %eax
    je .Lg_member
    movl GF_CLS(%rbp), %edi
    GT_STAND
    cmpl $GT_STAND_BAD, %eax
    je .Lg_forms
    testl %eax, %eax
    je .Lg_member                       /* a situation axis whose class is no class of the form C20: the reader of membership */
    xorl %eax, %eax
    testl %edx, %edx
    setne %al                           /* chain_stands: a value stands */
    jmp .Lg_answer
.Lg_member:
    movl GF_AX(%rbp), %edi
    call gt_view_of
    testq %rax, %rax
    je .Lg_noview
    movq %rax, %rdx
    movl GF_X(%rbp), %edi
    movl GF_CLS(%rbp), %esi
    call gt_member
    movl %eax, GF_RAW(%rbp)
    cmpb $GT_MEMBER, %al
    je .Lg_in
    cmpb $GT_NOT, %al
    jne .Lg_memerr
    xorl %eax, %eax
    jmp .Lg_answer
.Lg_in:
    movl $1, %eax
    jmp .Lg_answer
.Lg_unnamed:
    movl GF_AX(%rbp), %edi
    call gt_sit
    testl %eax, %eax
    jne .Lg_unnamed_sit
#if PLANT == 6
    jmp .Lg_point_next
#else
    xorl %eax, %eax                     /* an act axis that the scope does not name answers OUT: an axis left out never reads any */
    jmp .Lg_answer
#endif
.Lg_unnamed_sit:
#if PLANT == 3
    xorl %eax, %eax
    jmp .Lg_answer
#else
    jmp .Lg_point_next                  /* a situation axis that the scope does not name is not read */
#endif
.Lg_answer:
    movl %eax, %r11d
    movl GF_AX(%rbp), %r9d
    GT_PUT %r9d
    GT_PUT %r11d
    incl GF_NANS(%rbp)
    testl %r11d, %r11d
    jne .Lg_point_next
    movl $0, GF_HOLD(%rbp)
.Lg_point_next:
    incl GF_I(%rbp)
    jmp .Lg_point
.Lg_scope_only:
#if PLANT == 7
    jmp .Lg_rule_done
#endif
    movl $0, GF_J(%rbp)
.Lg_sc:
    movl GF_J(%rbp), %eax
    cmpl GF_NSCOPE(%rbp), %eax
    jae .Lg_rule_done
    leaq GF_SCOPE(%rbp), %rcx
    movl (%rcx,%rax,8), %edi
    movl 4(%rcx,%rax,8), %esi
    movl %edi, GF_AX(%rbp)
    movl %esi, GF_CLS(%rbp)
    call gt_sit
    testl %eax, %eax
    je .Lg_sc_next
    movl GF_AX(%rbp), %edi
    call gt_inpoint
    testl %eax, %eax
    jne .Lg_sc_next                     /* the point carries the axis: it was answered above */
    movl GF_CLS(%rbp), %edi
    GT_STAND
    cmpl $GT_STAND_BAD, %eax
    je .Lg_forms
    xorl %ecx, %ecx
    testl %eax, %eax
    je .Lg_sc_put                       /* a class that is no class of the form C20: not standing */
    testl %edx, %edx
    setne %cl
.Lg_sc_put:
    movl %ecx, %r11d
    movl GF_AX(%rbp), %r9d
    GT_PUT %r9d
    GT_PUT %r11d
    incl GF_NANS(%rbp)
    testl %r11d, %r11d
    jne .Lg_sc_next
    movl $0, GF_HOLD(%rbp)
.Lg_sc_next:
    incl GF_J(%rbp)
    jmp .Lg_sc
.Lg_rule_done:
    movl GF_C0(%rbp), %eax
    movl GF_NANS(%rbp), %ecx
    movl %ecx, 4(%r14,%rax,4)
    cmpl $0, GF_HOLD(%rbp)
    je .Lg_rule_next
#if PLANT == 4
    cmpl $0, GF_FIRST(%rbp)
    jne .Lg_allow
    movl GF_RULE(%rbp), %eax
    movl %eax, GF_FIRST(%rbp)
    jmp .Lg_rule_next
#endif
.Lg_allow:
    movl $GT_ALLOW, GF_VERD(%rbp)
    movl GF_RULE(%rbp), %eax
    movl %eax, GF_CITE(%rbp)
    jmp .Lg_finish
.Lg_rule_next:
    incl %ebx
    jmp .Lg_next
.Lg_end:
#if PLANT == 4
    movl GF_FIRST(%rbp), %eax
    testl %eax, %eax
    je .Lg_refuse
    movl $GT_ALLOW, GF_VERD(%rbp)
    movl %eax, GF_CITE(%rbp)
    jmp .Lg_finish
#endif
.Lg_refuse:
    movl $GT_REFUSE, GF_VERD(%rbp)
    movl GT_A_L4(%r13), %eax
    movl %eax, GF_CITE(%rbp)
.Lg_finish:
    movl GF_VERD(%rbp), %eax
    movl %eax, GT_R_VERDICT(%r14)
    movl GF_CITE(%rbp), %eax
    movl %eax, GT_R_CITE(%r14)
    movl GF_NENT(%rbp), %eax
    movl %eax, GT_R_NENT(%r14)
    movl GF_CUR(%rbp), %eax
    movl %eax, GT_R_WORDS(%r14)
    movl $GT_OK, %eax
    jmp .Lg_exit
.Lg_noview:
    movl $GT_E_NOVIEW, %eax
    jmp .Lg_fail_code
.Lg_forms:
    movl $GT_E_FORMS, %eax
    jmp .Lg_fail_code
.Lg_over:
    movl $GT_E_OVER, %eax
    jmp .Lg_fail_code
.Lg_memerr:
    movl $GT_E_MEMBER, %eax
.Lg_fail_code:
    movl $0, GT_R_VERDICT(%r14)
    movl GF_RAW(%rbp), %ecx
    movl %ecx, GT_R_CITE(%r14)
    movl GF_AX(%rbp), %ecx
    movl %ecx, GT_R_NENT(%r14)
    movl GF_RULE(%rbp), %ecx
    movl %ecx, GT_R_WORDS(%r14)
.Lg_exit:
    addq $GF_FRAME, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_gate_rules, . - aw_gate_rules

/* gg_find: the value of the key with the axis number %edi among the keys of the kinds GA_K_ACT and GA_K_SIT | out: %eax the value's number (0: no such key, or its value is none or empty) | clobbers: %rax %rcx %rdx %rsi %r8 */
gg_find:
    movl GA_NKEYS(%r13), %ecx
    movl GA_O_KEYS(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    xorl %edx, %edx
1:
    cmpl %ecx, %edx
    jae 3f
    leaq (%rdx,%rdx,2), %r8
    leaq (%rsi,%r8,4), %r8
    cmpl %edi, (%r8)
    jne 2f
    cmpl $GA_K_ACT, 4(%r8)
    je 4f
    cmpl $GA_K_SIT, 4(%r8)
    je 4f
2:
    incl %edx
    jmp 1b
3:
    xorl %eax, %eax
    ret
4:
    movl 8(%r8), %eax
    ret

/* gg_axis: THE FORM's THREE READINGS OF ONE AXIS %edi, in the decider's order (loop.py read_form, line 1972): no value (MISSING), the dimension not attached at the line (UNATTACHED: part L's reader), the value not placed (NOT_A_THING: the reader of part M1, or, on a founded axis, a thing that the act's own rows found: Placed.is_placed) |
 * out: %eax 0 (sound), the byte of the ask that holds the refusal's name (GA_N_*), or an error GT_E_* (below GA_N_UNKNOWN; GG_TMP the raw answer) | writes GG_AX and GG_VAL | clobbers: the caller-saved registers, GG_VIEW, GG_DIM */
gg_axis:
    movl %edi, GG_AX(%rbp)
    call gg_find
    movl %eax, GG_VAL(%rbp)
    testl %eax, %eax
    jne 1f
    movl $GA_N_MISSING, %eax
    ret
1:
    movq %r15, %rdi
    movl GT_A_NROWS(%r13), %esi
    movl GG_AX(%rbp), %edx
    movl GT_MA_AT(%r13), %ecx
    xorl %r8d, %r8d
    movl GA_O_DNUMS(%r13), %r9d
    leaq (%r13,%r9,4), %r9
    call aw_dimension_piece
    testl $GT_DIM_ATTACHED, %eax
    jne 2f
    movl $GA_N_UNATTACHED, %eax
    ret
2:
    movl GG_AX(%rbp), %edi
    call gt_view_of
    testq %rax, %rax
    jne 3f
    movl $0, GG_TMP(%rbp)
    movl $GT_E_NOVIEW, %eax
    ret
3:
    movq %rax, GG_VIEW(%rbp)
    movq %r15, GG_DIM+GG_DIM_PIECES(%rbp)
    movl GA_O_DNUMS(%r13), %eax
    leaq (%r13,%rax,4), %rax
    movq %rax, GG_DIM+GG_DIM_NUMS(%rbp)
    movl GT_A_NROWS(%r13), %eax
    movl %eax, GG_DIM+GG_DIM_NROWS(%rbp)
    movl GG_AX(%rbp), %eax
    movl %eax, GG_DIM+GG_DIM_AXIS(%rbp)
    movl GG_VAL(%rbp), %eax
    movl %eax, GT_MA_X(%r13)
    movq GG_VIEW(%rbp), %rdi
    movq %r13, %rsi
    movq GF_SCRATCH(%rbp), %rdx
    leaq GG_DIM(%rbp), %rcx
    call aw_placed_piece
    cmpb $GT_MEMBER, %al
    je 6f
    cmpb $GT_NOT, %al
    je 4f
    movl %eax, GG_TMP(%rbp)
    movl $GT_E_MEMBER, %eax
    ret
4:
    movq GG_VIEW(%rbp), %rax
    cmpl $0, (%rax)                     /* MB_V_AXIS_FOUNDED: loop.FOUNDED_AXES */
    je 5f
    movl GG_VAL(%rbp), %edi
    andl $NUM_MASK, %edi
    movl GA_NOWNF(%r13), %ecx
    movl GA_O_OWNF(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    xorl %edx, %edx
7:
    cmpl %ecx, %edx
    jae 5f
    movl (%rsi,%rdx,4), %eax
    andl $NUM_MASK, %eax
    cmpl %edi, %eax
    je 6f
    incl %edx
    jmp 7b
5:
    movl $GA_N_NOT_A_THING, %eax
    ret
6:
    xorl %eax, %eax
    ret

/* gg_set_value: loop.py is_set and set_value for the target %edi (a thing's number): the term has a row in SETS (the index's table, the 7th argument) and, below the line, a link row of the word members-told-by in FACTS (the first view) whose choice is born before the set: the FIRST such row stands |
 * out: %eax 0 (no set, or the set reads a value), 1 (a set that reads no value at the line) | clobbers: the caller-saved registers, GG_TMP */
gg_set_value:
    movl %edi, GG_TMP(%rbp)
    movq GG_SETS(%rbp), %rsi
    movl GA_NSETS(%r13), %ecx
    movl %edi, %edx
    shlq $GT_KEY_SHIFT, %rdx
    call gt_lb
    cmpl %ecx, %r8d
    jae 8f                              /* no set */
    movl GG_TMP(%rbp), %edi
    cmpl %edi, GT_E_W1(%rax)
    jne 8f
    movq GF_V0(%rbp), %r11
    movl GT_MV_N_FACTS(%r11), %ecx
    movl GT_MV_O_FACTS(%r11), %esi
    leaq (%r11,%rsi,4), %rsi
    movl GG_TMP(%rbp), %edx
    shlq $GT_KEY_SHIFT, %rdx
    call gt_lb
    movl GG_TMP(%rbp), %edi
    movl GA_MTB(%r13), %r9d
    andl $NUM_MASK, %r9d
    movl %edi, %r10d
    andl $NUM_MASK, %r10d               /* the set's birth number */
    movl $1, %r11d                      /* the answer so far: no value link whose choice is born before the set */
1:
    cmpl %ecx, %r8d
    jae 9f
    cmpl %edi, GT_E_W1(%rax)
    jne 9f
    movl GT_E_W3(%rax), %edx
    andl $NUM_MASK, %edx
    cmpl %r9d, %edx
    jne 2f                              /* a link of another word */
    movl (%rax), %edx
    cmpl GT_MA_AT(%r13), %edx
    jae 2f                              /* a row at or above the line */
    movl GT_E_W2(%rax), %edx
    andl $NUM_MASK, %edx
#if GPLANT == 2
    movl $1, %r11d                      /* the plant: the LATEST value link below the line decides, not the first that stands */
    je 2f
    cmpl %r10d, %edx
    jae 2f
    xorl %r11d, %r11d
    jmp 2f
#else
    je 2f                               /* the choice is born nowhere */
    cmpl %r10d, %edx
    jae 2f                              /* the choice is born at or after the set: the next value link */
    xorl %eax, %eax                     /* the FIRST value link whose choice is born before the set: the set reads a value */
    ret
#endif
2:
    addq $GT_STRIDE, %rax
    incl %r8d
    jmp 1b
9:
    movl %r11d, %eax                    /* no value link below the line whose choice is born before the set: the set reads no value */
    ret
8:
    xorl %eax, %eax
    ret

.global aw_gate
.type aw_gate, @function
aw_gate:
    movq 8(%rsp), %rax                  /* the 7th argument: SETS, the first entry of the index's table */
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $GG_FRAME, %rsp
    movq %rsp, %rbp
    movq %rdi, %r12
    movq %rcx, %r13
    movq %r9, %r14
    movq %rdx, %r15
    movq %rsi, GF_VINDEX(%rbp)
    movq %r8, GF_SCRATCH(%rbp)
    movq %rax, GG_SETS(%rbp)
    movl $0, GG_AX(%rbp)
    movl $0, GG_TMP(%rbp)
    cmpl $0, (%rsi)
    je .Lgg_noview
    movl 4(%rsi), %eax
    leaq (%r12,%rax,4), %rax
    movq %rax, GF_V0(%rbp)
#if GPLANT == 1
    xorl %ebx, %ebx                     /* the plant: a value missing on an act axis read BEFORE a key that is no axis */
.Lgg_p1:
    cmpl $GT_NACTAX, %ebx
    jae .Lgg_unknown
    movl GA_ACTAX(%r13,%rbx,4), %edi
    movl %edi, GG_AX(%rbp)
    call gg_find
    testl %eax, %eax
    jne 1f
    GG_REFUSE GA_N_MISSING
1:
    incl %ebx
    jmp .Lgg_p1
#endif
.Lgg_unknown:
    movl GA_NKEYS(%r13), %ecx
    movl GA_O_KEYS(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    xorl %edx, %edx
.Lgg_k1:
    cmpl %ecx, %edx
    jae .Lgg_axes
    leaq (%rdx,%rdx,2), %rax
    leaq (%rsi,%rax,4), %rax
    cmpl $GA_K_UNKNOWN, 4(%rax)
    je 1f
    incl %edx
    jmp .Lgg_k1
1:
    movl (%rax), %eax
    movl %eax, GG_AX(%rbp)
    GG_REFUSE GA_N_UNKNOWN
.Lgg_axes:
    xorl %ebx, %ebx
.Lgg_act:
    cmpl $GT_NACTAX, %ebx
    jae .Lgg_sit
    movl GA_ACTAX(%r13,%rbx,4), %edi
    call gg_axis
    testl %eax, %eax
    jne .Lgg_axis_fail
    incl %ebx
    jmp .Lgg_act
.Lgg_sit:
    movl $0, GG_I(%rbp)
.Lgg_sk:
    movl GG_I(%rbp), %edx
    cmpl GA_NKEYS(%r13), %edx
    jae .Lgg_details
    movl GA_O_KEYS(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    leaq (%rdx,%rdx,2), %rax
    leaq (%rsi,%rax,4), %rax
    cmpl $GA_K_SIT, 4(%rax)
    jne 1f
    movl (%rax), %edi
    call gg_axis
    testl %eax, %eax
    jne .Lgg_axis_fail
1:
    incl GG_I(%rbp)
    jmp .Lgg_sk
.Lgg_axis_fail:
    cmpl $GA_N_UNKNOWN, %eax
    jb .Lgg_err_code
    movl (%r13,%rax), %ecx
    jmp .Lgg_form_refusal
.Lgg_details:
    movq %r15, %rdi
    movl GT_A_NROWS(%r13), %esi
    movl GA_O_CS(%r13), %edx
    leaq (%r13,%rdx,4), %rdx
    movl GA_O_DTNUMS(%r13), %ecx
    leaq (%r13,%rcx,4), %rcx
    movl GA_O_DTOUT(%r13), %r8d
    leaq (%r13,%r8,4), %r8
    call aw_details_piece
    testl %eax, %eax
    je .Lgg_value
    cmpl $DT_REFUSED_ANS, %eax
    jne 1f
    movl %eax, GG_TMP(%rbp)
    movl $GT_E_DETAILS, %eax
    jmp .Lgg_err_code
1:
    movl GA_O_DTOUT(%r13), %ecx
    movl (%r13,%rcx,4), %ecx
    movl %ecx, GG_AX(%rbp)              /* the field code of the refusal (part T's reader writes it) */
    decl %eax
    movl GA_N_DETAILS(%r13,%rax,4), %ecx
    jmp .Lgg_form_refusal
.Lgg_value:
    testl $GA_F_OWN, GA_FLAGS(%r13)
    je .Lgg_names
    movl GA_ACTAX+4(%r13), %edi         /* the operation is a relationship act (loop.py read_value: REL_NAMES) */
    call gg_find
    testl %eax, %eax
    je .Lgg_names
    movl GA_O_DTNUMS(%r13), %ecx
    leaq (%r13,%rcx,4), %rcx
    cmpl GT_DTN_REL0(%rcx), %eax
    je 1f
    cmpl GT_DTN_REL1(%rcx), %eax
    jne .Lgg_names
1:
    movl GA_ACTAX+12(%r13), %edi        /* the target */
    call gg_find
    testl %eax, %eax
    je .Lgg_names
    movl %eax, %edi
    call gg_set_value
    testl %eax, %eax
    je .Lgg_names
    movl GA_MTB(%r13), %eax             /* a set that reads no value: unattached on members-told-by */
    movl %eax, GG_AX(%rbp)
    GG_REFUSE GA_N_UNATTACHED
.Lgg_names:
#if GPLANT != 4
    movl GT_A_NROWS(%r13), %eax
    cmpl %eax, GT_MA_AT(%r13)
    jbe .Lgg_program                    /* an act asked INSIDE the record is the record's own write read again: no name is listed (loop.py name_stands) */
#endif
    movl $0, GG_I(%rbp)
.Lgg_nm:
    movl GG_I(%rbp), %edx
    cmpl GA_NOWNB(%r13), %edx
    jae .Lgg_program
    movl GA_O_OWNB(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    movl (%rsi,%rdx,4), %edx            /* the name that the act's own rows birth */
    movl GT_A_O_NUMS(%r13), %eax
    leaq (%r13,%rax,4), %rax
    movl GT_NUM_EXISTENCE(%rax), %r8d
    leaq GT_NUM_DECIDE(%rax), %r9
    movq %r15, %rdi
    movl GT_A_NROWS(%r13), %esi
    movl GT_MA_AT(%r13), %ecx
    call aw_stands_piece                /* born below the line, and its last decision row below the line no end: loop.py own_stands */
    testl %eax, %eax
    jne 1f
    incl GG_I(%rbp)
    jmp .Lgg_nm
1:
    movl GA_ACTAX+8(%r13), %eax
    movl %eax, GG_AX(%rbp)
    GG_REFUSE GA_N_NAME_STANDS
.Lgg_program:
    movl GA_PROGRAM(%r13), %eax
    testl %eax, %eax
    je .Lgg_check
    movl %eax, GT_MA_CLASS(%r13)
    movl GA_ACTAX(%r13), %edi
    movl %edi, GG_AX(%rbp)
    call gg_find
    movl %eax, GT_MA_X(%r13)
    movl $0, GT_MA_BRANCH(%r13)
    movl GG_AX(%rbp), %edi
    call gt_view_of
    testq %rax, %rax
    je .Lgg_noview
    movq %rax, %rdi
    movq %r13, %rsi
    movq GF_SCRATCH(%rbp), %rdx
    call aw_member_piece
    cmpb $GT_MEMBER, %al
    je .Lgg_notbuilt
    cmpb $GT_NOT, %al
    je .Lgg_check
    movl %eax, GG_TMP(%rbp)
    movl $GT_E_MEMBER, %eax
    jmp .Lgg_err_code
.Lgg_notbuilt:                          /* the actor is a program: whether it is open at the line (open_at) is read by no core piece: the answer is NOT-BUILT, named, never a guess */
    movl $0, GT_R_VERDICT(%r14)
    movl $GT_STEP_OPEN, GT_R_CITE(%r14)
    movl GG_AX(%rbp), %eax
    movl %eax, GT_R_NENT(%r14)
    movl $0, GT_R_WORDS(%r14)
    movl $GT_E_NOT_BUILT, %eax
    jmp .Lgg_exit
.Lgg_check:                             /* THE OPERATION's OWN CHECKS (part LOOP-3; loop.py read_checks, line 2293, over check_values, line 2225): each instance of the plan in the operation's order, valued by the walk (reader_walk.S); the first that does not pass decides */
    movl GA_NCHK(%r13), %eax
    testl %eax, %eax
    je .Lgg_rules
    cmpl $GT_CHK_MAX, %eax
    ja .Lgg_chk_over
    movl %eax, GG_N(%rbp)
    xorl %ebx, %ebx
.Lgg_ck1:                               /* every instance is valued first (the decider's check_values: the list of the unread axes reads them all) */
    cmpl GG_N(%rbp), %ebx
    jae .Lgg_ck2
    movl GA_O_CHK(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    movl %ebx, %eax
    shll $GT_CK_SHIFT, %eax             /* GA_CK_W bytes a record */
    addq %rax, %rsi                     /* %rsi the instance's record */
    movl GA_CK_CLASS(%rsi), %eax
    cmpl $GA_CK_WALK, %eax
    je .Lgg_ck_walk
    cmpl $GA_CK_STATE, %eax
    je .Lgg_ck_state
    cmpl $GA_CK_DRAFT, %eax
    je .Lgg_ck_draft
    movl $GT_WK_UNREAD, %eax            /* a check that the decider itself values no reading: UNREAD with no cause of the core's */
    jmp .Lgg_ck_put
.Lgg_ck_state:
    movl $GT_LACK_STATE, %eax
    jmp .Lgg_ck_lack
.Lgg_ck_draft:
    movl $GT_LACK_DRAFT, %eax
.Lgg_ck_lack:                           /* a kind that the core lacks: UNREAD, NOT-BUILT, the kind named in the byte of the level */
    shlq $GT_WK_LEVEL_SHIFT, %rax
    orq $GT_WK_ANS_NOT_BUILT, %rax
    jmp .Lgg_ck_put
.Lgg_ck_walk:
    movl GA_CK_O_PLAN(%rsi), %eax
    leaq (%r13,%rax,4), %rcx            /* the plan, laid by the asker */
    movq %r15, %rdi
    movl GT_A_NROWS(%r13), %esi
    movl GT_MA_AT(%r13), %edx
    call aw_walk_instance
.Lgg_ck_put:
    movq %rax, GG_CHKA(%rbp,%rbx,8)
    incl %ebx
    jmp .Lgg_ck1
.Lgg_ck2:                               /* the first instance that does not pass */
    movl $GT_NONE, GG_J(%rbp)
    xorl %ebx, %ebx
.Lgg_ck3:
    cmpl GG_N(%rbp), %ebx
    jae .Lgg_ck4
    movzbl GG_CHKA(%rbp,%rbx,8), %eax
    cmpl $GT_WK_PASSES, %eax
    je .Lgg_ck3n
#if GPLANT == 6
    cmpl $GT_WK_UNREAD, %eax
    je .Lgg_ck3n                        /* the plant: an instance that no reading values is read as passing */
#endif
    movl %ebx, GG_J(%rbp)
#if GPLANT != 5
    jmp .Lgg_ck4
#endif
.Lgg_ck3n:
    incl %ebx
    jmp .Lgg_ck3
.Lgg_ck4:
    movl GG_J(%rbp), %ebx
    testl %ebx, %ebx
    js .Lgg_rules                       /* every instance passes: the rules */
    xorl %ecx, %ecx                     /* the unread axes: counted, then laid */
    xorl %edx, %edx
.Lgg_ck5:
    cmpl GG_N(%rbp), %edx
    jae .Lgg_ck6
    movzbl GG_CHKA(%rbp,%rdx,8), %eax
    cmpl $GT_WK_UNREAD, %eax
    jne 1f
    incl %ecx
1:
    incl %edx
    jmp .Lgg_ck5
.Lgg_ck6:
    movl %ecx, GG_NU(%rbp)
    leal GT_CK_TAIL(%rcx), %eax         /* the six words, the count, the axes and the cause */
    cmpl GT_A_OUTCAP(%r13), %eax
    ja .Lgg_chk_over
    movl GA_O_CHK(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    movl %ebx, %eax
    shll $GT_CK_SHIFT, %eax
    addq %rax, %rsi                     /* %rsi the deciding instance's record */
    movq GG_CHKA(%rbp,%rbx,8), %rdx     /* its answer */
    movl GA_CK_AXIS(%rsi), %eax
    movl %eax, GT_R2_AXIS(%r14)
    movl $GT_REFUSE, GT_R_VERDICT(%r14)
    movl $0, GT_R_NENT(%r14)
    movl GG_NU(%rbp), %ecx
    leal GT_CK_TAIL(%rcx), %eax
    movl %eax, GT_R_WORDS(%r14)
    movl %ecx, GT_R_LIST(%r14)
    cmpb $GT_WK_FAILS, %dl
    jne .Lgg_ck_unread
    movl $GT_BY_CHECK, GT_R2_BY(%r14)   /* the first that fails: REFUSE by check, citing the law of the level that bears slot-cite, else the check's own cite (check_cite) */
    movq %rdx, %rax
    shrq $GT_WK_CITE_SHIFT, %rax
    testl %eax, %eax
    jne 1f
    movl GA_CK_CITE(%rsi), %eax
#if GPLANT == 7
    movl GT_A_L4(%r13), %eax            /* the plant: the cite of the check's own rows read as the default law */
#endif
1:
    movl %eax, GT_R_CITE(%r14)
    xorl %edx, %edx                     /* the cause of a refusal by check: none */
    jmp .Lgg_ck_list
.Lgg_ck_unread:
    movl $GT_BY_FORM, GT_R2_BY(%r14)    /* the first that no reading values: REFUSED by form, CHECK_UNREAD, with the list of every unread axis of the operation */
    movl GA_N_CHKUNREAD(%r13), %eax
    movl %eax, GT_R_CITE(%r14)
.Lgg_ck_list:                           /* %edx the cause (the walk's answer of the deciding instance), laid after the axes */
    movl %edx, GG_TMP(%rbp)
    xorl %ecx, %ecx                     /* the index of the next axis word */
    xorl %edx, %edx
.Lgg_ck7:
    cmpl GG_N(%rbp), %edx
    jae .Lgg_ck8
    movzbl GG_CHKA(%rbp,%rdx,8), %eax
    cmpl $GT_WK_UNREAD, %eax
    jne 1f
    movl GA_O_CHK(%r13), %esi
    leaq (%r13,%rsi,4), %rsi
    movl %edx, %eax
    shll $GT_CK_SHIFT, %eax
    movl GA_CK_AXIS(%rsi,%rax), %eax
    movl %eax, GT_R_LIST+4(%r14,%rcx,4)
    incl %ecx
1:
    incl %edx
    jmp .Lgg_ck7
.Lgg_ck8:
    movl GG_TMP(%rbp), %eax
    movl %eax, GT_R_LIST+4(%r14,%rcx,4)
    xorl %eax, %eax
    jmp .Lgg_exit
.Lgg_chk_over:
    movl $0, GG_TMP(%rbp)
    movl $GT_E_OVER, %eax
    jmp .Lgg_err_code
.Lgg_rules:
    subl $GT_R2_EXTRA, GT_A_OUTCAP(%r13)          /* the entries of aw_gate_rules begin at the sixth word of out: it is given out + 2 words, and two words less */
    movq GF_VINDEX(%rbp), %rsi
    movq %r15, %rdx
    movq %r13, %rcx
    movq GF_SCRATCH(%rbp), %r8
    leaq 8(%r14), %r9
    movq %r12, %rdi
    call aw_gate_rules
    addl $GT_R2_EXTRA, GT_A_OUTCAP(%r13)
    movl %eax, GG_CODE(%rbp)
    movl 8(%r14), %ecx                  /* aw_gate_rules's four words are out[2] to out[5]: they move to out[0] to out[3] */
    movl 12(%r14), %edx
    movl 16(%r14), %esi
    movl 20(%r14), %edi
    movl %ecx, GT_R_VERDICT(%r14)
    movl %edx, GT_R_CITE(%r14)
    movl %esi, GT_R_NENT(%r14)
    movl %edi, GT_R_WORDS(%r14)
    movl $0, GT_R2_BY(%r14)
    movl $0, GT_R2_AXIS(%r14)
    cmpl $0, GG_CODE(%rbp)
    jne 1f
    addl $GT_R2_EXTRA, GT_R_WORDS(%r14)           /* the two words of by and axis join the answer */
    movl $GT_BY_MEMBERSHIP, GT_R2_BY(%r14)
1:
    movl GG_CODE(%rbp), %eax
    jmp .Lgg_exit
.Lgg_form_refusal:                      /* %ecx the refusal's name's number, GG_AX the axis */
    movl %ecx, GT_R_CITE(%r14)
    movl $GT_REFUSE, GT_R_VERDICT(%r14)
    movl $0, GT_R_NENT(%r14)
    movl $GT_R2_HEAD, GT_R_WORDS(%r14)
    movl $GT_BY_FORM, GT_R2_BY(%r14)
    movl GG_AX(%rbp), %eax
    movl %eax, GT_R2_AXIS(%r14)
    xorl %eax, %eax
    jmp .Lgg_exit
.Lgg_noview:
    movl $0, GG_TMP(%rbp)
    movl $GT_E_NOVIEW, %eax
.Lgg_err_code:                          /* %eax the error, GG_TMP the raw answer, GG_AX the axis */
    movl %eax, GG_CODE(%rbp)
    movl $0, GT_R_VERDICT(%r14)
    movl GG_TMP(%rbp), %ecx
    movl %ecx, GT_R_CITE(%r14)
    movl GG_AX(%rbp), %ecx
    movl %ecx, GT_R_NENT(%r14)
    movl $0, GT_R_WORDS(%r14)
    movl GG_CODE(%rbp), %eax
.Lgg_exit:
    addq $GG_FRAME, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_gate, . - aw_gate

.section .note.GNU-stack,"",@progbits
