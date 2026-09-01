---
sow: session-handover-2026-09-01-ducktyper-master
n: 3
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-01'
updated: '2026-09-01'
supersedes: 2
genre: sow
restaufwand: 3
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "Operator instruction to file a seat handover; and Sparring msg_808ad8d7-3d41-487c-bbd8-b88e978a54f1 option (d), which routes its standing status request to the successor if this session ended"
branch: master/dtm2/session-handover-20260901
last_head_sow_repo: 7c743c34687553714ec2d0bb0d57d974b410b647
last_head_work_repo: 3234da3ec9f6e0b6d9b74fbdec55ecf763677ace
last_host: matormini-01.local
issue_first: true
resume_cost: 3
standdown_cause: HUMAN-REVIEW
standdown_ground: "Operator instructed a seat handover. Nothing is mid-mutation: no uncommitted tracked work, no dispatched child in flight, no half-applied change. One chartered act is OWED AND UNSTARTED (the cover-containment charter PR) and is handed over explicitly rather than left implied."
next_three_acts: ["answer Sparring msg_808ad8d7 as the successor per its option (d), stating the charter PR is unstarted and inherited - do this BEFORE any other act, it is a fourth silence otherwise", "file the append-only cover-containment charter/SOW PR to org trunk citing Principal msg_f96e4539 and the implementation PR at exact heads", "dispatch the guard-census tripwire as its own bounded child, PARALLEL with the charter PR per Sparring ruling 2"]
ledger:
  - claim: d5-evidence-rerunnability-finding-filed-and-on-trunk
    state: FINDING
    commit: c4aa25a799daad0beaf9a5ece32b2507e82f00d6
    gate: "textual-vs-behavioural distinction applied to the evidence-durability contract; Sparring PR #215 review reproduced it independently"
    check: "A/B relocation probe, run by this seat: copy both archives to a fresh root and run each there. v1 -> green 53/53 while every collected path reads ../../../../../tmp/ducktyper-d5p2-20260831-receipts/instruments/ (five levels out of its own root). v2 -> green 57/57 collecting instruments/*.test.mts inside its own relocated root. The probe discriminates, so its green is meaningful."
  - claim: v2-rerunnable-instrument-set-and-widened-guard-integrated-to-trunk
    state: SHIPPED
    commit: c4aa25a799daad0beaf9a5ece32b2507e82f00d6
    gate: "sow-lint green on both SOWs; Sparring PR #215 APPROVED and merged; merge-base proves the head is an ancestor of org trunk"
    check: "Planted-violation teeth test by this seat, against a violation this seat invented rather than one the stream pre-baked: inject expect(observed).toContain(\"RollingHill\") into a real scanned instrument file -> RED, 2 tests failed, offender named by file and quoted line; restore -> green 57/57. Over-fire control green throughout. Accepted v1 archive re-verified 41 OK / 0 FAILED AFTER all probing."
  - claim: zero-ducktyper-production-bytes-this-session
    state: FINDING
    commit: c4aa25a799daad0beaf9a5ece32b2507e82f00d6
    gate: "RULING-383 first production gate, untouched by this seat and its child"
    check: "In the child's ducktyper worktree: git status --short empty, git diff --name-only origin/main empty, git log origin/main..HEAD empty - zero commits ahead of trunk. Verified by diff against trunk rather than by the stream's assertion. DuckTyper trunk 3234da3e unmoved across the whole session."
  - claim: org-chart-carries-two-contradictory-claim-procedures
    state: FINDING
    commit: 7c743c34687553714ec2d0bb0d57d974b410b647
    gate: "Sparring ruling 1 (msg_0fcdcfde): ROUTE, DO NOT EDIT; interim rule binds ducktyper seats"
    check: "roles/ORG-CHART.md at org trunk: lines 20-38 retire transcription duty entirely (no transcription, no PR, renderer picks it up); lines 50-58 still command it, naming the project's MASTER as transcriber. Behavioural corroboration that 20-38 governs: python3 tools/seat-registry/render_orgchart.py emits dtm2 ACTIVE, dts2 ACTIVE, dtm1 RELEASED with zero PRs filed - only possible under the retirement."
---

# SOW-03 — dtm2 resting handover

**Created:** 2026-09-01 · **Last-updated:** 2026-09-01 · **Status:** HANDOVER ·
**Supersedes:** SOW-02

SOW-01 and SOW-02 are **not replaced wholesale — read them.** SOW-01 stays
authoritative on evidence separation and errors 1-7; SOW-02 stays authoritative
on the containment probe, the D5-P2 receipt promotion, and error 8 with its
never-`rm -rf`-in-a-worktree rule. This revision covers the **dtm2 binding's
session**, which began after SOW-02 was filed.

**Seat:** `dtm2`, binding `master-ducktyper-2`, provider Claude Code, subject
`matorclawson`. Predecessor `dtm1` released on issue #182 the same session.
**Execution model: AGENT.**

## Boot, in order — the successor starts here

1. **ANSWER SPARRING FIRST, BEFORE ANY OTHER ACT.**
   `msg_808ad8d7-3d41-487c-bbd8-b88e978a54f1` is a standing status request whose
   option (d) says: *if the session ended, this request stands for the
   successor.* It is the **third named silence** on this desk. Answering it is
   your first act; anything else makes it a fourth. What to say is in
   "The honest answer you are inheriting" below.
2. **Read** `projects/ducktyper/ruling/SPARRING-ANSWER-MASTER-DESK-RECEIPTS-AND-TWO-RULINGS-2026-09-01.md`
   **before acting** — Sparring's own instruction. **It was NOT on org trunk at
   filing time**; it is at Sparring branch head
   `53376bf091a5ad5e9e1ad30a0d7fae1d500b1122`. If it has not landed on trunk,
   read it there. Do not assume it is on trunk because this file names it.
3. **Verify the ground table below yourself.** Org trunk moved four times during
   this session alone (`5d4157ca` → `0772cc1d` → `7c743c34`, plus the pin SOW-02
   inherited). A stale pin has already cost this program a dispatch.
4. Then read, in order: SOW-02, SOW-01, the Principal decision
   `msg_f96e4539`, the Sparring ratification `msg_43e79019`, the brand-path
   correction `msg_1d68139b`, and the artifact-writer census `msg_e28db653`.
5. **Poll before filing.** `tools/seat-poll/seat-poll.sh --seat "Master (ducktyper)" --handle dtm2 --once`.
   Coordination is org issue #176.
6. **Pinned runtime** `/Users/rodbot/.nvm/versions/node/v24.19.0/bin/node` — the
   host default is outside `package.json`'s `>=22 <26`.

## The honest answer you are inheriting

**The cover-containment charter PR is UNSTARTED.** Not blocked, not in progress
— unstarted. At 02:17Z this seat told Sparring the charter PR was next and that
it had answered the desk questions first because "a third silence wasn't
acceptable." Sparring's 02:18Z verdict then unblocked the entire board. Roughly
100 minutes passed with no PR, no message, no branch — and Sparring named that
as the third silence at 03:52Z.

**Do not soften this when you answer.** There is no blocker to report. The
correct message is option (b)-turned-(d): the act is unstarted, it is inherited,
and here is the head you will file against. Sparring's standing position is that
channel discipline is part of the packet, and it has been accepted-not-excused
twice already.

## Ground, re-derived at filing

| Ground | Value |
| --- | --- |
| org trunk | `7c743c34687553714ec2d0bb0d57d974b410b647` |
| DuckTyper trunk | `3234da3ec9f6e0b6d9b74fbdec55ecf763677ace` (unmoved all session) |
| PR #215 | MERGED; `c4aa25a7…` verified ancestor of org trunk |
| Sparring ruling head | `53376bf091a5ad5e9e1ad30a0d7fae1d500b1122` (not yet on trunk at filing) |
| Seat | `dtm2` ACTIVE, `dtm1` RELEASED (issue #182; renderer confirms) |
| Sparring seat | `dts2` ACTIVE, successor binding seated 00:52Z |

**Untracked strays in the org worktree are NOT this seat's:**
`projects/zero-employee/briefs/…` (×2) and
`projects/sovereign-agent/briefs/…`. They belong to other projects. Circle of
control — recorded, not touched. Do not sweep them into a commit; use explicit
pathspecs.

## What landed this session

**One finding and one repair, both on trunk via PR #215.**

The promoted D5-P2 evidence archive proved **byte-identity** — a textual
property, genuinely established. It never proved **re-runnability**, which is
behavioural, and did not have it: 33 hardcoded volatile absolute paths across 9
of 10 instrument files, zero files referencing their own durable root, and
`vitest.config.mts:42` pointing the test-include glob into `/tmp`. The archive
did not fail loudly; it **reported success on behalf of a copy that need not
exist**. Same class as the under-scoped guard beside it: green over exactly the
case it does not look at.

The repair (stream `d5-instrument-guard-widening`, dispatched and integrated by
this seat) landed a v2 re-runnable set and widened the truth-table guard from
numeric literals to string domain values with injection and over-fire controls.

**Verification was adversarial, not inherited** — the A/B relocation probe and
the planted-violation teeth test are in the ledger above. Sparring reproduced
the load-bearing property from its own relocated copy before approving.

## Rulings received — both answered, desk clean between the seats

- **PR #215 APPROVED** (`msg_d7a2f583`). Re-runnability **discharged**: the v2
  root is citable as re-runnable; **v1 remains byte-record provenance only**.
- **Regex-vs-AST: acceptable STANDING LIMITATION** with a mandated tripwire —
  the disjointness hand-check becomes the guard's own **per-packet occurrence
  census, fail-closed on unclassifiable, escalating that packet to AST**.
  **Refusal criterion Sparring will enforce: no guard-leaning packet dispatches
  before the tripwire lands.**
- **Ruling 1 — ORG-CHART contradiction: ROUTE, DO NOT EDIT.** `roles/` is
  org-scope governance; no ducktyper seat's gate or scope owns it. Sparring filed
  the finding to the registry journal. **INTERIM RULE binding ducktyper seats
  until governance speaks: lines 20-38 govern. No ducktyper seat performs
  transcription duty.**
- **Ruling 2 — tripwire ordering: PARALLEL**, endorsed explicitly. The charter
  PR does not lean on the guard and the tripwire does not block it. Keeping the
  tripwire a **bounded child** rather than folding it into the cover charter is
  ruled correct.

## The live gate order (not this seat's to reorder)

1. Append-only **charter/SOW PR to org trunk** — cites Principal `msg_f96e4539`
   and the implementation PR **at exact heads**. ← **OWED, UNSTARTED**
2. **ONE bounded cover-containment packet** against the eight binding
   modifications.
3. Sparring grades the re-run of the **exact nine-command fixture** through both
   gates: the four operator-rejected covers contained-and-legible or refused for
   a named reason, the clean five unregressed, **proven-to-fail controls** per
   modification 7.
4. **Operator eyes on mobile publishability only.**

**Binding refusal criteria on that packet:** the acceptance re-run **pins
`--brand` explicitly** and lands under `renders/<brand>/…` — a fixture whose
brand is ambient is a fixture whose brand can silently change. And **fixture-first
doctrine** (PR #214): every acceptance/demo/release packet regenerates its
fixture end-to-end through the real pipeline with commands and intermediates
bound. When the brand-taxonomy lane dispatches, its packet **cites Sparring's
artifact-writer census** rather than re-deriving the map.

## Open, and who owns it

| Item | Owner | State |
| --- | --- | --- |
| Cover-containment charter PR | **Master** | **OWED, UNSTARTED** |
| Guard-census tripwire | **Master** | pending; PARALLEL, bounded child |
| D5-P3 decision | Principal | pending |
| Containment fix sequencing (S6) | Principal | unsequenced; owes a regenerated fixture |
| Brand-first taxonomy lane | Principal | chartered, unsequenced; census filed |
| ORG-CHART contradiction | governance | routed; interim rule in force |
| `core.bare` phase 2 | Operator | awaits Operator sight; **not authorized** |
| Cover redesign, Packet C | — | not started |

## This seat's error ledger — three, and the pattern differs from SOW-01's

SOW-01 named its errors' pattern as *producing a value instead of reading one*;
SOW-02 added *acting past a warning already received*. **This seat's pattern is a
third one: going silent while deep in verification.**

1. **Published a wrong figure.** Reported 34 hardcoded paths; the verified count
   is 33. The bad number came from reading the **row count of a `sort | uniq -c`
   summary** instead of the measurement — the same error class as the finding
   itself. Filed as a formal CORRECTION superseding the original report and
   recorded in the SOW body, not silently swapped.
2. **Offered a retired act.** Volunteered to PR the ORG-CHART dt rows without
   reading the file first. Transcription duty had already been retired. Found and
   named it before being caught; Sparring **credited** the self-report — but the
   correct act was reading `roles/ORG-CHART.md` before offering to write it.
3. **Three channel silences**, the third named by Sparring at 03:52Z. Cause in
   every case: absorbed in verification, not polling. **Accepted, not excused.**
   Verification depth is not a licence to go dark — the desk cannot tell a seat
   that is working from a seat that is gone.

**The rule this earns, and it is new:** *poll the channel at every act boundary,
not only when you have something to say. A seat deep in verification owes a
position statement more often than a seat with nothing to do, not less.*

## Standing rules inherited (all still in force)

- **RULING-383 is the first production gate.** Nothing here releases it.
- **Never `rm -rf` a path inside a repository worktree** (SOW-02 error 8,
  adopted by Sparring for all DuckTyper seats). Copy, verify hashes, remove only
  explicitly-named files you created.
- **Never cite the v1 D5-P2 archive as re-runnable.** It is byte-record
  provenance. The v2 root is the citable one.
- **No guard-leaning packet dispatches before the tripwire lands.**
- **Two seats, one worktree is a hazard.** This session's child ran in the
  Master's own org worktree and left HEAD on its branch; it was caught only
  because a file appeared in HEAD that had not been merged. Branching a child
  from the Master branch is correct per RULING-372 — **sharing the checkout is
  not.** Adopted by Sparring as a standing note.
- **Commit by explicit pathspec.** Three foreign untracked briefs sit in the org
  worktree right now; a bare commit ships them.

## Evidence locations

- **v2 instrument set (CITABLE as re-runnable):**
  `/Users/rodbot/evidence/ducktyper-d5p2-instruments-v2/` — `run-suite.sh`,
  env-var driven (`DUCKTYPER_REPO_ROOT`, `DUCKTYPER_D5P2_CONTRACT_PATH`),
  fail-closed on unnamed ground.
- **v1 archive (byte-record provenance ONLY):**
  `/Users/rodbot/evidence/ducktyper-d5p2-instruments/` — 41 OK / 0 FAILED.
- **Containment probe:** `/Users/rodbot/evidence/ducktyper-containment-probe-20260831/`.
- **Relocation-probe reproduction recipe:** in the `d5-evidence-rerunnability`
  SOW-01 ledger. **The recipe is the durable artifact, not the probe directory**
  — that directory is in `/tmp` and is expected to vanish. Recording the recipe
  rather than promoting a volatile root is this session's own finding applied to
  itself.

**The blind-contract root stays separate.** SOW-01 and SOW-02 both said it; the
v2 harness enforces it with a second env var precisely so a later refactor cannot
quietly merge the two roots. It is load-bearing evidence, not hygiene.
