---
sow: zeonewsroom
n: 50
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-43 (joint note v12) for profrod's render-one slice"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-14
updated: 2026-10-14
requested_by: "profrod, PROFROD-SOW-320, through zmsg 2026-10-15"
authority: "requester-implements: profrod proposes, zeonewsroom maintains the contract, the council reviews"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council rules on the reads amendment and, if yes, it is built under the council's review"
restaufwand: 2   # (1) the council rules on the amendment, (2) the code with its tests and mutations
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow50-20261015
last_host: matormini
last_head_sow_repo: 3d02fba204b47270ced9cac4364c099a866863b5
last_head_work_repo: c45d062d8068636e7942c368d85b247cad5afdb5
open_questions:
  - id: zeonewsroom#50#q89-reads-directories
    q: "Is an explicit directory entry plus a digest-pinned read-set manifest the right shape for RenderSpec.reads, with the manifest named a dependency superset and not an audit of actual reads? For the council."
    status: RESOLVED
    answer: "The council (ans_b1c1192e65bfa8f8): yes, with amendments A1 to A5; folded into render-spec-reads-amendment-v1.md."
  - id: zeonewsroom#50#q90-profrod-manifest
    q: "Can profrod's wrapper emit the sorted path, sha256, bytes manifest of the 936 inputs, and which Tailwind source-watch inputs are in it? For profrod."
    status: RESOLVED
    answer: "profrod (ans_1118070c07713fad): yes, the wrapper can emit sorted path, sha256, bytes after agreement; reference array 936 entries, 4,595,088 bytes."
ledger:
  - claim: render-spec-reads-amendment-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-50/render-spec-reads-amendment-v0.md"
    gate: "design only; the identity cross-check ran profrod's JavaScript and the Python on one fixture and gave the same digest; nothing built or sent"
    check: "Proposes directory entries and a read-set manifest digest; records the identity cross-implementation result."
  - claim: render-spec-reads-amendment-v1
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-50/render-spec-reads-amendment-v1.md (v0 immutable beside it)"
    gate: "design only; nothing built"
    check: "Folds the council's A1 to A5: closure from Git, subset enforced, refuse not skip, precise bindings, cross-implementation vectors first."
  - claim: read-set-digest-grammar-v0
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-50/read-set-digest-grammar-v0.md"
    gate: "design only; JS/Python equality for non-ASCII not yet shown (vectors are a precondition of the code PR)"
    check: "Defines the read_set/v1 object, byte-order sort, collision rule and digest so profrod's wrapper and the validator agree."
  - claim: read-set-grammar-v1-admission-and-refusals
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-50/read-set-digest-grammar-v1-admission-and-refusals.md"
    gate: "six accepted vectors replayed by me: JS 24.19.0/Unicode 17.0 and Python 3.14.3/Unicode 16.0.0 and zeo_creator canonical_digest all agree; design only"
    check: "ASCII-only admission removes the Unicode-table dependence; the refusal envelope has a fixed key set and a precedence."
  - claim: replay-of-profrod-vectors-v2
    state: SHIPPED
    commit: "org evidence ZEONEWSROOM-SOW-50/replay-of-profrod-vectors-v2.md and owner-admission-check-v2.py"
    gate: "profrod's two checkers and my own independent checker over the same 20 files: 20 of 20; sums verified"
    check: "Fixture-level agreement only; no consumer, registration or grant."
---

# ZEONEWSROOM-SOW-50: RenderSpec.reads amendment for profrod's render-one slice
