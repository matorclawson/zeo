---
sow: music-sidecar
project: ducktyper
rev: 2
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 1
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 6d7535a
last_head_work_repo: 6d7535a
issue_first: true
cites: [RULING-082, RULING-096, RULING-105, RULING-107, RULING-208]
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n '95 tracks exist' projects/ducktyper/sow/music-sidecar/MUSIC-SIDECAR-SOW-1-charter.md → hit (line 36)"
---

# RECON — music-sidecar chain archaeology (RULING-241)

> Read-only archaeology per the operator's variant instruction: this stream shows on the board as
> `DESIGN` (a WORKING status) — this filing does NOT change that status, does NOT close the stream,
> and does NOT imply the chain is finished. It records what the one file on disk contains and what
> has (and has not) happened since.

## 0 — ORIENT

The chain is **1 file**: `MUSIC-SIDECAR-SOW-1-charter.md`. Birth order (`git log --diff-filter=A`):
single add, commit `85ad5be`, dated 2026-08-07 ("open the music sidecar stream with its charter so
RULING-107 binds something that exists"). Note the file's own frontmatter says `created: 2026-08-03`
/ `updated: 2026-08-03` — 4 days earlier than the commit that actually landed it; this is a minor
authoring-vs-landing date gap, not a contradiction (drafted 08-03, committed 08-07).

`zeo --inbox music-sidecar`: 1 document, all readable, **0 open / 0 answered-by-ruling / 0 resolved /
0 by-supersession** — no ruling-requests have ever been filed from this stream. `learnings/music-sidecar/`
does not exist — no diary. As of this recon (2026-08-16), **no second SOW has been filed by the
executing stream** — 9 days of apparent inactivity on the chain since the charter landed, while the
board still carries the WORKING status `DESIGN` (`zeo --board | grep music-sidecar` →
`ducktyper music-sidecar 1 DESIGN 2026-08-03`).

`work_worktree: TBD-AT-PROVISION` and `branch: TBD-AT-PROVISION` in SOW-1's frontmatter (lines 15-16)
are still the only values on record — the charter's own §7 (lines 80-87) states "No worktree yet"
and directs the executing Claude to Boot Block 1 first. Nothing in the chain shows that boot
happening. **The chain as it stands is an assignment, not yet a build.**

## 3a — THE DoD, FIRST STATED, AND WHAT THE LAST (ONLY) REV CLAIMS

DoD as first stated, `MUSIC-SIDECAR-SOW-1-charter.md:59-66` (§4), four items:
1. `:60-61` — `make music-sidecar` + `make music-sidecar-check`, beside the sfx targets, NOT in `make verify`.
2. `:62` — generated artifact COMMITTED (fresh clone with no vault still builds).
3. `:63` — attribution (`artist`, `credit`, `packId`) preserved, not re-derived.
4. `:64-66` — THE PERCEPTUAL HALF: one selection by query alone on a no-mood track, rendered and
   judged by the operator's ear, `check: "none — operator ear verdict"`.

What the last (only) rev claims: the ledger (`:22-26`) carries exactly **one** claim,
`THE-CHARTER-OPENS-WITH-THE-GAP-ALREADY-MEASURED-95-TRACKS-ON-DISK-AND-6-REACHABLE`, state
`FINDING`, `commit: ducktyper@61bcffff`, check citing a `find`/vault read plus
`manifest-pending.json` and `BGM_LIBRARY` (`packages/voice/src/registries/index.ts:44`). That
claim is a **pre-work measurement of the gap** (95 files on disk, 6 reachable, 71 pending,
15 synthesized), not a claim against any of the four DoD items. **Zero of the four DoD items
carry any ledger claim of progress or completion** — `status: DESIGN` (`:10`) is consistent with
that: the chain has not yet claimed to have built anything.

## 3b — IDEAS RAISED THEN DROPPED

**None within this chain** — there is only one file, so there is no later rev to drop anything
from. Confirmed by the birth-order read in §0: one add commit, no subsequent commits touching this
stream's dir (`git log --format='%h %ad %s' -- projects/ducktyper/sow/music-sidecar/` → single line).

The charter itself *narrates* a dropped idea, but it belongs to a different stream's history, cited
as precedent rather than raised-and-dropped here: SFX-VAULT built a fourth flag
(`audible_in_isolation`'s successor), measured it at 88% spill, and dropped it rather than tuning it
(`MUSIC-SIDECAR-SOW-1-charter.md:44-46`; `RULING-107:54-58`, "SFX-VAULT built that flag, measured it
at 88% spill (128 of 590 fired, 113 non-footstep), and DROPPED it rather than tuning"). This is cited
to justify a decision the charter makes **on day one** (mood stays optional/human-only,
`RULING-107:51-52`), not an idea this chain raised and later abandoned.

## 3c — CLAIMS ASSERTED WITHOUT A CHECK

`MUSIC-SIDECAR-SOW-1-charter.md:84-87` (§7, "Trunk state, measured 2026-08-03"): asserts
"typecheck 0 · `@sa/core` lint 0 · one pre-existing foreign test red (`facing.test.ts >
resolveFacing`, identical at `9a064d04`, `ecc01e31` and `61bcffff`)" as the state a fresh worktree
should expect — but the same paragraph admits **`make verify` could not be run to completion in the
relay environment (three interrupts at three stages); the stages run individually.** This is a
self-caveated claim (the SOW names its own gap rather than hiding it), but it remains a "trunk is
clean modulo one known red" assertion with no single full-gate run behind it — flagged here per §6
so a fresh Claude re-verifies trunk state rather than trusting the 2026-08-03 snapshot, which is now
13 days stale relative to this recon.

The ledger's sole claim (`:23-26`) does carry a runnable check (a `find`/vault read plus file reads)
— it does not qualify as unchecked; it is listed here only for completeness, not as a finding.

## 3d — OPEN QUESTIONS ANSWERED IN PROSE

**None found.** `grep -n "?" MUSIC-SIDECAR-SOW-1-charter.md` → no hits; the file contains no
question-marked sentences. The one candidate — whether a vault track feeds `BGM_LIBRARY` or replaces
it, since a vault track is one file but a `BgmBundle` may carry three stems — is raised at
`MUSIC-SIDECAR-SOW-1-charter.md:55-57` ("That seam decides whether the sidecar FEEDS `BGM_LIBRARY`
or REPLACES it") and again in `RULING-107:92-94` (§7.3) — and in both places it is explicitly left
**unanswered**, assigned to the implementing stream's own recon-before-build step. It has not been
answered in prose anywhere in this chain.

## 3e — BLOCKED / HELD / DEFERRED, AND WHETHER A RULING LANDED

- `MUSIC-SIDECAR-SOW-1-charter.md:68-72` (§5, "WHAT IS NOT YOURS"): explicitly out-of-scope /
  deferred — the licence-compliance workflow for acquisition, retiring the 15 synthesized
  `audio/bgm/*` tracks, and extending the mood vocabulary at `packages/music/src/types.ts:5`
  ("do not extend it"). This is not an open question awaiting a ruling — `RULING-107` already
  ruled on mood's shrunk role (`RULING-107:51-52,54-65`) and explicitly lists the licence workflow
  and the 15-track retirement as things it "does not decide" (`RULING-107:99-102`, §8) — i.e.
  deliberately unscoped, not blocked.
- `MUSIC-SIDECAR-SOW-1-charter.md:89`: **"Channel audit owed at your closeout."** No closeout has
  been filed (this chain has only the charter); this obligation remains outstanding as of this
  recon.
- `MUSIC-SIDECAR-SOW-1-charter.md:81-83` (§7, provisioning): "No worktree yet... Cut from trunk at
  `61bcffff`." No later file in the chain shows Boot Block 1 having run, a worktree being
  provisioned, or `branch`/`work_worktree` being resolved from their `TBD-AT-PROVISION` placeholders
  (`:15-16`). Whether this reflects the stream being genuinely un-started, or work happening outside
  the SOW chain (a §CHANNEL-DISCIPLINE violation if so), is not determinable from the chain alone —
  recorded here, not diagnosed.
- The charter's own governing ruling, `RULING-107`, **has landed** (`status: ACTIVE`, confirmed by
  direct read of `projects/ducktyper/ruling/RULING-107-the-music-sidecar.md:1-16`) — the charter is
  not itself blocked on anything; RULING-105 §5 (`projects/ducktyper/ruling/RULING-105-option-A-shipped-with-C-s-guard.md:71`,
  cited at `MUSIC-SIDECAR-SOW-1-charter.md:75-78`) and RULING-096 §3b
  (`projects/ducktyper/ruling/RULING-096-the-sidecar-is-measured-not-authored.md:64-72`, cited at
  `:39-46`) both independently checked out as accurate citations on read.

## CITATION SELF-CHECK (re-greps, this session)

- `grep -n "95 tracks exist" projects/ducktyper/sow/music-sidecar/MUSIC-SIDECAR-SOW-1-charter.md` → hit, line 36.
- `grep -n "Channel audit owed" projects/ducktyper/sow/music-sidecar/MUSIC-SIDECAR-SOW-1-charter.md` → hit, line 89.
- `grep -n "3b" projects/ducktyper/ruling/RULING-096-the-sidecar-is-measured-not-authored.md` → hit, line 64 ("### 3b — THE HARD RULE...").
- `grep -n "SIDE-ASK 3: THE MUSIC-BED CURSOR"  projects/ducktyper/ruling/RULING-105-option-A-shipped-with-C-s-guard.md` → hit, line 71.
- `grep -n "FEEDS \`BGM_LIBRARY\` or REPLACES"  projects/ducktyper/ruling/RULING-107-the-music-sidecar.md` → hit, line 94.
- `git log --diff-filter=A --format='%h %ad %s' --date=short -- projects/ducktyper/sow/music-sidecar/MUSIC-SIDECAR-SOW-1-charter.md` → `85ad5be 2026-08-07 open the music sidecar stream with its charter so RULING-107 binds something that exists` — sole result, confirms N=1.

— filed by `music-sidecar-archaeology` (chain-archaeology program, RULING-241), 2026-08-16. RECON
only: this filing makes NO status change to the stream. The board's `DESIGN` status stands.
