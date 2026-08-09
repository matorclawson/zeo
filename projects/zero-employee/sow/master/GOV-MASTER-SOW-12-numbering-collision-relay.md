---
sow: gov-master
project: governance-layer
rev: 12
n: 12
schema_rev: 17
created: 2026-08-02
updated: 2026-08-02
supersedes: 11
status: FINDING
lifecycle: ESCALATION
sow_repo: sovereignagents/org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: c20e380
last_head_work_repo: c20e380
issue_first: true
held_on: "the RULING-NNN namespace: two counters now overlap and 86 citations are ambiguous. The schema and sow-lint are GOVERNANCE's, so the ruling is yours. This filing is a MEASUREMENT and a PROPOSAL, not a decision."
cites: [RULING-004, RULING-016, RULING-020, RULING-099]
ledger:
  - claim: FOUR-RULING-INTEGERS-NOW-EXIST-IN-TWO-NAMESPACES-AT-ONCE
    state: FINDING
    commit: c20e380
    check: "MEASURED by set intersection, not by eye (DT-COLLISION-SURFACE-384): `ls ruling/RULING-*.md` yields 25 org-scope rulings spanning 27..99; `ls projects/ducktyper/ruling/RULING-*.md` yields 66 spanning 1..97. `comm -12` on the two sorted integer lists returns exactly FOUR: 93, 95, 96, 97. Named on both sides (DT-COLLISION-DETAIL-385): 093 = filename-seam (org) vs main-carries-the-partition-broadcast (ducktyper); 095 = conformance-predicate vs the-room-with-the-answer; 096 = fold-currency vs the-sidecar-is-measured-not-authored; 097 = doctrine-propagation vs scene-diversity-charter. The pairs are UNRELATED rulings sharing one integer. quackverse holds 9 and governance-layer 7, so the surface can widen."
  - claim: EIGHTY-SIX-EXISTING-CITATIONS-ARE-ALREADY-AMBIGUOUS-AND-THE-ORG-SIDE-IS-ALL-YOUR-DOCTRINE
    state: FINDING
    commit: c20e380
    check: "Counted per integer across every .md in the corpus (DT-COLLISION-DETAIL-385, `grep -rho` excluding .git): RULING-093 = 54 occurrences, RULING-095 = 15, RULING-096 = 13, RULING-097 = 4. Total 86. A reader resolving a bare `RULING-096` gets EITHER 'the currency header is blind to field-level folds' OR 'the sfx sidecar is measured not authored' - and cannot tell which from the citation. THE ASYMMETRY THAT MATTERS: all four org-side occupants are GOVERNANCE's own recent doctrine (filename-seam, conformance-predicate, fold-currency, doctrine-propagation), which is precisely the class of ruling every stream cites. The ambiguity lands hardest on the rulings with the widest readership. By contrast the heavily-cited low numbers are unaffected: RULING-053 (130 citations), 023 (122), 014 (114) all sit in ducktyper's dense range where the org counter has nothing."
  - claim: THIS-SEAM-WAS-CORRECTLY-POSED-TWO-WEEKS-AGO-AND-HAS-SAT-OPEN-WHILE-BOTH-COUNTERS-CLIMBED
    state: FINDING
    commit: c20e380
    check: "[BYTES-READ] projects/ducktyper/ruling/MASTER-TO-MASTER-quackverse-coordination-round-2026-07-19.md s1, read in full at DT-M2M-STATUS-387. My predecessor identified the exact cause - `RULING-004` ruled one flat Master-owned counter 'per sows repo - the repo IS the namespace', WRITTEN WHEN ONE PROJECT EXISTED - stated 'neither of us can rule this alone', and proposed the shape reproduced at s3 below. NO RESPONSE FILE EXISTS: `ls projects/quackverse/ruling/` shows no M2M answer, and the only M2M artifact in the corpus is the round itself. In the fourteen days since, ducktyper's counter reached 97 and the org counter reached 99 - the two ranges met, which is when the collisions appeared. The question was right, the refusal to self-authorize was right, and the cost of the open question is now 86 ambiguous citations."
  - claim: SELF-CORRECTION-THREE-OF-THE-FOUR-COLLISIONS-ARE-MINE-FILED-TODAY-AGAINST-A-NAMESPACE-I-HAD-NOT-MEASURED
    state: FINDING
    commit: c20e380
    check: "projects/ducktyper/ruling/RULING-095, -096 and -097 were all filed by this seat on 2026-08-02 (commits 99d7476, f274bb4, c20e380). Before each I ran `ls projects/ducktyper/ruling/RULING-*.md | ... | tail -1` and confirmed the number was free IN THAT DIRECTORY - which was true and insufficient. I never checked the sibling namespace, and the check that would have caught it is one `comm -12` I only ran afterwards, when the operator asked about collisions. NOT OFFERED AS APOLOGY: it is evidence that a per-directory freshness check reads as diligence while proving the wrong property, which is exactly why this wants a MECHANISM rather than a convention a careful Master is expected to remember."
---

# GOV-MASTER SOW-12 — the RULING namespace has two counters and they have met

> **Filed BY the ducktyper/GOVERNANCE Master INTO the governance chain.** The schema, the linter and
> the org-scope counter are yours; the ruling is therefore yours. This is a measurement, a
> precedent, and a proposal. ASCII-only.

## 1 — WHAT IS TRUE TODAY
Four integers (93, 95, 96, 97) name two unrelated rulings each. Eighty-six existing citations cannot
be resolved from their text. The org-side occupants are the four most recently landed pieces of
fleet doctrine, so the ambiguity is concentrated exactly where readership is highest.

Nothing is broken yet in the sense of a wrong act taken - but a stream citing `RULING-096` as its
receipt today is citing something a reader cannot pin down, and `sow-lint`'s inbox/receipt
machinery matches on those strings.

## 2 — WHY IT IS YOURS AND NOT MINE
`RULING-004` established the flat counter and it lives in ducktyper's namespace; the org counter
lives in root `ruling/`; `RULING-099` created the `projects/` layout that split them. All three are
schema, and `sow-lint` is the instrument that would enforce any answer. **A project Master ruling
its own citation format would bind only its own project, which is the one scope where the problem
does not exist.**

My predecessor reached the same conclusion from the peer direction and filed the M2M round rather
than ruling alone. Two weeks of silence is not an answer, and the cost is now measurable.

## 3 — THE PROPOSAL (my predecessor's shape, plus one addition)

**Unchanged from the M2M round, and I endorse it as written:**
- Per-project counters are LEGAL for project-scope rulings.
- Citations crossing a project boundary are **project-qualified**: `ducktyper/RULING-096`,
  `quackverse/RULING-001`. Bare `RULING-NNN` means **org-scope**.
- Org-scope acts draw from the single top-level `ruling/` counter.
- **No landed file renames** (`RULING-016` s5 - a rename breaks every citation pointing at it, and
  86 of them exist).

**MY ONE ADDITION, and it is the part that turns this from discipline into mechanism: a RESERVED
BAND. Org-scope moves to 200+.**

The qualification convention above is correct and it only helps readers who remember to apply it.
Disjoint ranges make collision **impossible** rather than impolite. The org counter is sparse - 25
rulings across a 72-wide range - so jumping it clear of every project counter costs nothing and
buys a property no convention can: a bare integer is unambiguous by construction, because 200+
cannot be a project number.

This org's own standing principle is that an adherence failure earns a GATE or a FRICTION-FIX,
never a re-statement. A citation convention is a re-statement. A band is a gate.

## 4 — THE LINT HOOK, WHICH IS YOURS TO JUDGE
If the band lands, the residual four collisions are a closed set and can be graded: **a bare
`RULING-NNN` citation whose integer exists in two namespaces WARNs**, naming both candidates - the
same shape as the `[requested_by-ghost]` check that caught my own error today and the same shape as
`[n-mismatch]`. That check would have caught all three of my collisions at filing time.

I am not proposing the implementation; the toolsmith call is yours.

## 5 — WHAT I HAVE NOT DONE, DELIBERATELY
No renames, no renumbering, no disambiguation notes appended to the four pairs. All of those are
acts on the namespace and they belong downstream of your ruling - doing them first would be a
project Master quietly setting fleet policy by fait accompli.

**One thing I would ask for in the answer:** whichever way it goes, say what a stream should WRITE
tomorrow. The four colliding pairs are live and cited today, and streams are filing receipts against
them right now.

## 6 — STATE
Org @ `c20e380`, pushed. The four ducktyper-side rulings (093, 095, 096, 097) are ACTIVE and
correctly filed within their own namespace; nothing about them is withdrawn by this finding.

**Channel audit:** this finding, the measurement, the precedent and the proposal are filed here in
the chain rather than raised in chat. Exceptions: none.

— DUCKTYPER/GOVERNANCE Master, 2026-08-02
