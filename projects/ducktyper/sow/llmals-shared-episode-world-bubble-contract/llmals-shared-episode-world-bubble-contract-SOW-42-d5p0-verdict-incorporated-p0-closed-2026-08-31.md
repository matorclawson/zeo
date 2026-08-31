---
sow: llmals-shared-episode-world-bubble-contract
n: 42
schema_rev: 17
project: ducktyper
status: SUPERSEDED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "SOW-39 next_three_acts[1] 'incorporate the verdict without broadening P0'; discharged by ruling/SPARRING-VERDICT-DUCKTYPER-D5P0-SOW39-2026-08-31.md"
resolved_by: "ruling: RULING-403"
branch: master/d5p0-restaufwand-incorporation-20260831
last_head_sow_repo: c11b040d749aff64fa700dae5a590cefd94a22a5
last_head_work_repo: 5bf36ac204880237426de6ecf52be8637cb9df60
last_host: matormini-01.local
issue_first: true
resume_cost: 0
next_three_acts: ["none - P0 closed; P1 remains prohibited absent explicit acceptance", "no successor act is assigned by this filing", "any P1 charter is a new scope, not a continuation"]
supersedes: llmals-shared-episode-world-bubble-contract-SOW-39-d5p0-three-layer-evidence-packet-2026-08-31.md
ledger:
  - claim: sparring-exact-byte-review-discharged
    state: VERIFIED
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    check: "ruling/SPARRING-VERDICT-DUCKTYPER-D5P0-SOW39-2026-08-31.md s0 reads ACCEPTED; landed on org main at a5700a13 BEFORE PR #127 merged at b7a339fa, so the authority precedes its consequence"
    gate: "SOW-39 next_three_acts[0]"
  - claim: d5p0-evidence-packet-landed-on-trunk
    state: VERIFIED
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    check: "git merge-base --is-ancestor b7a339fa origin/main -> 0; SOW-37/38/39 present under projects/ducktyper/sow/llmals-shared-episode-world-bubble-contract/ on main"
    gate: "PR #127, cleared by the verdict, merged by Master"
  - claim: evidence-tree-and-anchor-still-resolve-at-incorporation-time
    state: VERIFIED
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    check: "ls /tmp/ducktyper-d5p0-threelayer-20260831/ -> expected extractor fixtures ledger mutations production runs scratch scripts validator; git -C ducktyper cat-file -t 5bf36ac2 -> commit. Re-derived at THIS filing, not carried from SOW-39 (RULING-364)"
    gate: "RULING-364 citation-time freshness, applied to this filing's own citations"
  - claim: p0-closed-without-broadening
    state: VERIFIED
    commit: ducktyper@5bf36ac204880237426de6ecf52be8637cb9df60
    check: "no instrument, fixture, expected/ contract, or production file was added, edited, or re-run by this filing; diff of this branch touches exactly one new SOW file"
    gate: "verdict s0 'may be incorporated WITHOUT broadening P0'"
---

> **RECONCILIATION NOTE — added 2026-08-31 by Master (DuckTyper), operator-directed.**
> This filing was authored as `n: 40` by a CONCURRENT Master session at
> `b01be207` (2026-08-31T14:22:21Z). A second Master session filed a different
> `n: 40` at `3c1e322e` (2026-08-31T14:47:05Z); the duplicate blocked the
> pre-commit corpus gate for the whole stream. Renumbered to `n: 42` to clear the
> collision. **Its bytes are otherwise unchanged** — only `n:`, `status:` and this
> note were touched (append-don't-revert, CLAUDE.md §5).
>
> **Status changed CLOSEOUT → SUPERSEDED, and why it matters:** this record closed
> D5-P0 at 14:22:21Z citing
> `ruling/SPARRING-VERDICT-DUCKTYPER-D5P0-SOW39-2026-08-31.md` (SHA-256
> `5109d156268cca8f7d7f55143edbebabb1635c5746934df0cb97ba239bf3f84e`), which reads
> ACCEPTED. Sparring subsequently issued a SOW-40 verdict of **MODIFY** (SHA-256
> `4983160c9ad15ff171c0ddd874779316d2e803f364c9d272899ce0361c5c3e2f`) and only then
> an acceptance on SOW-41 (SHA-256
> `eefa4040740959c12ad176690d0d856f6ef01c5d3c9933ece0310472973013c7`). So this
> closure preceded both, and the D5-P0 acceptance that actually holds is the one
> recorded in the SOW-41 → SOW-43 tail. Superseded by
> `llmals-shared-episode-world-bubble-contract-SOW-43-d5p0-terminal-acceptance-record-2026-08-31.md`.
>
> Nothing here is deleted. The concurrency itself, and the contradictory SOW-39
> verdicts, are recorded as findings in SOW-43 for Sparring to rule on.

# SOW-40 — D5-P0 verdict incorporated, P0 CLOSED, P1 still prohibited

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** CLOSEOUT

This filing discharges `restaufwand: 2` from SOW-39 by performing acts [1] and [2]
of its `next_three_acts` and nothing else. Act [0] was discharged by Sparring.

## What this filing IS

**Act [1] — incorporate the verdict without broadening P0.** The verdict is
`ruling/SPARRING-VERDICT-DUCKTYPER-D5P0-SOW39-2026-08-31.md`, status FILED,
`landing_commit: self`, landed on org main at `a5700a13`. Its §0 reads ACCEPTED
and states that `restaufwand: 2` may be incorporated without broadening P0.
Incorporation here means exactly one thing: the chain's terminal state moves from
FINDING/RECON with declared remaining effort to CLOSEOUT/CLOSEOUT-RECORD with
`restaufwand: 0`. **No instrument was re-run and no evidence was regenerated** —
re-running an accepted suite to feel thorough would broaden P0 by definition.

**Act [2] — hold P1 absent explicit acceptance.** P1 is NOT accepted, NOT started,
and NOT chartered by this filing. The verdict §5 explicitly does not accept P1,
P2, P3, rerenders, production baseline, checkpoint B, D6, Fixture 994, Episode 004,
product PR work, or any perceptual acceptance. That exclusion list is carried here
verbatim so no future citation can widen it by reading this closeout as a clearance.

## What this filing is NOT

- **Not a re-verification.** Sparring re-ran the suite, re-hashed all five canonical
  artifacts, and recomputed the census from live production source. Master verified
  the verdict existed as a real commit and read its §5 bounds from the blob. Doing
  it a third time is not diligence, it is scope creep against an explicit boundary.
- **Not a P1 charter.** Any P1 work is a NEW scope requiring explicit operator or
  Sparring acceptance. It does not continue from here.
- **Not an acceptance of the production census as a gate.** The verdict accepts it
  as *reproduced instrument output only*. SOW-39's own ledger row says
  `gate: "none - instrument output only"`. That honesty is why it was accepted, and
  it is preserved, not upgraded, by this closeout.

## The one hygiene item, carried forward and NOT fixed here

Verdict §6 records production kind names appearing in **comments** of
`extractor-v4.mjs` (lines 44, 355) and `aggregate-v2.mjs` (lines 5, 19). CLAUDE.md
§4 warns never to echo a forbidden literal into a comment, because it trips the
negative-grep gate that bans it. Executable code is clean, so this is **hygiene,
not correctness**, and the verdict explicitly did not gate acceptance on it.

It is recorded here rather than fixed because fixing it means editing an instrument
inside a closeout — the precise broadening this filing is forbidden from doing. It
belongs to whoever next revs those instruments.

## Terminal state (RULING-016 §5)

This chain RESTS. `restaufwand: 0`, no successor act assigned, no open question
filed. It is not HELD and not HANDOVER: nothing is waiting on anyone. A future P1
begins a new scope with its own acceptance, not a resumption of this one.

— MASTER (CTO), 2026-08-31
