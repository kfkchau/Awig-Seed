/* SPDX-License-Identifier: GPL-3.0-or-later
 * Awig OS provenance · FRAME: systems-architecture · CORPUS-CLASS: build-tooling · machine register. THE CORE's OWN INDEX OF THE CHAIN (build 1, part IX; the architect's ruling in the plan list's marked addendum 15, point 6): ONE piece that reads a RANGE of the kept rows, each its fixed piece
 * (fixed_piece.inc: row k at (k - 1) x PIECE_SIZE), and brings the index of the chain up to date: the pass at the start is this piece run over all kept rows, the update after an append is this piece run over the rows that aw_append (build 2 part C) has just laid. It READS the rows and WRITES only the index: it
 * writes nothing into the record and changes no other piece (design/84 I1, I6: it keeps no law of its own; the numbers of the words are HANDED). GNU as through gcc, AT&T syntax, x86_64. NON-GOAL: no offensive capability.
 *
 *   uint32_t aw_index_rows(uint8_t *index, const uint8_t *rows, uint32_t from, uint32_t to)
 *     index  THE INDEX (IX_*): a header of IX_BYTES bytes, then the views V11, one for each axis (the form of reader_member.S: MB_V_* header, then tables of 16-byte entries sorted by the key in word 1, then word 0), laid by the asker with the capacity
 *            IX_CAP entries for every table. The axis-independent tables (KINDS, UPS, FOUNDED, PLACES, BIRTHS) are laid ONCE and every view's header places them (a view's place of a table is in words from that view): view 0 holds the master counts and
 *            this piece copies them into the other views at the end of the pass. Handed by the asker, never changed here: IX_NVIEWS, IX_CAP, the numbers (the word numbers, the lists of numbers), the axes' numbers, the views' places and the headers' MB_V_AXIS_FOUNDED, MB_V_IS_ACTOR,
 *            MB_V_MARK, MB_V_ROOT, MB_V_LAID_FROM (0: none; BIRTHS is kept only where it is not 0) and the places MB_V_O_*.
 *     rows   the kept rows as fixed pieces, row 1 first
 *     from   the count of rows the index already holds (IX_ROWS; 0 for the pass at the start): any other value is refused (IX_WHY_FROM); the rows read are the lines from + 1 to `to`, in order
 *   -> the count of rows read (to - from; 0 where from >= to); AW_REFUSED (IX_REFUSED) when a table is full or the index is laid wrongly (IX_WHY: 1 a view count, 2 UPS, 3 KINDS, 4 LISTS, 5 MEMB, 6 FOUNDED, 7 PLACES, 8 BANDS, 9 ACLASSES, 10 BIRTHS, 11 the founding
 *      operations, 12 the classifying operations, 13 `from` is not IX_ROWS, the count of rows the index holds; IX_WHERE the line). A range that does not start where the index stands changes nothing. A table that is full refuses at the row it names: the rows before it are read whole, that row in part,
 *      and IX_ROWS is then IX_REFUSED, so that every later range is refused until the asker lays the index again.
 * THE READING (tools/constitution/loop.py Record, the pass of read_row and read_founding; V11 is the same readings handed as numbers):
 *   a LINK row: the action is a relationship word (IX_L_REL), the object is a thing, the one detail stands on the target (a thing), whose word is the detail: a nesting word (NS, EM: the object is inside the target; NSi, EMi: the converse), spelled as the
 *     text of the word (kind TEXT) or as the id of the word's thing (kind THING); any other detail is a link of another word. UPS: (line, the thing that is inside, the thing it is inside, 1 for a nesting word). KINDS: a nesting link of a thing into the mark, the
 *     mark itself excepted: (the first line, the thing).
 *   a REGION row: the action is the region word with the one detail on the action, an axis (a thing); on the actor axis the target (the term) is an ACLASSES entry (the table is exposed in a view's header only where a classify row stands: Record.steps).
 *   a HOLDS row: the action is the holds word with the one detail on the action, an axis; the target is a region row born above (its birth number is its line) of the same axis: LISTS of the axis: (line, the member, the region's term); MEMB: (the member, the term, the first line).
 *   a founding DEFINITION: the action is CREATE-OP exactly and the one detail stands on the object as a pair whose first part is a mints word; the object is a founding operation from this line on (FOUNDOPS). A classifying DEFINITION: the action is a CREATE-OP spelling (IX_L_CREATE_OP)
 *     and the pair's first part is the classify word: the object classifies from this line on (CLASSOPS).
 *   a FOUNDING row: the action (no detail on it) is a founding operation, the object is born on this row and was not founded before: FOUNDED (line, thing); PLACES (the place, thing) where the object's one detail is a pair whose first part is the place word.
 *   a CLASSIFY row: the action (no detail on it) is a classifying operation, the object and the target are things and differ: BANDS (line, object, target) on the actor axis, and the flag CLASSIFIED in every view.
 *   BIRTHS (kept where MB_V_LAID_FROM is not 0): (the row's line, the object) for every row whose object is born on it.
 *   MB_V_CAP of each view is the count that tools/refound/reader_proof.py mb_view lays: 2 + UPS + LISTS + MB_OWN_MAX + FOUNDED + PLACES + BANDS + 8.
 * PART M2B (the mentor's text of 24 Dec): FIVE tables more, which the reader of membership reads for the forms C11 and W09 (reader_member.S mb_fact, mb_inside). FACTS: (line, thing, target, word) for a link whose word is the word of a fact class (its word is a detail of kind THING, the word's number, or of kind TEXT, the word's text:
 *   the fact words are HANDED, IX_N_FWORDS entries, each with its number and its text) and for a row whose act word is such a word (no detail on the action or the object). SCOPES: (line, rule, axis, class) for a row whose action is the word scope with an axis for its detail (Record.scope_log). DRAFTS and DECIDES: (line, rule) for the
 *   FIRST draft row and the FIRST decision row of a rule (the first line of its write, loop.py rule_write, and the cut of draft_scope). They stand in the master view like UPS and every view's header counts them. A decision row whose object carries a detail is read by no table (life_kind reads its existence detail); the copy holds none.
 * PART M2C (the mentor's text of 24 Dec, with its marked addendum 1): ONE table more, which the reader of membership reads for the form C20 (reader_member.S mb_stands): GIVES (line, dimension, value, 0): the givings that each row of an operation with givings makes, as loop.py read_chain_row makes them, by dimension then line. The operations, their
 *   givings and the starts are READ FROM THE TABLE OF CLASS FORMS (design/100 P5, tools/refound/class_forms.py), handed in the place IX_O_FORMS (0: none) as P5 lays it: its block of givings (the operation, the dimension, the SOURCE, the other dimension a source reads), its slots of the figure C20 (the start of a dimension, ix_start). A row whose action is a thing of an operation with
 *   givings and carries no detail on the action (the decider reads such a row's action as no string: read_founding returns before it) gives, for each giving of the operation: takes-the-object the row's object; takes-one the value ONE (IX_V_ONE of view 0, handed); takes-none no value (0: the dimension is cleared); takes-standing the standing value of the other dimension at the line BEFORE the row
 *   (ix_stand: the latest giving of that dimension below the row's line, else its start, else 0); takes-one-if-actor-stands ONE where the row's actor is that standing value, else NO giving. The givings of one row apply together: a source reads only rows below the row's line. THE NUMBERS ARE COMPARED BY BIRTH NUMBER (NUM_MASK; the marked addendum 1: a position names ONE name): the action, the object, the actor and
 *   the standing value are masked, and GIVES holds birth numbers (the dimension and the value), as the table of class forms does. One precondition, named: the table is read WHOLE, so a row of an operation that stands above the rows which define its givings is given here and is not given by the decider (which reads the definitions from the rows below the row); the founding of a record lays the definitions first.
 * PART M3 (the mentor's text of 24 Dec, with its marked addendum 1): TWO tables more, which the reader of membership reads for a class told by a world and for the source-world rule (reader_member.S mb_source_world, mb_isworld, mb_pre). SOURCES: (line, class, target's thing, 0) for every link row of the word field-range
 *   (loop.py SOURCE_WORD; the word is HANDED: its number IX_SRCWORD for a detail of kind THING, its text IX_SRCLEN bytes at IX_SRCTEXT for a detail of kind TEXT) whose object and target differ (Record._source_links), by class then line. WORLDS: (first line, thing) for the target's thing of every link row of a nesting word (NS, EM, NSi, EMi:
 *   loop.py _worlds: the thing that other things lie in), at ANY line; a source row is HELD where its target is a world, which the reader reads (a later nesting row can make a target a world). Both stand in the master view like UPS. The prefix classes (PFX) and the flag of the nesting axis are HANDED in every view's header and laid by the asker.

 * PART LOOP-2 (the mentor's text of 24 Dec): ONE table more, SETS (w0 the line of the term's first region row, w1 the term): the terms with a region row on ANY axis (loop.py Record.terms, is_set, line 1273), the reading that the gate's member-row refusal asks (loop.py read_value, line 2037). It stands in the INDEX's header like the founding operations (IX_N_SETS, IX_O_SETS: bytes from the index, laid by the asker
 *   with the capacity IX_CAP; a view's header, reader_member.S's, is closed). The value of a set is read from FACTS (the link rows of the word members-told-by, handed as a fact word: one table, never two) by the gate, not here.
 * THE PLANT (-DPLANT=n, the proof's check that a comparison can fail): 1 a link's line is not kept (the line of its entry is 0, so a link below the line counts above it); 2 a nesting word is read as another word; 3 a holds row is read without its axis; 4 the founding rows are not read;
 *   5 the place is not read; 6 a classify row is not read; 7 the first line of a member is not kept (MEMB: 0, so a member counts below every line); 8 the word of a link of a fact word is not kept (FACTS: 0); 9 every draft row of a rule is kept, not the first only; 10 the axis of a scope row is not kept (SCOPES: 0). Part M2C: 11 the source of a giving read at the row's own line (the givings of the row itself stand below it) in place of the line before; 12 the condition of takes-one-if-actor-stands not read (any actor is given ONE); 13 the start of a dimension not read in a standing value. Part M3: 14 the world of a row of NSi or EMi taken from the object's end; 15 a source row from a class to itself kept; 16 the line of a source row not kept.
 * REGISTERS | in: %rdi index, %rsi rows, %edx from, %ecx to | used: %rbx the index, %r12 the rows, %r13d the line k, %r14d `to`, %r15 the piece of the row, %rbp the frame (IXL_*) | saved and restored: %rbx %rbp %r12 to %r15 | out: %eax
 * The local functions (ix_ins, ix_find, ix_has, ix_has_text, ix_view, ix_nesting, ix_linkword, ix_srcword, ix_rules, ix_stand, ix_start, ix_gives) are not global: each states its registers above its label.
 * Validate by running: python3 -I -B tools/refound/reader_proof.py --kind index (its A1 to A3).
 */
#include "readers.inc"

#ifndef PLANT
#define PLANT 0
#endif

/* THE INDEX's HEADER (bytes from the index) */
.set IX_NVIEWS, 0
.set IX_CAP, 4
.set IX_WHY, 8
.set IX_WHERE, 12
.set IX_REGION, 16                   /* the number of the region word */
.set IX_HOLDS, 20                    /* the number of the holds word */
.set IX_CREATE_OP_EXACT, 24          /* the number of the word CREATE-OP, spelled exactly (a founding definition) */
.set IX_PLACE, 28                    /* the number of the place word (0: none) */
.set IX_CLASSIFY, 32                 /* the number of the classify word (0: none) */
.set IX_CLASSIFIED, 36               /* the flag: a classify row is read */
.set IX_ACLASSES_N, 40               /* the count of the terms with a region on the actor axis (the table is exposed only where IX_CLASSIFIED) */
.set IX_N_FOUNDOPS, 44
.set IX_O_FOUNDOPS, 48               /* bytes from the index: the founding operations, entries (the defining line, the operation) */
.set IX_N_CLASSOPS, 52
.set IX_O_CLASSOPS, 56               /* bytes from the index: the classifying operations */
.set IX_ROWS, 60                     /* the count of rows the index holds: the line that the last pass reached (IX_REFUSED after a pass that refused: the index is laid again) */
.set IX_L_SLOTS, 8
.set IX_L_W, 36                      /* a list of numbers: its count, then IX_L_SLOTS places */
.set IX_L_REL, 64                    /* the relationship words (the act words of a link row) */
.set IX_L_CREATE_OP, 100             /* the spellings of CREATE-OP */
.set IX_L_NEST_IN, 136               /* the things whose id is the word NS or EM */
.set IX_L_NEST_OUT, 172              /* the things whose id is the word NSi or EMi */
.set IX_L_TEXT_IN, 208               /* the text of NS and EM: the first four bytes, little-endian, the rest zero (the length is the count of bytes that are not zero) */
.set IX_L_TEXT_OUT, 244              /* the text of NSi and EMi */
.set IX_L_MINTS, 280                 /* the things whose id is the word mints or mints_from */
.set IX_REFUSED, 0xFFFFFFFF          /* AW_REFUSED of macros.inc: the one value REFUSED of the unsigned answers (the proof reads both and refuses where they differ) */
.set IX_WHY_VIEWS, 1                 /* the answers in IX_WHY: the count of views, then the table that is full */
.set IX_WHY_UPS, 2
.set IX_WHY_KINDS, 3
.set IX_WHY_LISTS, 4
.set IX_WHY_MEMB, 5
.set IX_WHY_FOUNDED, 6
.set IX_WHY_PLACES, 7
.set IX_WHY_BANDS, 8
.set IX_WHY_ACLASSES, 9
.set IX_WHY_BIRTHS, 10
.set IX_WHY_FOUNDOPS, 11
.set IX_WHY_CLASSOPS, 12
.set IX_WHY_FROM, 13
.set IX_WHY_FACTS, 14                /* part M2B: the new tables */
.set IX_WHY_SCOPES, 15
.set IX_WHY_DRAFTS, 16
.set IX_WHY_DECIDES, 17
.set IX_WHY_GIVES, 18                /* part M2C: the new table */
.set IX_WHY_SOURCES, 19              /* part M3: the new tables */
.set IX_WHY_WORLDS, 20
.set IX_WHY_SETS, 21                  /* part LOOP-2: the table SETS is full */
.set IX_MAX_VIEWS, 16
.set IX_SCOPE, 316                   /* part M2B: the number of the word scope (0: none): a row whose action is that word, with an axis for its one detail, is a scope row (SCOPES) */
.set IX_DRAFT, 320                   /* the number of the word draft-rule (0: none) */
.set IX_DECIDE, 324                  /* the number of the word approve-rule (0: none) */
.set IX_N_FWORDS, 328                /* the fact words handed (the words of the fact classes): the count of entries */
.set IX_O_FWORDS, 332                /* bytes from the index: the entries (w0 the length of the word's text, 0: none; w1 the word's number; w2 the place of its text, in bytes from the index; w3 0), sorted by the number */
.set IX_O_FORMS, 336                 /* part M2C: the place of the table of class forms (design/100 P5), in bytes from the index (0: none handed): its block of givings and its slots of the figure C20 are read (ix_gives, ix_start) */
.set IX_FIG_STANDS, 340              /* the number of the math thing C20, the figure of a slot that holds a dimension's start (0: none) */
.set IX_SRC_OBJECT, 344              /* the numbers of the five sources of a giving, as the table's block names them (the thing number of the source's word; 0: not born, no giving has it): takes-the-object, */
.set IX_SRC_ONE, 348                 /* takes-one, */
.set IX_SRC_NONE, 352                /* takes-none, */
.set IX_SRC_STANDING, 356            /* takes-standing, */
.set IX_SRC_IF_ACTOR, 360            /* takes-one-if-actor-stands */
.set IX_SRCWORD, 364                 /* part M3: the number of the word field-range (loop.py SOURCE_WORD; 0: none): a link whose detail of kind THING is that number is a source row */
.set IX_SRCLEN, 368                  /* the length of its text (0: none): a link whose detail of kind TEXT is that text is a source row */
.set IX_SRCTEXT, 372                 /* the place of its text, in bytes from the index */
.set IX_N_SETS, 376                  /* part LOOP-2: the count of the SETS entered: the terms with a region row on ANY axis (loop.py Record.terms, is_set, line 1273) */
.set IX_O_SETS, 380                  /* bytes from the index: SETS, entries (w0 the line of the term's first region row, w1 the term), sorted by the term, with the capacity IX_CAP, laid by the asker */
.set IX_VIEWS, 384                   /* IX_MAX_VIEWS places (bytes from the index) of the views */
.set IX_AXES, 448                    /* IX_MAX_VIEWS axes' numbers */
.set IX_BYTES, 512

/* THE VIEW V11's HEADER (the places of reader_member.S: the proof reads them from that object and refuses where they differ) */
.set IX_V_AXIS_FOUNDED, 0
.set IX_V_IS_ACTOR, 4
.set IX_V_CLASSIFIED, 8
.set IX_V_MARK, 12
.set IX_V_ROOT, 16
.set IX_V_LAID_FROM, 20
.set IX_V_N_KINDS, 24
.set IX_V_O_KINDS, 28
.set IX_V_N_UPS, 32
.set IX_V_O_UPS, 36
.set IX_V_N_LISTS, 40
.set IX_V_O_LISTS, 44
.set IX_V_N_MEMB, 48
.set IX_V_O_MEMB, 52
.set IX_V_N_FOUNDED, 56
.set IX_V_O_FOUNDED, 60
.set IX_V_N_PLACES, 64
.set IX_V_O_PLACES, 68
.set IX_V_N_BANDS, 72
.set IX_V_O_BANDS, 76
.set IX_V_N_ACLASSES, 80
.set IX_V_O_ACLASSES, 84
.set IX_V_N_BIRTHS, 88
.set IX_V_O_BIRTHS, 92
.set IX_V_N_FACTS, 120               /* part M2B: the places of reader_member.S (the proof refuses where they differ) */
.set IX_V_O_FACTS, 124
.set IX_V_N_SCOPES, 128
.set IX_V_O_SCOPES, 132
.set IX_V_N_DRAFTS, 136
.set IX_V_O_DRAFTS, 140
.set IX_V_N_DECIDES, 144
.set IX_V_O_DECIDES, 148
.set IX_V_N_AXV, 152                 /* AXV is handed by the asker, never laid here */
.set IX_V_O_AXV, 156
.set IX_V_SCOPE, 160
.set IX_V_N_GIVES, 164               /* part M2C: the places of reader_member.S (the proof refuses where they differ); GIVES is laid in view 0 and counted in every view */
.set IX_V_O_GIVES, 168
.set IX_V_N_SOURCES, 172             /* part M3: the places of reader_member.S (the proof refuses where they differ); SOURCES and WORLDS are laid in view 0 and counted in every view; PFX and the flag of the nesting axis are handed by the asker, never laid here */
.set IX_V_O_SOURCES, 176
.set IX_V_N_WORLDS, 180
.set IX_V_O_WORLDS, 184
.set IX_V_N_PFX, 188
.set IX_V_O_PFX, 192
.set IX_V_NESTING, 196
.set IX_V_ONE, 200                   /* the number of the value ONE, handed in every view; read from view 0 */
.set IX_V_CAP, 204
.set IX_OWN_MAX, 8                   /* MB_OWN_MAX of reader_member.S */
.set IX_STRIDE_SHIFT, 4              /* an entry is 16 bytes: w0 line or first, w1 key, w2, w3 */
.set IX_ENTRY_W, 16                  /* the bytes of an entry */
.set IX_E_W0, 0                      /* the places in an entry */
.set IX_E_W1, 4
.set IX_E_W2, 8
.set IX_E_W3, 12
.set IX_E_Q1, 8                      /* the second eight bytes of an entry */
.set IX_KEY_SHIFT, 32                /* the key of a search: w1 above, w0 below, as one number */
.set IX_WORD_W, 4                    /* the bytes of a number */
.set IX_TEXT_W, 4                    /* the bytes of the text that a list holds */
.set IX_BYTE3, 0xff000000            /* the bytes of the text, from the highest: a text of 4 bytes has one in the highest */
.set IX_BYTE2, 0x00ff0000
.set IX_BYTE1, 0x0000ff00
.set IX_MODE_STABLE, 0               /* ix_ins: insert before an entry of the same key */
.set IX_MODE_W1, 1                   /* skip where an entry with the key w1 stands */
.set IX_MODE_PAIR, 2                 /* skip where an entry with the key (w1, w0) stands */
.set IX_INSERTED, 0                  /* the answers of ix_ins */
.set IX_SKIPPED, 1
.set IX_FULL, 2
.set IX_NEST_NONE, 0                 /* the answers of ix_nesting */
.set IX_NEST_IN, 1                   /* NS or EM: the object is inside the target */
.set IX_NEST_OUT, 2                  /* NSi or EMi: the target is inside the object */
.set IX_CAP_FIXED, 2 + IX_OWN_MAX + 8 /* the count that MB_V_CAP adds to the counts of the tables: V11's own */
.set IX_VALUE_PAIR_KIND, CLS_THING + K_INPUT
.set IX_FT_WIDTH, 0                  /* part M2C: the table of class forms as P5 lays it (class_forms.py; the proof refuses where these places differ): the header, */
.set IX_FT_SLOTS, 4
.set IX_FT_GIVE, 12                  /* the word where the givings block starts */
.set IX_FT_GIVES, 16                 /* the number of givings */
.set IX_FT_HEADER_WORDS, 5
.set IX_FS_NUM, 0                    /* a slot: the class's number, */
.set IX_FS_FIG, 4                    /* its figure, */
.set IX_FS_NPARTS, 8                 /* its count of parts, */
.set IX_FS_PART2, 16                 /* the second part (of the figure C20: the dimension), */
.set IX_FS_PART4, 24                 /* the fourth part (the start, 0: none) */
.set IX_STANDS_PARTS, 4              /* the parts of a slot of the figure C20: the holder, the dimension, the where-dimension, the start */
.set IX_G_DIM, 4                     /* a giving of the block (four words, one entry): the operation (word 0), the dimension that takes, the source, the other dimension a source reads (0: none) */
.set IX_G_SRC, 8
.set IX_G_OTHER, 12

/* THE FRAME (bytes from %rbp; the saved registers stand above -40) */
.set IXL_V0, -48                     /* 8: the view 0 (the master of the axis-independent tables) */
.set IXL_ACT, -56                    /* 8: the view of the actor axis (0: none) */
.set IXL_VW, -64                     /* 8: the view of the axis of a holds row */
.set IXL_NEST, -68                   /* 4: the nesting class of a link: 0 none, 1 the object is inside, 2 the target is inside */
.set IXL_ACTAX, -72                  /* 4: the actor axis's number (0: none) */
.set IXL_A, -76
.set IXL_B, -80
.set IXL_FROM, -84
.set IXL_LAID, -88                   /* 4: MB_V_LAID_FROM of view 0 */
.set IXL_MARK, -92                   /* 4: MB_V_MARK of view 0 */
.set IXL_GPTR, -104                  /* part M2C: 8: the first giving of the table's block */
.set IXL_GENT, -112                  /* 8: the giving now read */
.set IXL_GCNT, -116                  /* 4: the count of givings */
.set IXL_GI, -120                    /* 4: the index of the next giving */
.set IXL_GACT, -124                  /* 4: the row's action, masked */
.set IXL_GVAL, -128                  /* 4: the value of the giving now made */
.set IXL_GDIM, -132                  /* 4: the dimension that ix_stand reads */
.set IXL_SIZE, 104

/* IX_TAB: %rdi = the base and %rsi = the address of the count of a table of the view whose address is in `v` (the place is in words from the view) */
.macro IX_TAB v, n_off, o_off
    leaq \n_off(\v), %rsi
    movl \o_off(\v), %edi
    leaq (\v,%rdi,4), %rdi
.endm

/* IX_REFUSE_IF_FULL: ix_ins answered 2 (the table is full): the index refuses, naming the table */
.macro IX_REFUSE_IF_FULL why
    cmpl $IX_FULL, %eax
    jne 8f
    movl $\why, IX_WHY(%rbx)
    jmp .Lix_refuse
8:
.endm

.code64
.text

/* ix_ins: inserts the entry (%ecx, %r8d, %r9d, %r10d) = (w0, w1, w2, w3) into the sorted table at %rdi whose count is at %rsi; the order is the first eight bytes of an entry as one number (w1 above, w0 below); %r11d the mode: 0 insert before any equal key, 1 skip where an entry
 * with the key w1 stands (w0 is not part of the key), 2 skip where an entry with the key (w1, w0) stands | in: %rdi %rsi %ecx %r8d %r9d %r10d %r11d, %rbx (the capacity IX_CAP) | out: %eax 0 inserted, 1 skipped, 2 the table is full | clobbers: %rax %rdx %rdi %rsi; keeps %rcx %r8 to %r11 and every saved register */
ix_ins:
    pushq %r12
    pushq %r13
    pushq %r14
    movq %r8, %rax
    shlq $IX_KEY_SHIFT, %rax                      /* the key: w1 above */
    cmpl $IX_MODE_W1, %r11d
    je 1f
    movl %ecx, %r12d
    orq %r12, %rax                      /* w0 below, except where w1 alone is the key */
1:
    xorl %r12d, %r12d                   /* lo */
    movl (%rsi), %r13d                  /* hi = the count */
2:
    cmpl %r13d, %r12d
    jae 4f
    leal (%r12,%r13), %r14d
    shrl $1, %r14d                      /* mid */
    movq %r14, %rdx
    shlq $IX_STRIDE_SHIFT, %rdx
    addq %rdi, %rdx
    cmpq %rax, (%rdx)
    jae 3f
    leal 1(%r14), %r12d
    jmp 2b
3:
    movl %r14d, %r13d
    jmp 2b
4:                                      /* %r12d = the place of the first entry not below the key */
    movl (%rsi), %r13d                  /* the count */
    cmpl %r13d, %r12d
    jae 6f
    movq %r12, %rdx
    shlq $IX_STRIDE_SHIFT, %rdx
    addq %rdi, %rdx
    cmpl $IX_MODE_W1, %r11d
    jne 5f
    cmpl %r8d, IX_E_W1(%rdx)
    je 20f
    jmp 6f
5:
    cmpl $IX_MODE_PAIR, %r11d
    jne 6f
    cmpq %rax, (%rdx)
    je 20f
6:
    cmpl IX_CAP(%rbx), %r13d
    jae 21f
    movq %r13, %r14
    shlq $IX_STRIDE_SHIFT, %r14
    addq %rdi, %r14                     /* %r14 = the place of the entry after the last */
    movq %r12, %rdx
    shlq $IX_STRIDE_SHIFT, %rdx
    addq %rdi, %rdx                     /* %rdx = the place of the new entry */
7:
    cmpq %rdx, %r14
    jbe 9f
    movq -IX_ENTRY_W(%r14), %rax
    movq %rax, (%r14)
    movq IX_E_Q1 - IX_ENTRY_W(%r14), %rax
    movq %rax, IX_E_Q1(%r14)
    subq $IX_ENTRY_W, %r14
    jmp 7b
9:
    movl %ecx, IX_E_W0(%rdx)
    movl %r8d, IX_E_W1(%rdx)
    movl %r9d, IX_E_W2(%rdx)
    movl %r10d, IX_E_W3(%rdx)
    incl %r13d
    movl %r13d, (%rsi)
    movl $IX_INSERTED, %eax
    jmp 22f
20:
    movl $IX_SKIPPED, %eax
    jmp 22f
21:
    movl $IX_FULL, %eax
22:
    popq %r14
    popq %r13
    popq %r12
    ret

/* ix_find: whether a table at %rdi, whose count is at %rsi, holds an entry whose key (word 1) is %ecx | out: %eax 1 or 0 | clobbers: %rax %r8 to %r11 */
ix_find:
    movl (%rsi), %r9d                   /* hi */
    movl %ecx, %eax
    shlq $IX_KEY_SHIFT, %rax                      /* the key, w0 = 0 */
    xorl %r8d, %r8d                     /* lo */
1:
    cmpl %r9d, %r8d
    jae 3f
    leal (%r8,%r9), %r10d
    shrl $1, %r10d
    movq %r10, %r11
    shlq $IX_STRIDE_SHIFT, %r11
    addq %rdi, %r11
    cmpq %rax, (%r11)
    jae 2f
    leal 1(%r10), %r8d
    jmp 1b
2:
    movl %r10d, %r9d
    jmp 1b
3:
    cmpl (%rsi), %r8d
    jae 9f
    movq %r8, %r11
    shlq $IX_STRIDE_SHIFT, %r11
    addq %rdi, %r11
    cmpl %ecx, IX_E_W1(%r11)
    jne 9f
    movl $1, %eax
    ret
9:
    xorl %eax, %eax
    ret

/* ix_has: whether the list of numbers at %rdx holds %ecx | out: %eax 1 or 0 | clobbers: %rax %rdx */
ix_has:
    movl (%rdx), %eax
    cmpl $IX_L_SLOTS, %eax
    jbe 1f
    movl $IX_L_SLOTS, %eax
1:
    addq $IX_WORD_W, %rdx
2:
    testl %eax, %eax
    je 9f
    cmpl %ecx, (%rdx)
    je 8f
    addq $IX_WORD_W, %rdx
    decl %eax
    jmp 2b
8:
    movl $1, %eax
    ret
9:
    xorl %eax, %eax
    ret

/* ix_has_text: whether the list of texts at %rdx holds the text %ecx of the length %esi (the count of bytes of a word that are not zero) | out: %eax 1 or 0 | clobbers: %rax %rdx %rdi */
ix_has_text:
    movl (%rdx), %eax
    cmpl $IX_L_SLOTS, %eax
    jbe 1f
    movl $IX_L_SLOTS, %eax
1:
    addq $IX_WORD_W, %rdx
2:
    testl %eax, %eax
    je 9f
    cmpl %ecx, (%rdx)
    jne 5f
    movl $IX_TEXT_W, %edi
    testl $IX_BYTE3, %ecx
    jne 4f
    decl %edi
    testl $IX_BYTE2, %ecx
    jne 4f
    decl %edi
    testl $IX_BYTE1, %ecx
    jne 4f
    decl %edi
4:
    cmpl %esi, %edi
    je 8f
5:
    addq $IX_WORD_W, %rdx
    decl %eax
    jmp 2b
8:
    movl $1, %eax
    ret
9:
    xorl %eax, %eax
    ret

/* ix_view: the view of the axis %edi | in: %rbx | out: %rax the view's address, 0 for none | clobbers: %rax %rcx %rdx */
ix_view:
    movl IX_NVIEWS(%rbx), %ecx
    xorl %edx, %edx
1:
    cmpl %ecx, %edx
    jae 9f
    cmpl IX_AXES(%rbx,%rdx,4), %edi
    je 2f
    incl %edx
    jmp 1b
2:
    movl IX_VIEWS(%rbx,%rdx,4), %eax
    addq %rbx, %rax
    ret
9:
    xorl %eax, %eax
    ret

/* ix_nesting: the class of the word of the link whose piece is at %r15: its one detail (on the target) is a word | in: %r15 %rbx | out: %eax 0 another word, 1 NS or EM (the object is inside the target), 2 NSi or EMi | clobbers: %rax %rcx %rdx %rsi %rdi */
ix_nesting:
    movzbl OFF_DETAIL+DETAIL_KIND(%r15), %eax
    cmpl $CLS_THING, %eax
    je 10f
    testl %eax, %eax                    /* CLS_TEXT is 0 */
    je 20f
    xorl %eax, %eax
    ret
10:
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r15)
    jne 11f
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %ecx
    leaq IX_L_NEST_IN(%rbx), %rdx
    call ix_has
    testl %eax, %eax
    jne 12f
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %ecx
    leaq IX_L_NEST_OUT(%rbx), %rdx
    call ix_has
    testl %eax, %eax
    jne 13f
11:
    xorl %eax, %eax
    ret
12:
    movl $IX_NEST_IN, %eax
    ret
13:
    movl $IX_NEST_OUT, %eax
    ret
20:
    movzwl OFF_DETAIL+DETAIL_LENGTH(%r15), %esi
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %ecx
    leaq IX_L_TEXT_IN(%rbx), %rdx
    call ix_has_text
    testl %eax, %eax
    jne 12b
    movzwl OFF_DETAIL+DETAIL_LENGTH(%r15), %esi
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %ecx
    leaq IX_L_TEXT_OUT(%rbx), %rdx
    call ix_has_text
    testl %eax, %eax
    jne 13b
    xorl %eax, %eax
    ret

/* ix_linkword: the number of the fact word that the one detail (on the target) of the link whose piece is at %r15 is, 0 where it is none: a detail of kind THING is the word's number; a detail of kind TEXT is the word's text, compared with the bytes of the piece's value place (no more than VALUE_W) |
 * in: %r15 %rbx | out: %eax | clobbers: %rax %rcx %rdx %rsi %rdi %r8 %r9 %r10 %r11 */
ix_linkword:
    movzbl OFF_DETAIL+DETAIL_KIND(%r15), %eax
    cmpl $CLS_THING, %eax
    je 10f
    testl %eax, %eax                    /* CLS_TEXT is 0 */
    je 20f
    xorl %eax, %eax
    ret
10:
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r15)
    jne 11f
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %ecx
    movl IX_O_FWORDS(%rbx), %edi
    addq %rbx, %rdi
    leaq IX_N_FWORDS(%rbx), %rsi
    call ix_find
    testl %eax, %eax
    je 11f
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %eax
    ret
11:
    xorl %eax, %eax
    ret
20:
    movzwl OFF_DETAIL+DETAIL_LENGTH(%r15), %ecx
    testl %ecx, %ecx
    je 11b
    cmpl $VALUE_W, %ecx
    ja 11b
    movl IX_N_FWORDS(%rbx), %esi
    movl IX_O_FWORDS(%rbx), %edi
    addq %rbx, %rdi
    xorl %r8d, %r8d
21:
    cmpl %esi, %r8d
    jae 11b
    movq %r8, %rax
    shlq $IX_STRIDE_SHIFT, %rax
    addq %rdi, %rax
    cmpl %ecx, IX_E_W0(%rax)
    jne 24f
    movl IX_E_W2(%rax), %edx
    addq %rbx, %rdx
    xorl %r9d, %r9d
22:
    cmpl %ecx, %r9d
    jae 23f
    movzbl (%rdx,%r9), %r10d
    cmpb OFF_DETAIL+DETAIL_VALUE(%r15,%r9), %r10b
    jne 24f
    incl %r9d
    jmp 22b
23:
    movl IX_E_W1(%rax), %eax
    ret
24:
    incl %r8d
    jmp 21b

/* ix_srcword: whether the one detail (on the target) of the link whose piece is at %r15 names the source word field-range: a detail of kind THING is the word's number IX_SRCWORD (0: none handed), a detail of kind TEXT is the word's text (IX_SRCLEN bytes at IX_SRCTEXT) |
 * in: %r15 %rbx | out: %eax 1 or 0 | clobbers: %rax %rcx %rdx %r8 */
ix_srcword:
    movzbl OFF_DETAIL+DETAIL_KIND(%r15), %eax
    cmpl $CLS_THING, %eax
    je 10f
    testl %eax, %eax                    /* CLS_TEXT is 0 */
    je 20f
9:
    xorl %eax, %eax
    ret
10:
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r15)
    jne 9b
    movl IX_SRCWORD(%rbx), %ecx
    testl %ecx, %ecx
    je 9b
    cmpl OFF_DETAIL+DETAIL_VALUE(%r15), %ecx
    jne 9b
    movl $1, %eax
    ret
20:
    movzwl OFF_DETAIL+DETAIL_LENGTH(%r15), %ecx
    testl %ecx, %ecx
    je 9b
    cmpl IX_SRCLEN(%rbx), %ecx
    jne 9b
    cmpl $VALUE_W, %ecx
    ja 9b
    movl IX_SRCTEXT(%rbx), %edx
    addq %rbx, %rdx
    xorl %r8d, %r8d
21:
    cmpl %ecx, %r8d
    jae 22f
    movzbl (%rdx,%r8), %eax
    cmpb OFF_DETAIL+DETAIL_VALUE(%r15,%r8), %al
    jne 9b
    incl %r8d
    jmp 21b
22:
    movl $1, %eax
    ret

/* ix_rules: the rows that the tables of part M2B read, from the piece at %r15 of the line %r13d: a SCOPE row (the action is the word scope, its one detail an axis, the object a rule) into SCOPES (the line, the rule, the axis, the class); the FIRST draft row of a rule into DRAFTS and its FIRST decision row into DECIDES;
 * a row whose act word is a fact word (no detail on the action or the object; the target 0 where it carries a detail) into FACTS (the line, the thing, the target, the word) | in: %rbx %r13d %r15 | out: %eax 0, or the IX_WHY_ of the table that is full | clobbers: the caller-saved registers */
ix_rules:
    movl OFF_ACTION(%r15), %eax
    testl %eax, %eax
    je .Lxr_ok
    movl OFF_OBJECT(%r15), %r8d
    testl %r8d, %r8d
    je .Lxr_ok
    cmpl IX_SCOPE(%rbx), %eax
    jne .Lxr_draft
    cmpb $WHICH_ACTION, OFF_DETAIL+DETAIL_WHICH(%r15)
    jne .Lxr_worded
    cmpb $CLS_THING, OFF_DETAIL+DETAIL_KIND(%r15)
    jne .Lxr_ok
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r15)
    jne .Lxr_ok
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_SCOPES, IX_V_O_SCOPES
    movl %r13d, %ecx
    movl OFF_OBJECT(%r15), %r8d
#if PLANT == 10
    xorl %r9d, %r9d                     /* the axis of a scope row not kept */
#else
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %r9d
#endif
    movl OFF_TARGET(%r15), %r10d
    xorl %r11d, %r11d
    call ix_ins
    cmpl $IX_FULL, %eax
    je .Lxr_full_scopes
    jmp .Lxr_ok
.Lxr_draft:
    cmpl IX_DRAFT(%rbx), %eax
    jne .Lxr_decide
    cmpb $WHICH_ACTION, OFF_DETAIL+DETAIL_WHICH(%r15)
    je .Lxr_ok
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_DRAFTS, IX_V_O_DRAFTS
    movl %r13d, %ecx
    movl OFF_OBJECT(%r15), %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
#if PLANT == 9
    xorl %r11d, %r11d                   /* every draft row kept, not the first only */
#else
    movl $IX_MODE_W1, %r11d
#endif
    call ix_ins
    cmpl $IX_FULL, %eax
    je .Lxr_full_drafts
    jmp .Lxr_worded
.Lxr_decide:
    cmpl IX_DECIDE(%rbx), %eax
    jne .Lxr_worded
    cmpb $WHICH_ACTION, OFF_DETAIL+DETAIL_WHICH(%r15)
    je .Lxr_ok
    cmpb $WHICH_OBJECT, OFF_DETAIL+DETAIL_WHICH(%r15)
    je .Lxr_worded                      /* a decision row whose object carries a detail is read by the one life reading (the existence detail): by no table of this part */
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_DECIDES, IX_V_O_DECIDES
    movl %r13d, %ecx
    movl OFF_OBJECT(%r15), %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    cmpl $IX_FULL, %eax
    je .Lxr_full_decides
.Lxr_worded:
    cmpb $WHICH_ACTION, OFF_DETAIL+DETAIL_WHICH(%r15)
    je .Lxr_ok
    cmpb $WHICH_OBJECT, OFF_DETAIL+DETAIL_WHICH(%r15)
    je .Lxr_ok
    movl OFF_ACTION(%r15), %ecx
    movl IX_O_FWORDS(%rbx), %edi
    addq %rbx, %rdi
    leaq IX_N_FWORDS(%rbx), %rsi
    call ix_find
    testl %eax, %eax
    je .Lxr_ok
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_FACTS, IX_V_O_FACTS
    movl %r13d, %ecx
    movl OFF_OBJECT(%r15), %r8d
    movl OFF_TARGET(%r15), %r9d
    cmpb $WHICH_TARGET, OFF_DETAIL+DETAIL_WHICH(%r15)
    jne 1f
    xorl %r9d, %r9d                     /* a target that carries a detail is no plain thing: a value cannot be it */
1:
    movl OFF_ACTION(%r15), %r10d
    xorl %r11d, %r11d
    call ix_ins
    cmpl $IX_FULL, %eax
    je .Lxr_full_facts
.Lxr_ok:
    xorl %eax, %eax
    ret
.Lxr_full_scopes:
    movl $IX_WHY_SCOPES, %eax
    ret
.Lxr_full_drafts:
    movl $IX_WHY_DRAFTS, %eax
    ret
.Lxr_full_decides:
    movl $IX_WHY_DECIDES, %eax
    ret
.Lxr_full_facts:
    movl $IX_WHY_FACTS, %eax
    ret

/* ix_start: the start that the dimension %ecx holds before any giving (loop.py _hand_start): the start of the first slot of the figure C20 of the table of class forms that names the dimension and a start | in: %rbx %ecx the dimension (a birth number) | out: %eax the start (a birth number), 0: none |
 * clobbers: %rax %rdx %rsi %rdi %r8 %r9; keeps %rcx */
ix_start:
    movl IX_O_FORMS(%rbx), %eax
    testl %eax, %eax
    je 9f
    movl IX_FIG_STANDS(%rbx), %r8d
    testl %r8d, %r8d
    je 9f
    addq %rbx, %rax                     /* the table of class forms */
    movl IX_FT_SLOTS(%rax), %esi
    movl IX_FT_WIDTH(%rax), %edi
    leaq (,%rdi,4), %rdi                /* the bytes of one slot */
    movl $IX_FT_HEADER_WORDS, %edx
    leaq (%rax,%rdx,4), %rdx            /* the slot 0 */
1:
    testl %esi, %esi
    je 9f
    cmpl $0, IX_FS_NUM(%rdx)
    je 4f
    cmpl %r8d, IX_FS_FIG(%rdx)
    jne 4f
    cmpl $IX_STANDS_PARTS, IX_FS_NPARTS(%rdx)
    jb 4f
    movl IX_FS_PART2(%rdx), %r9d
    andl $NUM_MASK, %r9d
    cmpl %ecx, %r9d
    jne 4f
    movl IX_FS_PART4(%rdx), %r9d
    andl $NUM_MASK, %r9d
    testl %r9d, %r9d
    je 4f
    movl %r9d, %eax
    ret
4:
    addq %rdi, %rdx
    decl %esi
    jmp 1b
9:
    xorl %eax, %eax
    ret

/* ix_stand: the standing value of the dimension %ecx over the givings kept so far at the lines strictly below %edx (words.value_that_stands): the value of the latest entry of GIVES of the dimension whose line is below %edx (a value 0 clears the dimension: it is a giving, and no start is read after it), else the start of the dimension (ix_start), else 0 |
 * in: %rbx %ecx the dimension %edx the bound | out: %eax the value | clobbers: %rax %rcx %rdx %rsi %rdi %r8 to %r11, IXL_GDIM */
ix_stand:
    movl %ecx, IXL_GDIM(%rbp)
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_GIVES, IX_V_O_GIVES
    movl (%rsi), %r9d                   /* hi */
    movl %ecx, %eax
    shlq $IX_KEY_SHIFT, %rax
    movl %edx, %r10d
    orq %r10, %rax                      /* the key: the dimension above, the bound below */
    xorl %r8d, %r8d                     /* lo */
1:
    cmpl %r9d, %r8d
    jae 3f
    leal (%r8,%r9), %r10d
    shrl $1, %r10d
    movq %r10, %r11
    shlq $IX_STRIDE_SHIFT, %r11
    addq %rdi, %r11
    cmpq %rax, (%r11)
    jae 2f
    leal 1(%r10), %r8d
    jmp 1b
2:
    movl %r10d, %r9d
    jmp 1b
3:                                      /* %r8d the first entry not below the key */
    movl IXL_GDIM(%rbp), %ecx
    testl %r8d, %r8d
    je 5f
    decl %r8d
    movq %r8, %r11
    shlq $IX_STRIDE_SHIFT, %r11
    addq %rdi, %r11
    cmpl %ecx, IX_E_W1(%r11)
    jne 5f
    movl IX_E_W2(%r11), %eax
    ret
5:
#if PLANT == 13
    xorl %eax, %eax                     /* the plant 13: the start of a dimension not read */
    ret
#else
    jmp ix_start
#endif

/* ix_gives: the givings of the row at %r15 (the line %r13d): for each giving of the table's block whose operation is the row's action, the value by its source, laid into GIVES (the line, the dimension, the value) | in: %rbx %r13d %r15 | out: %eax 0, or IX_WHY_GIVES where the table is full |
 * clobbers: the caller-saved registers, IXL_G* */
ix_gives:
    movl IX_O_FORMS(%rbx), %eax
    testl %eax, %eax
    je .Lxg_ok
    cmpb $WHICH_ACTION, OFF_DETAIL+DETAIL_WHICH(%r15)
    je .Lxg_ok                          /* a detail on the action: the decider reads no string and gives nothing */
    movl OFF_ACTION(%r15), %ecx
    andl $NUM_MASK, %ecx
    je .Lxg_ok
    movl %ecx, IXL_GACT(%rbp)
    addq %rbx, %rax                     /* the table of class forms */
    movl IX_FT_GIVES(%rax), %ecx
    testl %ecx, %ecx
    je .Lxg_ok
    movl %ecx, IXL_GCNT(%rbp)
    movl IX_FT_GIVE(%rax), %edx
    leaq (%rax,%rdx,4), %rdx
    movq %rdx, IXL_GPTR(%rbp)
    movl $0, IXL_GI(%rbp)
.Lxg_next:
    movl IXL_GI(%rbp), %ecx
    cmpl IXL_GCNT(%rbp), %ecx
    jae .Lxg_ok
    movl %ecx, %eax
    shlq $IX_STRIDE_SHIFT, %rax
    addq IXL_GPTR(%rbp), %rax           /* the giving: the operation, the dimension, the source, the other dimension */
    incl IXL_GI(%rbp)
    movq %rax, IXL_GENT(%rbp)
    movl IXL_GACT(%rbp), %ecx
    cmpl %ecx, (%rax)
    jne .Lxg_next
    movl IX_G_SRC(%rax), %edx
    cmpl IX_SRC_OBJECT(%rbx), %edx
    je .Lxg_object
    cmpl IX_SRC_ONE(%rbx), %edx
    je .Lxg_one
    cmpl IX_SRC_NONE(%rbx), %edx
    je .Lxg_none
    cmpl IX_SRC_STANDING(%rbx), %edx
    je .Lxg_standing
    cmpl IX_SRC_IF_ACTOR(%rbx), %edx
    je .Lxg_if_actor
    jmp .Lxg_next                       /* a source that is none of the five: the layout refuses it, no giving is made */
.Lxg_object:
    movl OFF_OBJECT(%r15), %eax
    andl $NUM_MASK, %eax
    jmp .Lxg_put
.Lxg_one:
    movq IXL_V0(%rbp), %rax
    movl IX_V_ONE(%rax), %eax
    andl $NUM_MASK, %eax
    jmp .Lxg_put
.Lxg_none:
    xorl %eax, %eax
    jmp .Lxg_put
.Lxg_standing:
    movl IX_G_OTHER(%rax), %ecx
    movl %r13d, %edx                    /* the line BEFORE the row: the givings below the row's line */
#if PLANT == 11
    incl %edx                           /* the plant 11: the row's own line is read too */
#endif
    call ix_stand
    jmp .Lxg_put
.Lxg_if_actor:
    movl IX_G_OTHER(%rax), %ecx
    movl %r13d, %edx
#if PLANT == 11
    incl %edx
#endif
    call ix_stand
#if PLANT != 12
    testl %eax, %eax
    je .Lxg_next                        /* no standing value: no actor is it, no giving */
    movl OFF_ACTOR(%r15), %ecx
    andl $NUM_MASK, %ecx
    cmpl %eax, %ecx
    jne .Lxg_next                       /* the condition fails: no giving, the standing value stays */
#endif
    movq IXL_V0(%rbp), %rax
    movl IX_V_ONE(%rax), %eax
    andl $NUM_MASK, %eax
.Lxg_put:
    movl %eax, IXL_GVAL(%rbp)
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_GIVES, IX_V_O_GIVES
    movl %r13d, %ecx
    movq IXL_GENT(%rbp), %rdx
    movl IX_G_DIM(%rdx), %r8d
    movl IXL_GVAL(%rbp), %r9d
    xorl %r10d, %r10d
    xorl %r11d, %r11d
    call ix_ins
    cmpl $IX_FULL, %eax
    jne .Lxg_next
    movl $IX_WHY_GIVES, %eax
    ret
.Lxg_ok:
    xorl %eax, %eax
    ret

.global aw_index_rows
.type aw_index_rows, @function
aw_index_rows:
    pushq %rbp
    movq %rsp, %rbp
    pushq %rbx
    pushq %r12
    pushq %r13
    pushq %r14
    pushq %r15
    subq $IXL_SIZE, %rsp
    movq %rdi, %rbx
    movq %rsi, %r12
    movl %edx, %r13d
    movl %ecx, %r14d
    movl %edx, IXL_FROM(%rbp)
    movl $0, IX_WHY(%rbx)
    movl $0, IX_WHERE(%rbx)
    movl IX_NVIEWS(%rbx), %eax
    testl %eax, %eax
    je .Lix_bad_views
    cmpl $IX_MAX_VIEWS, %eax
    ja .Lix_bad_views
    cmpl IX_ROWS(%rbx), %r13d
    jne .Lix_bad_from                   /* the range does not start where the index stands: a row read twice or a row left out */
    movl IX_VIEWS(%rbx), %eax
    leaq (%rbx,%rax), %rax
    movq %rax, IXL_V0(%rbp)
    movl IX_V_LAID_FROM(%rax), %ecx
    movl %ecx, IXL_LAID(%rbp)
    movl IX_V_MARK(%rax), %ecx
    movl %ecx, IXL_MARK(%rbp)
    movq $0, IXL_ACT(%rbp)
    movl $0, IXL_ACTAX(%rbp)
    xorl %ecx, %ecx
.Lix_find_actor:
    cmpl IX_NVIEWS(%rbx), %ecx
    jae .Lix_loop
    movl IX_VIEWS(%rbx,%rcx,4), %eax
    leaq (%rbx,%rax), %rdx
    cmpl $0, IX_V_IS_ACTOR(%rdx)
    je 1f
    movq %rdx, IXL_ACT(%rbp)
    movl IX_AXES(%rbx,%rcx,4), %eax
    movl %eax, IXL_ACTAX(%rbp)
1:
    incl %ecx
    jmp .Lix_find_actor

.Lix_loop:
    cmpl %r14d, %r13d
    jae .Lix_done
    incl %r13d                          /* the line k of the row now read */
    AW_PIECE_AT %r15, %r15d, %r13d, %r12
    /* BIRTHS: the object is born on this row (its birth number is the line) */
    cmpl $0, IXL_LAID(%rbp)
    je 1f
    movl OFF_OBJECT(%r15), %r8d
    testl %r8d, %r8d
    je 1f
    movl %r8d, %eax
    andl $NUM_MASK, %eax
    cmpl %r13d, %eax
    jne 1f
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_BIRTHS, IX_V_O_BIRTHS
    movl %r13d, %ecx
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_BIRTHS
1:
    call ix_rules
    testl %eax, %eax
    je .Lix_after_rules
    movl %eax, IX_WHY(%rbx)
    jmp .Lix_refuse
.Lix_after_rules:
    call ix_gives                       /* part M2C: the givings of a row of an operation with givings */
    testl %eax, %eax
    je .Lix_after_gives
    movl %eax, IX_WHY(%rbx)
    jmp .Lix_refuse
.Lix_after_gives:
    movl OFF_ACTION(%r15), %eax
    testl %eax, %eax
    je .Lix_loop
    movl %eax, %ecx
    leaq IX_L_REL(%rbx), %rdx
    call ix_has
    testl %eax, %eax
    jne .Lix_link
    movl OFF_ACTION(%r15), %eax
    cmpl IX_REGION(%rbx), %eax
    je .Lix_region
    cmpl IX_HOLDS(%rbx), %eax
    je .Lix_holds
    jmp .Lix_defs

/* A LINK row */
.Lix_link:
    movl OFF_OBJECT(%r15), %r8d
    testl %r8d, %r8d
    je .Lix_defs
    movl OFF_TARGET(%r15), %r9d
    testl %r9d, %r9d
    je .Lix_defs
    cmpb $WHICH_TARGET, OFF_DETAIL+DETAIL_WHICH(%r15)
    jne .Lix_defs
    call ix_nesting
#if PLANT == 2
    xorl %eax, %eax                     /* a nesting word read as another word */
#endif
    movl %eax, IXL_NEST(%rbp)
    movl OFF_OBJECT(%r15), %r8d
    movl OFF_TARGET(%r15), %r9d
    cmpl $IX_NEST_OUT, %eax
    jne 1f
    xchgl %r8d, %r9d                    /* NSi and EMi: the target is inside the object */
1:
    movl %r8d, IXL_A(%rbp)
    movl %r9d, IXL_B(%rbp)
    xorl %r10d, %r10d
    cmpl $0, IXL_NEST(%rbp)
    je 2f
    movl $1, %r10d
2:
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_UPS, IX_V_O_UPS
#if PLANT == 1
    xorl %ecx, %ecx                     /* the link's line is not kept */
#else
    movl %r13d, %ecx
#endif
    movl $0, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_UPS
    call ix_linkword
    testl %eax, %eax
    je .Lix_nofact
    movl %eax, %r10d
#if PLANT == 8
    xorl %r10d, %r10d                   /* the word of a link of a fact word not kept */
#endif
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_FACTS, IX_V_O_FACTS
    movl %r13d, %ecx
    movl IXL_A(%rbp), %r8d
    movl IXL_B(%rbp), %r9d
    xorl %r11d, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_FACTS
.Lix_nofact:
    cmpl $0, IXL_NEST(%rbp)
    je .Lix_nonest
    movq IXL_V0(%rbp), %rax             /* part M3: WORLDS, the target's thing of a link of a nesting word (the first line stays: a world is read at any line) */
    IX_TAB %rax, IX_V_N_WORLDS, IX_V_O_WORLDS
    movl %r13d, %ecx
    movl OFF_TARGET(%r15), %r8d
#if PLANT == 14
    cmpl $IX_NEST_OUT, IXL_NEST(%rbp)
    jne 1f
    movl OFF_OBJECT(%r15), %r8d         /* the plant 14: the world of a row of NSi or EMi taken from the object's end */
1:
#endif
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_WORLDS
.Lix_nonest:
    call ix_srcword                     /* part M3: SOURCES, a link of the word field-range from a class to a thing other than itself */
    testl %eax, %eax
    je .Lix_nosrc
    movl IXL_A(%rbp), %r8d
    movl IXL_B(%rbp), %r9d
#if PLANT != 15
    cmpl %r9d, %r8d
    je .Lix_nosrc                       /* a class is not its own source (the plant 15 keeps such a row) */
#endif
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_SOURCES, IX_V_O_SOURCES
    movl %r13d, %ecx
#if PLANT == 16
    xorl %ecx, %ecx                     /* the plant 16: the line of a source row not kept */
#endif
    xorl %r10d, %r10d
    xorl %r11d, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_SOURCES
.Lix_nosrc:
    cmpl $0, IXL_NEST(%rbp)
    je .Lix_defs
    movl IXL_MARK(%rbp), %eax
    testl %eax, %eax
    je .Lix_defs
    movl IXL_B(%rbp), %r9d
    cmpl %eax, %r9d
    jne .Lix_defs
    movl IXL_A(%rbp), %r8d
    cmpl %eax, %r8d
    je .Lix_defs                        /* the mark itself is no kind class */
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_KINDS, IX_V_O_KINDS
    movl %r13d, %ecx
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_KINDS
    jmp .Lix_defs

/* A REGION row */
.Lix_region:
    cmpb $WHICH_ACTION, OFF_DETAIL+DETAIL_WHICH(%r15)
    jne .Lix_defs
    cmpb $CLS_THING, OFF_DETAIL+DETAIL_KIND(%r15)
    jne .Lix_defs
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r15)
    jne .Lix_defs
    movl OFF_TARGET(%r15), %r8d
    testl %r8d, %r8d
    je .Lix_defs
    /* SETS (part LOOP-2): a region row on ANY axis makes its target a set (loop.py is_set: the terms of the store's regions); the first row's line is kept, a later row of the term is skipped */
    movl IX_O_SETS(%rbx), %edi
    addq %rbx, %rdi
    leaq IX_N_SETS(%rbx), %rsi
    movl %r13d, %ecx
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_SETS
    movq IXL_ACT(%rbp), %rax
    testq %rax, %rax
    je .Lix_defs
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %ecx
    cmpl IXL_ACTAX(%rbp), %ecx
    jne .Lix_defs
    movl OFF_TARGET(%r15), %r8d
    movl IX_V_O_ACLASSES(%rax), %edi
    leaq (%rax,%rdi,4), %rdi
    leaq IX_ACLASSES_N(%rbx), %rsi
    xorl %ecx, %ecx
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_ACLASSES
    jmp .Lix_defs

/* A HOLDS row */
.Lix_holds:
    cmpb $WHICH_ACTION, OFF_DETAIL+DETAIL_WHICH(%r15)
    jne .Lix_defs
    cmpb $CLS_THING, OFF_DETAIL+DETAIL_KIND(%r15)
    jne .Lix_defs
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r15)
    jne .Lix_defs
    movl OFF_OBJECT(%r15), %r8d
    testl %r8d, %r8d
    je .Lix_defs
    movl OFF_TARGET(%r15), %eax
    andl $NUM_MASK, %eax                /* the line of the region row: the region's birth number */
    je .Lix_defs
    cmpl %r13d, %eax
    jae .Lix_defs                       /* a region born on this row or later is no region yet */
    AW_PIECE_AT %rdx, %edx, %eax, %r12
    movl OFF_ACTION(%rdx), %ecx
    cmpl IX_REGION(%rbx), %ecx
    jne .Lix_defs
    movl OFF_OBJECT(%rdx), %ecx
    cmpl OFF_TARGET(%r15), %ecx
    jne .Lix_defs
    cmpb $WHICH_ACTION, OFF_DETAIL+DETAIL_WHICH(%rdx)
    jne .Lix_defs
    cmpb $CLS_THING, OFF_DETAIL+DETAIL_KIND(%rdx)
    jne .Lix_defs
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%rdx)
    jne .Lix_defs
    movl OFF_DETAIL+DETAIL_VALUE(%rdx), %ecx
#if PLANT != 3
    cmpl OFF_DETAIL+DETAIL_VALUE(%r15), %ecx
    jne .Lix_defs                       /* the region's axis is not the row's: a stray */
#endif
    movl OFF_TARGET(%rdx), %eax
    movl %eax, IXL_B(%rbp)              /* the region's term */
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %edi
    call ix_view
    testq %rax, %rax
    je .Lix_defs
    movq %rax, IXL_VW(%rbp)
    IX_TAB %rax, IX_V_N_LISTS, IX_V_O_LISTS
    movl %r13d, %ecx
    movl OFF_OBJECT(%r15), %r8d
    movl IXL_B(%rbp), %r9d
    xorl %r10d, %r10d
    xorl %r11d, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_LISTS
    movq IXL_VW(%rbp), %rax
    IX_TAB %rax, IX_V_N_MEMB, IX_V_O_MEMB
    movl OFF_OBJECT(%r15), %ecx         /* w0: the member */
    movl IXL_B(%rbp), %r8d              /* w1: the term */
    movl %r13d, %r9d                    /* w2: the first line */
    xorl %r10d, %r10d
    movl $IX_MODE_PAIR, %r11d
#if PLANT == 7
    xorl %r9d, %r9d                     /* the member's first line is not kept */
#endif
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_MEMB
    jmp .Lix_defs

/* THE DEFINITIONS, the FOUNDING rows and the CLASSIFY rows: a row whose action carries no detail (the decider reads `act` as a string) */
.Lix_defs:
    cmpb $WHICH_ACTION, OFF_DETAIL+DETAIL_WHICH(%r15)
    je .Lix_loop
    movl OFF_OBJECT(%r15), %r8d
    testl %r8d, %r8d
    je .Lix_loop
    movl OFF_ACTION(%r15), %ecx
    leaq IX_L_CREATE_OP(%rbx), %rdx
    call ix_has
    testl %eax, %eax
    je .Lix_found
    cmpb $WHICH_OBJECT, OFF_DETAIL+DETAIL_WHICH(%r15)
    jne .Lix_found
    cmpb $IX_VALUE_PAIR_KIND, OFF_DETAIL+DETAIL_KIND(%r15)
    jne .Lix_found
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r15)
    jne .Lix_found
    movl OFF_DETAIL+DETAIL_INPUT(%r15), %eax
    movl IX_CLASSIFY(%rbx), %ecx
    testl %ecx, %ecx
    je 1f
    cmpl %ecx, %eax
    jne 1f
    movl IX_O_CLASSOPS(%rbx), %edi
    addq %rbx, %rdi
    leaq IX_N_CLASSOPS(%rbx), %rsi
    movl %r13d, %ecx
    movl OFF_OBJECT(%r15), %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_CLASSOPS
    jmp .Lix_loop
1:
    movl OFF_ACTION(%r15), %eax
    cmpl IX_CREATE_OP_EXACT(%rbx), %eax
    jne .Lix_found
    movl OFF_DETAIL+DETAIL_INPUT(%r15), %ecx
    leaq IX_L_MINTS(%rbx), %rdx
    call ix_has
    testl %eax, %eax
    je .Lix_found
    movl IX_O_FOUNDOPS(%rbx), %edi
    addq %rbx, %rdi
    leaq IX_N_FOUNDOPS(%rbx), %rsi
    movl %r13d, %ecx
    movl OFF_OBJECT(%r15), %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_FOUNDOPS
    jmp .Lix_loop

.Lix_found:
#if PLANT == 4
    jmp .Lix_class
#endif
    movl OFF_ACTION(%r15), %ecx
    movl IX_O_FOUNDOPS(%rbx), %edi
    addq %rbx, %rdi
    leaq IX_N_FOUNDOPS(%rbx), %rsi
    call ix_find
    testl %eax, %eax
    je .Lix_class
    movl OFF_OBJECT(%r15), %eax
    andl $NUM_MASK, %eax
    cmpl %r13d, %eax
    jne .Lix_class                      /* the object is not born on this row */
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_FOUNDED, IX_V_O_FOUNDED
    movl %r13d, %ecx
    movl OFF_OBJECT(%r15), %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_FOUNDED
    testl %eax, %eax
    jne .Lix_class                      /* founded before: no second founding */
#if PLANT == 5
    jmp .Lix_class
#endif
    cmpb $WHICH_OBJECT, OFF_DETAIL+DETAIL_WHICH(%r15)
    jne .Lix_class
    cmpb $IX_VALUE_PAIR_KIND, OFF_DETAIL+DETAIL_KIND(%r15)
    jne .Lix_class
    cmpw $THING_W, OFF_DETAIL+DETAIL_LENGTH(%r15)
    jne .Lix_class
    movl IX_PLACE(%rbx), %eax
    testl %eax, %eax
    je .Lix_class
    cmpl OFF_DETAIL+DETAIL_INPUT(%r15), %eax
    jne .Lix_class
    movq IXL_V0(%rbp), %rax
    IX_TAB %rax, IX_V_N_PLACES, IX_V_O_PLACES
    movl OFF_DETAIL+DETAIL_VALUE(%r15), %ecx
    movl OFF_OBJECT(%r15), %r8d
    xorl %r9d, %r9d
    xorl %r10d, %r10d
    movl $IX_MODE_W1, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_PLACES

.Lix_class:
#if PLANT == 6
    jmp .Lix_loop
#endif
    movl OFF_ACTION(%r15), %ecx
    movl IX_O_CLASSOPS(%rbx), %edi
    addq %rbx, %rdi
    leaq IX_N_CLASSOPS(%rbx), %rsi
    call ix_find
    testl %eax, %eax
    je .Lix_loop
    movl OFF_OBJECT(%r15), %r8d
    movl OFF_TARGET(%r15), %r9d
    testl %r9d, %r9d
    je .Lix_loop
    cmpl %r8d, %r9d
    je .Lix_loop                        /* a thing is not its own band */
    movl $1, IX_CLASSIFIED(%rbx)
    movq IXL_ACT(%rbp), %rax
    testq %rax, %rax
    je .Lix_loop
    IX_TAB %rax, IX_V_N_BANDS, IX_V_O_BANDS
    movl %r13d, %ecx
    xorl %r10d, %r10d
    xorl %r11d, %r11d
    call ix_ins
    IX_REFUSE_IF_FULL IX_WHY_BANDS
    jmp .Lix_loop

/* THE END OF THE PASS: the axis-independent counts into every view, the flags and the capacity of each view */
.Lix_done:
    movq IXL_V0(%rbp), %rsi
    xorl %ecx, %ecx
.Lix_fin:
    cmpl IX_NVIEWS(%rbx), %ecx
    jae .Lix_ok
    movl IX_VIEWS(%rbx,%rcx,4), %eax
    leaq (%rbx,%rax), %rdx
    testl %ecx, %ecx
    je 1f
    movl IX_V_N_KINDS(%rsi), %eax
    movl %eax, IX_V_N_KINDS(%rdx)
    movl IX_V_N_UPS(%rsi), %eax
    movl %eax, IX_V_N_UPS(%rdx)
    movl IX_V_N_FOUNDED(%rsi), %eax
    movl %eax, IX_V_N_FOUNDED(%rdx)
    movl IX_V_N_PLACES(%rsi), %eax
    movl %eax, IX_V_N_PLACES(%rdx)
    movl IX_V_N_BIRTHS(%rsi), %eax
    movl %eax, IX_V_N_BIRTHS(%rdx)
    movl IX_V_N_FACTS(%rsi), %eax
    movl %eax, IX_V_N_FACTS(%rdx)
    movl IX_V_N_SCOPES(%rsi), %eax
    movl %eax, IX_V_N_SCOPES(%rdx)
    movl IX_V_N_DRAFTS(%rsi), %eax
    movl %eax, IX_V_N_DRAFTS(%rdx)
    movl IX_V_N_DECIDES(%rsi), %eax
    movl %eax, IX_V_N_DECIDES(%rdx)
    movl IX_V_N_GIVES(%rsi), %eax
    movl %eax, IX_V_N_GIVES(%rdx)
    movl IX_V_N_SOURCES(%rsi), %eax
    movl %eax, IX_V_N_SOURCES(%rdx)
    movl IX_V_N_WORLDS(%rsi), %eax
    movl %eax, IX_V_N_WORLDS(%rdx)
1:
    movl IX_CLASSIFIED(%rbx), %eax
    movl %eax, IX_V_CLASSIFIED(%rdx)
    xorl %r8d, %r8d
    cmpl $0, IX_V_IS_ACTOR(%rdx)
    je 2f
    testl %eax, %eax
    je 2f
    movl IX_ACLASSES_N(%rbx), %r8d
2:
    movl %r8d, IX_V_N_ACLASSES(%rdx)
    movl IX_V_N_UPS(%rdx), %eax
    addl IX_V_N_LISTS(%rdx), %eax
    addl IX_V_N_FOUNDED(%rdx), %eax
    addl IX_V_N_PLACES(%rdx), %eax
    addl IX_V_N_BANDS(%rdx), %eax
    addl $IX_CAP_FIXED, %eax
    movl %eax, IX_V_CAP(%rdx)
    incl %ecx
    jmp .Lix_fin
.Lix_ok:
    movl %r14d, %eax
    subl IXL_FROM(%rbp), %eax
    jbe 1f                              /* `to` is not above `from`: no row is read */
    movl %r14d, IX_ROWS(%rbx)
    jmp .Lix_exit
1:
    xorl %eax, %eax
    jmp .Lix_exit
.Lix_bad_views:
    movl $IX_WHY_VIEWS, IX_WHY(%rbx)
    jmp .Lix_refuse_clean
.Lix_bad_from:
    movl $IX_WHY_FROM, IX_WHY(%rbx)
    jmp .Lix_refuse_clean
.Lix_refuse:
    movl $IX_REFUSED, IX_ROWS(%rbx)     /* rows were read in part: every later range is refused until the index is laid again */
.Lix_refuse_clean:
    movl %r13d, IX_WHERE(%rbx)
    movl $IX_REFUSED, %eax
.Lix_exit:
    leaq -40(%rbp), %rsp
    popq %r15
    popq %r14
    popq %r13
    popq %r12
    popq %rbx
    popq %rbp
    ret
.size aw_index_rows, . - aw_index_rows

.section .note.GNU-stack,"",@progbits
