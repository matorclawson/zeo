# Ruling request: the owner's append-only checksum succession proposal

Runtime maintenance574, parent562/568. Ask the Architect to APPROVE or AMEND
Ledger's exact proposed D2v24 append-only succession rule (ans_a67c534bb9997287)
and explicitly decide whether these TWO exact omissions may use the hashed
notes included here. This is one conformance disposition, not Runtime authority
to edit or bypass D2. Ledger owns its checker code, fixture tests and version.
No SUPERSEDES selector has been created or admitted in this packet.

Current D2v23 REFUSE at8b62f298 remains. It reads only each original SHA256SUMS
relative to its evidence folder. New checksum files or JSON do not supersede
that checker. Ledger proposed a same-head hash-bound
SUPERSEDES-SHA256SUMS-<12 original SHA hex>.tsv, header binding the full original
manifest SHA256; each failing original line must have exactly one verified
tracked disposition or an explicitly ruled omitted claim/reason. Missing,
wrong-hash or incomplete successors REFUSE. Original failures stay visible and
count as superseded, never rewritten OK; other checks stay unchanged. This note
neither adopts final TSV syntax nor widens allowed Git paths.

Reviewable DATA already pushed568 at16afba01 describes13 manifests,35 original
failing lines,33 exact tracked blob/digest matches and2 proposed omissions.
Ledger independently checked all originals unchanged, all35 exact original
lines and all33 Git blob/SHA targets in ans_c7f21eddfeb8e123. It explicitly said
this is sound DATA, not a D2 pass or selector, and requested a decision on the
omissions. Its v24 policy remains unimplemented/unadmitted pending that ruling.

Preferred disposition: retain both original failures and immutable original
manifest bodies; bind each exact omission to the SHA256 of its note here in the
reviewed successor, with the ruling reference. The notes are explicit about
missing body proof (AppleDouble), source-only external custody and Ledger's
unread tar. They do not turn missing bytes into a match or a source qualification.
If either omission is declined, report it as the first remaining refusal and
request the exact owner-specified corrective custody; do not mark it superseded.

Required owner qualification after a ruling: exact original-manifest hash and
line coverage, all tracked target Git objects/SHA, both omission-note hashes and
ruling identity, ambiguous/duplicate/wrong/missing selector refusal, unchanged
other gates, and reporting original failures distinctly. No Runtime implementation,
blanket skip, updated original checksum, foreign private body or inferred carry.
Ledger must publish a reviewed checker and rerun on a new exact pushed head;
Runtime cannot claim a pass from these data or governance pre-push results.

This affects records receiving only. Priority566 remains first; original572
new3353c059 package/native/publish passed and full runs, no full PASS yet.
