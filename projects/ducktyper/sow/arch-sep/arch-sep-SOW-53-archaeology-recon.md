---
sow: arch-sep
project: ducktyper
n: 53
rev: ac
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: ab
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_sow_repo: a59e501dddafe0050b631b2599f4196861ac88c4
last_head_work_repo: 65e5f31e1a65e7592a7cf8285d1a5a57347e1a33
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'RULING-046' projects/ducktyper/sow/arch-sep/arch-sep-SOW-48-closeout-ruling-046-received.md -> hit (5+ citations of a ruling number that does not exist in the ducktyper ruling corpus)"
---

# arch-sep — chain archaeology RECON (RULING-241)

**54 files, birth order established by `git log --diff-filter=A --follow` PER FILE** (a bare
dir-level `git log` returns only the 2026-08-02 bulk-restructure commit `9ea53bc` as a false
birth date for every file — verified and discarded as the trap the spawn brief named). True
range: first content `9afe567`/`8293445`/`f64189b` (2026-07-09) through last content
`fd09d88` (2026-07-23, `arch-sep-SOW-52`). The only commit after 2026-07-23 touching this dir
is `9ea53bc` (2026-08-02, pure path-rewrite, zero content diff — confirmed via `git show --stat`)
and its file-identity successor `38b100c` (2026-08-09, schema-migration touch elsewhere, does not
touch this dir). **The chain has been substantively idle since 2026-07-23 — 24 days as of this
recon (2026-08-16).**

This is not one stream — it is three, sequentially, sharing a directory: (1) **ARCH-SEP proper**
(3 files, 2026-07-09), a scope-only recon that shipped its one deliverable same-day; (2)
**SEAM-2** (41 files, 2026-07-09→07-16), the execution/verdict-repair stream that did the actual
brand-token conversion; (3) **ARCH-SEP-7** (8 numbered `arch-sep-SOW-*` files, 2026-07-21→07-23),
a resumed session that found SEAM-2's build work stale-orders, pivoted to a read-only "brand-seam
auditor" role, and ended the chain in a parked, standing-by state. All 54 files are genuine SOWs
(work-state bodies, RULING-098 genre test) — no stub is filed per this program's tier-2 branch
(this stream is already board-visible).

## 3a. DoD — first stated vs. last-rev claim

**First stated** (`ARCH-SEP-Charter-Rev1.md:112-121`): produce `ARCH-SEP-Decision-Doc-Rev1.md` —
current-state map, a mount-boundary verdict, topology tradeoffs A/B/C(/D), a non-git
content-surface recommendation, and a phased plan. Explicitly: **"No code, no merge, no repo
mutation."** This narrow DoD was met same-day by `ARCH-SEP-Decision-Doc-Rev2.md` (2026-07-09,
`status: ACTIVE`, self-declared complete and standalone at line 13-14).

The moment that doc shipped, the chain silently absorbed a second, much larger, never-separately-
chartered DoD: SEAM-2's verdict-repair, first stated at `SEAM-2-Checkpoint-Handoff-Rev1.md:13-21`
— five conditions (acceptance-grep→0 across six engine packages, boundary-doc ledger complete,
every conversion render-verified both brands, `BRAND-SEAM.md` corrected, physical git-split
chartered against it).

**Last rev's claim** (`arch-sep-SOW-52-closeout-ruling-058-a4-received.md`, rev-ab, `status:
CLOSEOUT`, 2026-07-23): "State: read-only standby, chain resting… FRESHEN discharged… The
replay: stays at its staffed sitting… not arch-sep's to self-trigger… The auditor grant
(RULING-038): read-only, unchanged, until R-G4." I.e., the last word is **not** a DoD claim at
all — it is a parked stream awaiting a revival event ("R-G4") the chain never records arriving.

**Byte state of the SEAM-2 DoD at the last rev that touched it** (`SEAM-2-Conversion2-Swaps-
Shipped-Rev1.md`, rev-q, 2026-07-15, `status: SHIPPED`): 2 of 6 engine packages converted
(comic-slides `2c788d5d`, comic-primitives `08bd3fd1`); render-remotion, office-hours-scenes,
image **never touched**; the alias-delete final phase **never reached**; the boundary doc's own
staleness was flagged and never refreshed (`SEAM-2-Comic-Adapter-Shipped-Rev1.md:83-86`); no
physical git-split was ever chartered. The DoD as inherited is **not met**, and the chain's last
seven revs (rev-u..rev-ab) never resume trying — they process an unrelated escalation ladder
(occupation → auditor role → repo-split seed → FRESHEN) that ends in the same parked state.

## 3b. Ideas raised, then dropped (grepped absent from every later rev; shown)

- **Layer 2 — the capability-manifest + designer-feedback linting system.** Ratified as a
  separate deliverable at `SEAM-2-Capability-Manifest-Architecture-Rev1.md:53-96` (R-capability-
  scope option (b), 2026-07-09) and last mentioned at `SEAM-2-layer1-shipped.md:94` (2026-07-11:
  "Layer 2 (capability manifest + designer-feedback linting) charters separately"). `grep -rn
  "Layer 2" projects/ducktyper/sow/arch-sep/*.md` returns zero hits in any of the 30 files born
  after `layer1-shipped.md` — it is never chartered, never resumed, never mentioned again. No
  ruling ever closes it.
- **`@sa/atmospherics` STOP-gate.** Named as a standing "no conversion past this without Master"
  fence from `SEAM-2-Rshare-Proven-Handoff-Rev1.md:59` (2026-07-09) through
  `SEAM-2-Conversion2-Onboarding-Rev1.md:81` (2026-07-12) — 17 hits across the chain, all
  identical in shape ("recon + candidate split-line to Master, NO conversion"). It is never
  reached: conversion stalled at 2/6 packages, and `render-remotion` (its likely home) was never
  touched. No file ever reports the atmospherics recon happening.
- **AIPE full re-palette (the "separate charter").** Deferred explicitly at
  `SEAM-2-Conversion2-AIPE-Comics-Ruling-Rev2.md:34-37` ("the full AIPE re-palette is a SEPARATE
  charter… Master cuts it when a non-comic AIPE surface converts") and reaffirmed at
  `SEAM-2-Conversion2-Adapter-Landed-Handoff-Rev1.md:95-97`. `grep -rn "re-palette" *.md` after
  that point shows only restatements of the deferral, never a charter landing.
- **E.7 (comic-episodes retrofit) — chartered twice, executed never.** First named
  `SEAM-2-Conversion2-Surface-Ruling-Rev2.md:74-80` (2026-07-12) as a latent AIPE-breaking bug in
  the SHIPPED conversion #1 adapter; formally chartered as **Unit 1** of `Charter-ARCH-SEP-
  7-e7-cover-friction.md:24-40` (2026-07-16, "Unit 1 — the E.7 comic-episodes retrofit… it is
  yours"); still "UNSTARTED" at `SEAM-2-Unit0-Answered-Handover-Rev1.md:82-86` (same session,
  later). `grep -n "E\.7" *.md | grep -i "shipped\|landed\|done"` returns **zero hits** — no file
  in the chain ever claims it landed. The chain pivots away entirely at rev-u (2026-07-21) and
  never returns to Unit 1.
- **Units 2 (`@sa/image` cover conversion, gates LLMaLS) and 3 (friction batch)** of the same
  Charter-7 — both "UNSTARTED" at `SEAM-2-Unit0-Answered-Handover-Rev1.md:87-89`, never mentioned
  again after rev-t.
- **The comic-slides format-positioning question** (which stories belong to comic-slides vs.
  comic-episodes vs. HUDs) — raised to Master + Sparring at
  `SEAM-2-Comic-Slides-Format-Positioning-Rev1.md:40-51` (2026-07-16, rev-r). Never answered in
  this chain; the last rev to touch it (`SEAM-2-Unit0-Answered-Handover-Rev1.md:126-128`) records
  it as still "open with Sparring + operator." No later `arch-sep-SOW-*` file cites a resolution.
- **`FONT-INFRA-SOW-04`** — named once at `arch-sep-SOW-48-closeout-ruling-046-received.md:52`
  ("open since 07-13… Master-assigned to be read to EOF and dispositioned at the R-G4 build
  opening or the next master session… NOT this session's to touch — recorded only so it is not
  lost"). `grep -rn "FONT-INFRA" *.md` finds this single mention; SOW-49 through SOW-52 (the four
  later revs) never carry it forward. Recorded once, then dropped from the chain's own carry-
  forward sections.
- **The seam-2 merge-queue replay (RULING-031 step 5).** Held at
  `arch-sep-SOW-51-freshen-step1-done-replay-escalated.md` (rev-aa, `status: HELD`) pending "a
  staffed arch-sep revival session or a Master-run replay." `arch-sep-SOW-52` (rev-ab, the
  chain's last file) confirms via RULING-058 Amendment A4 that the replay "STAYS at that
  [staffed] sitting… not brought forward" — i.e. it is still not scheduled, only re-confirmed
  as deferred. Divergence at that point: seam-2's branch was **13 ahead / 21 behind** origin/main
  (`arch-sep-SOW-51:25`) and growing.

## 3c. Claims asserted without a check

- **Conversion #1 (comic-episodes, `56ffc649`) was landed and gated SA-only, then found to hide a
  latent AIPE-breaking bug.** `SEAM-2-Conversion2-Surface-Ruling-Rev2.md:74-80` (rev-b, self-
  flagged, not by an outside reviewer): "comic-episodes' shipped adapter… does `colorOf(d,
  'primary')`. Same AIPE gap: AIPE has no `primary` palette key → it would throw under AIPE. Not
  yet surfaced because the comic-cluster pixel D-verdict… is DEFERRED… A green commit gate
  (SA-only bundle-completes) passed over a behavior (second-brand resolution) it never
  exercised." This is a textbook presence-vs-behavior gap the chain itself names: a SHIPPED
  claim's gate proved only the SA-brand path, and the claim's implicit "this adapter is correct"
  was unverified for the second brand until months later.
- **The "MAIN_FONT" rebase-gate signal.** `SEAM-2-Conversion2-Recon-Findings-Rev1.md:46-47`
  (rev-j) treats `MAIN_FONT` as a literal code symbol to grep for and reports it undefined, twice,
  as grounds to hold a rebase. `SEAM-2-Conversion2-Adapter-Landed-Handoff-Rev1.md:52-56` (rev-l)
  later corrects this: "MAIN_FONT" was a milestone LABEL in a merge-commit message, never a code
  symbol — the earlier greps were checking for the wrong thing and coincidentally reached the
  right hold/rebase decision. The correction is self-reported; the original claim ("font fix not
  landed, per this check") was never actually falsifiable by the check used.

## 3d. Open questions answered in prose

- **"is the D2-B watcher the same mechanism as the content-ingestion surface, or two?"**
  (`ARCH-SEP-Charter-Rev1.md:60-62`) → answered "PREMATURE, not answered" in
  `ARCH-SEP-Decision-Doc-Rev2.md:223-235` — the question is explicitly deferred pending D2-B
  landing code, and never re-posed anywhere in the remaining 51 files (D2-B is not mentioned
  again in this dir).
- **"does AIPE render comics?" (D.2)** — routed to the operator at
  `SEAM-2-Conversion2-Handoff-ARCH-SEP-5-Rev1.md:91-96` (rev-g) → answered YES at
  `SEAM-2-Conversion2-AIPE-Comics-Ruling-Rev2.md:33-38` (rev-h, "The operator has decided: AIPE
  renders comics").
- **"usage-site keys vs. abstract semantic roles?" (the descriptor color-model fork)** — raised to
  Master + Sparring at `SEAM-2-Conversion2-Surface-Ruling-Rev3.md:105-121` (rev-c) → answered by
  the paired Sparring/Master ruling M.1-M.8 recorded at
  `SEAM-2-Conversion2-Surface-Ruling-Rev4.md:33-64` (rev-d).
- **"how should ARCH-SEP-7 spend its session?"** — asked at `arch-sep-SOW-45...md` (rev-u) →
  answered by RULING-038 (auditor role, read-only, sunsets at R-G4), cited at
  `arch-sep-SOW-46-h0-blast-radius-finding.md:1-9` (rev-v).
- **"which font fix — (b)/(c)/(e)?"** — raised at `SEAM-2-BrandFont-Weight-Clamp-Finding-
  Rev1.md:66-85` (rev-s) → answered option (e) by a ruling the chain cites as **"RULING-046"** at
  `arch-sep-SOW-48-closeout-ruling-046-received.md` (rev-x) — **see the citation defect below;
  the substantive answer is real, its citation number is not.**
- **"does FRESHEN step 2 override the RULING-031 step-5 fence?"** — raised at `arch-sep-SOW-51-
  freshen-step1-done-replay-escalated.md:54-64` (rev-aa) → answered "specific fence beats general
  directive" by RULING-058 Amendment A4, cited at `arch-sep-SOW-52...md` (rev-ab).

## 3e. Blocked / held / deferred items and ruling status

| Item | Deferred at | Ruling landed? |
|---|---|---|
| E.7 comic-episodes retrofit | Charter-7 Unit 1 (2026-07-16) | No — never resumed |
| `@sa/image` cover conversion | Charter-7 Unit 2 | No — never resumed |
| Friction batch | Charter-7 Unit 3 | No — never resumed |
| seam-2 merge-queue replay | RULING-031 s2 step 5 → RULING-058 A4 | Confirmed still-deferred, not executed |
| AIPE full re-palette | rev-i / rev-l | No charter found in this corpus |
| comic-slides format positioning | rev-r, to Master+Sparring | No answer found in this corpus |
| `FONT-INFRA-SOW-04` disposition | arch-sep-SOW-48 §D | No — dropped from carry-forward after one mention |
| Repo-split / engine-brand separation (the operator's real north star) | arch-sep-SOW-49 (rev-y) | RULING-053 + Sparring Directive 4 ratify the ARCHITECTURE; chain ends before any build work starts |
| The font-fork fix itself (option (e) implementation) | rev-s → "RULING-046"/RULING-050 | Ruled, but gated behind the R-G4 revival that never appears in this chain |

**Citation-integrity finding (the single highest-value item in this recon).** Five consecutive
files — `arch-sep-SOW-48` (rev-x, the CLOSEOUT that declares "the chain now carries zero open
questions"), `-SOW-49`, `-SOW-50`, `-SOW-51`, and `-SOW-52` (the chain's terminal file) — all cite
**"RULING-046"** as the ruling that closed the rev-s font-fork (option (e), "heavy is 700").
`find . -iname "*RULING-046*"` across the whole org repo returns exactly one file:
`ruling/RULING-046-sow08-sequencing.md` — an unrelated, org-root, ARCHIVE-ARCH-scoped ruling
about SOW-08 migration sequencing (its own H1 heading even reads "# RULING-042", a second internal
mismatch). **No `RULING-046` exists in `projects/ducktyper/ruling/`.** The ruling that actually
matches every claim arch-sep attributes to "RULING-046" — title "the rev-s font fork ruled on the
completed trace — option (e)… closing RULING-018 s7's one live question," `requested_by:
ducktyper/sow/arch-sep/arch-sep-SOW-47-ep01-face-trace-finding.md` (rev-w, byte-exact filename
match) — is on disk as **`projects/ducktyper/ruling/RULING-050-font-fork-heavy-is-700.md`**. The
underlying decision is real and content-verified; its citation number is wrong in every one of the
five files that carry it forward, including the file that declares the chain "at zero open
questions" on the strength of that exact citation. Reproduce: `grep -rn "RULING-046"
projects/ducktyper/sow/arch-sep/*.md` (5 files) vs. `find . -iname "*RULING-046*"` (1 unrelated
file) vs. `grep -l "arch-sep-SOW-47-ep01-face-trace-finding" projects/ducktyper/ruling/*.md` (only
`RULING-050-font-fork-heavy-is-700.md`).

## Genre / stub note

Per RULING-241 tier-2 (this stream is already board-visible on `zeo --board`), this pass files a
RECON only — no stub, no status change to the chain's resting file (`arch-sep-SOW-52`, rev-ab,
`status: CLOSEOUT`, untouched by this recon).
