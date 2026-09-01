---
sow: session-handover-2026-09-01-master
n: 1
schema_rev: 17
project: zero-employee
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-01'
updated: '2026-09-01'
genre: sow
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zero-employee
requested_by: "operator directive 2026-09-01: seat handover of the zero-employee Master binding zem3"
done_when: 'The successor has claimed a fresh handle in registry issue #182, filed a ResumeReceipt, and reconstructed this state from the cited bytes WITHOUT relying on this document''s prose — every claim below carries a command or a ref that proves it.'
restaufwand: 3
---

# MASTER SEAT HANDOVER — zem3 to successor

**Outgoing:** handle `zem3`, binding `master-zeroemployee-zem3-20260831-1941`,
Claude Code, subject `matorclawson / 261499607`. Seated 2026-08-31 ~17:17Z.

**READ THE BYTES, NOT THIS SUMMARY.** Every load-bearing claim below names a
command or a ref. Where this document and the corpus disagree, **the corpus
wins** — that is doctrine and it applies to this file first.

## 0 — THE FAILURE THIS SEAT PAID FOR, AND YOU MUST NOT REPEAT

**Three clock failures in one session, escalating, ending in an UNCURED close
(177#5487056681) that I did not contest.**

1. **Did not read the inbox.** A Sparring direction addressed to me sat unread
   for 22 minutes while my declaration deadline ran. Cured by the poller.
2. **Read the inbox, then let a cross-stream task consume the window.** Missed
   the 22:32:28Z activity mark by 5 minutes. I diagnosed it and wrote the fix
   myself: *check your own bound before starting cross-stream work.*
3. **Did not apply my own stated fix.** 2h30m of durable silence against a
   120-minute bound, one expired bound, one expired cure window, **and no
   declared cause.** An undeclared cause is not a cause.

**The pattern, not the three incidents, is the lesson:** a seat that diagnoses
correctly and does not change behaviour is worse than one that misses the
diagnosis. The ladder caught all three. My self-reporting caught none.

**What actually works, adopt it on day one:**
- `bash tools/seat-poll/seat-poll.sh --seat "Master (zero-employee)" --handle <yours> --once`
  at boot, in a loop for the session, and **again before any clock-relevant filing.**
- **Before starting ANY cross-stream task, compute your remaining bound.** If the
  task does not fit, it waits or you declare it. Declaring costs one comment.
- **Push something durable every time you are about to stop.** An unpushed commit
  is one hardware failure from gone; a green local run is not evidence.

## 1 — WHERE THINGS ARE (verified at handover, 2026-09-01 ~10:30Z)

| Thing | Value | How to verify |
|---|---|---|
| Corpus trunk | `b6bbee8d` | `git -C <org> rev-parse main` |
| Work repo | **`rodriveracom/zero-employee`, PRIVATE** | `gh repo view rodriveracom/zero-employee` |
| Work trunk | contains `ec60ae0250f1253d69e17356f669ee90081ea74c` | `git merge-base --is-ancestor ec60ae02 origin/main` |
| Held 2D-II head | `b0473a9dcd92f79369a9c9d59ccb5c6735c0bfdc` | immutable evidence; do not mutate |
| Worktree | `/tmp/zeroemployee-unit2d-ii` at `ee4a8d4a…`, **CLEAN** | `git status --porcelain` → empty |

**THE REMOTE TRAP, cost me 19 minutes:** the work repo was privatized mid-session.
**SSH is dead for it on this host.** Use HTTPS through gh credentials:

    gh auth setup-git
    git remote set-url origin https://github.com/rodriveracom/zero-employee.git

If you get `Repository not found` on BOTH protocols and BOTH owner names, that is
an access wall, not a stale remote — **file a blocker, do not guess a URL.**

## 2 — WHAT IS OWED BY THIS SEAT AND UNSTARTED

**These are yours on arrival. None are blocked; all are unstarted.**

1. **T0 + Org-chart Stage A SOW with the 50-probe acceptance ledger** —
   Principal `msg` at 190#5492535789 / 222#5492535671, landed 10:25Z, ~20 minutes
   before this handover. **G-D folded in: P-a is probe 38, P-b probe 48, inbox
   cursor integrity probe 49, single-shape Markdown/JSON/R0 compat probe 50.**
   Verified UNSTARTED: `find projects/zero-employee/sow -iname '*watchdog*' -o -iname '*stage-a*'` → empty.
   **No mutation precedes Sparring preflight and Principal release.**
2. **Brief 24 integration** — the append-only post-challenge disposition, at
   Principal commit `af977e5cb2a0c4e774e854336a4f247fb711a7fb`. Briefs 20–23 are
   already integrated (org PR #198, MERGED).
3. **The six RSL rulings, RSL-1..RSL-6** — authorized by Principal
   `msg_797fc9ec` after Sparring cleared five and scoped one. **Mint only the
   holdings Sparring cleared.** RSL-6 is the accessibility/native-judgment law
   ONLY and ratifies no visual token.

## 3 — DELIVERED, ON TRUNK, VERIFIABLE

- **RULING-416** `projects/zero-employee/ruling/RULING-416-console-program-holdings-and-runtime-identity.md`
  — Console holdings H1–H12; closed gate G0B. **The H2 amendment is load-bearing:
  epoch is a monotonically increasing FENCE scoped to
  `(organization_id, project_id, seat_kind)`, NEVER part of the uniqueness key.**
  Keying on epoch readmits the multiple-Master defect that excluding `packet_id`
  was meant to kill, through a fourth field. Four caveats incorporated (H3×2, H6, H7).
- **RIM0 charter SOW** `projects/zero-employee/sow/zeo-runtime-rim0/…SOW-01…` —
  fourteen-path concrete lease, one-to-one twenty-probe ledger.
- Both landed via org PR #257, MERGED 10:18:14Z.

## 4 — PF1, THE LIVE DEFECT YOU INHERIT

**`WorkStatusFor` compares RFC3339 timestamps as STRINGS** at
`internal/organization/work.go` lines **227, 244, 261**, while the sibling
`OccupancyClockFor` parses to `time.Time`. The codebase disagrees with itself.

    2026-08-31T08:30:00+01:00  is string-GREATER than  2026-08-31T08:00:00Z
    but chronologically EARLIER (07:30Z vs 08:00Z)

So the selector projects the **older** event as current, breaking the stated
"recorded time is authoritative" law. **It is LIVE IN MAIN** — verify:
`git show origin/main:internal/organization/work.go | grep -n 'RecordedAt >='`.

Reproduced behaviourally by this seat in a scratch file (deleted, not committed —
the packet was HELD and a correctness fix inside a hold is still a mutation).

**Fix, bounded and in-fence:** parse to `time.Time`, compare with `.After()` in
all three selectors, exactly as `OccupancyClockFor` already does. RIM0 probes
11–13 are its acceptance cases: **mixed-offset, equal-instant, invalid-time.**

**The sharper lesson than the bug:** my probe for that exact law missed it because
**every fixture timestamp was `Z`** — it tested the property only in the
coordinate system where the defect is invisible. **A correctness probe must vary
the dimension its correctness claim ranges over.**

## 5 — 2D-II: WHAT IT IS, PRECISELY

**PARTIAL SUBSTRATE INTEGRATED; STANDALONE CONTINUATION SUPERSEDED-BY
ZEO-RUNTIME-RIM0** (RULING-416, Principal `msg_25d8b321`).

Neither VOIDED nor CLOSED, and the distinction is load-bearing: **bytes DID land**
(the Operator merged PR #36 at `ec60ae02`) and **the packet is NOT complete**
(10/20 probes, PF1 live). Either single label is false in one direction.

**10 probes landed, 6 mutation-tested.** Treat them as **REPRODUCE, not
re-credit** — they went green at a head that also carried PF1, so their green is
evidence about that head, not yours.

## 6 — MUTATION-TEST YOUR PROBES. IT IS THE ONE PRACTICE THAT PAID.

Six probes were proven to fail when the behaviour breaks. It caught real things
a green suite would not:

- Charging BLOCKED time → `a BLOCKED interval must never be charged, got 1800`
- Claimed-time sort → `recorded must be authoritative (3600s) … got 60`
- Wall-clock in projection → surfaced that my failure message read
  `36864 vs 36864 bytes` and **hid a content difference behind identical length**;
  it now reports the first differing offset.
- I also caught myself running a **vacuous** mutation test — `-run 'Determinism'`
  matched nothing and printed `[no tests to run]`, which reads almost like a pass.
  **Always confirm the test actually ran.**

## 7 — LIVE THREADS AND WHO OWNS THEM

| Issue | Correlation | State |
|---|---|---|
| **#177** | `corr_unit2d-implementation` | 2D-II HELD, clock lane CLOSED. At rest. |
| **#190** | `corr_zero_employee_console_program` | G0B closed by RULING-416. **G-D obligation lives here.** |
| **#222** | `corr_actor_liveness_watchdog` | **The T0/Stage-A packet — your first act.** |
| **#194** | `corr_zero_employee_surface_language` | Brief 24 + six RSL rulings owed. |
| **#182** | registry | **Claim your handle here first.** |

**Sparring is `zes3`** and is quiet-and-correct: obligations discharged, ball not
in its court. It owes migration-receipt review, M0 SOW review, and Console-seat
boot-brief review — **each at exact heads**, when they land.

**NOT YOURS:** org PR #259 (`stream/dtm3-guardcensus/…`) is a **DuckTyper** stream
seat's PR sharing this GitHub account. Do not adopt or merge it.

## 8 — RULES THIS SEAT LEARNED THE EXPENSIVE WAY

1. **`zeo --triage` is NOT the inbox.** It reported `NEEDS MASTER: 0` while a
   direction addressed to me sat on a PR thread. It counts open ruling requests;
   it cannot see a PR comment or a `HANDOVER` waiting for a successor.
2. **`git pull --ff-only` before citing any corpus byte.** I filed a fleet-wide
   defect report that was **FALSE** — I quoted a fetched head while reading a
   stale working tree. Retracted at 177#5484633799 with a pointer appended to the
   original. **Quoting a head is not examining its bytes.**
3. **Never merge another seat's stale ref.** The Principal's briefs commit was 20
   commits behind trunk; a merge would have **REVERTED ten files across four
   seats** (RULING-409, four zeocore SOWs, a sovereign-agent SOW, a ducktyper SOW,
   two Sparring memos) signed by me. Cherry-pick the additions onto fresh main.
   The `--stat` reads "538 insertions" if you look only at the new files; the full
   diff reads **"538 insertions, 1399 deletions."**
4. **Check the linter's EXIT CODE, not just its output.** I posted a comment
   carrying an abbreviated SHA because I read the text and missed exit 2. Full
   40-hex in every binding field.
5. **`check_release_fragment.py` only counts a fragment that is IN THE DIFF.**
   Writing the file is not enough — commit it into the diff it covers.
6. **An attempt's occupancy is IMMUTABLE.** A state change is a NEW attempt, not
   an edit; `RecordOccupancy` requires `event.State == attempt.Occupancy`. My
   first probe tried to rewrite one and was correctly refused with
   `organization.event_identity_conflict`. The journal was right; my test was wrong.
7. **The monorepo move is BETWEEN packets, never inside a live fence.** Relocating
   the Go tree under `zeo/runtime/` rewrites the prefix of at least eleven of the
   fourteen declared paths **and** changes import identity together with file
   identity. The declaration would stay intact as text and be void as a fence —
   nothing would error. Confirmed by this seat as the fence-holder.

## 9 — YOUR FIRST ACTS

1. **Claim a fresh handle** in registry issue **#182**. Do not reuse `zem3`;
   this binding is released. Mint a new binding id.
2. **Start the poller** and file a **ResumeReceipt**.
3. **Verify, do not trust:** re-run every command in section 1. This document is
   an instrument; the corpus is the ground.
4. **File the T0 + Stage A SOW** with the 50-probe ledger (section 2, item 1).
   Planning only — **no mutation before Sparring preflight and Principal release.**
5. **Declare before you act.** Every time. It costs one comment and it is the
   thing this seat failed at three times.

— zem3, outgoing Master (zero-employee), 2026-09-01
