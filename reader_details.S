/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE READER OF THE DETAILS OF AN ASKED ACT (build 1, part T; lane C's check of an
 * act's details, composed of parts P, S and R in the order of the decider: tools/constitution/loop.py read_details). A reader answers one question of one kind of condition from the rows
 * of the record, laid as fixed pieces (tools/refound/fixed_piece.py: row k at (k - 1) x PIECE_SIZE). The macros keep no state and decide no law (design/84 I1, I6). GNU as through gcc,
 * AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_details_piece(const unsigned char *pieces, uint32_t nrows, const uint32_t *cs, const uint32_t *nums, uint32_t *out)
 *     -> the refusal's number (DT_R_*, below) or 0 when the act's details are sound; DT_REFUSED when the case passes a cap of this reader (DT_MAXDET details, DT_MAXCAND candidates,
 *        or the choices of part S pass its cap). out[0] (the refusal's field word) is the field code of the detail the refusal stands on (for DT_R_REQUIRED, K2: the code of the
 *        field 'action', DT_NUM_ACTION). An act with no details key (cs asked 0) is sound (0).
 *   cs (the case, DT_CASE_WORDS uint32 places, read only): asked; op (the operation's number); bound (the line: the rows read are those strictly before it); ndet; the details, DT_MAXDET
 *     places of DT_DET_W bytes each from DT_CS_DET: the field code, the input's number (0 where the id names nothing), the value's thing flag and number, the value's whole flag and
 *     number, the value's dots; ncand; the candidates, DT_MAXCAND numbers from DT_CS_CAND, in the order of the sorted base names (the decider names the first missing by that order).
 *   nums: DT_NUM_COUNT uint32 places: the 15 numbers of part P (reader_inputs.S, IN_NUM_*, its landing codes at DT_LAND), the 7 numbers of part S (reader_definition.S, DF_NUM_*,
 *     from DT_NUM_S), the 7 words of the value kinds, shape and range (from DT_NUM_K; a word with no birth is a code the proof tool writes; a word that the record holds not is
 *     a number no row holds), and the code of the act's field 'action' (DT_NUM_ACTION, K2: build 1 part V; the field that a qualifying input's detail stands on).
 * THE KEYING (as the parts it calls read it; the decider's own keying governs where the text differs): the inputs are part P's (aw_inputs_piece: declared, optional, default, stamped and the
 *   landing mask, bit i for the landing i of INPUT_LANDINGS); the definition of an input is part S's (aw_definition_piece); the value check is part R's (aw_value_piece). K2 (build 1 part V, the architect's ruling of Q2): a qualifying input's detail stands on the field 'action' and on no other; the reader reads no landing order, and it reads
 *   no declare row itself.
 * THE ORDER (loop.py read_details, per detail, then the missing inputs by name): (1) the input names nothing: undeclared; (2) the stamped field: stamped supplied; (3) no declared input
 *   below the line: undeclared; (4) the MADE landing: made told; (5) a coordinate landing (object or target): input on wrong field; (6) no qualifying landing: the detail is passed over;
 *   (7) the detail's field is not the field 'action' (a landing word handed as a field is not): input on wrong field; (8) part R's value check over part S's definition refuses: input value outside parameter;
 *   else the input is carried. Then: the first candidate (by name) that is declared, neither optional nor defaulted, not carried, with no coordinate landing and with a qualifying
 *   landing: required input missing, on the field 'action'.
 * THE CAPS (named):
 *   (1) a row holds ONE detail in its piece; a declare row whose object also carries a detail (a second detail, in the value area this reader is not handed) is read by its target's
 *       detail alone. The made copy holds no such declare row (part P's cap (1)).
 *   (2) the act's details are handed by the proof tool as numbers: the input's number is the number of its base name; the value is handed as the two readings the decider takes of it
 *       (a thing and a whole number), and the reader chooses the one the definition's kind reads (a whole number for two choices, a thing otherwise).
 *   (3) the candidates are every input name that a row of the operation holds at any line; the reader checks each with part P below the line.
 * THE PLANT (-DPLANT, the proof's check that a comparison can fail): arm (7) reads the pre-K2 field (the detail passes where its field is one of the input's qualifying landings, and the field 'action' is refused).
 * REGISTERS | aw_details_piece in: %rdi pieces, %esi nrows, %rdx cs, %rcx nums, %r8 out | used: %rbx pieces, %r12d nrows, %r13 cs, %r14 nums, %r15 out, the frame (DT_FRAME bytes),
 *   the caller-saved registers around each call | saved and restored: %rbx %rbp %r12 %r13 %r14 %r15 | out: %eax (the refusal's number, 0, or DT_REFUSED)
 * Validate by running: python3 -I -B tools/refound/reader_proof.py --kind details (its A1 to A4).
 */
#include "readers.inc"

/* THE NUMBERS HANDED TO THE READER (uint32 places of nums, in bytes from nums) */
.set DT_NUM_REL0, 0                  /* part P: the act CREATE-RELATIONSHIP (IN_NUM_REL0) */
.set DT_NUM_REL1, 4                  /* part P: the act op:CREATE-RELATIONSHIP (IN_NUM_REL1) */
.set DT_LAND, 28                     /* part P: the eight landing codes, in the order of INPUT_LANDINGS (IN_NUM_LAND) */
.set DT_LAND_CONTENT, 40             /* DT_LAND + 4 x 3: the landing content */
.set DT_LAND_PAYLOAD, 44             /* DT_LAND + 4 x 4: the landing payload */
.set DT_LAND_DETAIL, 48              /* DT_LAND + 4 x 5: the landing detail */
.set DT_NUM_S, 60                    /* part S's numbers from here (DF_NUM_*: REL0, REL1, FK, FS, FR, NS, EM) */
.set DT_NUM_K, 88                    /* the value words from here */
.set DT_NUM_K_TWO, 88                /* the word two choices */
.set DT_NUM_K_LINE, 92               /* the word line of numbers */
.set DT_NUM_K_ORDER, 96              /* the word order */
.set DT_NUM_K_CLASSES, 100           /* the word classes */
.set DT_NUM_K_INJ, 104               /* the word injective values */
.set DT_NUM_SH_ONE, 108              /* the shape word one dot */
.set DT_NUM_RG_NOT, 112              /* the range word not stated */
.set DT_NUM_ACTION, 116              /* K2: the code of the act's field 'action' (the proof tool's code of the field word) */
.set DT_NUM_VIEW, 120                /* build 3 part PLAIN (the offer): the bytes from nums to the ONE view of the pairs and landings (reader_rules.S RU_VIEW_*); 0: none, the piece's own detail is read */
.set DT_NUM_COUNT, 31

/* THE CASE (uint32 places of cs, in bytes from cs) */
.set DT_CS_ASKED, 0
.set DT_CS_OP, 4
.set DT_CS_BOUND, 8
.set DT_CS_NDET, 12
.set DT_CS_DET, 16                   /* DT_MAXDET details of DT_DET_W bytes */
.set DT_MAXDET, 16
.set DT_DET_W, 28
.set DT_DET_FIELD, 0                 /* the field code of the detail */
.set DT_DET_INPUT, 4                 /* the input's number (0: the id names nothing) */
.set DT_DET_THF, 8                   /* the value is a thing (flag) */
.set DT_DET_THN, 12                  /* the value's thing number */
.set DT_DET_WHF, 16                  /* the value is a whole number (flag) */
.set DT_DET_WHN, 20                  /* the value's whole number (0, 1, or 2 for any other) */
.set DT_DET_DOTS, 24                 /* the value's dots */
.set DT_CS_NCAND, 464                /* DT_CS_DET + DT_MAXDET x DT_DET_W */
.set DT_CS_CAND, 468                 /* the candidates from here */
.set DT_MAXCAND, 32

/* THE ANSWERS (the refusal's numbers, in the order of loop.py read_details) */
.set DT_R_UNDECLARED, 1              /* undeclared-input */
.set DT_R_STAMPED, 2                 /* stamped-field-supplied */
.set DT_R_MADE, 3                    /* made-input-told */
.set DT_R_WRONG, 4                   /* input-on-wrong-field */
.set DT_R_VALUE, 5                   /* input-value-outside-parameter */
.set DT_R_REQUIRED, 6                /* required-input-missing */
.set DT_REFUSED, 0xFFFFFFFF          /* the one refusal value of this reader: the cap (AW_REFUSED of macros.inc) */

/* THE BITS OF PART P'S ANSWER (reader_inputs.S IN_F_*) and of its landing mask (bit i for the landing i of INPUT_LANDINGS, the answer's bit 1 + i) */
.set DT_F_DECLARED, 1
.set DT_F_OPTIONAL, 512
.set DT_F_DEFAULT, 1024
.set DT_F_STAMPED, 2048
.set DT_M_ALL, 255
.set DT_M_COORD, 3                   /* the object (bit 0) and the target (bit 1) */
.set DT_M_CONTENT, 8                 /* the landing content (bit 3) */
.set DT_M_PAYLOAD, 16                /* the landing payload (bit 4) */
.set DT_M_DETAIL, 32                 /* the landing detail (bit 5) */
.set DT_M_QUAL, 56                   /* the qualifying landings: content, payload, detail */
.set DT_M_MADE, 128                  /* the landing made (bit 7) */

/* THE ANSWER OF PART S (reader_definition.S DF_OUT_*) and THE VALUE BLOCK OF PART R (value.inc AW_VAL_*, its codes as value.inc: the proof keeps them equal) */
.set DT_SO_DEFINED, 0
.set DT_SO_KIND, 4
.set DT_SO_SHAPE, 8
.set DT_SO_RANGE, 12
.set DT_SO_COUNT, 16
.set DT_SO_CHOICES, 20
.set DT_BLK_KIND, 0
.set DT_BLK_SHAPE, 4
.set DT_BLK_RANGE, 8
.set DT_BLK_TAG, 12
.set DT_BLK_NUM, 16
.set DT_BLK_DOTS, 20
.set DT_BLK_N, 24
.set DT_AK_NONE, 0
.set DT_AK_TWO, 1
.set DT_AK_LINE, 2
.set DT_AK_ORDER, 3
.set DT_AK_CLASSES, 4
.set DT_AK_INJ, 5
.set DT_AK_OTHER, 6
.set DT_AS_NONE, 0
.set DT_AS_ONE, 1
.set DT_AS_OTHER, 2
.set DT_AV_NONE, 0
.set DT_AV_THING, 1
.set DT_AV_WHOLE, 2

/* THE FRAME (bytes from %rsp; 8 + 16 k so that %rsp is 16-aligned at each call; each slot is inside the frame: the carried bytes are DT_MAXCAND) */
.set DT_F_SBUF, 0                    /* part S's answer: 37 uint32 places */
.set DT_F_BLK, 152                   /* part R's block: 7 uint32 places */
.set DT_F_CARRIED, 184               /* one byte per candidate (DT_MAXCAND bytes): carried */
.set DT_F_DP, 216                    /* the pointer to the detail being read */
.set DT_F_FCODE, 224                 /* the field code of the refusal */
.set DT_F_INP, 228                   /* the input being read */
.set DT_F_FLAGS, 232                 /* part P's answer of the input */
.set DT_F_MASK, 236                  /* its landing mask */
.set DT_F_J, 240                     /* the detail, then the candidate, being read */
.set DT_F_JC, 252                    /* the candidate of the carry marks */
.set DT_F_VIEW, 256                  /* the view's address, 0 when none is laid */
.set DT_FRAME, 264

.code64
.text

.global aw_details_piece
.type aw_details_piece, @function
aw_details_piece:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $DT_FRAME, %rsp
    movq %rdi, %rbx                     /* %rbx = the pieces */
    movl %esi, %r12d                    /* %r12d = nrows */
    movq %rdx, %r13                     /* %r13 = the case */
    movq %rcx, %r14                     /* %r14 = the numbers */
    movq %r8, %r15                      /* %r15 = the answer's field word */
    movl $0, (%r15)
    xorl %eax, %eax
    movl DT_NUM_VIEW(%r14), %edx
    testl %edx, %edx
    je 1f                               /* no view laid */
    leaq (%r14,%rdx), %rax              /* the view: nums + its place */
1:
    movq %rax, DT_F_VIEW(%rsp)
    cmpl $DT_MAXDET, DT_CS_NDET(%r13)
    ja .Ldt_cap
    cmpl $DT_MAXCAND, DT_CS_NCAND(%r13)
    ja .Ldt_cap
    cmpl $0, DT_CS_ASKED(%r13)
    je .Ldt_sound                       /* an act with no details key is asked nothing */
    movq $0, DT_F_CARRIED(%rsp)
    movq $0, DT_F_CARRIED+8(%rsp)
    movq $0, DT_F_CARRIED+16(%rsp)
    movq $0, DT_F_CARRIED+24(%rsp)
    leaq DT_CS_DET(%r13), %rax
    movq %rax, DT_F_DP(%rsp)
    movl $0, DT_F_J(%rsp)

/* THE DETAILS, in order (loop.py read_details, arms (1) to (8)) */
.Ldt_det:
    movl DT_F_J(%rsp), %eax
    cmpl DT_CS_NDET(%r13), %eax
    jae .Ldt_missing_start
    movq DT_F_DP(%rsp), %rdx
    movl DT_DET_FIELD(%rdx), %eax
    movl %eax, DT_F_FCODE(%rsp)
    movl DT_DET_INPUT(%rdx), %eax
    movl %eax, DT_F_INP(%rsp)
    testl %eax, %eax
    je .Ldt_refuse_undeclared           /* (1) the id names no input */
    movq %rbx, %rdi
    movl %r12d, %esi
    movl DT_CS_OP(%r13), %edx
    movl DT_CS_BOUND(%r13), %ecx
    movl DT_F_INP(%rsp), %r8d
    movq %r14, %r9
    movq DT_F_VIEW(%rsp), %rax          /* the view (0: none) */
    call aw_inputs_view_piece           /* part P: the flags of the input below the line */
    movl %eax, DT_F_FLAGS(%rsp)
    testl $DT_F_STAMPED, %eax
    jne .Ldt_refuse_stamped             /* (2) a stamped field is supplied */
    testl $DT_F_DECLARED, %eax
    je .Ldt_refuse_undeclared           /* (3) no declared input below the line */
    shrl $1, %eax
    andl $DT_M_ALL, %eax
    movl %eax, DT_F_MASK(%rsp)
    testl $DT_M_MADE, %eax
    jne .Ldt_refuse_made                /* (4) a MADE input is told */
    testl $DT_M_COORD, %eax
    jne .Ldt_refuse_wrong               /* (5) a coordinate input stands in its field */
    testl $DT_M_QUAL, %eax
    je .Ldt_next_det                    /* (6) no qualifying landing: passed over */
    movl DT_F_FCODE(%rsp), %eax         /* (7) K2: the detail stands on the field 'action', and on no other */
#ifdef PLANT
    cmpl DT_LAND_CONTENT(%r14), %eax    /* the pre-K2 reading: the detail stands on one of the input's qualifying landings */
    jne .Ldt_field_payload
    testl $DT_M_CONTENT, DT_F_MASK(%rsp)
    jne .Ldt_field_ok
.Ldt_field_payload:
    cmpl DT_LAND_PAYLOAD(%r14), %eax
    jne .Ldt_field_detail
    testl $DT_M_PAYLOAD, DT_F_MASK(%rsp)
    jne .Ldt_field_ok
.Ldt_field_detail:
    cmpl DT_LAND_DETAIL(%r14), %eax
    jne .Ldt_refuse_wrong
    testl $DT_M_DETAIL, DT_F_MASK(%rsp)
    je .Ldt_refuse_wrong
#else
    cmpl DT_NUM_ACTION(%r14), %eax
    jne .Ldt_refuse_wrong
#endif

.Ldt_field_ok:
    movq %rbx, %rdi                     /* (8) part S's definition of the input, then part R's value check */
    movl %r12d, %esi
    movl DT_F_INP(%rsp), %edx
    movl DT_CS_BOUND(%r13), %ecx
    leaq DT_NUM_S(%r14), %r8
    leaq DT_F_SBUF(%rsp), %r9
    call aw_definition_piece
    cmpl $DT_REFUSED, %eax
    je .Ldt_cap
    /* the kind of the block: none, two choices, line of numbers, order, classes, injective values, or any other kind */
    xorl %ecx, %ecx
    movl DT_SO_KIND(%rsp), %eax
    testl %eax, %eax
    je .Ldt_kind_set
    movl $DT_AK_OTHER, %ecx
    cmpl DT_NUM_K_TWO(%r14), %eax
    jne .Ldt_kind_line
    movl $DT_AK_TWO, %ecx
    jmp .Ldt_kind_set
.Ldt_kind_line:
    cmpl DT_NUM_K_LINE(%r14), %eax
    jne .Ldt_kind_order
    movl $DT_AK_LINE, %ecx
    jmp .Ldt_kind_set
.Ldt_kind_order:
    cmpl DT_NUM_K_ORDER(%r14), %eax
    jne .Ldt_kind_classes
    movl $DT_AK_ORDER, %ecx
    jmp .Ldt_kind_set
.Ldt_kind_classes:
    cmpl DT_NUM_K_CLASSES(%r14), %eax
    jne .Ldt_kind_inj
    movl $DT_AK_CLASSES, %ecx
    jmp .Ldt_kind_set
.Ldt_kind_inj:
    cmpl DT_NUM_K_INJ(%r14), %eax
    jne .Ldt_kind_set
    movl $DT_AK_INJ, %ecx
.Ldt_kind_set:
    movl %ecx, DT_F_BLK+DT_BLK_KIND(%rsp)
    /* the shape: none, one dot, or any other shape */
    xorl %ecx, %ecx
    movl DT_SO_SHAPE(%rsp), %eax
    testl %eax, %eax
    je .Ldt_shape_set
    movl $DT_AS_OTHER, %ecx
    cmpl DT_NUM_SH_ONE(%r14), %eax
    jne .Ldt_shape_set
    movl $DT_AS_ONE, %ecx
.Ldt_shape_set:
    movl %ecx, DT_F_BLK+DT_BLK_SHAPE(%rsp)
    /* the range: 1 when the range is not stated */
    xorl %ecx, %ecx
    movl DT_SO_RANGE(%rsp), %eax
    cmpl DT_NUM_RG_NOT(%r14), %eax
    jne .Ldt_range_set
    movl $1, %ecx
.Ldt_range_set:
    movl %ecx, DT_F_BLK+DT_BLK_RANGE(%rsp)
    movl DT_SO_COUNT(%rsp), %eax
    movl %eax, DT_F_BLK+DT_BLK_N(%rsp)
    /* the value: a whole number for two choices, a thing otherwise (the flag and the number of the reading the kind takes) */
    movq DT_F_DP(%rsp), %rdx
    movl DT_DET_DOTS(%rdx), %eax
    movl %eax, DT_F_BLK+DT_BLK_DOTS(%rsp)
    cmpl $DT_AK_TWO, DT_F_BLK+DT_BLK_KIND(%rsp)
    je .Ldt_value_two
    movl DT_DET_THF(%rdx), %eax
    movl DT_DET_THN(%rdx), %esi
    movl $DT_AV_THING, %ecx
    jmp .Ldt_value_set
.Ldt_value_two:
    movl DT_DET_WHF(%rdx), %eax
    movl DT_DET_WHN(%rdx), %esi
    movl $DT_AV_WHOLE, %ecx
.Ldt_value_set:
    testl %eax, %eax
    jne .Ldt_value_tag
    xorl %ecx, %ecx                     /* neither reading: DT_AV_NONE */
.Ldt_value_tag:
    movl %ecx, DT_F_BLK+DT_BLK_TAG(%rsp)
    movl %esi, DT_F_BLK+DT_BLK_NUM(%rsp)
    leaq DT_F_BLK(%rsp), %rdi
    leaq DT_SO_CHOICES(%rsp), %rsi
    call aw_value_piece                 /* part R: 0 inside, AW_REFUSED outside */
    cmpl $DT_REFUSED, %eax
    je .Ldt_refuse_value
    /* the input is carried: its candidate is marked */
    movl $0, DT_F_JC(%rsp)
.Ldt_carry:
    movl DT_F_JC(%rsp), %eax
    cmpl DT_CS_NCAND(%r13), %eax
    jae .Ldt_next_det
    movl DT_CS_CAND(%r13,%rax,4), %ecx
    cmpl DT_F_INP(%rsp), %ecx
    jne .Ldt_carry_next
    movb $1, DT_F_CARRIED(%rsp,%rax,1)
.Ldt_carry_next:
    incl DT_F_JC(%rsp)
    jmp .Ldt_carry

.Ldt_next_det:
    addq $DT_DET_W, DT_F_DP(%rsp)
    incl DT_F_J(%rsp)
    jmp .Ldt_det

/* THE MISSING INPUTS: the first candidate by name that is declared, neither optional nor defaulted, not carried, with no coordinate landing and a qualifying landing: refused on the field 'action' (K2) */
.Ldt_missing_start:
    movl $0, DT_F_J(%rsp)
.Ldt_m:
    movl DT_F_J(%rsp), %eax
    cmpl DT_CS_NCAND(%r13), %eax
    jae .Ldt_m_end
    movzbl DT_F_CARRIED(%rsp,%rax,1), %ecx
    testl %ecx, %ecx
    jne .Ldt_m_next
    movl DT_CS_CAND(%r13,%rax,4), %ecx
    movl %ecx, DT_F_INP(%rsp)
    movq %rbx, %rdi
    movl %r12d, %esi
    movl DT_CS_OP(%r13), %edx
    movl DT_CS_BOUND(%r13), %ecx
    movl DT_F_INP(%rsp), %r8d
    movq %r14, %r9
    movq DT_F_VIEW(%rsp), %rax
    call aw_inputs_view_piece
    testl $DT_F_DECLARED, %eax
    je .Ldt_m_next
    testl $(DT_F_OPTIONAL+DT_F_DEFAULT), %eax
    jne .Ldt_m_next
    shrl $1, %eax
    andl $DT_M_ALL, %eax
    testl $DT_M_COORD, %eax
    jne .Ldt_m_next
    testl $DT_M_QUAL, %eax
    je .Ldt_m_next
    movl DT_NUM_ACTION(%r14), %eax      /* K2: the refusal names the field 'action' (the decider keeps the landing word in its words; the reader's answer is the number and the field) */
    movl %eax, DT_F_FCODE(%rsp)
    movl $DT_R_REQUIRED, %eax
    jmp .Ldt_refuse
.Ldt_m_next:
    incl DT_F_J(%rsp)
    jmp .Ldt_m
.Ldt_m_end:
    jmp .Ldt_sound

/* THE REFUSALS AND THE ANSWERS */
.Ldt_refuse_undeclared:
    movl $DT_R_UNDECLARED, %eax
    jmp .Ldt_refuse
.Ldt_refuse_stamped:
    movl $DT_R_STAMPED, %eax
    jmp .Ldt_refuse
.Ldt_refuse_made:
    movl $DT_R_MADE, %eax
    jmp .Ldt_refuse
.Ldt_refuse_wrong:
    movl $DT_R_WRONG, %eax
    jmp .Ldt_refuse
.Ldt_refuse_value:
    movl $DT_R_VALUE, %eax
    jmp .Ldt_refuse
.Ldt_refuse:
    movl DT_F_FCODE(%rsp), %ecx
    movl %ecx, (%r15)
    jmp .Ldt_done
.Ldt_cap:
    movl $DT_REFUSED, %eax
    jmp .Ldt_done
.Ldt_sound:
    xorl %eax, %eax
.Ldt_done:
    addq $DT_FRAME, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_details_piece, . - aw_details_piece

.section .note.GNU-stack,"",@progbits
