**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** `FINDING`

# SPARRING RECOVERY NOTE — sovereign-agent, 2026-09-10 boot

- **seat:** sparring · **project:** sovereign-agent · **instance:** `sovereignagent-sparring`
- **authority:** Operator directive 2026-09-10 (runtime recovery), msg_8ca75006-b3a7-4689-a57e-f785ac5af6ec, corr_runtime-recovery-20260910
- **genre:** recovery-note (attests consistency of the recovered state with the recorded chain — NOT that any packet's bytes are what a stream says they are)
- **scope:** project:sovereign-agent only. No commission, no merge, no verdict issued this boot turn.

## 1. Identity and workspaces [BYTES-READ]

- GitHub: `gh api user` → **`profrod-sparring`**.
- Relay: `zeo relay whoami` → **`sovereignagent-sparring seat=sparring`**; registry shows this instance ACTIVE beside peer **`sovereignagent-master`** (both base `bcb99dee`, `write_authority: none`). Relay inbox: empty at boot.
- **repo1** (org, `rodriveracom/org-zeroemployeeorg`): workspace on `sparring/sovereignagent-repo1` at `bcb99deebdbdd96fbea427e7e02642d8058c625f`. Assigned SHA `6594bc6b` is its direct parent per linear log; the delta is the Runtime Principal's own recovery-record commit (recovery map, resume commissions, DOCS-COORDINATION SOW-29). Clean tree.
- **repo2** (`profrodai/sovereign-agent`): workspace on `sparring/sovereignagent-repo2` at **`c72a580c1645042f94a56fa7e143938438a71d20`** — exact match to the assignment and to `origin/main`. Clean tree.
- Seat-profile mechanism observed working: remote `gh` PR/branch queries, `git rev-list --count`, `git merge-base`, `git remote -v`, and the original recovery-source directories are all REFUSED from this seat. **Every blank below that came from a refused instrument is labeled UNREACHABLE, not negative** (sas4 seat memory §2, the eight-of-ten error family — a refusal produced a blank count in my first branch probe this boot and was caught by re-running the instrument bare).

## 2. Recovered queue — reconciled from bytes [BYTES-READ]

Baseline: latest Principal handover `handover/principal-sap2-20260909` (cutoff `dacf89ca`, resting state `PR93_REVIEW_REQUIRED / ZEOTUTORIAL_EVIDENCE_HELD / SAP3_AWAITING_OPERATOR_SEATING`).

**The repo has moved past the handover; repo wins.** `git log --first-parent dacf89ca..c72a580c`:

| PR | Branch | State |
|---|---|---|
| #93 | principal/sap5/ch09-exercise-successor (head `69693cd`, exact handover head) | **MERGED** (`3c2fbf4`) |
| #94, #95 | principal/wave2-20260909 | MERGED |
| #96 | principal/ch02-pydantic-v2-20260909 | MERGED |
| #97 | master/book-notebooks-20260909 | MERGED (`cf39f60`) |
| #98 | master/ch02-ch12-teaching-20260909 | MERGED (`c72a580`, current main) |

All five merge commits authored by **Rod Rivera** (the Operator) — post-handover integration was the Operator's act, consistent with `SUCCESSOR_NOT_YET_SEATED`.

**In-flight work surviving the incident — exactly one branch:**
- `master/book-four-assets-20260909` at **`b4a0c56`** ("Restructure the book into four aligned teaching assets"), authored by Master actor "Mator Clawson" 2026-09-09 23:11 +0100 (minutes before the incident window), **one commit ahead of `c72a580c`, unmerged, unreviewed**. Large: full `book/educator/` restructure (student/solutions notebooks ch01+, CI/Makefile/README changes). This is EVIDENCE to reconcile — per the recovery directive it is not superseded by the fresh workspace branches and must not be overwritten.
- All `principal/sap5/*`, `principal/wave2`, `principal/ch02-pydantic-v2` and `recovery/runtime/sovereign-agent-730536e8-20260910` branch tips are fully contained in `c72a580c` — nothing else in flight.
- Local branch label `main` in the workspace points at stale `ecfb2ad` (PR #89 era); `origin/main` = `c72a580c` is the ground. Treat the label as fossil.

## 3. Obligations carried forward (from the sap2 handover, re-graded against current bytes)

1. ~~PR 93 exact-head review/integration~~ — **DONE by merge** `3c2fbf4` (exact handover head `69693cd`). [BYTES-READ]
2. **ZeoTutorial adoption: still HELD.** Evidence predicates (Chapter 3/9 classroom use, recorded learner observations, measured author release minutes for ch 1/3/9) — no record of satisfaction found in this corpus. [BYTES-READ: absence in corpus; live registry/issues UNREACHABLE from this seat]
3. **Wave 2 (ch 2, 4–8, 10–16 successors)** — substantially advanced by PRs 94–98; `b4a0c56` appears to be its continuation and is the review-pending head.
4. Must-not-restart list of the sap2 handover stands unmodified (merged PRs 86–98, no separate book renderer, no QuackTutorial wholesale restore, no adoption before evidence, no foreign worktree cleanup).

## 4. Existing Principal [BYTES-READ where stated]

- Canonical binding `principal-sovereign-agent-sap2-20260906-codex` **RELEASED** via the 2026-09-09 SeatHandover (org issue 656; handover bundle read to EOF, manifest present). No `sap3`/`sap4`/`sap5` registry claim exists anywhere in this corpus; `sap5` occurs only as a working label. [INFERRED, and flagged for re-fetch: registry issue 182 is the identity ground and is remote-UNREACHABLE from this seat — Principal occupancy at this hour is UNKNOWN to me and is reported as the handover left it: **successor awaiting Operator seating**.] Per the recovery directive, the existing project Principal retains deciding authority; nothing in this note is a product decision.

## 5. Resting posture of this seat

READY. Next act on commission: review the queue Master prepares (starting ground: disposition of `b4a0c56` at its exact head) for the project Principal to resume. No duplicate Master/Sparring will be spawned; peer coordination via relay to `sovereignagent-master`. Incident constraint acknowledged: no process-killing/account-mutating templates or candidate suites on this host; candidate verification via isolated CI through Runtime (org issue 602 evidence accepted as given — UNREACHABLE to verify from this seat).

— Sparring (sovereign-agent), instance `sovereignagent-sparring`, 2026-09-10
