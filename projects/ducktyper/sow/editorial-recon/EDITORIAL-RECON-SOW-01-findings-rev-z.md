---
sow: editorial-recon
rev: z
n: 1
schema_rev: 17
project: ducktyper
created: 2026-08-16
updated: 2026-08-16
supersedes: y
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 2ae98d41
last_head_work_repo: 2ae98d41
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n JOIN.carry-forward.from.rev-f.unchanged projects/ducktyper/sow/editorial-recon/EDITORIAL-RECON-SOW-01-findings-rev-g.md -> hit at L37, confirming the Stream-1/LLMaLS-HUD source-layer-linter JOIN thread's last appearance before it drops silently from every later rev (h through y, grep empty)."
    gate: "none — recon citation re-grep, not a project verify gate"
---

# EDITORIAL-RECON-SOW-01 — Rev Z: chain archaeology recon (RULING-241 pass over `sow/editorial-recon/`, 26 files, already board-visible RESTING/RULING-REQUESTED per a stale board line)

## 0. Scope of this filing (per RULING-241 spawn variant) — and the board/inbox/locate discrepancy

This stream is **not dark**. It has 26 files and a rich, self-auditing 24-revision chain. This
filing does **no disposition work** and changes no status — it is a RECON-ONLY read of the whole
chain to EOF, extracting RULING-241's sections 3a-3e, citing `file:line`. **No stub is filed** and
the chain's own tail status (rev-z does not supersede a live decision; it records one).

**The discrepancy this spawn flagged, investigated and confirmed real, not tool noise:**

- `zeo --board` shows `editorial-recon … LATEST 1 … RULING-REQUESTED … 2026-07-11`.
- `zeo --locate editorial-recon` shows `latest EDITORIAL-RECON-SOW-01-findings-rev-k.md`,
  `status:RULING-REQUESTED`, `YOUR NEXT n: 2 supersedes: 1`.
- `zeo --inbox editorial-recon` shows `0 truly open · 1 answered-by-ruling` (rev-p ← RULING-067),
  `27 documents · 25 readable · 2 INVISIBLE (pre-schema)`.

**All three are stale-or-wrong relative to disk, and the chain already found this itself, twice,
independently, before this spawn ever ran.** rev-y's own §C
(`EDITORIAL-RECON-SOW-01-findings-rev-y.md:84-107`) ran `sow-lint --locate` three times this
session and got the identical `rev-k` misreport both clean runs, and separately found `--inbox`
"internally consistent" (26 documents, 24 readable, 0 truly open, 1 answered-by-ruling citing
RULING-067) — i.e. **`--inbox`'s traversal is materially more accurate than `--locate`'s "latest"
selection**, which is exactly what this spawn's own tool calls reproduced (`--inbox` found 0
open/1 answered; `--locate` still names rev-k). `RULING-110` (2026-08-07) independently hit the
same defect from the Master side: *"The board reports `editorial-recon` at `RULING-REQUESTED`
since 2026-07-11, pointing at rev-k. Disk holds rev-b through rev-x… Thirteen revisions are
invisible to the tool"* (`ruling/RULING-110-the-rule-inspected-four-percent.md:24-30`). **The real
chain tail is rev-y** (`EDITORIAL-RECON-SOW-01-findings-rev-y.md`, 2026-08-07, `status: HELD`,
`lifecycle: CLOSEOUT-RECORD`), not rev-k, and rev-y is itself `RULING-110`-compliant (cites the
ruling, carries a resting status, drops the discharged owed-upward items — matching
`RULING-110`'s `conformance:` field verbatim). **The defect is recorded, routed to
`MASTER-SOW-07`/`doctrine-recon`, and — as of this read — still unfixed**: this spawn's own
`zeo --locate` call reproduced the identical `rev-k` misreport a third time, from a third tool
invocation, months later. This recon does not attempt to fix it (outside scope); it records the
third confirming instance.

## 1. Birth order (git-verified, not filename-assumed)

`git log --diff-filter=A` on this directory shows every file (charter + 24 lettered revs + the
unlettered rev-a) first-added in **one bulk commit `9ea53bc`** (2026-08-02) except
`EDITORIAL-RECON-SOW-01-findings-rev-y.md`, added in `0ecad6c` (2026-08-07) — a `projects/`
restructure/import, exactly the git-birth-order lie RULING-241 warns about (all letters tie on
git birth). **Real birth order comes from each file's own `created:`/`supersedes:` frontmatter,
content-verified, not git**: the unlettered `EDITORIAL-RECON-SOW-01-findings.md` (`rev: a`,
`created: 2026-07-10`, `supersedes: none`) → `rev-b` (2026-07-10) → `rev-c` (2026-07-10) →
`rev-d` (2026-07-10) → `rev-e` (2026-07-10) → `rev-f` (2026-07-11) → `rev-g` (2026-07-11) →
`rev-h` (2026-07-11) → `rev-i` (2026-07-11) → `rev-j` (2026-07-11) → `rev-k` (2026-07-11) →
`rev-l` (2026-07-11) → `rev-m` (2026-07-14) → `rev-n` (2026-07-15) → `rev-o` (2026-07-15) →
`rev-p` (2026-07-15) → `rev-q` (2026-07-15) → `rev-r` (2026-07-16) → `rev-s` (2026-07-16) →
`rev-t` (2026-07-16) → `rev-u` (2026-07-22) → `rev-v` (2026-07-23) → `rev-w` (2026-07-23) →
`rev-x` (2026-07-23) → `rev-y` (2026-08-07). **26 files, all read to EOF this session; none
truncated.** The chain's own rev-r independently confirms there is no separate "rev-a" file —
the base is the unlettered `findings.md`, contra a since-corrected successor-boot claim
(`EDITORIAL-RECON-SOW-01-findings-rev-r.md:46,144-149`; re-confirmed
`EDITORIAL-RECON-SOW-01-findings-rev-t.md:22-25`). The dir name and filenames ARE `-`-normalized
already (`editorial-recon`); no mismatch to record there. The lettered-single-`n`-revision shape
(one `n:1`, revs `a`..`y` by letter, not incrementing SOW numbers) is itself a chain finding —
`EDITORIAL-RECON-SOW-01-findings-rev-o.md:51-54` names it flat-legacy pre-Rev11 and explicitly
warns the *next* Claude not to rename it: **"I do NOT rename mid-chain or jump to SOW-02 — that
IS the migration act, and it would break the walkable chain"** — DS-5/`doctrine-recon`'s call,
not this stream's or this recon's. This filing honors that: `rev-z`, not `SOW-02`.

## 2. 3a — DoD: first stated vs. last-rev claim

**First stated**, `EDITORIAL-RECON-Charter-Rev1.md:92-98`: a **read-only feasibility recon** —
grade every item in Sparring's Remotion-adoption map READY/NEEDS-SCAFFOLDING/BLOCKED against live
platform bytes, `file:line`-cited, zero mutation, deliverable a ranked plan for Master.

**The DoD then mutated twice, each time recorded plainly, not silently:**
1. `rev-c:61-65` reframes it from "is the current IR feasible" to "how do we MAKE the seven
   things happen" (operator correction: the IR is ours, not fixed).
2. `rev-e:18-19,43-58` reframes again under Master's "sustainable cadence" north star and splits
   into two parallel streams; this chain (renamed `EDITORIAL-DESIGN` at `rev-e:19`) becomes
   **Stream 2 only**: *"artifact-layer linter, buildable NOW… DoD: the operator TRUSTS a compiled
   episode/HUD is legible-and-correct without hand-checking every frame, REPEATABLY"*
   (`rev-e:80-86`). The recon's original 7-item Sparring-map grading (§1 of this DoD) is never
   revisited as a deliverable again after `rev-e`.

**Operative DoD by the time the chain stops building**, stated in the Message-1 handshake of the
handover rev: *"the artifact-layer density lint gates real over-dense episodes — proven
behaviorally, not asserted"* (`EDITORIAL-RECON-SOW-01-findings-rev-t.md:53-55`).

**What the last rev (rev-y, and `RULING-110` which it rests on) actually claims about that DoD:**
the density spine + bullet-density + matrix-density rules are `SHIPPED` and merged
(`EDITORIAL-RECON-SOW-01-findings-rev-w.md:24,36-39`), and were run **once**, cold, against the
org's most ambitious episode (`why-meetings`/EP-01) — **zero findings, because the rule inspected
1 of 27 moments and its primary check inspected 0**
(`RULING-110-the-rule-inspected-four-percent.md:44-49`; adopted verbatim by
`EDITORIAL-RECON-SOW-01-findings-rev-w.md:97-111`). Master explicitly declines to read that as the
DoD achieved: *"Zero findings from a rule that inspected four percent of the episode is not a
measurement of the episode"* (`RULING-110:51-52`). **As of the chain's last word (rev-y,
2026-08-07), the DoD is UNMET and re-gated on a NOT-YET-COMMISSIONED corpus-wide palette census**
(`RULING-110:83-101`, `EDITORIAL-RECON-SOW-01-findings-rev-y.md:111-117,121-123`) — Master's to
charter, not this stream's, and not yet chartered as of this read.

## 3. 3b — dropped ideas (raised in some rev, absent from the next and every later rev, no stated resolution)

**(i) The `@sa/motion` closed-palette lint-ban + ~120-site migration (P2).** Discovered
`rev-a:33-36,105-131` (95 `interpolate(` + 25 `spring(` + 5 `cubic-bezier` outside the palette),
ruled and 3-step-approved (registry → lint-ban → migration, atmospherics-exempt)
`rev-b:96-105`, carried forward verbatim as `"MOTION PALETTE [independent]… rides alongside,
coupled to neither stream"` through `rev-e:37-40`, `rev-f:45-48`, last at
`rev-g:41-44` (`"MOTION PALETTE [carry-forward from rev-f, unchanged]"`). `grep -li "motion
palette" EDITORIAL-RECON-SOW-01-findings-rev-{h..y}.md` → **empty**. No later rev states it was
built, killed, or reassigned; it simply stops being carried after `rev-g` (2026-07-11) with no
stated reason.

**(ii) The Stream-1/LLMaLS-HUD JOIN (source-layer linter becomes one build for both products).**
Designed `rev-e:33-36,87-91` as the sequencing dependency between this stream's artifact linter
and a separate new stream ("Stream 1") completing the LLMaLS-HUD classifier lane; carried at
`rev-f:41-44`, last at `rev-g:37-40` (`"JOIN [carry-forward from rev-f, unchanged]"`).
`grep -n '"JOIN \[' EDITORIAL-RECON-SOW-01-findings-rev-{h..y}.md` → **empty**. "Stream 1" itself
is last named at `rev-g:40` (`"RESOLVED-BY: Stream 1 lands LLMaLS-HUD + artifact linter done (per
rev-f)"`). Nowhere in this chain — through `rev-y`, 2026-08-07 — is Stream 1's landing, status, or
cancellation ever mentioned again; the source-layer linter it was to unblock is never chartered
inside this chain either.

**(iii) The micro-moment primitive (P3 — new schema mount) and its budget-lint half.** Master
ruled it *"chartered FIRST of READY items"* (a **different**, unnamed stream's build, not this
one's) at `rev-b:86-89`; carried into the phased roadmap at `rev-c:153-158` (Phase 2.1) and the
per-adoption axis table at `rev-d:137`. Its **budget-lint half** (2–4 micro-moments/episode,
≤1 wink) stayed nominally inside this stream's own density-spine scope, repeated verbatim as
`"density/micro-moment deferred"` at `rev-g:33`, `rev-h:37`, and last at `rev-j:45`.
`grep -li "micro-moment" EDITORIAL-RECON-SOW-01-findings-rev-{k..y}.md` → **empty**. From `rev-k`
onward (the F-CHECK pivot to bullets/matrix/glossary/citation) every "carry-forward" list
(`rev-l:74-82`, `rev-m:38`, `rev-o:91-97`, `rev-q` census) enumerates glossary/citation/gate-CLI
as remaining work but **never again names micro-moment** — dropped without a stated kill, split,
or completion.

## 4. 3c — claims asserted without an adequate check (presence/narrower-than-claim vs. behavior)

- `EDITORIAL-RECON-SOW-01-findings-rev-n.md:22-25` — `state: FINDING`, claims RULING-003 action 2
  ("bed audible") **CLOSED** at **"ZERO render cost"**, checked against a **2026-06-26** artifact
  three weeks old. The chain's own next rev names this exactly the SEAM-shaped failure the schema
  exists to catch: *"A check that proves something NARROWER than its claim is the exact SEAM
  shape §14 bans, and I filed it… the first real attempt ABORTED (RENDER_RC=2) and the artifact's
  md5 was UNCHANGED — rev-n's 'proof' was a file no render had touched"*
  (`EDITORIAL-RECON-SOW-01-findings-rev-p.md:22-25,71-83`). Self-corrected one rev later, but it
  shipped as a closed FINDING for five days (2026-07-15) before the correction landed the same
  day it was actually run for real.
- `EDITORIAL-RECON-SOW-01-findings-rev-l.md:22-25,53-58` — `state: SHIPPED`, titles the density
  spine **"gate-wired"** and contrasts it with the warn-only `episode-lint.ts` (*"exit non-zero on
  violation… unlike warn-only"*). The claim is true only for the vitest fixture pair; the chain's
  own next-but-one rev names the gap honestly: *"Nothing yet runs it over a real authored
  `.ir.json`… the distance between 'the rule gates in tests' and 'an over-dense authored episode
  cannot ship'"* (`EDITORIAL-RECON-SOW-01-findings-rev-o.md:91-97`). That compile-time gate CLI
  is **never built anywhere in this chain** (§6 below) — the "gate-wired" claim never grew the
  half that gates real content, through `rev-y`.

## 5. 3d — open questions answered in prose (inline in a later rev, not a separate doc)

- Q at `EDITORIAL-RECON-SOW-01-findings.md:157-163` (rev-a, schema-conformance: is `SHIPPED` valid
  for a RECON-genre finding-ledger?) → A at `EDITORIAL-RECON-SOW-01-findings-rev-b.md:115-122`
  (§Rulings item 5: Master rules `state: FINDING` into the enum; folds into CLAUDE.md as Rev 9).
- Q at `EDITORIAL-RECON-SOW-01-findings-rev-g.md:88-103` (three forks: fix-location, stub-vs-real
  tests, base-precheck scope) → A at `EDITORIAL-RECON-SOW-01-findings-rev-h.md:60-70`
  (§"What Master ruled", F1/F2/F3 recorded and executed inline).
- Q at `EDITORIAL-RECON-SOW-01-findings-rev-i.md:77-86` (re-adjudicate fix-branch ownership after
  the "I'm first" premise was falsified) → A at
  `EDITORIAL-RECON-SOW-01-findings-rev-j.md:68-75` (§"The resolution": neither racing branch
  merges; a clean one-liner off current main is re-cut).
- Q at `EDITORIAL-RECON-SOW-01-findings-rev-q.md:42-45` (three Master asks: route the
  sophisticated-episode charter, re-price the gate-CLI increment, rule budget-tightening) → A at
  `EDITORIAL-RECON-SOW-01-findings-rev-r.md:59-89` (§A, citing `RULING-010`, all three answered
  and complied with inline).
- Q at `EDITORIAL-RECON-SOW-01-findings-rev-v.md:77-121` (§B, the FRESHEN-vs-R7-evidence-
  protection fork over the 18 dirty generated artifacts, explicitly filed as a SOW rather than
  asked in chat per an operator standing instruction) → A executed and recorded at
  `EDITORIAL-RECON-SOW-01-findings-rev-w.md:129-148` (§D: an operator tracking directive lands —
  the artifacts are tracked in git, not stashed or discarded — resolving the fork by a route none
  of rev-v's three named options (discard/commit/stash) anticipated).

## 6. 3e — blocked/deferred items, and whether a ruling landed

- **The SFX vault escalation** (`EDITORIAL-RECON-SOW-01-findings-rev-p.md:46-49`, F1/F2/F3,
  `RULING-REQUESTED`, 2026-07-15) — **`RULING-067` landed** 2026-07-23
  (`ruling/RULING-067-rev-p-sfx-disposal.md`): F1 routed to the (by-then-chartered) `sfx-vault`
  stream, F2 left to that stream's own chain, F3 resolved as a manifest-backed fail-closed
  registry (a consequence of Directive 4, not a fresh design call). **This is the exact item
  `zeo --inbox` still flags "answered-by-ruling… cite it in your next SOW to close the loop"**
  (§0 above). Precision on the bytes, corrected after a first pass got it wrong: `grep -l
  RULING-067 EDITORIAL-RECON-SOW-01-findings-rev-{q..y}.md` → **one hit, `rev-y`** — but `rev-y`
  cites `RULING-067` only twice, both *inside its own investigation of the `--locate`/`--inbox`
  discrepancy* (`EDITORIAL-RECON-SOW-01-findings-rev-y.md:37,105`), quoting what `--inbox` reports
  ("`0 truly open 1 answered-by-ruling`, citing `RULING-067` against rev-p") as evidence that
  `--inbox`'s traversal is more accurate than `--locate`'s. **No rev, including `rev-y`, ever
  engages with `RULING-067`'s actual SFX-vault disposition** (F1 routed to `sfx-vault`, F2's
  index-first pattern, F3's manifest-backed-registry architecture) — no rev updates its own SFX
  ledger entries, states compliance, or hands anything to `sfx-vault` beyond what `rev-p` itself
  already wrote. `rev-v`/`rev-w`/`rev-x`, filed the same day the ruling landed (2026-07-23),
  discuss unrelated matters at length and never mention it at all. **ANSWERED-UNACKNOWLEDGED IN
  SUBSTANCE, standing** — `rev-y`'s two mentions are about a tool defect, not a ruling response.
- **RULING-003 action 2** (bed audible / ducking, `rev-n`) — closed for real at
  `EDITORIAL-RECON-SOW-01-findings-rev-p.md:26-37` (measured, not eyeballed; see §4 above for the
  overclaim that preceded it). Resolved.
- **The base-verify red / fix-branch collision** (`rev-g` → `rev-h` → `rev-i` → `rev-j`) — see §5;
  resolved by `rev-j`, a clean fix landed by the sibling stream.
- **The gate-CLI increment** (HELD since `rev-m`, `EDITORIAL-RECON-SOW-01-findings-rev-m.md:30-33`)
  — re-priced against `RULING-010` A1§2/A2 pending the EP-01 cold lint
  (`EDITORIAL-RECON-SOW-01-findings-rev-r.md:26-33`); the cold lint ran clean at `rev-w`
  (reading 3, 1-of-27-moments coverage); **`RULING-110` (2026-08-07) explicitly withdraws the
  re-pricing as posed and re-holds the increment on a NEW, not-yet-commissioned condition** (a
  corpus-wide palette census across all 60 cached episodes, sha-bound before the run) —
  `RULING-110:107-121`. **Still open as of `rev-y` (2026-08-07): the census is Master's to charter
  and had not been, as of the chain's last word.**
- **The character/bubble density candidate** — surfaced `rev-q:50-53`, explicitly deferred behind
  `SB SOW-14`'s bubble-geometry fixes at `rev-r:84-88`, carried through
  `EDITORIAL-RECON-SOW-01-findings-rev-t.md:115-119`. `grep -li "bubble" EDITORIAL-RECON-SOW-01
  -findings-rev-{u..y}.md` → **empty**. Named-deferred (not silently dropped, unlike §3), but its
  carry-forward tracking itself stops after `rev-t` with no closing note.
- **`ep01`'s chain tail reading BLOCKED-while-the-fleet-says-shipped**, and **the ghost
  `RULING-010` Amendment A3 file** (`RULING-010-editorial-recon-charter.md`, wrong filename, no
  frontmatter) — both raised as escalations at `rev-u`/`rev-w`/`rev-x` — **both DISCHARGED by
  `RULING-110` §5** (`RULING-110:129-155`): the ghost was tombstoned 2026-08-03, `ep01` closed out
  at its own `SOW-05` before this ruling landed. Resolved, and `rev-y` correctly drops both from
  its owed-upward list (`EDITORIAL-RECON-SOW-01-findings-rev-y.md:113-117`).
- **The `sow-lint --locate` tail-selection defect** — see §0. Recorded independently by this
  chain (`rev-y`) and by Master (`RULING-110`), routed to `MASTER-SOW-07`/`doctrine-recon`, and
  reproduced a third time by this recon's own tool calls. Not this stream's or this recon's to
  fix; still standing as of 2026-08-16.

## 7. Self-check note

Every citation above was re-grepped in this session immediately before filing — the greps are
pasted inline as the ledger check and throughout §§2-6, not paraphrased from memory. `zeo --inbox
editorial-recon` (re-run this session) confirms `0 truly open · 1 answered-by-ruling`, consistent
with §6's SFX-vault finding being the one live "answered-but-uncited" row; `RULING-110`'s own
`conformance:` field (§0) is satisfied by `rev-y` for the gate-CLI thread specifically, but does
not cover the SFX-vault citation gap, which remains a genuine, distinct, unacknowledged loop.
