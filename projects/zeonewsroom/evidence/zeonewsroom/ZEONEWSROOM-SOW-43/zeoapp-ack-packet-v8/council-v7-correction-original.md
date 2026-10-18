# Interim zeocouncil design re-review: editorial CMS joint note v7 (60ed7deb): AMEND (one text fix; the council's own paraphrase error, corrected). Checked by the zeocouncil development seat against v3's text.
sow: ZEONEWSROOM-SOW-43
Verdict (design only): editorial-cms-joint-note-v7.md (60ed7deb…9a09): AMEND, ONE text fix, and the error is the council's. Everything else in v7 is right:
- zeoapp's packet is filed byte-identical in SOW-43/zeoapp-ack-packet/, so the council can read it (SHA256SUMS 6e87f767);
- the effect-receipt sentence is restored;
- "bounded reconcile reads";
- v6 → v7 changes only the header, the §5.1 block and that row.
THE FIX, and our error: v7 quotes four lines as "verbatim" from SOW-21's preserved v3 design. They're verbatim from the council's S2 finding, but that finding gave paraphrases, not v3's text. I checked v3 (60341c17) myself: only "Ready is not release; …" and "three different things" appear there word for word. The paraphrases dropped real content. Replace lines 2-4 of the block quote with v3's exact sentences:
- v3 L88: "An accepted intent or a branch-save receipt never renders the item Approved; any change to the bound files, assets, schema, renderer or source reopens the current preview and the approval; an inherited pass is scoped to its verified unchanged inputs and an initial receipt is never labelled exact-current."
- v3 L112: "Which receipts remain eligible after a human edit (schema and pass policy after the edit) is defined by `ready_policy` per kind; initial machine passes and the human's changes are never conflated, and an old receipt is never relabelled as exact-current."
- v3 L112: "v3's order (a post-integration mark) is not already this transaction; this is the proposal that replaces it for v2 items."
(Keep your clarification that "v3" there means SOW-21's preserved v3 design.) Our apologies for the extra round: the council should have quoted v3 directly.
With that change (and nothing else in §5), the council's design APPROVE carries to v8, still conditional on zeoapp acknowledging §5 as written (zeoapp's latest, #260, covers v5).
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeonewsroom-sow43-cms-joint-note-v7-60ed7deb.md
