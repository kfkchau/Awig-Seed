/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE WRITER HALF OF THE ONE CODEC (build 2, part A): one function, aw_piece_text_piece, that writes the
 * written text of one row from its fixed piece, its chain piece and its value area, byte for byte as tools/refound/fixed_piece.py from_piece does, and refuses by AW_REFUSED where from_piece refuses.
 * The macros are in core/codec.inc (read by cpp, then by the assembler). Proved by tools/refound/piece_proof.py, --word piece-text --form asm --src tools/refound/core --layout tools/refound.
 *   uint64_t aw_piece_text_piece(uint8_t *frame)   the frame of codec.inc (AW_PT_FR_BYTES bytes, the fields AW_PT_FR_*): the answer is the text's length in bytes, or AW_REFUSED, also in the frame.
 * NON-GOAL: no offensive capability. */
#include "macros.inc"
#include "codec.inc"
.code64
.section .rodata

/* the tables of the text: the digits of an id and of a time (line_form.ALPHABET), the hexadecimal digits, the family's text, the prefixes of a hash and of a signature */
aw_pt_alphabet:
#if defined(PLANT) && PLANT_WORD == 14
    /* the planted wrong copy: the digits 1 and 2 of the base-62 order are exchanged (one order reversed) */
    .ascii "0213456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
#else
    .ascii "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"
#endif
aw_pt_hexdigits:
    .ascii "0123456789abcdef"
aw_pt_family_text:
    .ascii "z.t."
aw_pt_sha_text:
    .ascii "sha256:"
aw_pt_sig_text:
    .ascii "sig64:"

.text

.global aw_piece_text_piece
.type aw_piece_text_piece, @function
aw_piece_text_piece:
    AW_PT_INIT .Lpt_refuse
    AW_PT_READ_D1 .Lpt_refuse
    AW_PT_READ_D2 .Lpt_refuse
    AW_PT_CHECK_DETAILS .Lpt_refuse
    AW_PT_COLUMN WHICH_ACTOR, OFF_ACTOR, .Lpt_refuse
    AW_PT_SEP .Lpt_refuse
    AW_PT_COLUMN WHICH_ACTION, OFF_ACTION, .Lpt_refuse
    AW_PT_SEP .Lpt_refuse
    AW_PT_COLUMN WHICH_OBJECT, OFF_OBJECT, .Lpt_refuse
    AW_PT_SEP .Lpt_refuse
    AW_PT_COLUMN WHICH_TARGET, OFF_TARGET, .Lpt_refuse
    AW_PT_SEP .Lpt_refuse
    AW_PT_COLUMN_PLAIN OFF_RULE, .Lpt_refuse
    AW_PT_SEP .Lpt_refuse
    AW_PT_TIME OFF_TIME_RECORD_MINUTES, OFF_TIME_RECORD_NANOS, .Lpt_refuse
    AW_PT_SEP .Lpt_refuse
    AW_PT_TIME OFF_TIME_SUBMISSION_MINUTES, OFF_TIME_SUBMISSION_NANOS, .Lpt_refuse
    AW_PT_SEP .Lpt_refuse
    AW_PT_TIME OFF_TIME_OCCURRENCE_MINUTES, OFF_TIME_OCCURRENCE_NANOS, .Lpt_refuse
    AW_PT_CHAIN .Lpt_refuse
    AW_PT_PAYLOAD .Lpt_refuse
    AW_PT_FINISH
    ret
.Lpt_refuse:
    AW_PT_REFUSE
    ret
.size aw_piece_text_piece, . - aw_piece_text_piece

.section .note.GNU-stack,"",@progbits
