/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE ONE CALL OF THE CORE (build 2, part CALL; the plan list's marked addendum 3, 'THE ONE CALL', and its marked addendum 15, point 6): one function, aw_call, that takes a LIST OF ACTS as the
 * asker hands them and, for each act in order: (1) sets the act's line to the record's next line; (2) asks the core's gate (aw_gate, gate_loop.S) there; (3) where the gate ALLOWS, lays the act's rows by the core's append (aw_append, append.S), whole or not at all, each row that is told to take the
 * cite taking the verdict's cite, then brings the core's index up to date (aw_index_rows, index_chain.S) over the rows just laid; where the gate REFUSES (or cannot answer), lays nothing and the next act is asked at the same line; (4) an act that writes a rule row or a definition row ENDS the call after it:
 * the asker lays the views of the rules, the check plan and the table of class forms again, and calls again with the acts that were not asked. It reads the record as pieces; it makes no text of its own (the text of a row is aw_append's, from aw_piece_text_piece) and it decides no law (design/84 I1, I6):
 * the gate's verdict is the gate's, the rows are the asker's, the lines are the record's. GNU as through gcc, AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint64_t aw_call(uint8_t *frame)   the frame of this file (AW_CL_FR_BYTES bytes): THE FRAME OF aw_append (append.inc) first, then the places CL_FR_*. The answer is the count of rows laid by the call; the acts' answers are in their records (CA_*), the call's own in the frame.
 *   IN, the append's own fields (append.inc): RECORD, CAP, NEXT (in/out), AREA, ALEN (in/out), AREACAP, OUT, OCAP, TLENS: the texts and their lengths of ALL the rows laid by the call stand one after another from OUT and TLENS (the call moves them on by what each write used).
 *       NROWS, ROWS, POOL and POOLLEN are the act's: this piece sets them for each act.
 *   IN, the call's: CL_FR_INDEX (the index, IX_*: its header, then the views V11; it is `views` of aw_gate and `index` of aw_index_rows), CL_FR_VINDEX (the gate's vindex: the count of views, then for each its place in words from the index and its axis's number), CL_FR_SCRATCH (the gate's scratch),
 *       CL_FR_GOUT (the gate's answer words, the largest GT_A_OUTCAP of the acts), CL_FR_NACTS and CL_FR_ACTS (the acts' records, CL_ACT_BYTES each).
 *   OUT, the call's: CL_FR_DONE (the acts asked, from the first), CL_FR_STOP (CL_STOP_NONE: every act asked; CL_STOP_ENDS: the call ended at an act that wrote a rule row or a definition row; CL_STOP_INDEX: the index refused the rows just laid, and is laid again by the asker), CL_FR_LAIDALL, CL_FR_OBYTES.
 *   THE ACT's RECORD (CA_*; the asker's, 8-byte words): IN CA_ASK (the act's ask of aw_gate, words, laid by the asker: every place of it is the asker's but three, which this piece writes at each asking: the line `at`, the count of rows before it NROWS, and the count of the index's SETS), CA_NROWS, CA_ROWS (the rows' input
 *       records of aw_append, AW_AP_RI_BYTES each, every time an input), CA_CITES (NROWS words: 1 where the row's rule word takes the verdict's cite, 0 where it keeps the word handed), CA_POOL and CA_POOLLEN, CA_ENDS (1: the act's rows include a rule row or a definition row). OUT CA_AT (the line the act was asked at), CA_RET (aw_gate's answer: GT_OK, an error's number, or CL_NOT_ASKED
 *       for an act the call ended before), CA_VERDICT, CA_CITE, CA_BY, CA_AXIS (the gate's numbers), CA_LAID (the rows laid; 0 where nothing was laid; AW_REFUSED where the append refused), CA_WHY and CA_WHICH (the append's refusal), CA_FIRST (the first line laid, 0 where none).
 * THE READING (tools/constitution/one_writer.py: Writer.asked, line 414; finish, line 423; write_create, write_end, write_put_back, write_system and write_program_rows, lines 439 to 618): the told act is given the record's next line and asked ONCE there; where the verdict allows, the rows are made carrying the verdict's cite; where it refuses, nothing is written.
 * THE PLANTS (-DPLANT=n, the proof's check that a comparison can fail): 1 the rows laid BEFORE the gate is asked (the gate is then asked at the line after them, and a refused act's rows stay); 2 the index not brought up to date after an append; 3 a refused act's rows laid; 4 the call goes on past an act that wrote a rule row or a definition row.
 * REGISTERS | in: %rdi the frame | used: %rbx the frame, %r12 the act's number, %r13 the act's record, %rbp the row's number | saved and restored: %rbx %rbp %r12 to %r15 | out: %rax
 * Validate by running: python3 -I -B tools/refound/writer_proof.py --kind call (its A1 to A3). */
#include "macros.inc"
#include "codec.inc"
#include "append.inc"
.code64
.text

/* THE PLACES OF THE GATE AND OF THE INDEX that this piece reads or writes (the proof holds each equal to its own file's, by name) */
.set CL_G_AT, 12                     /* GT_MA_AT: the line, in the member ask at the head of the ask (bytes from the ask) */
.set CL_G_NROWS, 120                 /* GT_A_NROWS: the count of rows of the record that the gate reads */
.set CL_G_NSETS, 224                 /* GA_NSETS: the entries of the index's table SETS */
.set CL_G_VERDICT, 0                 /* GT_R_VERDICT (bytes from the gate's answer) */
.set CL_G_CITE, 4                    /* GT_R_CITE */
.set CL_G_BY, 16                     /* GT_R2_BY */
.set CL_G_AXIS, 20                   /* GT_R2_AXIS */
.set CL_G_ALLOW, 1                   /* GT_ALLOW */
.set CL_IX_N_SETS, 376               /* IX_N_SETS (bytes from the index) */
.set CL_IX_O_SETS, 380               /* IX_O_SETS */

/* THE CALL's PLACES in the frame (bytes from the frame): after the append's frame */
.set CL_FR_INDEX, AW_AP_FR_BYTES
.set CL_FR_VINDEX, AW_AP_FR_BYTES + 8
.set CL_FR_SCRATCH, AW_AP_FR_BYTES + 16
.set CL_FR_GOUT, AW_AP_FR_BYTES + 24
.set CL_FR_NACTS, AW_AP_FR_BYTES + 32
.set CL_FR_ACTS, AW_AP_FR_BYTES + 40
.set CL_FR_DONE, AW_AP_FR_BYTES + 48
.set CL_FR_STOP, AW_AP_FR_BYTES + 56
.set CL_FR_LAIDALL, AW_AP_FR_BYTES + 64
.set CL_FR_OBYTES, AW_AP_FR_BYTES + 72
.set AW_CL_FR_BYTES, AW_AP_FR_BYTES + 80
.set CL_STOP_NONE, 0
.set CL_STOP_ENDS, 1
.set CL_STOP_INDEX, 2
.set CL_NOT_ASKED, 0xFFFFFFFE        /* CA_RET of an act that the call ended before: no answer of the gate is this number */

/* THE ACT's RECORD (bytes from the record) */
.set CA_ASK, 0
.set CA_NROWS, 8
.set CA_ROWS, 16
.set CA_CITES, 24
.set CA_POOL, 32
.set CA_POOLLEN, 40
.set CA_ENDS, 48
.set CA_AT, 56
.set CA_RET, 64
.set CA_VERDICT, 72
.set CA_CITE, 80
.set CA_BY, 88
.set CA_AXIS, 96
.set CA_LAID, 104
.set CA_WHY, 112
.set CA_WHICH, 120
.set CA_FIRST, 128
.set CL_ACT_BYTES, 136

/* CL_GATE: the act's line, the three places of the ask that are the record's, the gate; the gate's numbers into the act's record | in: %rbx the frame, %r13 the act | clobbers: the caller-saved registers */
.macro CL_GATE
    movq AW_AP_FR_NEXT(%rbx), %rax
    movq CA_ASK(%r13), %rcx
    movl %eax, CL_G_AT(%rcx)
    leal -1(%rax), %edx
    movl %edx, CL_G_NROWS(%rcx)
    movq CL_FR_INDEX(%rbx), %rdi
    movl CL_IX_N_SETS(%rdi), %edx
    movl %edx, CL_G_NSETS(%rcx)
    movl CL_IX_O_SETS(%rdi), %eax
    addq %rdi, %rax
    movq CL_FR_VINDEX(%rbx), %rsi
    movq AW_AP_FR_RECORD(%rbx), %rdx
    movq CL_FR_SCRATCH(%rbx), %r8
    movq CL_FR_GOUT(%rbx), %r9
    movq $0, (%r9)
    movq $0, 8(%r9)
    movq $0, 16(%r9)
    subq $8, %rsp
    pushq %rax
    call aw_gate
    addq $16, %rsp
    movl %eax, %eax
    movq %rax, CA_RET(%r13)
    incq CL_FR_DONE(%rbx)
    testl %eax, %eax
    jnz .Lcl_gdone_\@
    movq CL_FR_GOUT(%rbx), %rcx
    movl CL_G_VERDICT(%rcx), %eax
    movq %rax, CA_VERDICT(%r13)
    movl CL_G_CITE(%rcx), %eax
    movq %rax, CA_CITE(%r13)
    movl CL_G_BY(%rcx), %eax
    movq %rax, CA_BY(%r13)
    movl CL_G_AXIS(%rcx), %eax
    movq %rax, CA_AXIS(%r13)
.Lcl_gdone_\@:
.endm

/* CL_LAY nolay, apref, ixref: the act's rows by the append, then the index over them | in: %rbx the frame, %r13 the act | out: a jump to nolay (no rows to lay), to apref (the append refused: nothing laid), to ixref (laid, and the index refused them); else falls through, laid and indexed | clobbers: the caller-saved registers, %rbp */
.macro CL_LAY nolay, apref, ixref
    movq CA_NROWS(%r13), %rax
    testq %rax, %rax
    jz \nolay
    xorl %ebp, %ebp
.Lcl_cite_\@:
    cmpq CA_NROWS(%r13), %rbp
    jae .Lcl_cdone_\@
    movq CA_CITES(%r13), %rax
    cmpq $0, (%rax,%rbp,8)
    je .Lcl_cnext_\@
    movq %rbp, %rdx
    imulq $AW_AP_RI_BYTES, %rdx, %rdx
    addq CA_ROWS(%r13), %rdx
    movq CA_CITE(%r13), %rax
    movq %rax, AW_AP_RI_RULE(%rdx)
.Lcl_cnext_\@:
    incq %rbp
    jmp .Lcl_cite_\@
.Lcl_cdone_\@:
    movq CA_NROWS(%r13), %rax
    movq %rax, AW_AP_FR_NROWS(%rbx)
    movq CA_ROWS(%r13), %rax
    movq %rax, AW_AP_FR_ROWS(%rbx)
    movq CA_POOL(%r13), %rax
    movq %rax, AW_AP_FR_POOL(%rbx)
    movq CA_POOLLEN(%r13), %rax
    movq %rax, AW_AP_FR_POOLLEN(%rbx)
    movq %rbx, %rdi
    call aw_append
    movl $AW_REFUSED, %edx
    cmpq %rdx, %rax
    je \apref
    movq %rax, CA_LAID(%r13)
    movq CA_AT(%r13), %rcx
    movq %rcx, CA_FIRST(%r13)
    addq %rax, CL_FR_LAIDALL(%rbx)
    shlq $3, %rax
    addq %rax, AW_AP_FR_TLENS(%rbx)
    movq AW_AP_FR_OLEN(%rbx), %rcx
    addq %rcx, AW_AP_FR_OUT(%rbx)
    subq %rcx, AW_AP_FR_OCAP(%rbx)
    addq %rcx, CL_FR_OBYTES(%rbx)
#if PLANT != 2
    movq CL_FR_INDEX(%rbx), %rdi
    movq AW_AP_FR_RECORD(%rbx), %rsi
    movq CA_AT(%r13), %rdx
    decq %rdx
    movq AW_AP_FR_NEXT(%rbx), %rcx
    decq %rcx
    call aw_index_rows
    cmpl $AW_REFUSED, %eax
    je \ixref
#endif
.endm

.global aw_call
.type aw_call, @function
aw_call:
    pushq %rbx
    pushq %rbp
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $8, %rsp
    movq %rdi, %rbx
    movq $0, CL_FR_DONE(%rbx)
    movq $CL_STOP_NONE, CL_FR_STOP(%rbx)
    movq $0, CL_FR_LAIDALL(%rbx)
    movq $0, CL_FR_OBYTES(%rbx)
    xorl %r12d, %r12d
.Lcl_init:
    cmpq CL_FR_NACTS(%rbx), %r12
    jae .Lcl_start
    movq %r12, %r13
    imulq $CL_ACT_BYTES, %r13, %r13
    addq CL_FR_ACTS(%rbx), %r13
    movl $CL_NOT_ASKED, %eax
    movq %rax, CA_RET(%r13)
    movq $0, CA_VERDICT(%r13)
    movq $0, CA_CITE(%r13)
    movq $0, CA_BY(%r13)
    movq $0, CA_AXIS(%r13)
    movq $0, CA_LAID(%r13)
    movq $0, CA_WHY(%r13)
    movq $0, CA_WHICH(%r13)
    movq $0, CA_FIRST(%r13)
    movq $0, CA_AT(%r13)
    incq %r12
    jmp .Lcl_init
.Lcl_start:
    xorl %r12d, %r12d
.Lcl_act:
    cmpq CL_FR_NACTS(%rbx), %r12
    jae .Lcl_end
    movq %r12, %r13
    imulq $CL_ACT_BYTES, %r13, %r13
    addq CL_FR_ACTS(%rbx), %r13
    movq AW_AP_FR_NEXT(%rbx), %rax
    movq %rax, CA_AT(%r13)
#if PLANT == 1
    CL_LAY .Lcl_p1_nolay, .Lcl_apref, .Lcl_ixref
.Lcl_p1_nolay:
    CL_GATE
    jmp .Lcl_next
#else
    CL_GATE
    cmpq $0, CA_RET(%r13)
    jne .Lcl_next
#if PLANT != 3
    cmpq $CL_G_ALLOW, CA_VERDICT(%r13)
    jne .Lcl_next
#endif
    CL_LAY .Lcl_next, .Lcl_apref, .Lcl_ixref
#if PLANT != 4
    cmpq $0, CA_ENDS(%r13)
    je .Lcl_next
    movq $CL_STOP_ENDS, CL_FR_STOP(%rbx)
    jmp .Lcl_end
#endif
#endif
.Lcl_next:
    incq %r12
    jmp .Lcl_act
.Lcl_apref:
    movl $AW_REFUSED, %eax
    movq %rax, CA_LAID(%r13)
    movq AW_AP_FR_WHY(%rbx), %rax
    movq %rax, CA_WHY(%r13)
    movq AW_AP_FR_WHICH(%rbx), %rax
    movq %rax, CA_WHICH(%r13)
    jmp .Lcl_next
.Lcl_ixref:
    movq $CL_STOP_INDEX, CL_FR_STOP(%rbx)
.Lcl_end:
    movq CL_FR_LAIDALL(%rbx), %rax
    movq %rax, AW_AP_FR_RESULT(%rbx)
    addq $8, %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbp
    popq %rbx
    ret
.size aw_call, . - aw_call

.section .note.GNU-stack,"",@progbits
