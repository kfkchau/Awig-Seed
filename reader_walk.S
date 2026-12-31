/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE WALK OF THE CHECK RUN over the levels CNT, ORD, LOC and MATCH (build 1, parts W and X; design/95 G9; lane C's
 * seventh reader; the plan list's marked addendum 11: the check plan is a VIEW laid by the decider's compile, the core compiles nothing). The walk takes ONE instance of an operation's check as numbers
 * (its plan, its parameters, the act's inputs), runs the plan's levels in the plan's order, and ends at the FIRST level that sets a verdict. It calls the readers of parts Q and X and copies none of them.
 * GNU as through gcc, AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_walk_instance(const unsigned char *pieces, uint32_t nrows, uint32_t at, const int64_t *plan)
 *     pieces, nrows   the rows of the record as fixed pieces (tools/refound/fixed_piece.py), handed to aw_count_piece (reader_count.S, part Q) and aw_stream_piece (reader_stream.S, part X) unchanged
 *     at              the line the act is read at (the walk reads the rows strictly before it)
 *     plan            the plan and the instance as words of 8 bytes (the places below). -> the answer: the low byte WK_PASSES, WK_FAILS or WK_UNREAD; for WK_UNREAD the byte above it is the cause NUMBER
 *                     of a closed list (WK_CAUSE_*); for the cause WK_CAUSE_NOT_BUILT the byte above that is the CODE OF THE LEVEL that the core lacks (WK_LEVEL_*; 0 where the plan names none);
 *                     the text of a cause is the asker's (Q3), never the core's.
 * THE PLAN, as the proof tool lays it from derivation_reader.plans(record) and the instance (the core reads no text; the tool turns each text into its number by the decider's own conversion):
 *   header   WK_H_LEVELS the levels of the plan, WK_H_ACTOR 1 when an acting actor is handed, WK_H_AT the line (read by the shim; the walk is handed it as an argument), WK_H_OP the number of the word of an
 *            operation's definition row (CREATE-OP), WK_H_STREAM the number of the input that names an operation's record stream (record_stream): both for the stream of LOC (0 where the record holds none)
 *   a level  WK_LV_CODE (WK_LEVEL_CNT, _ORD, _LOC, _MATCH; any other level is a code of the list or 0: the walk answers UNREAD with the cause WK_CAUSE_NOT_BUILT and that code), WK_LV_NENTRIES, and the entries.
 *   an entry one detail of a slot of the level: the slot's code (WK_SLOT_*), the form (WK_FORM_C a constant, WK_FORM_P a check parameter, WK_FORM_I an input of the act, WK_FORM_ACTOR the constant
 *            the-acting-actor), and a number: a constant's number (a thing number, or a code of its closed list: WK_C_*); for P its place in the parameters; for I its place in the act's inputs.
 *            An entry of the slot WK_SLOT_UNBUILT says that the level holds a branch that the core lacks (a slot or a form outside the two plans' branches): the level answers NOT-BUILT.
 *   a parameter, an input   a number and a mark (WK_MARK_*): the number is the value as the slot's own use reads it (a thing number for an action, a field or a value; the operator's place in the closed list;
 *            a whole number for a bound and for an operand; for a value sought the number of the value in the pieces; for a side of a member its CODE, one code for each text); the mark says what the number
 *            cannot: the act carries no value (ABSENT), the value is no whole number (NONE), or the decider's own refusal of the read (WK_MARK_UNREAD + the cause: the instance does not carry the parameter,
 *            the slot takes one value, the default is the acting actor's word).
 *   the lists  for each place of the parameters, the values of the check parameter in the instance's order: WK_LS_COUNT of them, then WK_MAXVAL numbers (a code each). A list beyond WK_MAXVAL is read as the cause
 *            WK_CAUSE_CAP.
 *   the stream's roles  WK_MAXSTREAM pairs (the number of an operation, the roles of the field compared on that operation): the roles are the plan's, as for CNT; the stream's operations are the core's.
 * THE WALK (derivation_reader.py read_instance 1408, run_plan 1438, _level 1087, _match 1338; the decider's order governs where the text differs):
 *   before any level: a plan beyond the caps, or that stands for the acting actor with none handed, is UNREAD.
 *   CNT   the removes slot when laid (unless every detail names a parameter the instance does not carry: no row removes), then the adds, the key field and the scope; the count is the acts of the adds
 *         action less those of the removes action (aw_count_piece called for each); it sets no verdict.
 *   ORD   the operator and the bound, then the operator outside the closed six, then a bound that is no whole number; the operand: the act's own input (a value, or none: an input with no value does
 *         not hold; a value that is no whole number is UNREAD) or the count of the CNT before it (no CNT before it: UNREAD with the cause WK_CAUSE_ORD_NO_COUNT, the decider's own, derivation_reader.py
 *         line 1224 as the architect ruled it); aw_order_number called; the polarity gives PASSES or FAILS.
 *   LOC   (the branches of the plans of value_domain and require_prior only: one compared field, the value sought an act input, any pick, no field read) the action, the value sought (an absent value: the cause
 *         WK_CAUSE_NO_SOUGHT), the field; the stream of the action by aw_stream_piece; the acts of each operation of the stream whose field took the value before the line, by aw_count_piece; FOUND where one
 *         counts. It sets no verdict (a slot that says what a not found answers is outside the branches: UNBUILT).
 *   MATCH the relation member (side a an act input, side b the values of a check parameter) or is-true (side a the found flag of the LOC before it, none: not found); the polarity (a polarity not laid: the
 *         cause WK_CAUSE_NO_POLARITY). A match that refuses ends the walk; a match that holds leaves it to the next level (the decider's R15).
 *   the first level that sets a verdict ends the walk; a plan in which no level sets one is UNREAD.
 *   LPK   (build 1, part LOOP-3; derivation_reader.py _level LPK, line 1145) the latest rule in force whose field equals a key, by part U's reader (aw_lpk_piece, reader_rules.S: CALLED, never copied; it answers the line of that rule, 0 for none, RU_UNREAD or RU_REFUSED).
 *         A level that lays no field compared reads nothing and sets no verdict (c.lpk = None). The key (the value sought, joined) is the entry WK_SLOT_SOUGHT of the form I: a key that the act carries no value for answers the slot-absent-input (WK_SLOT_ABSENT_INPUT: WK_C_PASS or WK_C_REFUSE, a verdict) or, where none is laid,
 *         the cause WK_CAUSE_NO_SOUGHT; the field compared is the entry WK_SLOT_FIELD (its status is read before the reader is asked); no rule bears the key: the slot-not-found (WK_SLOT_NOT_FOUND, a verdict) or, where none is laid, the cause WK_CAUSE_NO_ANSWER; a rule found leaves the walk to the next level.
 *         THE VIEW of the reader (the numbers of the record, its work area, its case) is laid by the asker: the plan holds the case in its last bytes (WK_CS_OFF) and two offsets (WK_H_LPK_NUMS, WK_H_LPK_WORK, in bytes from the plan's own first byte, 0: none laid) to the numbers and to the work area, so that one block serves every plan of an act.
 *         A bound that is the field that LPK read (WK_SLOT_BOUND of the form C, WK_C_THE_READ) is a field that no reader of the core gives: UNREAD, NOT-BUILT, with the code of the level LPK.
 *   THE CITE (derivation_reader.py _Ctx.end, line 1042; the plan list's marked addendum 13): a MATCH that REFUSES and bears slot-cite (the levels that end through end(); ORD assigns its verdict and cites none) (WK_SLOT_CITE, the form P: the check parameter's value is the law cited) gives that value's number: the answer is 64 bits, the answer above in the low 32 and the number in the high 32 (WK_CITE_SHIFT; 0: none, the check's own cite stands).
 *         The parameter's own list holds the number that the asker laid; a parameter that the instance does not carry is the decider's own refusal (UNREAD, the cause WK_CAUSE_PARAM_MISSING).
 *   SEL   (build 3, part SEL; derivation_reader.py _level SEL, line 1134, with select, line 650: the rules in force only; the rows of an operation's acts are NOT BUILT, the entry WK_SLOT_UNBUILT) the rows of the rules in force whose
 *         fields compared (WK_SLOT_FIELD, each the number of its CASE) equal the values sought (WK_SLOT_SOUGHT, each an input with its mark), in order, and whose fields of WK_SLOT_FIELD_TRUE read true; the selected rows are the bits of a map kept for the
 *         next level. The reader is part U's aw_rules_piece, CALLED once for each field read: it lays the rules in force and, for the field of the case it is handed, each rule's field (the field it carries, else the made field of the case's VIEW CS_VX,
 *         read as aw_lpk_piece reads it). A value sought the act carries none for: the slot-absent-input answer (a verdict, no cite) or, where none is laid, the cause WK_CAUSE_NO_SOUGHT; a refusal of a read comes before an absent value (sought_list). A rule whose field the
 *         rows cannot give: UNREAD, the cause WK_CAUSE_RULE_UNREAD, for the rules that the earlier fields kept only (select's own short circuit). A key equals a field as same() reads it: the identity of its text or an identity whose text is its whole number (CS_KEY_*); a field that
 *         reads false is an identity of the list the asker lays in CS_KEY_EQ of the case of the true field (the texts of FALSE_WORDS), a rule with no field is false.
 *   MATCH over the selected rows (the relation WK_C_REL_NOT_EQUAL or WK_C_REL_EQUAL, side a WK_C_THE_SELECTED, the member field WK_SLOT_MEMBER_FIELD, one field; the quantifier some-member): side b is read only where a row is selected (the decider's `if a`);
 *         the relation holds when SOME selected row has the field (not) equal to the value of side b. A SEL before it is needed (none: NOT-BUILT with the level's code).
 *   THE CASES (WK_MAXREAD): the plan holds one case of aw_rules_piece for each field read (WK_CS_OFF + k x WK_CS_BYTES): the compared fields, then the fields true, then the member field; an entry names its case's number. A plan with more reads is UNREAD with the cause WK_CAUSE_CAP.
 * NAMED: LIVE and WALK are NOT BUILT: the walk answers UNREAD with the cause WK_CAUSE_NOT_BUILT and the level's code where it meets them. words_6_to_8.S, which holds a second aw_count_piece,
 *   stays out of this link (R4).
 * THE CAPS (named): the plan holds WK_MAXLEVEL levels, a level WK_MAXENTRY entries, the parameters WK_MAXPARAM and the inputs WK_MAXINPUT; a list holds WK_MAXVAL values and a stream WK_MAXSTREAM operations;
 *   a plan beyond them is UNREAD with the cause WK_CAUSE_CAP. A count is a 32-bit difference; a bound or an operand is a whole number of 64 bits (the tool refuses a value beyond it by name).
 * THE PLANTS (-DPLANT, -DLPKPLANT and -DSELPLANT=1 to 3, the proof's check that a comparison can fail): -DPLANT: the LAST level that sets a verdict gives the answer in place of the first, LOC reads the action's own acts only (not its stream); -DLPKPLANT: the level LPK is left NOT BUILT (the walk answers it as it answers LIVE);
 *   -DSELPLANT=1: SEL keeps the rows that do NOT match; =2: the last field compared is ignored; =3: an absent value is read as a match (every rule in force is kept).
 * REGISTERS | aw_walk_instance in: %rdi pieces, %esi nrows, %edx the line, %rcx the plan | used: %rbx the plan, %rbp the pieces, %r12d nrows, %r13d the line, %r14 the level read, %r15 the levels left,
 *   %r8 %r9 scratch kept across wk_find only, the frame (WK_L_*) for the values | saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax
 * The local functions (wk_check, wk_find, wk_status, wk_strict, wk_need, wk_sroles) are not global: each states its registers above its label. The piece calls aw_count_piece (part Q), aw_stream_piece (part X), aw_lpk_piece and aw_rules_piece (part U) and nothing else.
 * Validate by running: python3 -I -B tools/refound/reader_proof.py --kind walk (its A1 to A4).
 */
/* THE ANSWERS (the low 32 bits of %rax; the high 32 bits: the number of the cite that a refusing level bears, 0 for none) */
.set WK_CITE_SHIFT, 32
.set WK_PASSES, 1
.set WK_FAILS, 2
.set WK_UNREAD, 3
.set WK_CAUSE_SHIFT, 8
.set WK_LEVEL_SHIFT, 16

/* THE CAUSES OF AN UNREAD (the closed list; the cause is a number) */
.set WK_CAUSE_PARAM_MISSING, 1       /* a detail names a check parameter that the instance does not carry */
.set WK_CAUSE_NO_INPUT, 2            /* the act carries no value for an input that the slot reads */
.set WK_CAUSE_ONE_VALUE, 3           /* a slot takes one value and its detail gives another number of values */
.set WK_CAUSE_OPERATOR, 4            /* the operator is outside the closed six, or no operator is laid */
.set WK_CAUSE_BOUND, 5               /* the bound is no whole number, or no bound is laid */
.set WK_CAUSE_PATH, 6                /* a path inside a structured input: no reading here */
.set WK_CAUSE_INPUT_NOT_NUMBER, 7    /* the act's input is a value that is no whole number */
.set WK_CAUSE_NO_VERDICT, 8          /* no level of the plan ends in a verdict */
.set WK_CAUSE_NOT_BUILT, 9           /* a level or a branch that the core lacks (the byte above the cause is the level's code) */
.set WK_CAUSE_ORD_NO_COUNT, 10       /* ORD on the count with no CNT before it (the decider's own cause since part X) */
.set WK_CAUSE_ACTOR, 11              /* the plan stands for the acting actor and none is handed */
.set WK_CAUSE_DEFAULT_ACTOR, 12      /* the default of an input is the acting actor's word and none is handed */
.set WK_CAUSE_NO_LIVE, 13            /* the operand is the sum of the live values and no level has made them */
.set WK_CAUSE_SLOT_NOT_LAID, 14      /* a slot that the level cannot run without is not laid */
.set WK_CAUSE_CAP, 15                /* the plan is beyond the caps, or an entry names no value */
.set WK_CAUSE_NO_SOUGHT, 16          /* the act carries no value for the input of the value sought */
.set WK_CAUSE_NO_POLARITY, 17        /* a match with no polarity laid */
.set WK_CAUSE_NO_ANSWER, 18          /* the level LPK finds no rule that bears the key and no answer is laid for it */
.set WK_CAUSE_RULE_UNREAD, 19        /* the reader of the rules in force answers UNREAD: a rule in force bears a field that the rows cannot give */
.set WK_CAUSE_LAST, 19

.set WK_ANS_NO_INPUT, WK_UNREAD | (WK_CAUSE_NO_INPUT << WK_CAUSE_SHIFT)
.set WK_ANS_OPERATOR, WK_UNREAD | (WK_CAUSE_OPERATOR << WK_CAUSE_SHIFT)
.set WK_ANS_BOUND, WK_UNREAD | (WK_CAUSE_BOUND << WK_CAUSE_SHIFT)
.set WK_ANS_PATH, WK_UNREAD | (WK_CAUSE_PATH << WK_CAUSE_SHIFT)
.set WK_ANS_INPUT_NOT_NUMBER, WK_UNREAD | (WK_CAUSE_INPUT_NOT_NUMBER << WK_CAUSE_SHIFT)
.set WK_ANS_NO_VERDICT, WK_UNREAD | (WK_CAUSE_NO_VERDICT << WK_CAUSE_SHIFT)
.set WK_ANS_NOT_BUILT, WK_UNREAD | (WK_CAUSE_NOT_BUILT << WK_CAUSE_SHIFT)
.set WK_ANS_ORD_NO_COUNT, WK_UNREAD | (WK_CAUSE_ORD_NO_COUNT << WK_CAUSE_SHIFT)
.set WK_ANS_ACTOR, WK_UNREAD | (WK_CAUSE_ACTOR << WK_CAUSE_SHIFT)
.set WK_ANS_NO_LIVE, WK_UNREAD | (WK_CAUSE_NO_LIVE << WK_CAUSE_SHIFT)
.set WK_ANS_NOT_LAID, WK_UNREAD | (WK_CAUSE_SLOT_NOT_LAID << WK_CAUSE_SHIFT)
.set WK_ANS_CAP, WK_UNREAD | (WK_CAUSE_CAP << WK_CAUSE_SHIFT)
.set WK_ANS_NO_SOUGHT, WK_UNREAD | (WK_CAUSE_NO_SOUGHT << WK_CAUSE_SHIFT)
.set WK_ANS_NO_POLARITY, WK_UNREAD | (WK_CAUSE_NO_POLARITY << WK_CAUSE_SHIFT)
.set WK_ANS_NO_ANSWER, WK_UNREAD | (WK_CAUSE_NO_ANSWER << WK_CAUSE_SHIFT)
.set WK_ANS_RULE_UNREAD, WK_UNREAD | (WK_CAUSE_RULE_UNREAD << WK_CAUSE_SHIFT)
.set WK_RU_UNREAD, 0xFFFFFFFE         /* the answers of aw_lpk_piece (RU_UNREAD and RU_REFUSED of reader_rules.S: the proof holds each equal to the reader's own) */
.set WK_RU_REFUSED, 0xFFFFFFFF

/* THE LEVELS, THE FORMS, THE MARKS, THE STATUSES */
.set WK_LEVEL_NOT_BUILT, 0
.set WK_LEVEL_CNT, 1
.set WK_LEVEL_ORD, 2
.set WK_LEVEL_LOC, 3
.set WK_LEVEL_MATCH, 4
.set WK_LEVEL_LPK, 5                 /* the codes of the levels the core lacks: the tool names them, the core carries the code of the level it meets */
.set WK_LEVEL_SEL, 6
.set WK_LEVEL_LIVE, 7
.set WK_LEVEL_WALK, 8
.set WK_FORM_C, 0
.set WK_FORM_P, 1
.set WK_FORM_I, 2
.set WK_FORM_ACTOR, 3
.set WK_MARK_OK, 0
.set WK_MARK_ABSENT, 1               /* the act carries no value for the input */
.set WK_MARK_NONE, 2                 /* the value is no whole number (a bound, an operand), or names no operator */
.set WK_MARK_UNREAD, 8               /* a mark of WK_MARK_UNREAD + n is the decider's own UNREAD with the cause n */
.set WK_MARK_MISSING, WK_MARK_UNREAD + WK_CAUSE_PARAM_MISSING
.set WK_ST_OK, 0                     /* the statuses of a value read from an entry */
.set WK_ST_NONE, 1
.set WK_ST_ABSENT, 2
.set WK_ST_NOT_LAID, 3
.set WK_ST_ANSWER, 0x100             /* a status of this size or more IS an UNREAD answer word */

/* THE SLOTS THE WALK READS (the codes of the slots of CNT, ORD, LOC and MATCH; WK_SLOT_ROLES_* are made by the tool: the roles of the key field on the adds action and on the removes action, the form C) */
.set WK_SLOT_OTHER, 0
.set WK_SLOT_ADDS, 1
.set WK_SLOT_REMOVES, 2
.set WK_SLOT_KEY_FIELD, 3
.set WK_SLOT_SCOPE, 4
.set WK_SLOT_OPERATOR, 5
.set WK_SLOT_BOUND, 6
.set WK_SLOT_OPERAND, 7
.set WK_SLOT_OPERAND_PATH, 8
.set WK_SLOT_POLARITY, 9
.set WK_SLOT_ROLES_ADDS, 10
.set WK_SLOT_ROLES_REMOVES, 11
.set WK_SLOT_ACTION, 12              /* LOC: the action whose stream is searched */
.set WK_SLOT_FIELD, 13               /* LOC: the one field compared */
.set WK_SLOT_SOUGHT, 14              /* LOC: the value sought, an act input */
.set WK_SLOT_RELATION, 15            /* MATCH: the relation (a code of WK_C_REL_*) */
.set WK_SLOT_SIDE_A, 16              /* MATCH: side a */
.set WK_SLOT_SIDE_B, 17              /* MATCH: side b */
.set WK_SLOT_UNBUILT, 18             /* a branch of the level that the core lacks */
.set WK_SLOT_CITE, 19                /* a level that refuses: the check parameter whose value is the law cited (the form P; its list holds the number that the asker laid) */
.set WK_SLOT_NOT_FOUND, 20           /* LPK: the answer where no rule bears the key (the form C: WK_C_PASS, any other number is refuse) */
.set WK_SLOT_ABSENT_INPUT, 21        /* LPK: the answer where the act carries no value for the key (the form C: WK_C_PASS, any other number is refuse) */
.set WK_SLOT_FIELD_TRUE, 22          /* SEL: a field that a kept row must read true (the form C: the number of its case) */
.set WK_SLOT_MEMBER_FIELD, 23        /* MATCH over the selected rows: the field of each row that enters the relation (the form C: the number of its case) */

/* THE CONSTANTS OF THE CLOSED LISTS (a code of the slot's own list, never a thing number) */
.set WK_C_ON_MATCH, 1                /* slot-polarity: refuse-on-match; any other polarity refuses on no match */
.set WK_C_THE_COUNT, 1               /* slot-operand: the-count */
.set WK_C_SUM_LIVE, 2                /* slot-operand: the-sum-of-the-live-values */
.set WK_C_REL_MEMBER, 1              /* slot-relation: member */
.set WK_C_REL_IS_TRUE, 2             /* slot-relation: is-true */
.set WK_C_THE_FOUND, 3               /* slot-side-a: the-found */
.set WK_C_THE_READ, 4                /* slot-bound: the-read (the field that the level LPK read) */
.set WK_C_PASS, 1                    /* slot-not-found and slot-absent-input: pass */
.set WK_C_REFUSE, 2                  /* refuse */
.set WK_C_REL_NOT_EQUAL, 5           /* slot-relation: not-equal (over the selected rows; 3 and 4 stay outside the built: the proof lays 3 as a relation the core lacks) */
.set WK_C_REL_EQUAL, 6               /* slot-relation: equal */
.set WK_C_THE_SELECTED, 5            /* slot-side-a: the-selected */
.set WK_KIND_EQUAL, 0                /* a field read of SEL: kept where it equals the key */
.set WK_KIND_TRUE, 1                 /* kept where it reads true */
.set WK_KIND_MEMBER, 2               /* the member field of the match: the rows that equal the key and the rows that do not are noted */

/* THE PLAN'S PLACES (bytes) */
.set WK_OPERATORS, 6                 /* the closed six of derivation_reader.py OPERATORS (OD_COUNT of reader_count.S) */
.set WK_MAXLEVEL, 3
.set WK_MAXENTRY, 12
.set WK_MAXPARAM, 12
.set WK_MAXINPUT, 6
.set WK_MAXVAL, 8
.set WK_MAXSTREAM, 8                 /* SM_CAP of reader_stream.S */
.set WK_H_LEVELS, 0
.set WK_H_ACTOR, 8
.set WK_H_AT, 16
.set WK_H_OP, 24
.set WK_H_STREAM, 32
.set WK_H_LPK_NUMS, 40               /* bytes from the plan's first byte to the numbers of the record that part U's reader takes (RU_NUMS_BYTES of reader_rules.S); 0: none laid */
.set WK_H_LPK_WORK, 48               /* bytes from the plan's first byte to the work area of part U's reader (RU_WORK_BYTES); 0: none laid */
.set WK_HDR_BYTES, 56
.set WK_ENTRY_BYTES, 24
.set WK_EN_SLOT, 0
.set WK_EN_FORM, 8
.set WK_EN_NUMBER, 16
.set WK_LV_CODE, 0
.set WK_LV_NENTRIES, 8
.set WK_LV_ENTRIES, 16
.set WK_LEVEL_BYTES, WK_LV_ENTRIES + WK_MAXENTRY * WK_ENTRY_BYTES
.set WK_PAIR_BYTES, 16
.set WK_PR_NUMBER, 0
.set WK_PR_MARK, 8
.set WK_PARAMS_OFF, WK_HDR_BYTES + WK_MAXLEVEL * WK_LEVEL_BYTES
.set WK_INPUTS_OFF, WK_PARAMS_OFF + WK_MAXPARAM * WK_PAIR_BYTES
.set WK_LS_COUNT, 0
.set WK_LS_VALUES, 8
.set WK_VAL_BYTES, 8
.set WK_LIST_BYTES, WK_LS_VALUES + WK_MAXVAL * WK_VAL_BYTES
.set WK_LISTS_OFF, WK_INPUTS_OFF + WK_MAXINPUT * WK_PAIR_BYTES
.set WK_SR_OP, 0
.set WK_SR_ROLES, 8
.set WK_SROLES_OFF, WK_LISTS_OFF + WK_MAXPARAM * WK_LIST_BYTES
.set WK_CS_OFF, WK_SROLES_OFF + WK_MAXSTREAM * WK_PAIR_BYTES
.set WK_CS_BYTES, 1088               /* the case of aw_lpk_piece (CS_BYTES of reader_rules.S: the proof holds it equal) */
.set WK_MAXREAD, 4                   /* the cases of the plan: one for each field that SEL and the match over its rows read (two compared, one true, one member) */
.set WK_PLAN_BYTES, WK_CS_OFF + WK_MAXREAD * WK_CS_BYTES
/* THE PLACES OF PART U's READER that SEL reads (reader_rules.S: the proof holds each equal to the reader's own) */
.set WK_WORD, 4
.set WK_SEL_BITS, 4096               /* RU_MAXACTS: the rules in force that the map holds */
.set WK_SEL_QWORDS, WK_SEL_BITS / 64
.set WK_RU_RW_LIVE, 16384
.set WK_RU_RL_SIZE, 16
.set WK_RU_RL_IDX, 12
.set WK_RU_RW_ACTS, 81920
.set WK_RU_RA_SIZE, 40
.set WK_RU_RA_LINE, 0
.set WK_RU_RA_XSTATE, 28
.set WK_RU_RA_XNUM, 32
.set WK_RU_CS_KEY_TEXT, 12
.set WK_RU_CS_KEY_NEQ, 20
.set WK_RU_CS_KEY_EQ, 24
.set WK_RU_CS_NVX, 60
.set WK_RU_CS_VX, 576
.set WK_RU_RV_VALUE, 4
.set WK_RU_RV_SIZE, 8

/* THE NUMBERS HANDED TO aw_count_piece (the places CT_NUM_* of reader_count.S, in bytes from nums) */
.set WK_CT_ACT, 0
.set WK_CT_FIELD, 4
.set WK_CT_ROLES, 8
.set WK_CT_VALUE, 12

/* THE NUMBERS HANDED TO aw_stream_piece (the places SM_NUM_* of reader_stream.S, in bytes from nums) and its answer for a stream beyond its cap */
.set WK_SM_OP, 0
.set WK_SM_FIELD, 4
.set WK_SM_ACTION, 8
.set WK_SM_OVER, WK_MAXSTREAM + 1

/* THE FRAME (bytes from %rsp in the body; 8 mod 16 so that %rsp is 16-aligned at each call) */
.set WK_L_COUNT, 0
.set WK_L_HAVE_COUNT, 8
.set WK_L_LAST, 16
.set WK_L_OP, 24
.set WK_L_OP_ST, 32
.set WK_L_BOUND, 40
.set WK_L_BOUND_ST, 48
.set WK_L_REMOVES, 56
.set WK_L_HAS_REMOVES, 64
.set WK_L_ROLES_R, 72
.set WK_L_ACOUNT, 80
.set WK_L_NUMS, 96
.set WK_L_FOUND, 112                 /* 1 when the LOC before read a found act */
.set WK_L_SOUGHT, 120                /* the number of side a of a member */
.set WK_L_SIDEB, 128                 /* the entry of side b */
.set WK_L_IN_MATCH, 136              /* 1 while a MATCH is read (a polarity not laid is UNREAD there, and a match that holds leaves the walk to the next level) */
.set WK_L_NSTREAM, 144
.set WK_L_I, 152
.set WK_L_SNUMS, 160
.set WK_L_STREAM, 176
.set WK_L_CAPPED, 208               /* 1 when side b is a list beyond the cap: the answer is the cap where the decider would give a verdict */
.set WK_L_SELMAP, 216                /* WK_SEL_BITS bits: the rules in force that SEL keeps, by their place in the reader's list */
.set WK_L_SELN, 728                  /* the count of the rules in force */
.set WK_L_K, 736                     /* the number of the case of the read in hand */
.set WK_L_KIND, 744                  /* WK_KIND_* of the read in hand */
.set WK_L_CONT, 752                  /* 0 when the read belongs to SEL, 1 when it is the member field of the match */
.set WK_L_PHASE, 760                 /* 0 while the compared fields are read, 1 while the true fields are */
.set WK_L_FE, 768                    /* the entry from which the next field of the phase is looked for */
.set WK_L_NUMSP, 776                 /* the numbers of the record and the work area of part U's reader */
.set WK_L_WORKP, 784
.set WK_L_CASEP, 792                 /* the case of the read in hand */
.set WK_L_HAVE_SEL, 800              /* 1 once a SEL level has kept its rows */
.set WK_L_FEQ, 808                   /* a selected row equals the key / a selected row does not */
.set WK_L_FNE, 816
.set WK_L_REL, 824                   /* the relation of the match over the selected rows */
.set WK_L_ABS, 832                   /* -DSELPLANT=3 only: a value sought was absent */
.set WK_FRAME, 840

.code64
.text

/* wk_check | in: %rbx the plan | out: %eax 0, or the answer (the plan beyond the caps; the plan stands for the acting actor and none is handed) | clobbers: %rcx %rdx %rsi %rdi */
wk_check:
    movq WK_H_LEVELS(%rbx), %rcx
    cmpq $WK_MAXLEVEL, %rcx
    ja 6f
    xorl %eax, %eax                     /* %eax = 1 when an entry stands for the acting actor */
    leaq WK_HDR_BYTES(%rbx), %rsi
1:
    testq %rcx, %rcx
    je 5f
    movq WK_LV_NENTRIES(%rsi), %rdx
    cmpq $WK_MAXENTRY, %rdx
    ja 6f
    leaq WK_LV_ENTRIES(%rsi), %rdi
2:
    testq %rdx, %rdx
    je 4f
    cmpq $WK_FORM_ACTOR, WK_EN_FORM(%rdi)
    jne 3f
    movl $1, %eax
3:
    addq $WK_ENTRY_BYTES, %rdi
    decq %rdx
    jmp 2b
4:
    addq $WK_LEVEL_BYTES, %rsi
    decq %rcx
    jmp 1b
5:
    testl %eax, %eax
    je 9f                               /* no entry names the actor */
    cmpq $0, WK_H_ACTOR(%rbx)
    jne 9f                              /* the actor is handed */
    movl $WK_ANS_ACTOR, %eax
    ret
6:
    movl $WK_ANS_CAP, %eax
    ret
9:
    xorl %eax, %eax
    ret

/* wk_find | in: %rdi a level, %rsi a slot code, %rdx the entry to start from (0: the first) | out: %rax the first entry of the slot at or after it, 0 when none | clobbers: %rax %rcx */
wk_find:
    movq WK_LV_NENTRIES(%rdi), %rcx
    imulq $WK_ENTRY_BYTES, %rcx
    leaq WK_LV_ENTRIES(%rdi), %rax
    addq %rax, %rcx                     /* %rcx = the end of the entries */
    testq %rdx, %rdx
    je 1f
    movq %rdx, %rax
1:
    cmpq %rcx, %rax
    jae 3f
    cmpq %rsi, WK_EN_SLOT(%rax)
    je 2f
    addq $WK_ENTRY_BYTES, %rax
    jmp 1b
3:
    xorl %eax, %eax
2:
    ret

/* wk_status | in: %rdi an entry, %rbx the plan | out: %rax the number, %rdx the status: WK_ST_OK; WK_ST_NONE (the mark NONE); WK_ST_ABSENT (the mark ABSENT); or an UNREAD answer word (the mark is
 * WK_MARK_UNREAD + a cause, or the entry names no value) | clobbers: %rax %rcx %rdx */
wk_status:
    movq WK_EN_FORM(%rdi), %rcx
    movq WK_EN_NUMBER(%rdi), %rax
    cmpq $WK_FORM_C, %rcx
    je 5f
    cmpq $WK_FORM_P, %rcx
    je 2f
    cmpq $WK_FORM_I, %rcx
    jne 4f
    cmpq $WK_MAXINPUT, %rax
    jae 4f
    imulq $WK_PAIR_BYTES, %rax
    leaq WK_INPUTS_OFF(%rbx,%rax), %rcx
    jmp 3f
2:
    cmpq $WK_MAXPARAM, %rax
    jae 4f
    imulq $WK_PAIR_BYTES, %rax
    leaq WK_PARAMS_OFF(%rbx,%rax), %rcx
3:
    movq WK_PR_MARK(%rcx), %rdx
    movq WK_PR_NUMBER(%rcx), %rax
    cmpq $WK_MARK_UNREAD, %rdx
    jae 6f
    cmpq $WK_MARK_ABSENT, %rdx
    je 7f
    cmpq $WK_MARK_NONE, %rdx
    je 8f
5:
    xorl %edx, %edx                     /* a constant, or a value with its mark clear */
    ret
4:
    xorl %eax, %eax                     /* an entry that names no value */
    movq $WK_ANS_CAP, %rdx
    ret
6:
    subq $WK_MARK_UNREAD, %rdx          /* the decider's own refusal: the cause number as the answer */
    shlq $WK_CAUSE_SHIFT, %rdx
    orq $WK_UNREAD, %rdx
    ret
7:
    movl $WK_ST_ABSENT, %edx
    ret
8:
    movl $WK_ST_NONE, %edx
    ret

/* wk_strict | in: %rdi an entry | out: as wk_status, but an act input with no value is the answer UNREAD (the decider's c.one reads no absent input) | clobbers: as wk_status */
wk_strict:
    call wk_status
    cmpq $WK_ST_ABSENT, %rdx
    jne 1f
    movq $WK_ANS_NO_INPUT, %rdx
1:
    ret

/* wk_need | in: %rdi a level, %rsi a slot code | out: as wk_strict; a slot not laid is WK_ST_NOT_LAID | clobbers: %rax %rcx %rdx %rdi */
wk_need:
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je 1f
    movq %rax, %rdi
    jmp wk_strict
1:
    xorl %eax, %eax
    movl $WK_ST_NOT_LAID, %edx
    ret

/* wk_sroles | in: %rdi an operation's number (zero-extended), %rbx the plan | out: %eax the roles of the field compared on that operation as the plan lists them, 0 where it lists none | clobbers: %rax %rcx %rsi */
wk_sroles:
    leaq WK_SROLES_OFF(%rbx), %rsi
    movl $WK_MAXSTREAM, %ecx
1:
    testl %ecx, %ecx
    je 3f
    cmpq %rdi, WK_SR_OP(%rsi)
    je 2f
    addq $WK_PAIR_BYTES, %rsi
    decl %ecx
    jmp 1b
2:
    movl WK_SR_ROLES(%rsi), %eax
    ret
3:
    xorl %eax, %eax
    ret

.global aw_walk_instance
.type aw_walk_instance, @function
aw_walk_instance:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $WK_FRAME, %rsp
    movq %rdi, %rbp                     /* %rbp = the pieces */
    movl %esi, %r12d                    /* %r12d = nrows */
    movl %edx, %r13d                    /* %r13d = the line */
    movq %rcx, %rbx                     /* %rbx = the plan */
    movq $0, WK_L_COUNT(%rsp)
    movq $0, WK_L_HAVE_COUNT(%rsp)
    movq $0, WK_L_LAST(%rsp)
    movq $0, WK_L_FOUND(%rsp)
    movq $0, WK_L_IN_MATCH(%rsp)
    movq $0, WK_L_CAPPED(%rsp)
    movq $0, WK_L_HAVE_SEL(%rsp)
    call wk_check
    testl %eax, %eax
    jne .Lreturn
    movq WK_H_LEVELS(%rbx), %r15        /* %r15 = the levels left */
    leaq WK_HDR_BYTES(%rbx), %r14       /* %r14 = the level read */
.Llevel:
    testq %r15, %r15
    je .Lend_of_plan
    movq WK_LV_CODE(%r14), %rax
    cmpq $WK_LEVEL_CNT, %rax
    je .Lcnt
    cmpq $WK_LEVEL_ORD, %rax
    je .Lord
    cmpq $WK_LEVEL_LOC, %rax
    je .Lloc
    cmpq $WK_LEVEL_MATCH, %rax
    je .Lmatch
#ifndef LPKPLANT
    cmpq $WK_LEVEL_LPK, %rax
    je .Llpk
#endif
    cmpq $WK_LEVEL_SEL, %rax
    je .Lsel
    jmp .Lans_level_not_built           /* a level that the core lacks, answered with its code */
.Lnext:
    addq $WK_LEVEL_BYTES, %r14
    decq %r15
    jmp .Llevel
.Lend_of_plan:
#ifdef PLANT
    movl WK_L_LAST(%rsp), %eax          /* PLANT: the last verdict stands */
    testl %eax, %eax
    jne .Lreturn
#endif
    movl $WK_ANS_NO_VERDICT, %eax       /* no level of the plan ended in a verdict */
    jmp .Lreturn

/* CNT: the acts of the adds action less the acts of the removes action, by the readers of part Q */
.Lcnt:
    movq $0, WK_L_HAS_REMOVES(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_REMOVES, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lcnt_adds                       /* the slot is not laid: no row removes */
    movq %rax, %r8                      /* %r8 = the first detail of the slot: the one the decider reads */
    movq %rax, %rdx
1:
    cmpq $WK_FORM_P, WK_EN_FORM(%rdx)
    jne 3f                              /* a detail that is no check parameter: the slot is laid */
    movq WK_EN_NUMBER(%rdx), %rcx
    cmpq $WK_MAXPARAM, %rcx
    jae 3f
    imulq $WK_PAIR_BYTES, %rcx
    cmpq $WK_MARK_MISSING, WK_PARAMS_OFF+WK_PR_MARK(%rbx,%rcx)
    jne 3f                              /* a parameter the instance carries: the slot is laid */
    addq $WK_ENTRY_BYTES, %rdx          /* this detail names a parameter the instance does not carry: the next detail */
    movq %r14, %rdi
    movl $WK_SLOT_REMOVES, %esi
    call wk_find
    testq %rax, %rax
    je .Lcnt_adds                       /* every detail names a missing parameter: no row removes */
    movq %rax, %rdx
    jmp 1b
3:
    movq %r8, %rdi
    call wk_strict
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    movl %eax, WK_L_REMOVES(%rsp)
    movq $1, WK_L_HAS_REMOVES(%rsp)
.Lcnt_adds:
    movq %r14, %rdi
    movl $WK_SLOT_ADDS, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_NOT_LAID, %rdx
    je .Lans_not_laid
    movl %eax, WK_L_NUMS+WK_CT_ACT(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_KEY_FIELD, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_NOT_LAID, %rdx
    je .Lans_not_laid
    movl %eax, WK_L_NUMS+WK_CT_FIELD(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_SCOPE, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_NOT_LAID, %rdx
    je .Lans_not_laid
    movl %eax, WK_L_NUMS+WK_CT_VALUE(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_ROLES_ADDS, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_NOT_LAID, %rdx
    je .Lans_not_laid
    movl %eax, WK_L_NUMS+WK_CT_ROLES(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_ROLES_REMOVES, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    movl %eax, WK_L_ROLES_R(%rsp)       /* not laid: no removes to count, the roles are not read */
    movq %rbp, %rdi
    movl %r12d, %esi
    movl %r13d, %edx
    leaq WK_L_NUMS(%rsp), %rcx
    call aw_count_piece
    movl %eax, WK_L_ACOUNT(%rsp)
    cmpq $0, WK_L_HAS_REMOVES(%rsp)
    je 2f
    movl WK_L_REMOVES(%rsp), %eax
    movl %eax, WK_L_NUMS+WK_CT_ACT(%rsp)
    movl WK_L_ROLES_R(%rsp), %eax
    movl %eax, WK_L_NUMS+WK_CT_ROLES(%rsp)
    movq %rbp, %rdi
    movl %r12d, %esi
    movl %r13d, %edx
    leaq WK_L_NUMS(%rsp), %rcx
    call aw_count_piece
    movl %eax, %ecx
    movl WK_L_ACOUNT(%rsp), %eax
    subl %ecx, %eax                     /* the adds less the removes: a count may fall below zero */
    movl %eax, WK_L_ACOUNT(%rsp)
2:
    movslq WK_L_ACOUNT(%rsp), %rax
    movq %rax, WK_L_COUNT(%rsp)
    movq $1, WK_L_HAVE_COUNT(%rsp)
    jmp .Lnext                          /* CNT sets no verdict */

/* LOC: the acts of the action's stream whose field took the value before the line, by the readers of parts Q and X; it sets no verdict (the branches of the plans of value_domain and require_prior) */
.Lloc:
    movq %r14, %rdi
    movl $WK_SLOT_UNBUILT, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    jne .Lans_level_not_built           /* a branch of the level that the core lacks */
    movq %r14, %rdi
    movl $WK_SLOT_ACTION, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_NOT_LAID, %rdx
    je .Lans_not_laid
    movl %eax, WK_L_NUMS+WK_CT_ACT(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_SOUGHT, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_not_laid
    movq %rax, %rdi
    call wk_status                      /* the value sought is read leniently: an absent value is the slot's own answer, and no slot gives one here */
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_ABSENT, %rdx
    je .Lans_no_sought
    movl %eax, WK_L_NUMS+WK_CT_VALUE(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_FIELD, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_NOT_LAID, %rdx
    je .Lans_not_laid
    movl %eax, WK_L_NUMS+WK_CT_FIELD(%rsp)
    movl WK_H_OP(%rbx), %eax            /* the stream: the action itself and the operations whose definition row names it, read from the rows below the line (R1) */
    movl %eax, WK_L_SNUMS+WK_SM_OP(%rsp)
    movl WK_H_STREAM(%rbx), %eax
    movl %eax, WK_L_SNUMS+WK_SM_FIELD(%rsp)
    movl WK_L_NUMS+WK_CT_ACT(%rsp), %eax
    movl %eax, WK_L_SNUMS+WK_SM_ACTION(%rsp)
    movq %rbp, %rdi
    movl %r12d, %esi
    movl %r13d, %edx
    leaq WK_L_SNUMS(%rsp), %rcx
    leaq WK_L_STREAM(%rsp), %r8
    call aw_stream_piece
    cmpl $WK_SM_OVER, %eax
    jae .Lans_cap                       /* a stream beyond the cap */
    movl %eax, WK_L_NSTREAM(%rsp)
#ifdef PLANT
    movl $1, WK_L_NSTREAM(%rsp)         /* PLANT: the stream is not read: the action's own acts only */
#endif
    movl $0, WK_L_I(%rsp)
.Lloc_each:
    movl WK_L_I(%rsp), %ecx
    cmpl WK_L_NSTREAM(%rsp), %ecx
    jae .Lnext                          /* none counts: not found, and LOC sets no verdict */
    movl WK_L_STREAM(%rsp,%rcx,4), %edi
    movl %edi, WK_L_NUMS+WK_CT_ACT(%rsp)
    call wk_sroles
    movl %eax, WK_L_NUMS+WK_CT_ROLES(%rsp)
    movq %rbp, %rdi
    movl %r12d, %esi
    movl %r13d, %edx
    leaq WK_L_NUMS(%rsp), %rcx
    call aw_count_piece
    testl %eax, %eax
    jne .Lloc_found
    incl WK_L_I(%rsp)
    jmp .Lloc_each
.Lloc_found:
    movq $1, WK_L_FOUND(%rsp)
    jmp .Lnext

/* MATCH: the relation member (side a an act input against the values of a check parameter) or is-true (the found flag), then the polarity */
.Lmatch:
    movq $1, WK_L_IN_MATCH(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_UNBUILT, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    jne .Lans_level_not_built           /* a branch of the level that the core lacks */
    movq %r14, %rdi
    movl $WK_SLOT_RELATION, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_not_laid
    cmpq $WK_C_REL_NOT_EQUAL, WK_EN_NUMBER(%rax)
    je .Lmsel
    cmpq $WK_C_REL_EQUAL, WK_EN_NUMBER(%rax)
    je .Lmsel
    cmpq $WK_C_REL_IS_TRUE, WK_EN_NUMBER(%rax)
    je .Lmatch_found
    cmpq $WK_C_REL_MEMBER, WK_EN_NUMBER(%rax)
    jne .Lans_level_not_built           /* a relation that the core lacks */
    movq %r14, %rdi
    movl $WK_SLOT_SIDE_B, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_not_laid                   /* the relation asks a second side and none is laid */
    movq %rax, WK_L_SIDEB(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_SIDE_A, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_NOT_LAID, %rdx
    je .Lans_not_laid
    movq %rax, WK_L_SOUGHT(%rsp)
    movq WK_L_SIDEB(%rsp), %rdi
    call wk_status
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    movq WK_L_SIDEB(%rsp), %rax
    movq WK_EN_NUMBER(%rax), %rcx       /* the place of the parameter: its list */
    cmpq $WK_MAXPARAM, %rcx
    jae .Lans_cap
    imulq $WK_LIST_BYTES, %rcx
    leaq WK_LISTS_OFF(%rbx,%rcx), %rsi
    movq WK_LS_COUNT(%rsi), %rcx
    xorl %eax, %eax                     /* %eax = whether side a is a member of the list */
    cmpq $WK_MAXVAL, %rcx
    jbe 3f
    movq $1, WK_L_CAPPED(%rsp)          /* a parameter beyond the cap: the answer is the cap where the decider would give a verdict (a polarity not laid is its own cause first) */
    jmp .Lord_polarity
3:
    movq WK_L_SOUGHT(%rsp), %rdx
1:
    testq %rcx, %rcx
    je .Lord_polarity
    cmpq %rdx, WK_LS_VALUES(%rsi)
    je 2f
    addq $WK_VAL_BYTES, %rsi
    decq %rcx
    jmp 1b
2:
    movl $1, %eax
    jmp .Lord_polarity
.Lmatch_found:
    movl WK_L_FOUND(%rsp), %eax         /* is-true of the found flag: no LOC before it leaves it not found */
    jmp .Lord_polarity

/* LPK: the latest rule in force whose field equals the key, by part U's reader (aw_lpk_piece); it sets a verdict only where the plan lays an answer for no rule or for no key (slot-not-found, slot-absent-input) */
.Llpk:
    movq $0, WK_L_IN_MATCH(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_UNBUILT, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    jne .Lans_level_not_built           /* a branch of the level that the core lacks */
    movq %r14, %rdi
    movl $WK_SLOT_FIELD, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lnext                           /* no field compared: no key is asked, the level reads nothing (c.lpk = None) */
    movq %r14, %rdi
    movl $WK_SLOT_SOUGHT, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_not_laid
    movq %rax, %rdi
    call wk_status                      /* the key, read leniently: an absent value is the slot's own answer */
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_ABSENT, %rdx
    je .Llpk_absent
    movq %r14, %rdi
    movl $WK_SLOT_FIELD, %esi
    xorl %edx, %edx
    call wk_find
    movq %rax, %rdi
    call wk_status                      /* the field compared: the decider's own refusal of its reading comes before the rules are read */
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    movq WK_H_LPK_NUMS(%rbx), %rdx
    testq %rdx, %rdx
    je .Lans_not_laid
    movq WK_H_LPK_WORK(%rbx), %r8
    testq %r8, %r8
    je .Lans_not_laid
    addq %rbx, %rdx                     /* the numbers of the record */
    addq %rbx, %r8                      /* the work area */
    leaq WK_CS_OFF(%rbx), %rcx          /* the case */
    movq %rbp, %rdi
    movl %r12d, %esi
    call aw_lpk_piece
    cmpl $WK_RU_UNREAD, %eax
    je .Lans_rule_unread
    cmpl $WK_RU_REFUSED, %eax
    je .Lans_cap
    testl %eax, %eax
    jne .Lnext                          /* a rule bears the key: the next level */
    movq %r14, %rdi
    movl $WK_SLOT_NOT_FOUND, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_no_answer                  /* no rule bears the key and no answer is laid for it */
    jmp .Llpk_answer
.Llpk_absent:
    movq %r14, %rdi
    movl $WK_SLOT_ABSENT_INPUT, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_no_sought                  /* the act carries no value for the key and no answer is laid for it */
.Llpk_answer:                           /* %rax the entry of the answer: a verdict that the level assigns itself (the decider assigns it, it does not end it: no cite) */
    cmpq $WK_C_PASS, WK_EN_NUMBER(%rax)
    movl $WK_FAILS, %eax
    jne .Lreturn
    movl $WK_PASSES, %eax
    jmp .Lreturn

/* SEL: the rules in force whose fields equal the values sought and read true (aw_rules_piece, called for each field read); it sets a verdict only where a value sought is absent and the plan lays an answer for it */
.Lsel:
    movq $0, WK_L_IN_MATCH(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_UNBUILT, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    jne .Lans_level_not_built           /* a branch of the level that the core lacks (the rows of an operation's acts, a form of a slot) */
    movq %r14, %rdi
    movl $WK_SLOT_SOUGHT, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_not_laid                   /* the slots that SEL cannot run without: the value sought and the field compared */
    movq %r14, %rdi
    movl $WK_SLOT_FIELD, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_not_laid
    movq $0, WK_L_ABS(%rsp)
    xorl %edx, %edx
    xorl %r9d, %r9d                     /* %r9d = 1 when a value sought is absent */
.Lsel_s1:                               /* the values sought, in order: the first refusal of a read answers; an absent value is read after all of them (sought_list) */
    movq %r14, %rdi
    movl $WK_SLOT_SOUGHT, %esi
    call wk_find
    testq %rax, %rax
    je .Lsel_s1_done
    movq %rax, %r8
    movq %rax, %rdi
    call wk_status
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_ABSENT, %rdx
    jne 1f
    movl $1, %r9d
1:
    leaq WK_ENTRY_BYTES(%r8), %rdx
    jmp .Lsel_s1
.Lsel_s1_done:
    testl %r9d, %r9d
    je .Lsel_rules
#if SELPLANT == 3
    movq $1, WK_L_ABS(%rsp)             /* PLANT 3: an absent value is read as a match */
    jmp .Lsel_rules
#endif
    movq %r14, %rdi
    movl $WK_SLOT_ABSENT_INPUT, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_no_sought                  /* the act carries no value and no answer is laid for it */
    jmp .Llpk_answer                    /* the kind's own answer: a verdict that the level assigns (no cite) */
.Lsel_rules:
    movq WK_H_LPK_NUMS(%rbx), %rdx
    testq %rdx, %rdx
    je .Lans_not_laid
    movq WK_H_LPK_WORK(%rbx), %r8
    testq %r8, %r8
    je .Lans_not_laid
    addq %rbx, %rdx                     /* the numbers of the record */
    addq %rbx, %r8                      /* the work area */
    movq %rdx, WK_L_NUMSP(%rsp)
    movq %r8, WK_L_WORKP(%rsp)
    movq %rbp, %rdi
    movl %r12d, %esi
    leaq WK_CS_OFF(%rbx), %rcx          /* the rules in force (rules_in_force comes before the fields): the bound and the view of rule_id are every case's */
    call aw_rules_piece
    cmpl $WK_RU_UNREAD, %eax
    je .Lans_rule_unread
    cmpl $WK_RU_REFUSED, %eax
    je .Lans_cap
    movl %eax, WK_L_SELN(%rsp)
    leaq WK_L_SELMAP(%rsp), %rdi
    xorl %eax, %eax
    movl $WK_SEL_QWORDS, %ecx
    rep stosq
    xorl %ecx, %ecx
1:
    cmpl WK_L_SELN(%rsp), %ecx          /* every rule in force is a row to select from */
    jae 2f
    btsl %ecx, WK_L_SELMAP(%rsp)
    incl %ecx
    jmp 1b
2:
    xorl %edx, %edx
.Lsel_f1:                               /* the fields compared (fields_list): a refusal of a read answers before any rule is read */
    movq %r14, %rdi
    movl $WK_SLOT_FIELD, %esi
    call wk_find
    testq %rax, %rax
    je .Lsel_f1_done
    movq %rax, %r8
    movq %rax, %rdi
    call wk_status
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    leaq WK_ENTRY_BYTES(%r8), %rdx
    jmp .Lsel_f1
.Lsel_f1_done:
    movq $0, WK_L_PHASE(%rsp)
    movq $0, WK_L_FE(%rsp)
#if SELPLANT == 3
    cmpq $0, WK_L_ABS(%rsp)
    jne .Lsel_tru0                      /* PLANT 3: the compared fields are not read, every rule stays */
#endif
.Lsel_cmp:
    movq %r14, %rdi
    movl $WK_SLOT_FIELD, %esi
    movq WK_L_FE(%rsp), %rdx
    call wk_find
    testq %rax, %rax
    je .Lsel_tru0
    leaq WK_ENTRY_BYTES(%rax), %rdx
    movq %rdx, WK_L_FE(%rsp)
    movq %rax, %r8
#if SELPLANT == 2
    movq %r14, %rdi
    movl $WK_SLOT_FIELD, %esi
    call wk_find                        /* %rdx: the entry after this one */
    testq %rax, %rax
    je .Lsel_tru0                       /* PLANT 2: the last field compared is ignored */
#endif
    movq %r8, %rdi
    call wk_status                      /* %rax: the number of the field's case */
    movl %eax, WK_L_K(%rsp)
    movl $WK_KIND_EQUAL, WK_L_KIND(%rsp)
    movq $0, WK_L_CONT(%rsp)
    jmp .Lsel_pass
.Lsel_tru0:
    movq $1, WK_L_PHASE(%rsp)
    movq $0, WK_L_FE(%rsp)
.Lsel_tru:
    movq %r14, %rdi
    movl $WK_SLOT_FIELD_TRUE, %esi
    movq WK_L_FE(%rsp), %rdx
    call wk_find
    testq %rax, %rax
    je .Lsel_done
    leaq WK_ENTRY_BYTES(%rax), %rdx
    movq %rdx, WK_L_FE(%rsp)
    movq WK_EN_NUMBER(%rax), %rax
    movl %eax, WK_L_K(%rsp)
    movl $WK_KIND_TRUE, WK_L_KIND(%rsp)
    movq $0, WK_L_CONT(%rsp)
    jmp .Lsel_pass
.Lsel_done:
    movq $1, WK_L_HAVE_SEL(%rsp)
    jmp .Lnext                          /* SEL sets no verdict: the rows stay for the next level */

/* the pass of one field read: aw_rules_piece with the case WK_L_K (the rules in force and, for each, the field of the case), then each rule whose bit is set is judged by WK_L_KIND; a rule whose field the case's view marks unreadable answers UNREAD.
 * in: WK_L_K, WK_L_KIND, WK_L_CONT, WK_L_PHASE, the numbers and the work area in the frame | out: the map of the rows kept; WK_L_FEQ, WK_L_FNE for the member field | then the SEL loop of the phase, or the match over the rows (WK_L_CONT) */
.Lsel_pass:
    movl WK_L_K(%rsp), %eax
    cmpl $WK_MAXREAD, %eax
    jae .Lans_cap                       /* a read beyond the plan's cases */
    imulq $WK_CS_BYTES, %rax
    leaq WK_CS_OFF(%rbx,%rax), %rcx
    movq %rcx, WK_L_CASEP(%rsp)
    movq %rbp, %rdi
    movl %r12d, %esi
    movq WK_L_NUMSP(%rsp), %rdx
    movq WK_L_WORKP(%rsp), %r8
    call aw_rules_piece
    cmpl $WK_RU_UNREAD, %eax
    je .Lans_rule_unread
    cmpl $WK_RU_REFUSED, %eax
    je .Lans_cap
    movl %eax, WK_L_SELN(%rsp)
    movq WK_L_WORKP(%rsp), %r10
    movq WK_L_CASEP(%rsp), %r11
    movl $0, WK_L_FEQ(%rsp)
    movl $0, WK_L_FNE(%rsp)
    xorl %ecx, %ecx
.Lsp_rule:
    cmpl WK_L_SELN(%rsp), %ecx
    jae .Lsp_done
    btl %ecx, WK_L_SELMAP(%rsp)
    jnc .Lsp_next
    movq %rcx, %rdx
    imulq $WK_RU_RL_SIZE, %rdx
    movl WK_RU_RW_LIVE+WK_RU_RL_IDX(%r10,%rdx), %edx
    imulq $WK_RU_RA_SIZE, %rdx
    leaq WK_RU_RW_ACTS(%r10,%rdx), %rsi
    movl WK_RU_RA_LINE(%rsi), %r8d      /* the rule's line */
    cmpl $0, WK_RU_RA_XSTATE(%rsi)
    je .Lsp_view
    movl WK_RU_RA_XNUM(%rsi), %eax      /* the field the rule carries */
    jmp .Lsp_have
.Lsp_view:                              /* else the made field of the case's view (a line and a number), as aw_lpk_piece reads it */
    movl WK_RU_CS_NVX(%r11), %r9d
    leaq WK_RU_CS_VX(%r11), %rdx
.Lsp_vf:
    testl %r9d, %r9d
    je .Lsp_none
    cmpl %r8d, (%rdx)
    je .Lsp_vfound
    addq $WK_RU_RV_SIZE, %rdx
    decl %r9d
    jmp .Lsp_vf
.Lsp_none:
    xorl %eax, %eax                     /* no value */
    jmp .Lsp_have
.Lsp_vfound:
    movl WK_RU_RV_VALUE(%rdx), %eax
    cmpl $WK_RU_UNREAD, %eax
    je .Lans_rule_unread
.Lsp_have:                              /* %eax the field's number, 0 for none; %edx = 1 when it is an identity of the key (the text, or a whole number's texts) or, for the true read, of the list of false words */
    xorl %edx, %edx
    testl %eax, %eax
    je .Lsp_kind
    movl WK_RU_CS_KEY_TEXT(%r11), %esi
    testl %esi, %esi
    je 1f
    cmpl %esi, %eax
    je 3f
1:
    movl WK_RU_CS_KEY_NEQ(%r11), %r9d
    leaq WK_RU_CS_KEY_EQ(%r11), %rsi
2:
    testl %r9d, %r9d
    je .Lsp_kind
    cmpl %eax, (%rsi)
    je 3f
    addq $WK_WORD, %rsi
    decl %r9d
    jmp 2b
3:
    movl $1, %edx
.Lsp_kind:
    movl WK_L_KIND(%rsp), %esi
    cmpl $WK_KIND_TRUE, %esi
    je .Lsp_true
    ja .Lsp_member
#if SELPLANT == 1
    testl %edx, %edx                    /* PLANT 1: the rows that do NOT match are kept */
    jne .Lsp_clear
    jmp .Lsp_next
#else
    testl %edx, %edx
    jne .Lsp_next
    jmp .Lsp_clear
#endif
.Lsp_true:
    testl %eax, %eax
    je .Lsp_clear                       /* no field: not true */
    testl %edx, %edx
    jne .Lsp_clear                      /* a word that reads false */
    jmp .Lsp_next
.Lsp_member:
    testl %edx, %edx
    je 4f
    movl $1, WK_L_FEQ(%rsp)
    jmp .Lsp_next
4:
    movl $1, WK_L_FNE(%rsp)
    jmp .Lsp_next
.Lsp_clear:
    btrl %ecx, WK_L_SELMAP(%rsp)
.Lsp_next:
    incl %ecx
    jmp .Lsp_rule
.Lsp_done:
    cmpq $0, WK_L_CONT(%rsp)
    jne .Lmsel_after
    cmpq $0, WK_L_PHASE(%rsp)
    je .Lsel_cmp
    jmp .Lsel_tru

/* MATCH over the selected rows (the relation not-equal or equal, side a the-selected, one member field; the quantifier some-member): the relation holds when SOME selected row has the field (not) equal to side b. Side b is read only where a row is selected. */
.Lmsel:
    movq WK_EN_NUMBER(%rax), %rax
    movq %rax, WK_L_REL(%rsp)
    cmpq $0, WK_L_HAVE_SEL(%rsp)
    je .Lans_level_not_built            /* no SEL before the match: the selected rows are no reading of the core */
    movq %r14, %rdi
    movl $WK_SLOT_SIDE_A, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_not_laid
    cmpq $WK_C_THE_SELECTED, WK_EN_NUMBER(%rax)
    jne .Lans_level_not_built
    xorl %ecx, %ecx
    xorl %edx, %edx                     /* %edx = the rows selected */
.Lms_cnt:
    cmpl WK_L_SELN(%rsp), %ecx
    jae .Lms_cnt_done
    btl %ecx, WK_L_SELMAP(%rsp)
    jnc 1f
    incl %edx
1:
    incl %ecx
    jmp .Lms_cnt
.Lms_cnt_done:
    testl %edx, %edx
    je .Lms_none                        /* the relation is asked of no member: it does not hold, and side b is not read */
    movq %r14, %rdi
    movl $WK_SLOT_MEMBER_FIELD, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_not_laid
    movq WK_EN_NUMBER(%rax), %rax
    movl %eax, WK_L_K(%rsp)
    movl $WK_KIND_MEMBER, WK_L_KIND(%rsp)
    movq $1, WK_L_CONT(%rsp)
    jmp .Lsel_pass
.Lms_none:
    xorl %eax, %eax
    jmp .Lord_polarity
.Lmsel_after:                           /* the member fields are read: side b, the act's input (an absent input is UNREAD, the decider's c.values) */
    movq %r14, %rdi
    movl $WK_SLOT_SIDE_B, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lans_not_laid
    movq %rax, %rdi
    call wk_strict
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    xorl %eax, %eax
    cmpq $WK_C_REL_EQUAL, WK_L_REL(%rsp)
    jne 1f
    cmpl $0, WK_L_FEQ(%rsp)
    setne %al
    jmp .Lord_polarity
1:
    cmpl $0, WK_L_FNE(%rsp)
    setne %al
    jmp .Lord_polarity

/* ORD: the operand against the bound by the operator, the polarity gives the verdict */
.Lord:
    movq $0, WK_L_IN_MATCH(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_OPERATOR, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    movq %rax, WK_L_OP(%rsp)
    movq %rdx, WK_L_OP_ST(%rsp)
    movq %r14, %rdi
    movl $WK_SLOT_BOUND, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je 5f
    cmpq $WK_FORM_C, WK_EN_FORM(%rax)
    jne 5f
    cmpq $WK_C_THE_READ, WK_EN_NUMBER(%rax)
    je .Lans_the_read                   /* the bound is the field that LPK read: no reader of the core gives a rule's field */
5:
    movq %r14, %rdi
    movl $WK_SLOT_BOUND, %esi
    call wk_need
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    movq %rax, WK_L_BOUND(%rsp)
    movq %rdx, WK_L_BOUND_ST(%rsp)
    cmpq $0, WK_L_OP_ST(%rsp)
    jne .Lans_operator                  /* no operator, or a text outside the closed six */
    cmpq $WK_OPERATORS, WK_L_OP(%rsp)
    jae .Lans_operator
    cmpq $0, WK_L_BOUND_ST(%rsp)
    jne .Lans_bound                     /* a bound that is no whole number */
    movq %r14, %rdi
    movl $WK_SLOT_OPERAND, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lord_count                      /* no operand laid: the count */
    cmpq $WK_FORM_I, WK_EN_FORM(%rax)
    je .Lord_input
    cmpq $WK_FORM_C, WK_EN_FORM(%rax)
    jne .Lord_count
    cmpq $WK_C_SUM_LIVE, WK_EN_NUMBER(%rax)
    jne .Lord_count
    jmp .Lans_no_live                   /* the sum of the live values: no LIVE level is built here */
.Lord_count:
    cmpq $0, WK_L_HAVE_COUNT(%rsp)
    je .Lans_ord_no_count               /* no CNT before this level */
    movq WK_L_COUNT(%rsp), %rdi
    jmp .Lord_compare
.Lord_input:
    movq %rax, %r8                      /* %r8 = the operand's entry, kept across the path scan */
    xorl %edx, %edx
1:
    movq %r14, %rdi
    movl $WK_SLOT_OPERAND_PATH, %esi
    call wk_find
    testq %rax, %rax
    je 3f
    cmpq $WK_FORM_P, WK_EN_FORM(%rax)
    jne 2f
    movq WK_EN_NUMBER(%rax), %rcx
    cmpq $WK_MAXPARAM, %rcx
    jae 2f
    imulq $WK_PAIR_BYTES, %rcx
    cmpq $WK_MARK_MISSING, WK_PARAMS_OFF+WK_PR_MARK(%rbx,%rcx)
    jne .Lans_path                      /* a path parameter the instance carries: no reading here */
2:
    leaq WK_ENTRY_BYTES(%rax), %rdx
    jmp 1b
3:
    movq %r8, %rdi
    call wk_status
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    cmpq $WK_ST_NONE, %rdx
    je .Lans_input_not_number
    cmpq $WK_ST_ABSENT, %rdx
    je .Lord_absent
    movq %rax, %rdi
.Lord_compare:                          /* %rdi the operand */
    movl WK_L_OP(%rsp), %esi
    movq WK_L_BOUND(%rsp), %rdx
    call aw_order_number
    jmp .Lord_polarity
.Lord_absent:
    xorl %eax, %eax                     /* an ordering asked of no value does not hold */
.Lord_polarity:                         /* %eax whether the ordering (or the match) holds */
    movl %eax, %r8d
    movq %r14, %rdi
    movl $WK_SLOT_POLARITY, %esi
    xorl %edx, %edx
    call wk_find
    xorl %r9d, %r9d                     /* %r9d = 1 when the polarity is refuse-on-match */
    testq %rax, %rax
    je 4f
    cmpq $WK_FORM_C, WK_EN_FORM(%rax)
    jne 4f
    cmpq $WK_C_ON_MATCH, WK_EN_NUMBER(%rax)
    jne 1f
    movl $1, %r9d
    jmp 1f
4:
    cmpq $0, WK_L_IN_MATCH(%rsp)
    jne .Lans_no_polarity               /* a match with no polarity laid is UNREAD; an ordering refuses on no match */
1:
    xorl %r9d, %r8d                     /* refuse = holds if refuse-on-match, else not holds */
    xorl $1, %r8d
    movl $WK_PASSES, %eax
    testl %r8d, %r8d
    je .Lverdict
    movl $WK_FAILS, %eax
.Lverdict:                              /* %eax PASSES or FAILS */
    cmpq $0, WK_L_CAPPED(%rsp)
    jne .Lans_cap
    cmpq $0, WK_L_IN_MATCH(%rsp)
    je 2f
    cmpl $WK_PASSES, %eax
    jne 2f
    cmpq $1, %r15
    ja .Lnext                           /* a match that holds leaves it to the next level (the decider's R15); the last level's verdict is the kind's */
2:
#ifdef PLANT
    movl %eax, WK_L_LAST(%rsp)          /* PLANT: carry on, the last verdict stands */
    jmp .Lnext
#else
    jmp .Lverdict_end
#endif
.Lverdict_end:                          /* %eax PASSES or FAILS: a refusal of a level that bears slot-cite gives the number of the value (the decider's end(), line 1042) */
    cmpl $WK_FAILS, %eax
    jne .Lreturn
    cmpq $0, WK_L_IN_MATCH(%rsp)
    je .Lreturn                         /* only a MATCH ends through end(): the decider's ORD assigns its verdict and cites none */
    movq %r14, %rdi
    movl $WK_SLOT_CITE, %esi
    xorl %edx, %edx
    call wk_find
    testq %rax, %rax
    je .Lret_fails
    cmpq $WK_FORM_P, WK_EN_FORM(%rax)
    jne .Lret_fails                     /* only the form P gives a cite */
    movq %rax, %r8
    movq %rax, %rdi
    call wk_status                      /* a parameter that the instance does not carry is the decider's refusal (an UNREAD answer) */
    cmpq $WK_ST_ANSWER, %rdx
    jae .Lanswer_rdx
    movq WK_EN_NUMBER(%r8), %rcx
    cmpq $WK_MAXPARAM, %rcx
    jae .Lret_fails
    imulq $WK_LIST_BYTES, %rcx
    leaq WK_LISTS_OFF(%rbx,%rcx), %rsi
    cmpq $0, WK_LS_COUNT(%rsi)
    je .Lret_fails                      /* no value: the check's own cite stands */
    movq WK_LS_VALUES(%rsi), %rax
    shlq $WK_CITE_SHIFT, %rax
    orq $WK_FAILS, %rax
    jmp .Lreturn
.Lret_fails:
    movl $WK_FAILS, %eax
    jmp .Lreturn
.Lanswer_rdx:
    movl %edx, %eax
    jmp .Lreturn
.Lans_operator:
    movl $WK_ANS_OPERATOR, %eax
    jmp .Lreturn
.Lans_bound:
    movl $WK_ANS_BOUND, %eax
    jmp .Lreturn
.Lans_path:
    movl $WK_ANS_PATH, %eax
    jmp .Lreturn
.Lans_input_not_number:
    movl $WK_ANS_INPUT_NOT_NUMBER, %eax
    jmp .Lreturn
.Lans_no_live:
    movl $WK_ANS_NO_LIVE, %eax
    jmp .Lreturn
.Lans_ord_no_count:
    movl $WK_ANS_ORD_NO_COUNT, %eax
    jmp .Lreturn
.Lans_no_sought:
    movl $WK_ANS_NO_SOUGHT, %eax
    jmp .Lreturn
.Lans_no_polarity:
    movl $WK_ANS_NO_POLARITY, %eax
    jmp .Lreturn
.Lans_no_answer:
    movl $WK_ANS_NO_ANSWER, %eax
    jmp .Lreturn
.Lans_rule_unread:
    movl $WK_ANS_RULE_UNREAD, %eax
    jmp .Lreturn
.Lans_the_read:                         /* UNREAD, NOT-BUILT, the level LPK: the field that it read is a field that no reader of the core gives */
    movl $WK_LEVEL_LPK, %eax
    shlq $WK_LEVEL_SHIFT, %rax
    orq $WK_ANS_NOT_BUILT, %rax
    jmp .Lreturn
.Lans_cap:
    movl $WK_ANS_CAP, %eax
    jmp .Lreturn
.Lans_level_not_built:                  /* UNREAD, the cause NOT-BUILT, and the code of the level that the core lacks */
    movq WK_LV_CODE(%r14), %rax
    shlq $WK_LEVEL_SHIFT, %rax
    orq $WK_ANS_NOT_BUILT, %rax
    jmp .Lreturn
.Lans_not_laid:
    movl $WK_ANS_NOT_LAID, %eax
.Lreturn:
    addq $WK_FRAME, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_walk_instance, . - aw_walk_instance

.section .note.GNU-stack,"",@progbits
