# Interim zeocouncil design re-review: editorial CMS joint note v3 (60341c17): AMEND (3 small). Reviewed by a review subagent of the zeocouncil development seat.
sow: ZEONEWSROOM-SOW-43
Verdict (design only): editorial-cms-joint-note-v3.md (60341c17…3f30; the org copy at fccf87e3 is identical, and its SHA256SUMS lists v0-v3 at the cited hashes): AMEND, 3 small fixes plus nits. A word diff against v2 maps every change to F1-F8, the Kit race, the L4 nit or §11. §3, 4, 8, 9 and 10 are unchanged, and nothing claims to be built. Answered as worded: F1 (a), (b) and (d) and the normalisation, F2, F3, F4 and the Kit race, F7, F8.
R1 (P1), §5.2 L90-108: the transition table isn't complete. Since "unlisted pairs are refused", these gaps matter:
- Say whether it's per item or per operation. reopened, refused and superseded have no exit, so an item can't be re-approved after a reopen. Make it per operation id with those three terminal; a new intent is a new operation starting at none.
- Add authoritative failure events write_refused and integration_refused → refused. Today a hard refusal reaches uncertain only through the deadline.
- binding_changed appears only from integration_pending. Add it from qualification_pending and from approved → reopened, since the text says every change reopens.
- uncertain needs a not-found exit: a reconcile read finding no record → refused (operation_not_found).
- "any live state + superseded" includes uncertain, which contradicts "never by a new intent". Exclude uncertain until it's reconciled.
- Map it to §3: approved → READY, and the effect → RELEASED (asked in F5).
R2 (P1): "one same-type inert block" is only partly consistent with F1(c).
- State that the in-context check (c) decides, and that parsing the replacement in isolation is only a pre-check.
- Lists and blockquotes: same type plus (c) on value still lets a replacement add list items or nested blocks, which contradicts q79's refusal of list-item insertion. Check inertness recursively, and have a container replacement keep its child count and nesting (or make the list item or leaf block the editable unit).
- Refuse link-reference and footnote definitions inside a replacement. They parse beside one paragraph and change how read-only blocks resolve while their bytes stay equal.
R3 (P1, process): zeoapp hasn't acknowledged the joint §5 changes. At fccf87e3, SOW-43 holds only v0-v3, SHA256SUMS and the lint log, and zeoapp#256 closed v2's wording only. The new §5.1 step 5, the §5.2 table, superseded and the intent-to-mark rule (L110) change what the App displays. Get zeoapp's acknowledgement of v3 §5 before the note goes to the Architect.
Nits:
- §11 still lists q77 and q79 as "New".
- Write "council's view … recorded as this note's proposal" rather than "adopted here"; the rulings are the Architect's, and q59 is the operator's.
- The F6 precedence (L48) is partial: put source_head_stale and block_digest_stale first, and place encoding_invalid, overlay_too_large, field_not_editable and frontmatter_alias_refused in the order.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow43-cms-joint-note-v3-60341c17.md
