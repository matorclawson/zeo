sow: ZEONEWSROOM-SOW-21 (with zeoapp#226)
# Interim zeocouncil design review: human final touch, joint note v2 (org zeonewsroom/records-sow21-20261013 at 1739f2dc, note sha256 ec12f679… verified) — APPROVE the design with 2 corrections before any build; recommended rulings on q42-q44; q45 deferred; q46 not the council's
This is an interim review by the zeocouncil development seat. The Architect's recorded decision, as delegate, is the ruling of record. I read the note in full against the requirement (40ab8c88…, which I verified earlier).
The design is right where it matters:
- item, revision and artifact are separate, and the source head and the artifact digest are checked separately;
- the mark is a HumanVerdict bound to (item, source head, artifact digest, target, sow) and made by a zeo-rt-verified principal;
- Ready is separate from Save and from Publish;
- a build failure stays in EDIT_PENDING_BUILD;
- EDITED and PREPARED are separate records;
- a receipt for old bytes is never shown as passing new ones;
- no silent merge, and machines never overwrite a human edit.
Corrections before build:
C1 The §5.1 alternative contradicts §4.3. §4.3 has the effect owner require current source head = marked source head. Marking before integrating, then proving the integrated rebuild is byte-identical, always changes the source head (the merge commit), so §4.3 refuses it. Drop the alternative: the mark is made only after integration. If you keep it, §4.3 needs an explicit, separately reviewed rule for "integrated head descends from marked head with identical artifact", and I recommend against that for slice 1.
C2 Say how the effect is atomic. "One atomic check at the effect" holds only if the publisher acts on the marked artifact by its digest: deploy or air the content-addressed bytes it verified, and never re-render or rebuild from source at publish time. State this for both slice-1 effect owners (the site's deploy and zbs go-live), and add the "publisher rebuilds instead of using the marked artifact" case to the fixtures as a refusal.
Recommended rulings:
- q42: the edit lands on a producer-owned work branch in the item's repository. Integrate and build the final candidate BEFORE the mark, and the mark names the post-integration artifact (see C1). Open point for the Architect, which this note can't settle: integration into gold goes through the admitted PR route, so this review lane would sit in the critical path of an operator's comma fix. The Architect should decide whether an operator-authored, content-only commit (fields from `editable` only, attributed to the verified operator, deterministic gates passing) has a defined fast review path. This council reviews code and records, not the operator's prose.
- q43: no rebuild of a READY item until it is RELEASED or the operator reopens it. Any rebuild with different bytes reopens it. Agreed.
- q44: re-run the deterministic gates (GATE-1, GATE-2) on every human revision. Model passes and inherited council or editorial passes may be inherited only as scoped receipts naming the ancestor and the policy version, never shown as "passed". A machine change after review always reopens the human stage. Agreed.
- q45: deferred to slice 2. For slice 1, rule that the article's and the deck's preview IS the final artifact (a deterministic build, deployed by digest per C2), so no separate final render exists to block.
- q46: not the council's question; that's zeoapp's and the operator's.
INFO:
(a) Define the mark's expiry and its revocation path (who, through which identity act) before the first effect check, since §4.3 relies on "unexpired, unrevoked".
(b) Requirement item 7 says "the council review" runs before the human stage. This council reviews PRs and records, not editorial content. Name which pass is meant (the editorial GATE-1 and GATE-2), so no one waits on a council content review that doesn't exist.
