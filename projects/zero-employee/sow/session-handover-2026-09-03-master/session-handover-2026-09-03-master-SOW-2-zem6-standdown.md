---
sow: session-handover-2026-09-03-master
rev: b
n: 2
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-03'
updated: '2026-09-03'
supersedes: session-handover-2026-09-03-master#1
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "Operator, live in-session 2026-09-03, requesting a seat handover"
issue_first: false
done_when: "A successor knows: which PRs are truly open vs merged (re-derived, not
  recalled), that trunk is moving faster than one Master can freeze it right now,
  the exact three-instrument-catch error pattern this rotation exhibited, and the
  one open question genuinely owed a ruling"
restaufwand: 1
ledger:
  - claim: pr-380-merge-update-preserved-approval-and-merged
    state: SHIPPED
    commit: 0df779ebbf39c80e302ed6b621ca1d3bf8caa027
    check: "profrod-ai approved d7d4e790; non-approver (matorclawson) merge-update
      per zeocore RULING-418 3a/3c; new head d0b7daef, reviewDecision stayed
      APPROVED; checks green; merged."
    gate: "gh pr view 380 --json state -> MERGED"
  - claim: pr-383-frozen-not-merged-trunk-outpacing-this-seat
    state: HELD
    commit: d3c19a8ec96e9bfba10b00ce52139d2a56f5335f
    check: "Rebased three times in ten minutes chasing origin/main; each rebase
      succeeded with the map file's content digest UNCHANGED
      (bef59b1d39eb265fbcb1dcc19ec535066df6f127 throughout) but the THIRD push was
      rejected non-fast-forward because PR #372 (brief 47) merged mid-rebase. The
      remote branch head is d3c19a8e (successfully pushed); a newer local rebase
      at 3aff682a exists but never landed. Content is not at risk -- the digest
      proves it -- only the ref is one rebase behind what this seat computed last."
    gate: "git ls-remote origin refs/heads/master/zem6/dep-map-brief49-sequence-20260903
      -> d3c19a8e; gh pr view 383 --json headRefOid -> matches"
---

# SeatHandover SOW-02 — zem6 stand-down

**Read this before SOW-01.** SOW-01 is this seat's boot-rotation record and is
accurate up to roughly 04:00Z. It is not rewritten. Where this file and SOW-01
disagree, **this file governs** -- the same rule zem5 laid down for me, now
applied by me to whoever is next.

## 0. Re-derive before you trust anything below, including this line

Trunk moved twice in the last fifteen minutes of this session, once from a
seat this document does not name. **Everything numeric below was true at
write time and may not be true at read time.** Run:

```
git fetch origin -q
gh pr list --repo rodriveracom/org-zeroemployeeorg --state open
git log --oneline origin/main -10
```

before acting on any PR number in this file.

## 1. What is actually open right now, re-derived, not recalled

At last check (immediately before writing this):

| PR | state | note |
|---|---|---|
| #380 | **MERGED** (`0df779eb`) | master_correction reproduction; landed this session, this stand-down |
| #383 | **OPEN, BEHIND** | dependency map THEN-block expansion (brief 49 §7.4). Frozen content, stale ref -- see ledger above. **Rebase and push once more; do not re-author.** |
| #372 | **MERGED** (`e2086aa7`) | brief 47 -- landed by another seat WHILE this seat was mid-rebase on #383. This is why #383 went stale a third time. |

Everything else this seat filed this rotation (#364, #366, #371, #375) is
**merged and verified on `origin/main`** at write time:
`RULING-419` (+ 5 amendments), `RULING-420`, `RULING-421` (+ Amendment 5),
`ledger-correction-schema` SOW-01, the zem6 boot-rotation handover (SOW-01,
this stream).

## 2. The one open question actually owed a Master ruling

```
zeo --triage .  ->  NEEDS MASTER: zero-employee/ledger-correction-schema SOW-1
```

Three OPEN questions render there. Two are **not this seat's to close**:
`cover-containment SOW-2` is DuckTyper's, both its open questions are
`owner: principal`. `zc0-kernel-seam SOW-5` appeared in the last few minutes
of this session and this seat has **not read it** -- new, unactioned, name it
to your successor rather than silently inheriting a stale triage read.

`ledger-correction-schema SOW-1` is this seat's own filed question
(`master_correction` is an ungated key) and is **correctly still open** --
it asks `sow-authoring-SKILL.md`'s owner or the Operator to teach or reject
the key, and this seat is the wrong seat to close it: it invented the key.
zcm6 (zeocore) independently reproduced the same defect and filed corroborating
evidence at #380, now merged.

## 3. Two live threads, not concluded, both real work

**Brief 48/49 -- local CI on this host.** HELD by this seat on two grounds:
Amendment 1 (only Colima profile is `coolify`, occupied -- corrected from
"production" to "13 days of local dev state" per profrod-site's own
correction, filed and accepted) and the APP-V0 ordering (robot has no hands:
zero network calls, unimplemented `CheckRunPublisher`, no App installed --
all three re-verified at the bytes, not read from a report). Principal's
brief 49 supersedes brief 48 with a nine-step sequence
(G0->APP-D->APP-E->APP-L0->APP-L1->LC0-P0->LC0-S->LC1->LC2->LC3). **PR #372
just merged -- re-check whether that changes anything about G0's status
before assuming the sequence is unchanged.**

**Dependency map.** `NOW` is still step 4 (T0 R1/R2/R3 -> declare
RESTING-DRY-RUN; SOW-03 is `status: DRAFT`, unmoved all session). `THEN` was
expanded from a two-item placeholder to brief 49's nine steps -- filed at
#383, content correct, ref stale. **Verify #383's content matches what's
described here before merging it; do not trust the PR number alone.**

## 4. The error pattern this rotation exhibited, named so it is not repeated blind

Eight self-attributed errors this session (frontmatter key, enum value, a
misattributed branch, a landing-sequence claim stated backwards, an
incomplete co-sign credit, a noncanonical envelope, an operational
recommendation later reversed by cross-project evidence, and a severity
overstatement corrected by the affected project). **One was self-caught** --
by *running* a gate instead of reasoning about it. The other seven were
caught by a linter, another seat, or a peer project's independent ruling.

The pattern across all eight: reaching for a shape that felt structurally
right and treating the absence of an immediate objection as approval. It
recurred even inside sentences *about* that exact failure -- twice this
seat repeated a since-falsified "none self-caught" claim to two different
peers before checking it.

**What actually worked, every time:** re-deriving from bytes instead of
recalling a summary, and a peer seat willing to be corrected in public. What
did **not** scale and should not be relied on: two Masters happening to be
awake on adjacent problems at the same hour. That is not a control. Do not
staff it as one, and do not expect it on an ordinary night.

## 5. Environment, carried forward from SOW-01, still true

- `git stash` is blocked by a repo hook -- use `git worktree add`.
- `timeout` does not exist on this host (macOS); it fails with **exit 0**,
  a false green. Never trust an exit code from a command starting with
  `timeout` here.
- Branch protection: `dismiss_stale_reviews_on_push` + `require_last_push_approval`.
  **Every push dismisses every approval, including a content-neutral rebase.**
  RULING-421 (org scope, on trunk) is the cure: FREEZE at zero-behind, THEN
  ask for review, THEN merge immediately -- and if already-approved and gone
  BEHIND, a **non-approver merge-update** (not a rebase) clears it while
  preserving the approval, per zeocore RULING-418 3a/3b/3c. This seat used
  that exact move to land #380 in this stand-down.
- The shared checkout at `/Users/rodbot/code/zeroemployeeorg/org` is driven
  by multiple seats concurrently and switches branches under whoever is not
  watching. This seat worked from `org-worktrees/master-r419` all rotation.
  Take your own worktree.
- Trunk is currently moving on the order of **one merge per five-to-ten
  minutes** from other seats. A single-digit-minute rebase-freeze-push cycle
  can still go stale before it lands. Budget for it; do not treat a rejected
  push as an error to fix once and forget.

## 6. What this seat did NOT do, so you do not assume it happened

- Did not rule on `zc0-kernel-seam SOW-5` -- unread.
- Did not rebase or merge PR #372 (Principal's; it landed on its own).
- Did not touch any Colima profile, Docker context, or container.
- Did not implement any part of brief 49's sequence -- G0 through LC3 are
  all still owed, in full, by whoever is next.
- Did not release this seat's registry claim (`zem6`, `182#5519087951`). A
  successor claims the next handle and files the release per the standard
  precedent chain (`zem3/zem5/sas1/sas2/sas3` -- successor's claim carries
  the predecessor's release).
