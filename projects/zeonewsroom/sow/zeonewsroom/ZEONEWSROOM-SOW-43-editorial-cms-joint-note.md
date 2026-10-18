---
sow: zeonewsroom
n: 43
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-27 (branch zeonewsroom/records-sow27-20261013, heads up to 015565f9533f038626182921c158d3ce4b7a66f4) and ZEONEWSROOM-SOW-42 (branch zeonewsroom/records-sow42-20261014 at 3d02fba204b47270ced9cac4364c099a866863b5)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "the operator, 2026-10-13, through the Architect: REQUIREMENT human-final-touch v2, one editorial CMS over every property's Markdown collections; one joint note from zeonewsroom and zeoapp due 2026-10-16 12:00 UTC"
authority: "the Architect's requirement v2 (sha256 9fd672aba06e64e7...): zeonewsroom owns the contract and the gate; zeoapp owns the window; the council reviews one joint note"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council approves the ONE joint design note from zeonewsroom and zeoapp, and the first slice (one profrod article and the next zbs class deck) runs end to end"
restaufwand: 5   # (1) zeoapp reconciles the draft, (2) the council approves the joint note, (3) zeo-rt names the preview host, the identity verifier and the review-interval service, (4) the build of the contract, the gate, the adapters and the events, (5) the first slice runs
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow43-20261014
last_host: matormini
last_head_sow_repo: 3d02fba204b47270ced9cac4364c099a866863b5
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions:
  - id: zeonewsroom#43#q77-roundtrip-law
    q: "Is a collection whose adapter fails the round-trip law (serialize(x, []) equals x, and edits change only the edited ranges) refused registration (proposed: yes)? For the council."
    status: OPEN
  - id: zeonewsroom#43#q78-inert-block-set
    q: "Is the supported inert block set (paragraphs, headings, lists, blockquotes, emphasis, strong, inline code, fenced code as text, safe links, image alt) the right first set for a profrod article and a zbs class deck? For profrod-ops and zbs to confirm."
    status: OPEN
  - id: zeonewsroom#43#q79-replacement-only
    q: "May the initial article and class-deck acceptance be limited to replacements of existing editable fields and blocks, with insertion, deletion, split, join and reorder explicitly refused (structure_change_unsupported)? Producers confirm against actual files and intended edit cases; the Architect reviews the boundary; until ruled it is a proposal and structural rich editing stays part of the product requirement. From zeoapp#255. For the Architect and the producers."
    status: OPEN
ledger:
  - claim: editorial-cms-joint-note-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-43/editorial-cms-joint-note-v12.md (v0 to v11 immutable beside it; v9 stays the decision of record until v12 is acknowledged and approved; zeoapp-acknowledgements-record.md and zeoapp-ack-packet/)"
    gate: "none: a design; nothing built, called or sent; no credential read"
    check: "Folds both halves and the six reconciliation points; adds the typed validation words and the rich-preserving parse/serialize interface with a round-trip law; separates local draft, branch save, approval intent and final mark; keeps the Kit race unresolved."
---

# ZEONEWSROOM-SOW-43: the ONE joint note, draft v0

Both halves and zeoapp's six points, folded (v0), and zeoapp's seven reconciliation groups folded into v1. For zeoapp's last check, then the council and the Architect (due 2026-10-16 12:00 UTC). No CMS is built or installed by this note.
