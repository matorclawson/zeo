---
sow: zeonewsroom
n: 21
rev: a
supersedes: "nothing; continues ZEONEWSROOM-SOW-20 (branch zeonewsroom/records-sow20-20261013 at 74a6d45ac3681b6a9458a38a9f74656b86978441, approved by zeocouncil, left unedited)"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-13
updated: 2026-10-13
requested_by: "the operator, 2026-10-13 (about 11:15 UTC), through the Architect: a human final touch in zeoapp before anything goes live (msg-architect-20261013T111325Z-9fa6c0)"
authority: "the Architect's requirement REQUIREMENT-human-final-touch-v1-2026-10-13 (sha256 40ab8c887548b755...); zeonewsroom owns the pipeline stage and the gate, zeoapp the window, the council the design review"
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The joint design note from zeonewsroom and zeoapp is approved by the council"
restaufwand: 4   # (1) the Architect decides q42 to q44 and q47, (2) the owner dependencies get names (zeo-rt, the Broker, profrod, zbs), (3) the slice-1 build plan is reviewed by the council, (4) the build and the end-to-end proof
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/zeonewsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow21-20261013
last_host: matormini
last_head_sow_repo: 74a6d45ac3681b6a9458a38a9f74656b86978441
last_head_work_repo: 2b3532309f48cc545b5ff26391cfffcae08d3589
open_questions:
  - id: zeonewsroom#21#q42-where-edits-land
    q: "Where does the operator's edit land, and when is it integrated? Council recommendation (interim review ans_103a0a149c86378d): a producer-owned work branch in the item's repository, with the source integrated and the final candidate built BEFORE the mark, which names the post-integration artifact. For the Architect's decision of record."
    status: OPEN
  - id: zeonewsroom#21#q43-rebuild-of-ready-item
    q: "May a producer rebuild a READY item? Council recommendation, agreed: not until RELEASED or the operator reopens it. For the Architect's decision of record."
    status: OPEN
  - id: zeonewsroom#21#q44-machine-passes-after-human-edit
    q: "Which machine passes does a human edit need? Council recommendation, agreed: re-run GATE-1 and GATE-2 on every human revision; inherit model and council or editorial passes only as scoped receipts naming ancestor and policy; a later machine change reopens the human stage. For the Architect's decision of record."
    status: OPEN
  - id: zeonewsroom#21#q45-preview-versus-final-render
    q: "Preview against final render. The council defers it to slice 2 (this question stays OPEN for slice 2); for slice 1 the article and deck preview IS the final artifact (a deterministic build deployed by digest)."
    status: OPEN
  - id: zeonewsroom#21#q46-window-placement
    q: "The place and name of the final-touch destination in the App's navigation. Not the council's question; for zeoapp and the operator."
    status: OPEN
  - id: zeonewsroom#21#q47-fast-path-for-operator-edits
    q: "Does an operator-authored, content-only commit (editable fields only, attributed to the verified operator, deterministic gates passing) have a defined fast review path into gold, so the review lane is not on the critical path of a comma fix? For the Architect."
    status: OPEN
  - id: zeonewsroom#21#q41-artifact-transport
    q: "How Newsroom fetches each site's zeonewsroom.render_artifact/v1 archive (a CI artifact read through the Broker, or a file handed over) is the Architect's to rule. Carried from SOW-19."
    status: OPEN
ledger:
  - claim: joint-design-note-v3
    state: PROGRESS
    commit: "org evidence ZEONEWSROOM-SOW-21/human-final-touch-design-note-v3.md"
    gate: "interim zeocouncil design review of v2 (ans_103a0a149c86378d): approve the design with two corrections before any build; v3 makes them. Not yet re-reviewed; nothing built."
    check: "v3 answers the council's review of v2: C1 (drop the mark-before-integration alternative), C2 (the effect acts on the marked artifact by digest, never a rebuild), expiry and revocation, and which pass 'the council review' means. v0, v1 and v2 stay in the record unchanged. The Architect's recorded decision is the ruling of record."
---

# ZEONEWSROOM-SOW-21: a human final touch before anything goes live

## 1. The requirement

The operator found a class deck and script reading "like total aislop" two hours before going live, after machine review had approved them. The requirement is a stage in the pipeline, not one more reviewer: one place in zeoapp to see everything due to go live, preview it as published, edit it, and mark it ready, with nothing publishing, sending, airing or rendering final before that mark.

Seven things must be true (list, real preview, nice editing, a hard gate on exact bytes, his edits as the source of truth, the work ledger, the machine pass first). The requirement file has the full text.

## 2. What Newsroom owns

The item model, its states, the ready mark on exact bytes, and the blocking of publication. zeoapp owns the window; each producer owns an adapter; the council reviews the design and rules on where edits land.

## 3. The design note

`human-final-touch-design-note-v3.md` in this SOW's evidence is the joint note (v0, v1 and v2 are kept unchanged). It assembles zeonewsroom's v0 (kept unchanged), zeoapp's section 7 and six amendments (`app-window-contribution-v1.md`, kept unchanged) and ducktyper's producer fields. In short:

- the item, its source revision and its rendered artifact are three things, and the source head and the artifact digest are checked separately;
- the Desk ledger already has nearly every state; one new event kind, `EDITED`, is missing;
- the ready mark is a `HumanVerdict` on `ACCEPTED` bound to the exact bytes, enforced at the publishing effect, and needs zeo-rt's identity verifier;
- an edit lands as a commit authored by the operator through the admitted path, with an `EDITED` event when the source commit succeeds and a `PREPARED` record when the new build is verified;
- the source is integrated and the final candidate built before the operator marks it ready;
- the effect owner checks the mark atomically at the publish, send, air or final render.

## 4. State

| Outcome | Count |
|---|---|
| items built | **0** |
| ready marks made | **0** |
| code written for this requirement | **0** (design only) |

No provider write, no credential read, and no production database.
