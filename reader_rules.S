/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READERS OF THE RULES IN FORCE OF THE CHECK RUN, AND OF THE LATEST RULE WHOSE FIELD EQUALS A KEY
 * (build 1, part U; lane C's seventh reader, the kinds RULES and LPK; design/95 G9; tools/constitution/derivation_reader.py rules_in_force and the level LPK). A reader answers one question of one kind of
 * condition from the rows of the record, laid as fixed pieces (tools/refound/fixed_piece.py: row k at (k - 1) x PIECE_SIZE). The macros keep no state and decide no law (design/84 I1, I6). GNU as through gcc,
 * AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_rules_piece(const unsigned char *pieces, uint32_t nrows, const uint32_t *nums, const uint32_t *cs, unsigned char *work)
 *     -> the count n of the acts that stand as rules in force at the line cs[CS_BOUND]: the opening lines of those acts, in line order, are at work + RW_OUT (uint32 each);
 *        RU_UNREAD when the reading is UNREAD (an act whose made rule id the view marks unreadable: rules_in_force raises); RU_REFUSED when the case passes a cap of this reader.
 *   uint32_t aw_lpk_piece(const unsigned char *pieces, uint32_t nrows, const uint32_t *nums, const uint32_t *cs, unsigned char *work)
 *     -> among the rules in force (aw_rules_piece), the LATEST line whose field equals the key; 0 for NONE; RU_UNREAD when a rule in force bears a field the view marks unreadable; RU_REFUSED on a cap.
 *   work (RU_WORK_BYTES, the caller's scratch, any content): the rules out (RW_OUT), the live set (RW_LIVE), the acts (RW_ACTS), the candidate operations (RW_CAND), the rule operations (RW_OPS).
 *   nums (the numbers of the record, RU_NUMS_BYTES): part P's 15 numbers from 0 (reader_inputs.S IN_NUM_*), part K's block from RU_NUM_K (reader_in_force.S IF_NUM_*), the number of the input
 *     rule_id, of the act RETIRE-RULE, of the input of the detail definition.payload_derive.rule_id.tpl, the record's cut, the VIEW V10 (the operations of the record that state inputs: derivation_reader Source.actions)
 *     and the VIEW V9 (the rules of the record: loop.py Record.rules). Both views are lists of thing numbers; a reader of membership from the rows is owed as a later part of lane C (the mentor's addendum 1, D2).
 *   cs (the case, CS_BYTES): the bound; the spec of the field of the level LPK (CS_SPEC_*) and, for a payload field, its input's number; the key as numbers (CS_KEY_*); the VIEW of the made field of rule_id
 *     (CS_VR: pairs line, number) and the VIEW of the made field the level asks (CS_VX). A made field is a number the tool laid with derivation_reader.derived_field itself; RU_UNREAD marks one the rows cannot give.
 *     A text that names no thing is coded by its identity (equal texts one number) from a range no thing number reaches (the proof tool names the range).
 * THE RULES IN FORCE, as rules_in_force reads them (the decider's reading governs where section 2 of the plan differs; the mentor's addendum 1, D1 and D2):
 *   (1) THE RULE OPERATIONS: the operations of V10 that declare the input rule_id (part P's reader asked at the record's END, line nrows + 1: a declare row at any line) or that derive it by a template (a CREATE-OP row,
 *       strictly before the bound, whose one detail is a pair naming the input of the template detail). (2) THE ACTS: the rows strictly before the bound of those operations, grouped into acts as part Q's count groups them
 *       (a row with no pair opens an act; a row with a pair joins the act of the latest row of its key (action, actor, object, target), or opens one when none); an act's field takes the object when the operation gives the
 *       field the object role, else the target when it gives the target role (part P's landing mask), else the first pair of the act that names the field. (3) THE RULE ID of an act: the field it carries; else the made
 *       field of the VIEW; else its own line (a different kind of id from any number). (4) IN LINE ORDER: a row of the act RETIRE-RULE ends the rule of its id; any other row stands for its id (the latest wins) when its
 *       object is none, is no rule of V9, or is a rule in force at the bound (part K's reader, asked only for a member of V9). (5) the acts that stand, in the order of their lines.
 * THE LEVEL LPK: the field of a rule in force by the spec: its object, its line, its actor, or a payload field (the field it carries, else the made field of the VIEW, else none). The key equals the field as same() reads it:
 *   texts by their identity number, a whole number against the text of that number by the numbers the tool hands (CS_KEY_LINE for a line; CS_KEY_EQ for the identities whose text is that number).
 * THE CAPS (named): (1) a row holds ONE detail in its piece (part Q's cap 1); (2) RU_MAXACTS acts, RU_MAXCAND candidate operations, RU_MAXRULEOPS rule operations, RU_MAXVIEW view entries per case: a case that passes one answers RU_REFUSED.
 * THE PLANTS (-DPLANT=1 to 3, the proof's check that a comparison can fail; -DPLANT alone is 1): PLANT 1 (aw_rules_piece): the EARLIEST act of a rule id stands in place of the latest;
 * PLANT 2 (aw_lpk_piece): the EARLIEST rule bearing the key in place of the latest; PLANT 3 (aw_rules_piece): the view of the pairs is not read, the piece's own pair stands.
 * REGISTERS | both: in %rdi pieces, %esi nrows, %rdx nums, %rcx cs, %r8 work | used: %rbx pieces, %r12d nrows, %r13 cs, %r14 nums, %r15 work, %rbp the act being read, the frame (RU_FRAME bytes), the caller-saved
 *   registers between the calls | saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax. Calls: aw_inputs_piece (part P), aw_in_force_piece (part K); aw_lpk_piece calls aw_rules_piece.
 * Validate by running: python3 -I -B tools/refound/reader_proof.py --kind rules and --kind lpk (their A1 to A4).
 */
#include "readers.inc"

/* THE NUMBERS OF THE RECORD (uint32 places of nums, in bytes from nums) */
.set RU_WORD, 4
.set RU_NUM_REL0, 0                  /* part P: the act CREATE-RELATIONSHIP (IN_NUM_REL0) */
.set RU_NUM_REL1, 4                  /* part P: the act op:CREATE-RELATIONSHIP (IN_NUM_REL1) */
.set RU_NUM_OP, 8                    /* part P: the act CREATE-OP (IN_NUM_OP) */
.set RU_NUM_P_WORDS, 15
.set RU_NUM_K, 60                    /* part K's block (IF_NUM_*): existence, scope, outcome, cite, narrows, draft, the count, the decision acts */
.set RU_K_WORDS, 16
.set RU_NUM_RULEID, 124              /* the input rule_id */
.set RU_NUM_RETIRE, 128              /* the act RETIRE-RULE */
.set RU_NUM_TPL, 132                 /* the input named by the detail definition.payload_derive.rule_id.tpl */
.set RU_NUM_CUT, 136                 /* the record's cut, 0 when it has none */
.set RU_NUM_NOPS, 140                /* the count of the view V10 */
.set RU_NUM_NRULES, 144              /* the count of the view V9 */
.set RU_NUM_OPS, 148                 /* the view V10, RU_MAXOPS numbers */
.set RU_MAXOPS, 1024
.set RU_NUM_RULES, 4244              /* the view V9 from here: RU_NUM_OPS + RU_WORD x RU_MAXOPS; RU_MAXRULES numbers */
.set RU_MAXRULES, 1024
.set RU_NUM_VIEW, 8340               /* build 3, part PLAIN: the bytes from nums to the VIEW of the pairs of the rows (RU_VIEW_*); 0: no view, the piece's own pair is read */
.set RU_NUMS_BYTES, 8344             /* RU_NUM_VIEW + RU_WORD */

/* THE VIEW OF THE PAIRS (build 3, part PLAIN; laid by the asker beside the plain pieces, never written into a piece): a count of rows, then one entry for each row from the first (RV_ROW bytes): the number of the pair's INPUT (0: the row is not
 * in the view, its piece's own pair is read; RU_VIEW_NONE: the row is in the view and carries no pair the decider reads) and the identity number of the pair's VALUE (ru_ident: a text that names a thing by that thing's number, any other
 * text by its code, equal texts one number). A DECLARE or OPTIONAL row (a relationship act whose detail stands on the target) is in the view too, by the same position: the entry holds the CANONICAL number of its target (the input) and its landing code (an optional row:
 * RU_VIEW_OPT); aw_inputs_view_piece (reader_inputs.S) and PASS 0 here read it. A row past the count is not in the view. The reader reads the pair of a row from the view where the row is in it, and from its piece for nothing that the view holds. */
.set RU_VIEW_COUNT, 0
.set RU_VIEW_HEAD, 8
.set RV_ROW, 8
.set RV_IN, 0
.set RV_VAL, 4
.set RU_VIEW_NONE, 0xFFFFFFFF
.set RU_VIEW_OPT, 0xFFFFFFFD         /* the value place of an optional row's entry (reader_inputs.S IN_VIEW_OPT): the row's pair stands in the piece */

/* THE CASE (uint32 places of cs, in bytes from cs) */
.set CS_BOUND, 0
.set CS_SPEC, 4
.set CS_FIELD, 8                     /* the input of a payload field; 0 for any other spec */
.set CS_KEY_TEXT, 12                 /* the identity number of the key as a text; 0 when the key is no text */
.set CS_KEY_LINE, 16                 /* the line that equals the key as same() reads it; 0 when none */
.set CS_KEY_NEQ, 20                  /* the count of the identities that equal a key that is a whole number */
.set CS_KEY_EQ, 24                   /* RU_MAXEQ identities */
.set RU_MAXEQ, 8
.set CS_NVR, 56                      /* the count of the view of rule_id */
.set CS_NVX, 60                      /* the count of the view of the asked field */
.set CS_VR, 64                       /* RU_MAXVIEW pairs of RV_SIZE bytes */
.set RU_MAXVIEW, 64
.set RV_VALUE, 4
.set RV_SIZE, 8
.set CS_VX, 576                      /* CS_VR + RV_SIZE x RU_MAXVIEW */
.set CS_BYTES, 1088                  /* CS_VX + RV_SIZE x RU_MAXVIEW */
.set RU_SPEC_NONE, 0
.set RU_SPEC_OBJECT, 1
.set RU_SPEC_SEQ, 2
.set RU_SPEC_ACTOR, 3
.set RU_SPEC_PAYLOAD, 4

/* THE ANSWERS (RU_REFUSED is the value of AW_REFUSED of macros.inc; RU_UNREAD the mark of an unreadable made field, in a view and as an answer) */
.set RU_UNREAD, 0xFFFFFFFE
.set RU_REFUSED, 0xFFFFFFFF
.set RU_NONE, 0xFFFFFFFF
.set RU_KIND_NUMBER, 0               /* a rule id that is a number */
.set RU_KIND_LINE, 1                 /* a rule id that is the act's own line */

/* THE BITS OF PART P'S ANSWER (reader_inputs.S IN_F_*: the proof keeps them equal) and the landing roles of its mask (bit 0 the object, bit 1 the target; part Q's roles) */
.set RU_P_DECLARED, 1
.set RU_ROLE_MASK, 3
.set RU_ROLE_OBJECT, 1
.set RU_ROLE_TARGET, 2

/* THE WORK AREA (bytes from work) */
.set RU_MAXACTS, 4096
.set RW_OUT, 0                       /* RU_MAXACTS lines */
.set RL_SIZE, 16                     /* a live entry: kind, number, line, the index of the act */
.set RL_KIND, 0
.set RL_NUM, 4
.set RL_LINE, 8
.set RL_IDX, 12
.set RL_HALF, 8
.set RW_LIVE, 16384                  /* RW_OUT + RU_WORD x RU_MAXACTS */
.set RA_SIZE, 40                     /* an act: line, action, actor, object, target, rule id state, rule id, field state, field */
.set RA_LINE, 0
.set RA_ACTION, 4
.set RA_ACTOR, 8
.set RA_OBJECT, 12
.set RA_TARGET, 16
.set RA_RSTATE, 20
.set RA_RNUM, 24
.set RA_XSTATE, 28
.set RA_XNUM, 32
.set RW_ACTS, 81920                  /* RW_LIVE + RL_SIZE x RU_MAXACTS */
.set RC_SIZE, 8                      /* a candidate operation: its number, its flags */
.set RC_FLAGS, 4
.set RU_C_DECLARE, 1                 /* a declare row of rule_id names the operation */
.set RU_C_DERIVE, 2                  /* a CREATE-OP row of the template names the operation */
.set RU_MAXCAND, 256
.set RW_CAND, 245760                 /* RW_ACTS + RA_SIZE x RU_MAXACTS */
.set RO_SIZE, 16                     /* a rule operation: its number, its role for rule_id, its role for the asked field */
.set RO_ROLER, 4
.set RO_ROLEX, 8
.set RU_MAXRULEOPS, 64
.set RW_OPS, 247808                  /* RW_CAND + RC_SIZE x RU_MAXCAND */
.set RU_WORK_BYTES, 248832           /* RW_OPS + RO_SIZE x RU_MAXRULEOPS */

/* THE FRAME (bytes from %rsp; 8 + 16 k so that %rsp is 16-aligned at each call) */
.set RF_BOUND, 0
.set RF_LAST, 4                      /* the last row read: the row before the bound, at most nrows */
.set RF_NACTS, 8
.set RF_NCAND, 12
.set RF_NOPS, 16
.set RF_I, 20
.set RF_OP, 24
.set RF_FLAGS, 28
.set RF_ROLER, 32
.set RF_ROLEX, 36
.set RF_ISRULE, 40
.set RF_NLIVE, 44
.set RF_RKIND, 48
.set RF_RNUM, 52
.set RF_FOUND, 56
.set RF_N, 60
.set RF_BEST, 64
.set RF_PIN, 68                      /* the pair of the row being read: its input and its value (from the view or from the piece) */
.set RF_PVAL, 72
.set RF_VIEW, 80                     /* the view's address, 0 when none is laid */
.set RU_FRAME, 104

.code64
.text

.global aw_rules_piece
.type aw_rules_piece, @function
aw_rules_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $RU_FRAME, %rsp
    movq %rdi, %rbx                     /* %rbx = the pieces */
    movl %esi, %r12d                    /* %r12d = nrows */
    movq %rcx, %r13                     /* %r13 = the case */
    movq %rdx, %r14                     /* %r14 = the numbers */
    movq %r8, %r15                      /* %r15 = the work area */
    movl CS_BOUND(%r13), %eax
    movl %eax, RF_BOUND(%rsp)
    xorl %ecx, %ecx
    testl %eax, %eax
    je 1f                               /* bound 0: no row lies strictly before it */
    movl %eax, %ecx
    decl %ecx                           /* the last row read is the row before the bound ... */
    cmpl %r12d, %ecx
    jbe 1f
    movl %r12d, %ecx                    /* ... and at most nrows */
1:
    movl %ecx, RF_LAST(%rsp)
    movl $0, RF_NACTS(%rsp)
    movl $0, RF_NCAND(%rsp)
    movl $0, RF_NOPS(%rsp)
    movl $0, RF_NLIVE(%rsp)
    xorl %eax, %eax
    movl RU_NUM_VIEW(%r14), %edx
    testl %edx, %edx
    je 1f                               /* no view laid */
    leaq (%r14,%rdx), %rax              /* the view: nums + its place */
1:
#if PLANT == 3
    xorl %eax, %eax                     /* PLANT 3: the view is not read, the piece's own pair stands */
#endif
    movq %rax, RF_VIEW(%rsp)
    cmpl $RU_MAXVIEW, CS_NVR(%r13)
    ja .Lru_refuse                      /* a view past its cap */
    cmpl $RU_MAXVIEW, CS_NVX(%r13)
    ja .Lru_refuse
    cmpl $RU_MAXEQ, CS_KEY_NEQ(%r13)
    ja .Lru_refuse
    testl %ecx, %ecx
    je .Lru_done                        /* no row is read: no rule */

/* PASS 0: THE CANDIDATE OPERATIONS. A declare row of rule_id: a relationship act whose target is the input (the rows of the whole record). A derive row: a CREATE-OP row strictly before the bound
 * whose one detail is a pair that names the input of the template. */
    movl $1, %r10d
.Lru_p0:
    cmpl %r12d, %r10d
    ja .Lru_p0_done
    AW_PIECE_AT %r11, %r11d, %r10d, %rbx
    movl OFF_ACTION(%r11), %eax
    testl %eax, %eax
    je .Lru_p0_next
    movl OFF_OBJECT(%r11), %edx
    testl %edx, %edx
    je .Lru_p0_next
    cmpl RU_NUM_REL0(%r14), %eax
    je .Lru_p0_rel
    cmpl RU_NUM_REL1(%r14), %eax
    jne .Lru_p0_op
.Lru_p0_rel:
    movl RU_NUM_RULEID(%r14), %ecx
    movl OFF_TARGET(%r11), %r8d
    movq RF_VIEW(%rsp), %rax
    testq %rax, %rax
    je 7f                               /* no view: the piece's own target */
    cmpl RU_VIEW_COUNT(%rax), %r10d
    ja 7f                               /* a row past the view */
    leal -1(%r10), %r9d
    movl RU_VIEW_HEAD+RV_IN(%rax,%r9,RV_ROW), %r9d
    testl %r9d, %r9d
    je 7f                               /* the row is not in the view */
    movl %r9d, %r8d                     /* in the view: the canonical number of its target */
7:
    cmpl %ecx, %r8d
    jne .Lru_p0_next
    movl $RU_C_DECLARE, %esi
    jmp .Lru_p0_add
.Lru_p0_op:
    cmpl RU_NUM_OP(%r14), %eax
    jne .Lru_p0_next
    cmpl RF_LAST(%rsp), %r10d
    ja .Lru_p0_next
    movl RU_NUM_TPL(%r14), %ecx
    movq RF_VIEW(%rsp), %rax
    testq %rax, %rax
    je 7f                               /* no view: the piece's own pair */
    cmpl RU_VIEW_COUNT(%rax), %r10d
    ja 7f                               /* a row past the view: the piece's own pair */
    leal -1(%r10), %r8d
    movl RU_VIEW_HEAD+RV_IN(%rax,%r8,RV_ROW), %eax
    testl %eax, %eax
    je 7f                               /* the row is not in the view: the piece's own pair */
    cmpl %ecx, %eax                     /* in the view: its input names the template, or the row carries no pair (RU_VIEW_NONE) */
    jne .Lru_p0_next
    jmp 8f
7:
    AW_JNE_PAIR %r11, %eax, .Lru_p0_next
    AW_JNE_PAIR_INPUT %r11, %ecx, .Lru_p0_next
8:
    movl $RU_C_DERIVE, %esi
.Lru_p0_add:
    movl RF_NCAND(%rsp), %ecx
    leaq RW_CAND(%r15), %rdi
.Lru_p0_find:
    testl %ecx, %ecx
    je .Lru_p0_new
    cmpl %edx, (%rdi)
    je .Lru_p0_or
    addq $RC_SIZE, %rdi
    decl %ecx
    jmp .Lru_p0_find
.Lru_p0_or:
    orl %esi, RC_FLAGS(%rdi)
    jmp .Lru_p0_next
.Lru_p0_new:
    cmpl $RU_MAXCAND, RF_NCAND(%rsp)
    jae .Lru_refuse
    movl %edx, (%rdi)
    movl %esi, RC_FLAGS(%rdi)
    incl RF_NCAND(%rsp)
.Lru_p0_next:
    incl %r10d
    jmp .Lru_p0
.Lru_p0_done:

/* PASS 1: THE RULE OPERATIONS and their roles. A candidate that is in V10 and declares rule_id (part P at the record's end) or derives it is a rule operation. */
    movl $0, RF_I(%rsp)
.Lru_c:
    movl RF_I(%rsp), %eax
    cmpl RF_NCAND(%rsp), %eax
    jae .Lru_c_done
    movl %eax, %ecx
    imulq $RC_SIZE, %rcx, %rcx
    leaq RW_CAND(%r15,%rcx), %rsi
    movl (%rsi), %edx
    movl RC_FLAGS(%rsi), %eax
    movl %edx, RF_OP(%rsp)
    movl %eax, RF_FLAGS(%rsp)
    movl RU_NUM_NOPS(%r14), %ecx
    leaq RU_NUM_OPS(%r14), %rdi
.Lru_c_v10:
    testl %ecx, %ecx
    je .Lru_c_next                      /* the operation states no input: no operation of the record's actions */
    cmpl %edx, (%rdi)
    je .Lru_c_in
    addq $RU_WORD, %rdi
    decl %ecx
    jmp .Lru_c_v10
.Lru_c_in:
    movl $0, RF_ROLER(%rsp)
    movl $0, RF_ROLEX(%rsp)
    movl $0, RF_ISRULE(%rsp)
    testl $RU_C_DECLARE, RF_FLAGS(%rsp)
    je .Lru_c_derive
    movq %rbx, %rdi
    movl %r12d, %esi
    movl RF_OP(%rsp), %edx
    movl %r12d, %ecx
    incl %ecx                           /* the record's end: the line after its last row */
    movl RU_NUM_RULEID(%r14), %r8d
    movq %r14, %r9
    movq RF_VIEW(%rsp), %rax            /* the view of the pairs and landings (0: none) */
    call aw_inputs_view_piece
    testl $RU_P_DECLARED, %eax
    je .Lru_c_derive
    movl $AW_YES, RF_ISRULE(%rsp)
    shrl $1, %eax
    andl $RU_ROLE_MASK, %eax
    movl %eax, RF_ROLER(%rsp)
.Lru_c_derive:
    testl $RU_C_DERIVE, RF_FLAGS(%rsp)
    je .Lru_c_chk
    movl $AW_YES, RF_ISRULE(%rsp)
.Lru_c_chk:
    cmpl $0, RF_ISRULE(%rsp)
    je .Lru_c_next
    cmpl $RU_SPEC_PAYLOAD, CS_SPEC(%r13)
    jne .Lru_c_add
    movl CS_FIELD(%r13), %r8d
    testl %r8d, %r8d
    je .Lru_c_add
    movq %rbx, %rdi
    movl %r12d, %esi
    movl RF_OP(%rsp), %edx
    movl %r12d, %ecx
    incl %ecx
    movq %r14, %r9
    movq RF_VIEW(%rsp), %rax            /* the view of the pairs and landings (0: none) */
    call aw_inputs_view_piece
    testl $RU_P_DECLARED, %eax
    je .Lru_c_add
    shrl $1, %eax
    andl $RU_ROLE_MASK, %eax
    movl %eax, RF_ROLEX(%rsp)
.Lru_c_add:
    movl RF_NOPS(%rsp), %eax
    cmpl $RU_MAXRULEOPS, %eax
    jae .Lru_refuse
    movl %eax, %ecx
    imulq $RO_SIZE, %rcx, %rcx
    leaq RW_OPS(%r15,%rcx), %rdi
    movl RF_OP(%rsp), %eax
    movl %eax, (%rdi)
    movl RF_ROLER(%rsp), %eax
    movl %eax, RO_ROLER(%rdi)
    movl RF_ROLEX(%rsp), %eax
    movl %eax, RO_ROLEX(%rdi)
    incl RF_NOPS(%rsp)
.Lru_c_next:
    incl RF_I(%rsp)
    jmp .Lru_c
.Lru_c_done:

/* PASS 2: THE ACTS of the rule operations, in line order (part Q's grouping). %rsi is the operation's entry, %rdi the act's entry, %r11 the row. */
    movl $1, %r10d
.Lru_a:
    cmpl RF_LAST(%rsp), %r10d
    ja .Lru_a_done
    AW_PIECE_AT %r11, %r11d, %r10d, %rbx
    movl OFF_ACTION(%r11), %eax
    testl %eax, %eax
    je .Lru_a_next
    movl RF_NOPS(%rsp), %ecx
    leaq RW_OPS(%r15), %rsi
.Lru_a_op:
    testl %ecx, %ecx
    je .Lru_a_next                      /* a row of another operation */
    cmpl %eax, (%rsi)
    je .Lru_a_isop
    addq $RO_SIZE, %rsi
    decl %ecx
    jmp .Lru_a_op
.Lru_a_isop:
    movq RF_VIEW(%rsp), %rax
    testq %rax, %rax
    je 7f                               /* no view: the piece's own pair */
    cmpl RU_VIEW_COUNT(%rax), %r10d
    ja 7f                               /* a row past the view: the piece's own pair */
    leal -1(%r10), %ecx
    movl RU_VIEW_HEAD+RV_IN(%rax,%rcx,RV_ROW), %edx
    testl %edx, %edx
    je 7f                               /* the row is not in the view: the piece's own pair */
    cmpl $RU_VIEW_NONE, %edx
    je .Lru_a_nopair                    /* in the view: the row carries no pair */
    movl %edx, RF_PIN(%rsp)
    movl RU_VIEW_HEAD+RV_VAL(%rax,%rcx,RV_ROW), %edx
    movl %edx, RF_PVAL(%rsp)
    jmp 8f
7:
    AW_JNE_PAIR %r11, %edx, .Lru_a_nopair
    movl OFF_DETAIL+DETAIL_INPUT(%r11), %edx
    movl %edx, RF_PIN(%rsp)
    movl OFF_DETAIL+DETAIL_VALUE(%r11), %edx
    movl %edx, RF_PVAL(%rsp)
8:
    movl RF_NACTS(%rsp), %ecx
.Lru_a_find:
    testl %ecx, %ecx
    je .Lru_a_open_pair                 /* no earlier act of its key: the row opens one */
    decl %ecx
    movl %ecx, %edx
    imulq $RA_SIZE, %rdx, %rdx
    leaq RW_ACTS(%r15,%rdx), %rdi
    movl OFF_ACTION(%r11), %eax
    cmpl %eax, RA_ACTION(%rdi)
    jne .Lru_a_find
    movl OFF_ACTOR(%r11), %eax
    cmpl %eax, RA_ACTOR(%rdi)
    jne .Lru_a_find
    movl OFF_OBJECT(%r11), %eax
    cmpl %eax, RA_OBJECT(%rdi)
    jne .Lru_a_find
    movl OFF_TARGET(%r11), %eax
    cmpl %eax, RA_TARGET(%rdi)
    jne .Lru_a_find
    jmp .Lru_a_apply                    /* the latest act of its key takes the pair */
.Lru_a_nopair:
    movl $0, %r9d
    jmp .Lru_a_open
.Lru_a_open_pair:
    movl $1, %r9d
.Lru_a_open:
    movl RF_NACTS(%rsp), %ecx
    cmpl $RU_MAXACTS, %ecx
    jae .Lru_refuse
    movl %ecx, %edx
    imulq $RA_SIZE, %rdx, %rdx
    leaq RW_ACTS(%r15,%rdx), %rdi
    incl RF_NACTS(%rsp)
    movl %r10d, RA_LINE(%rdi)
    movl OFF_ACTION(%r11), %eax
    movl %eax, RA_ACTION(%rdi)
    movl OFF_ACTOR(%r11), %eax
    movl %eax, RA_ACTOR(%rdi)
    movl OFF_OBJECT(%r11), %eax
    movl %eax, RA_OBJECT(%rdi)
    movl OFF_TARGET(%r11), %eax
    movl %eax, RA_TARGET(%rdi)
    movl $0, RA_RSTATE(%rdi)
    movl $0, RA_RNUM(%rdi)
    movl $0, RA_XSTATE(%rdi)
    movl $0, RA_XNUM(%rdi)
    movl RO_ROLER(%rsi), %ecx           /* the role of rule_id: the object, else the target, takes the field when the act opens */
    testl $RU_ROLE_OBJECT, %ecx
    je 2f
    movl OFF_OBJECT(%r11), %eax
    testl %eax, %eax
    je 2f
    movl $AW_YES, RA_RSTATE(%rdi)
    movl %eax, RA_RNUM(%rdi)
    jmp 3f
2:
    testl $RU_ROLE_TARGET, %ecx
    je 3f
    movl OFF_TARGET(%r11), %eax
    testl %eax, %eax
    je 3f
    movl $AW_YES, RA_RSTATE(%rdi)
    movl %eax, RA_RNUM(%rdi)
3:
    movl RO_ROLEX(%rsi), %ecx           /* the role of the asked field */
    testl $RU_ROLE_OBJECT, %ecx
    je 4f
    movl OFF_OBJECT(%r11), %eax
    testl %eax, %eax
    je 4f
    movl $AW_YES, RA_XSTATE(%rdi)
    movl %eax, RA_XNUM(%rdi)
    jmp 5f
4:
    testl $RU_ROLE_TARGET, %ecx
    je 5f
    movl OFF_TARGET(%r11), %eax
    testl %eax, %eax
    je 5f
    movl $AW_YES, RA_XSTATE(%rdi)
    movl %eax, RA_XNUM(%rdi)
5:
    testl %r9d, %r9d
    je .Lru_a_next                      /* a row with no pair: the act is open and holds nothing more */
.Lru_a_apply:
    cmpl $0, RA_RSTATE(%rdi)
    jne .Lru_a_ax
    movl RU_NUM_RULEID(%r14), %eax
    cmpl %eax, RF_PIN(%rsp)
    jne .Lru_a_ax
    movl RF_PVAL(%rsp), %eax
    movl %eax, RA_RNUM(%rdi)
    movl $AW_YES, RA_RSTATE(%rdi)
.Lru_a_ax:
    cmpl $0, RA_XSTATE(%rdi)
    jne .Lru_a_next
    movl CS_FIELD(%r13), %eax
    testl %eax, %eax
    je .Lru_a_next
    cmpl %eax, RF_PIN(%rsp)
    jne .Lru_a_next
    movl RF_PVAL(%rsp), %eax
    movl %eax, RA_XNUM(%rdi)
    movl $AW_YES, RA_XSTATE(%rdi)
.Lru_a_next:
    incl %r10d
    jmp .Lru_a
.Lru_a_done:

/* PASS 3: THE LIVE SET, in the order of the acts. An entry is (kind, number, line, act): the rule id and the latest act that stands for it. */
    movl $0, RF_I(%rsp)
.Lru_l:
    movl RF_I(%rsp), %eax
    cmpl RF_NACTS(%rsp), %eax
    jae .Lru_l_done
    movl %eax, %ecx
    imulq $RA_SIZE, %rcx, %rcx
    leaq RW_ACTS(%r15,%rcx), %rbp
    cmpl $0, RA_RSTATE(%rbp)
    je .Lru_l_made
    movl $RU_KIND_NUMBER, RF_RKIND(%rsp)
    movl RA_RNUM(%rbp), %eax
    movl %eax, RF_RNUM(%rsp)
    jmp .Lru_l_have
.Lru_l_made:
    movl RA_LINE(%rbp), %edx
    movl CS_NVR(%r13), %ecx
    leaq CS_VR(%r13), %rsi
.Lru_l_vf:
    testl %ecx, %ecx
    je .Lru_l_own
    cmpl %edx, (%rsi)
    je .Lru_l_vfound
    addq $RV_SIZE, %rsi
    decl %ecx
    jmp .Lru_l_vf
.Lru_l_vfound:
    movl RV_VALUE(%rsi), %eax
    cmpl $RU_UNREAD, %eax
    je .Lru_unread
    movl $RU_KIND_NUMBER, RF_RKIND(%rsp)
    movl %eax, RF_RNUM(%rsp)
    jmp .Lru_l_have
.Lru_l_own:
    movl $RU_KIND_LINE, RF_RKIND(%rsp)
    movl %edx, RF_RNUM(%rsp)
.Lru_l_have:
    movl $RU_NONE, RF_FOUND(%rsp)
    movl RF_NLIVE(%rsp), %ecx
    movl RF_RKIND(%rsp), %esi
    movl RF_RNUM(%rsp), %edx
    leaq RW_LIVE(%r15), %rdi
    xorl %r8d, %r8d
.Lru_l_s:
    cmpl %ecx, %r8d
    jae .Lru_l_sd
    cmpl %esi, RL_KIND(%rdi)
    jne .Lru_l_sn
    cmpl %edx, RL_NUM(%rdi)
    jne .Lru_l_sn
    movl %r8d, RF_FOUND(%rsp)
    jmp .Lru_l_sd
.Lru_l_sn:
    addq $RL_SIZE, %rdi
    incl %r8d
    jmp .Lru_l_s
.Lru_l_sd:
    movl RA_ACTION(%rbp), %eax
    cmpl RU_NUM_RETIRE(%r14), %eax
    jne .Lru_l_set
    cmpl $RU_NONE, RF_FOUND(%rsp)
    je .Lru_l_next                      /* a retiring row of no rule in force */
    movl RF_FOUND(%rsp), %eax
    movl RF_NLIVE(%rsp), %ecx
    call .Lru_remove
    decl RF_NLIVE(%rsp)
    jmp .Lru_l_next
.Lru_l_set:
    movl RA_OBJECT(%rbp), %edx
    testl %edx, %edx
    je .Lru_l_in                        /* an act with no object stands always */
    movl RU_NUM_NRULES(%r14), %ecx
    leaq RU_NUM_RULES(%r14), %rsi
.Lru_l_m:
    testl %ecx, %ecx
    je .Lru_l_in                        /* an object that is no rule of the record stands always */
    cmpl %edx, (%rsi)
    je .Lru_l_k
    addq $RU_WORD, %rsi
    decl %ecx
    jmp .Lru_l_m
.Lru_l_k:
    movq %rbx, %rdi
    movl %r12d, %esi
    movl RF_BOUND(%rsp), %ecx
    movl RU_NUM_CUT(%r14), %r8d
    leaq RU_NUM_K(%r14), %r9
    call aw_in_force_piece              /* part K: the line the rule is in force from at the bound, 0 when it is not in force */
    testl %eax, %eax
    je .Lru_l_next                      /* a row of a rule not in force stands not */
.Lru_l_in:
    cmpl $RU_NONE, RF_FOUND(%rsp)
    je 6f
#if PLANT == 1
    jmp .Lru_l_next                     /* PLANT 1: the earliest act of a rule id stands, a later one is not read */
#endif
    movl RF_FOUND(%rsp), %eax
    movl RF_NLIVE(%rsp), %ecx
    call .Lru_remove
    decl RF_NLIVE(%rsp)
6:
    movl RF_NLIVE(%rsp), %ecx
    imulq $RL_SIZE, %rcx, %rcx
    leaq RW_LIVE(%r15,%rcx), %rdi
    movl RF_RKIND(%rsp), %eax
    movl %eax, RL_KIND(%rdi)
    movl RF_RNUM(%rsp), %eax
    movl %eax, RL_NUM(%rdi)
    movl RA_LINE(%rbp), %eax
    movl %eax, RL_LINE(%rdi)
    movl RF_I(%rsp), %eax
    movl %eax, RL_IDX(%rdi)
    incl RF_NLIVE(%rsp)
.Lru_l_next:
    incl RF_I(%rsp)
    jmp .Lru_l
.Lru_l_done:
    xorl %ecx, %ecx
.Lru_out:
    cmpl RF_NLIVE(%rsp), %ecx
    jae .Lru_done
    movl %ecx, %edx
    imulq $RL_SIZE, %rdx, %rdx
    movl RL_LINE+RW_LIVE(%r15,%rdx), %eax
    movl %ecx, %edx
    movl %eax, RW_OUT(%r15,%rdx,4)
    incl %ecx
    jmp .Lru_out
.Lru_done:
    movl RF_NLIVE(%rsp), %eax
.Lru_exit:
    addq $RU_FRAME, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.Lru_unread:
    movl $RU_UNREAD, %eax
    jmp .Lru_exit
.Lru_refuse:
    movl $RU_REFUSED, %eax
    jmp .Lru_exit

/* .Lru_remove: eax = the index of the live entry to remove, ecx = the count of live entries; the later entries move down one place (a leaf: it calls nothing). Clobbers eax ecx edx rsi rdi. */
.Lru_remove:
    movl %eax, %edx
    imulq $RL_SIZE, %rdx, %rdx
    leaq RW_LIVE(%r15,%rdx), %rdi
    leaq RL_SIZE(%rdi), %rsi
    incl %eax
.Lru_rm:
    cmpl %ecx, %eax
    jae .Lru_rm_end
    movq (%rsi), %rdx
    movq %rdx, (%rdi)
    movq RL_HALF(%rsi), %rdx
    movq %rdx, RL_HALF(%rdi)
    addq $RL_SIZE, %rdi
    addq $RL_SIZE, %rsi
    incl %eax
    jmp .Lru_rm
.Lru_rm_end:
    ret
.size aw_rules_piece, . - aw_rules_piece

.global aw_lpk_piece
.type aw_lpk_piece, @function
aw_lpk_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $RU_FRAME, %rsp
    movq %rdi, %rbx
    movl %esi, %r12d
    movq %rcx, %r13
    movq %rdx, %r14
    movq %r8, %r15
    movq %rbx, %rdi
    movl %r12d, %esi
    movq %r14, %rdx
    movq %r13, %rcx
    movq %r15, %r8
    call aw_rules_piece                 /* the rules in force at the bound */
    cmpl $RU_UNREAD, %eax
    jae .Llk_exit                       /* UNREAD or REFUSED: the answer stands */
    movl %eax, RF_N(%rsp)
    movl $0, RF_BEST(%rsp)
    movl $0, RF_I(%rsp)
.Llk:
    movl RF_I(%rsp), %ecx
    cmpl RF_N(%rsp), %ecx
    jae .Llk_done
    imulq $RL_SIZE, %rcx, %rcx
    leaq RW_LIVE(%r15,%rcx), %rsi
    movl RL_IDX(%rsi), %ecx
    imulq $RA_SIZE, %rcx, %rcx
    leaq RW_ACTS(%r15,%rcx), %rbp       /* %rbp = the act of the rule */
    movl RA_LINE(%rbp), %edx            /* %edx = its line */
    movl CS_SPEC(%r13), %eax
    cmpl $RU_SPEC_SEQ, %eax
    jne .Llk_text
    movl CS_KEY_LINE(%r13), %ecx        /* a line equals the key when it is the line the tool handed (0: none) */
    testl %ecx, %ecx
    je .Llk_next
    cmpl %ecx, %edx
    jne .Llk_next
    jmp .Llk_hit
.Llk_text:
    cmpl $RU_SPEC_OBJECT, %eax
    jne .Llk_actor
    movl RA_OBJECT(%rbp), %eax
    jmp .Llk_cmp
.Llk_actor:
    cmpl $RU_SPEC_ACTOR, %eax
    jne .Llk_payload
    movl RA_ACTOR(%rbp), %eax
    jmp .Llk_cmp
.Llk_payload:
    cmpl $RU_SPEC_PAYLOAD, %eax
    jne .Llk_next                       /* no field: nothing equals the key */
    cmpl $0, RA_XSTATE(%rbp)
    je .Llk_view
    movl RA_XNUM(%rbp), %eax
    jmp .Llk_cmp
.Llk_view:
    movl CS_NVX(%r13), %ecx
    leaq CS_VX(%r13), %rsi
.Llk_vf:
    testl %ecx, %ecx
    je .Llk_next                        /* no value: the field is none, and none equals nothing */
    cmpl %edx, (%rsi)
    je .Llk_vfound
    addq $RV_SIZE, %rsi
    decl %ecx
    jmp .Llk_vf
.Llk_vfound:
    movl RV_VALUE(%rsi), %eax
    cmpl $RU_UNREAD, %eax
    je .Llk_unread
.Llk_cmp:
    testl %eax, %eax
    je .Llk_next                        /* no value equals nothing */
    movl CS_KEY_TEXT(%r13), %ecx
    testl %ecx, %ecx
    je 1f
    cmpl %ecx, %eax
    je .Llk_hit
1:
    movl CS_KEY_NEQ(%r13), %ecx
    leaq CS_KEY_EQ(%r13), %rsi
2:
    testl %ecx, %ecx
    je .Llk_next
    cmpl %eax, (%rsi)
    je .Llk_hit
    addq $RU_WORD, %rsi
    decl %ecx
    jmp 2b
.Llk_hit:
#if PLANT == 2
    cmpl $0, RF_BEST(%rsp)
    jne .Llk_next                       /* PLANT 2: the earliest rule bearing the key stands */
#endif
    movl %edx, RF_BEST(%rsp)
.Llk_next:
    incl RF_I(%rsp)
    jmp .Llk
.Llk_done:
    movl RF_BEST(%rsp), %eax
.Llk_exit:
    addq $RU_FRAME, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.Llk_unread:
    movl $RU_UNREAD, %eax
    jmp .Llk_exit
.size aw_lpk_piece, . - aw_lpk_piece

.section .note.GNU-stack,"",@progbits
