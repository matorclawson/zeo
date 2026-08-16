---
sow: acting
project: ducktyper
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: "1"
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 6d7535a
last_head_work_repo: 6d7535a
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'world breathes' projects/ducktyper/sow/acting/Charter-ACTING-tier0-and-world-breathes.md projects/ducktyper/sow/acting/ACTING-SOW-01-charter-character-life.md -> hit in the charter (line 21/36), zero hits in SOW-01"
---
# RECON - acting stream chain archaeology (RULING-241)

**Scope note (variant):** this stream is already board-visible (`zeo --locate acting` shows
`latest ACTING-SOW-01-charter-character-life.md, n:1 rev:a status:HELD`; `YOUR NEXT n: 2
supersedes: 1`). This is a RECON-ONLY filing per the operating Master's variant instruction -
no stub, status unchanged (still HELD - this recon does not alter it).

## 0. Corpus and true birth order

2 files, both read to EOF. Filenames and the restructure commit LIE about order (both files
show `9ea53bc` as their most recent common mover); true birth was recovered with
`git log --follow --diff-filter=A`:

1. `Charter-ACTING-tier0-and-world-breathes.md` - born `2f25300` (2026-07-18), landed by
   RULING-022 directive 3 alongside `Charter-CHAR-ASSETS-three-spike-ladder.md` and
   `RULING-022-character-asset-program-decomposition.md` in the same commit.
2. `ACTING-SOW-01-charter-character-life.md` - born `36e85ed` (2026-07-24), "file the three
   standing engine charters" commit.
3. `bce3c0d` (2026-07-24) - mechanical only: unquoted `n: "01"` -> `n: 1` on SOW-01. No
   content change.
4. `9ea53bc` (2026-08-02) - repo restructure (`projects/` move). No content change to either
   file.
5. `a470c57` (2026-08-09) - added `done_when: "make verify -> pass"` and `restaufwand: 0` to
   the **Charter only**; SOW-01 was NOT touched by this commit
   (`git show a470c57 -- projects/ducktyper/sow/acting/` shows one file in the diff).

`zeo --inbox acting`: 2 documents, 0 open / 0 answered-by-ruling / 0 resolved / 0
by-supersession - nothing in this chain is currently awaiting a ruling.
`learnings/acting/`: absent (zeo reports "absent - create on first paid lesson").

## 3a. DoD as first stated vs. what the last rev claims

**Charter (`Charter-ACTING-...md:26-41`), first-stated DoD, two increments, "internally
sequenced (ONE table, no parallel edits)":**
1. TIER 0 (catalog 1-10): anticipation-overshoot-settle, squash-stretch, per-character
   physics personalities, seeded line-boil, the motion-verb library (FLINCH LEAN-IN DROOP
   PERK DOUBLE-TAKE RECOIL BOUNCE-CELEBRATE), blocking-as-acting, shadow acting, smears,
   flip-at-apex, filter acting (ceilings <=10%) (`Charter...md:27-35`).
2. WORLD BREATHES (R-A5): one idle behavior per PROP_CLASS - ANCHORED rooted sway, SUSPENDED
   drift+bob, ORBITAL rotate+pulse, plus latent freebies, amplitude lint caps, OPT-IN per
   scene (`Charter...md:36-41`).
Plus a binding RIDER (R-A4): runtime tween/animation libraries BANNED from render packages,
with a dependency-check lint to be built into the gate (`Charter...md:42-44`), and a named
verification method: RULING-009 frames-across-time, 5-frame easing inspection
(`Charter...md:45-46`).

**Last rev (`ACTING-SOW-01...md`), what it claims the DoD is now** (section D, line 52-57,
header literally "THE DoD (Tier-0 only)"): "One acting verb, end to end: engine primitive
with its parameter slots, constants supplied by the descriptor, invoked from a real episode
moment, rendered in a fixture, and judged by the operator against the same beat without it.
Plus: the verb's constants swappable to a second personality WITHOUT an engine change...
`make verify-full` green twice at full depth. No self-grading of the perceptual half, ever."
Status is `HELD`, `held_on` (line 12): "the operator's spawn word... nothing built."

So the last rev's DoD is a single end-to-end verb demo plus a personality-swap placeholder
test - materially narrower than the charter's "two increments, ONE table" framing, and the
header itself scopes to "(Tier-0 only)", silently excluding the WORLD BREATHES increment
that was co-equal item 2 in the charter's own DoD. See 3b for what specifically dropped and
whether that's a real drop or a cite-not-restate deferral.

## 3b. Dropped ideas (raised in one rev, absent from every later rev)

Grepped every distinctive phrase from the charter against `ACTING-SOW-01...md` in full; all
below returned **zero hits** in SOW-01 (commands run, all showed `(absent)`):

- `WORLD BREATHES` / `world breathes` / `PROP_CLASS` / `ANCHORED` / `SUSPENDED` / `ORBITAL`
  - last appears `Charter...md:36-37`; entirely absent from SOW-01. The charter's own R-A5
    increment (idle-behavior system) has no mention anywhere in the next/only later rev, not
    even by citation - contrast with Tier-0, which SOW-01 explicitly cites-not-restates (see
    below). No reason given in either file for the drop.
- The Tier-0 catalog's specific content - `motion-verb library`, `FLINCH`, `DOUBLE-TAKE`,
  `blocking-as-acting`, `shadow acting`, `smears`, `flip-at-apex`, `filter acting`,
  `line-boil`, `squash-stretch`, `anticipation-overshoot`
  - last appears `Charter...md:27-31`; absent from SOW-01's body. BUT SOW-01's own boot
    message (line 65-66) explicitly defers to the source instead of restating it: "Read to
    EOF: this charter, `RULING-022` (your Tier-0 ladder - it governs and this charter does
    not restate it)". This is a stated cite-don't-restate move, not a silent drop - flagged
    for completeness, not as an unexplained loss.
- `RULING-009` / `frames-across-time` (the named verification method, 5-frame easing
  inspection) - last appears `Charter...md:45`; zero hits in SOW-01, and SOW-01 names no
  verification method for its own DoD's rendered-fixture claim beyond "the operator" judging
  it and `make verify-full` twice. Not cited, not superseded, not explained.
- `dependency-check lint` / "runtime tween/animation libraries are BANNED" (the R-A4 RIDER)
  - last appears `Charter...md:42-44`; zero hits in SOW-01. The binding lint the charter
    says must be "built into the gate while you are in those packages" has no carry-forward
    mention at all.

**Citation-integrity finding (not a drop, a broken pointer):** SOW-01's own boot message
says (line 71) "(4) Then Tier-0 per charter s D." The charter (`Charter-ACTING-...md`) has
NO lettered sections at all - `grep -n '^##' Charter-ACTING-tier0-and-world-breathes.md`
returns only "DoD, two increments...", "RIDER...", "Verification...", "Sequencing..." none
lettered. SOW-01 itself has lettered sections A-F (its own body), so "charter s D" appears to
mean SOW-01's own section D, not a section of the charter it cites - the citation as written
does not resolve against the charter.

## 3c. Claims asserted without a check

None found. The chain never claims SHIPPED or done-without-proof: SOW-01 section F states
plainly "Nothing built," status is `HELD`. The one ledger claim in SOW-01
(`the-slots-never-the-constants-is-the-load-bearing-clause...`, `ACTING-SOW-01...md:23-26`)
is `state: FINDING` (not SHIPPED) and carries a check naming the exact falsifiable
documents/sections (Directive 4 Ring 1, RULING-053 s1, RULING-062 s1) - verified below in
3e/self-check, all three resolve.

## 3d. Open questions answered in prose

None. `grep -n '?' Charter-ACTING-tier0-and-world-breathes.md ACTING-SOW-01-charter-
character-life.md` returns zero matches in both files - no question is posed in this chain,
so none is answered-in-prose either.

## 3e. Blocked / held / deferred, and ruling status

SOW-01 is `status: HELD`. `held_on` (line 12): "the operator's spawn word. Chartered at
RULING-022 (Tier-0 acting) and refreshed here into bytes with the Directive-4 parameter-slot
boundary and the boot message; nothing built." This is a **sequencing hold** (HELD, per
CLAUDE.md §5 distinction from BLOCKED) - waiting on the operator's decision to spawn the
stream, not on an external obstruction or an outstanding ruling. Section F (line 80-83)
states the stream is additionally sequenced after `char-assets`: "Sequenced after char-assets
because a verb needs a puppet to animate." (char-assets' own chain is out of this recon's
scope - a different stream's dir.)

`zeo --inbox acting` confirms: 0 open, 0 answered-by-ruling, 0 resolved, 0 by-supersession -
nothing in this chain is currently asking for or awaiting a ruling. The four rulings the
chain cites (RULING-022, RULING-053, RULING-062, Directive 4) are all cited as already-landed
ground the charter/SOW build on, not as open asks.

## Self-check: every citation re-grepped

- `Charter-ACTING-tier0-and-world-breathes.md:36-37` "WORLD BREATHES... PROP_CLASS...
  ANCHORED... SUSPENDED... ORBITAL" -> hit, confirmed present.
- `ACTING-SOW-01-charter-character-life.md` grepped for the same five terms -> zero hits,
  confirmed absent.
- `projects/ducktyper/ruling/Sparring-to-Master-Directive-4-Engine-Brand-Repo-Split.md:24`
  "PARAMETER SLOTS (the slots, never the constants)" -> hit (em-dash section header at line
  20 is "RING 1"), confirms SOW-01's ledger check; note SOW-01 renders it in caps as a quote
  ("THE SLOTS, NEVER THE CONSTANTS") while the source has it lowercase in parens - same
  substance, different typography, not a misquote of content.
- `projects/ducktyper/ruling/RULING-053-engine-split-phase-0.md` and
  `projects/ducktyper/ruling/RULING-062-moat-restatement-and-three-entity-separation.md`
  both exist and both resolve (`## 1 - THE ACK...` and `## 1 - WHAT IS OPENED,
  DELIBERATELY` respectively) - the ledger's falsifiability pointer is checkable.
- `projects/ducktyper/ruling/RULING-022-character-asset-program-decomposition.md` exists
  (found via `find`), confirming the charter's origin ruling is on disk.
- `zeo --locate acting` and `zeo --inbox acting` outputs quoted above are live tool output
  from this session, re-runnable.
