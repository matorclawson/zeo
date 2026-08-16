---
sow: worldprops
project: ducktyper
rev: v
n: 21
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: worldprops-SOW-20-phase-wp-world-props.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 4aa65e6
last_head_work_repo: 4aa65e6
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'layout-artist crew member' projects/ducktyper/sow/worldprops/sow-phase-wp-world-props-rev-a.md → hit at line 22"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — worldprops (`phase-wp-world-props`, Rev A→U + two supporting docs)

RULING-241 chain-archaeology program. This stream is DARK on the board (`zeo --triage` reports it
`UNKNOWN-rev`) despite being the largest chain in the program's worklist and one of the seven
streams CLAUDE.md §14 names as a schema source. **24 files, ALL 24 read to EOF this session.**
`zeo --locate worldprops` confirms the count from disk; `zeo --inbox worldprops` confirms 10 of the
24 are schema-readable (`worldprops-SOW-11`…`-20`) and 14 are pre-schema-invisible to the tool
(`rev-a`…`rev-i`/`rev-g-2`, `rev-t`, `rev-u`, and the two supporting docs).

## Birth order (git birth-commit LIES on this chain, exactly as the program predicted — true order
established from each file's own frontmatter `legacy_name:`/`predecessor:` chain and internal
cross-references)

`git log --diff-filter=A` shows `rev-a` through `rev-g-2` all landing in ONE commit (`2995b5d`,
2026-06-16) — a bulk historical import, not real simultaneity — and shows `rev-h` (`1f2cb0a`,
2026-06-16) birthing BEFORE `rev-g`'s shipped cut-1 it explicitly designs against. Git order is
false. The TRUE order, established by reading every file's content and (for the schema-era files)
their own `legacy_name:`/`predecessor:` frontmatter fields (which are internally consistent and
independently confirm the letter sequence — `worldprops-SOW-11.legacy_name: …rev-j.md`,
`predecessor: …SOW-10…` even though no `SOW-10` file exists in this dir, confirming rev-a…rev-i is
the missing "SOW-1…10" prefix by count: 10 letter-revs a,b,c,d,e,f,g,g-2,h,i = 10):

1. `WP-00-CENSUS.md` (content dated 2026-06-13, "MOVED-FROM" the code repo 2026-07-09 by DOCS-SORT)
2. `915-seed-selection.md` (content dated 2026-06-13, same move)
3. `sow-phase-wp-world-props-rev-a.md` (the genesis contract)
4. `rev-b`, `rev-c`, `rev-d`, `rev-e`, `rev-f`, `rev-g`
5. `rev-g-2` — **byte-identical to `rev-g` through its §H, plus an appended §I "Master's disposition
   on Rev G"** — i.e. `rev-g` re-filed with the ruling appended, not a new rev's content (`rev-g-2`
   itself flags this as a "double-commit … flagged for the SOW-repo curator", `rev-g:80` /
   `worldprops-SOW-11:80`)
6. `rev-h`, `rev-i`
7. `worldprops-SOW-11` (`legacy_name: …rev-j.md`) → `…-12` (rev-k) → `…-13` (rev-l) → `…-14` (rev-m)
   → `…-15` (rev-n) → `…-16` (rev-o) → `…-17` (rev-p) → `…-18` (rev-q) → `…-19` (rev-r) → `…-20`
   (rev-s) — confirmed by each file's own `predecessor:` chain, machine-checked, not inferred
8. `sow-phase-wp-world-props-rev-t.md` (opens "Rev S closed the PURIFY half", `rev-t:13` — content
   cross-reference, not git date, since git dates rev-t at 2026-06-23, BEFORE several SOW-1x files)
9. `sow-phase-wp-world-props-rev-u.md` — **THE TRUE TAIL.** Explicitly self-dated in its own text as
   "Rev S and Rev T are the immediate predecessors" (`rev-u:7`) and filed 2026-07-23 per
   `RULING-108`'s frontmatter (`requested_by: …rev-u.md`). `zeo --locate` reports the disk-sorted
   `latest` as `worldprops-SOW-20` (n:20) — **this is WRONG as a content claim**: `rev-u` supersedes
   `rev-t` supersedes `SOW-20`/`rev-s`, but `rev-u` was never migrated to the numbered schema, so the
   tool cannot see it. This mismatch (numbered-schema "latest" ≠ true content-tail) is itself a
   finding, not a tool bug — it is exactly the DARK-chain failure mode RULING-241 exists to fix.

`zeo --inbox worldprops`: 24 documents, 10 readable, 14 invisible, **0 open · 0 answered-by-ruling ·
0 resolved · 0 by-supersession** — the tool's ruling-tracking machinery never saw this stream at all,
despite the chain containing dozens of in-prose "master ruled X" resolutions (paste-relay era; see
3e) and one real filed ruling. `projects/ducktyper/ruling/RULING-108-worldprops-merge-landed-and-
the-baseline-was-wrong.md` (authority: master, status: ACTIVE, `requested_by:
…worldprops/sow-phase-wp-world-props-rev-u.md`, created 2026-08-03) directly answers `rev-u` §C —
this is the one ruling that resolves part of this chain's tail; see 3e. `RULING-097-scene-diversity-
charter.md` AMENDMENT A1 (2026-08-03) separately binds `worldprops` (correcting a ruling that
originally named a nonexistent stream `scene-diversity`). No `learnings/worldprops/` dir exists
(`zeo --locate` confirms: "diary (absent — create on first paid lesson)").

## 3a — The DoD as first stated, and what the last rev claims

**First stated**, `sow-phase-wp-world-props-rev-a.md:22`: "Phase WP turns 'stuff behind the
characters' into a designed, character-aware, backend-agnostic subsystem — the layout-artist crew
member, finished." Sharpened one rev later into the operator's own bar, recorded as the program's
governing metric from `rev-b:7-8`: "*70% of Kurzgesagt's polish at daily cadence; scenes that look
composed by a crew, produced by a pipeline.*" Every subsequent rev's "gap list" (Rev E §C, Rev I §E,
Rev K §E, etc.) is graded against this bar verbatim.

**What the last rev (`rev-u`) claims:** the MECHANISM is complete and shipped — depth (cut-1/cut-2/
cut-2b), the three atmosphere/weather/prop-vocabulary "bricks," and the scene-director capstone
unifying them into one recipe table (`rev-u:302-304`, restating the full ledger) — but the CONTENT
authored through that mechanism is explicitly incomplete: `worldprops-SOW-19-phase-wp-world-props.md
:213`, "Good engine, unfinished world. The next phase is authoring the world the director can now
compose." `rev-u` itself does not claim the DoD is met; its own closing line (`rev-u:315`) states the
single most important fact for a successor is that an integration merge sits HELD pending a ruling —
i.e. the chain's last self-report is a blocked/paused state, not a completion claim.

## 3b — Ideas raised and dropped (cited, with the grep proving absence from every later rev)

**B-1. `boЯ` mirrored-sprite-text defect.** Raised `rev-b:212-215` ("out of WP scope … recorded for
master's assignment") and carried, verbatim, through `rev-c`, `rev-d`, `rev-e`, `rev-f`, `rev-g`,
`rev-g-2`, `rev-i`, and last appears at `worldprops-SOW-12-phase-wp-world-props.md:223` (rev-k).
**Absent from every later file:** `grep -n "mirrored" worldprops-SOW-13-*.md
worldprops-SOW-14-*.md … worldprops-SOW-20-*.md sow-phase-wp-world-props-rev-t.md
sow-phase-wp-world-props-rev-u.md` → zero hits across all ten files. Never resolved, never
explicitly closed, never re-escalated — it simply stops being carried after rev-k, with no rev
stating why.

**B-2. The cross-track render-geometry instrument (the shared `sharp`-pixel-bbox-measurement tool
ask).** Raised as a formal memo-to-master, `worldprops-SOW-12-phase-wp-world-props.md:112-155`
("Master — this is the memo from the cut-2b measurement turn. It is likely unfiled… The ask stands
and is stronger" — §C), naming concrete reusable code (`scripts/sa-probe-harness.mjs`,
`packages/render-diagnostics/src/core/pixel-diff.ts`) and an isolation-technique taxonomy. **Absent
from every subsequent worldprops file:** `grep -n "render-geometry instrument\|PNG-bbox-measurement\|
sa-probe-harness" worldprops-SOW-13-*.md … rev-u.md` → zero hits. (Independently corroborated as a
live, unlanded ask by a sibling stream's own archaeology: `projects/ducktyper/sow/render-quality/
render-quality-SOW-1-archaeology-recon.md:150-153` cites this exact SOW-12 passage as evidence the
underlying tooling request is "alive and used by other streams" while never landing anywhere.)

**B-3. The 03b promotion-cure A/B (`repulse` vs `attenuate`).** Raised as an open operator decision
`rev-a:116` ("WP-03 can prototype both behind one flag for a stills A/B"); by `rev-d:81-89` explicitly
named "DEFERRED-AND-UNRUN, NOT DECIDED" (the flag-flip toggle silently no-opped — `rev-d:82`, "The
flag-flip heredoc's grep missed the wrapped flag line"), and carried as standing item S6 through
every rev up to and including `worldprops-SOW-12-phase-wp-world-props.md:222` ("03b A/B
deferred-and-unrun (repulse shipped+correct, attenuate never rendered)"). **Absent by name from
`SOW-13` onward** (`grep -n "03b A/B\|attenuate" worldprops-SOW-13-*.md … rev-u.md` → only one
unrelated hit, a code-comment "attenuate" in SOW-20's test description, not the standing-item
reference). It is not resolved in prose either: `worldprops-SOW-20-phase-wp-world-props.md:121-151`
(§D) instead RETIRES the test subject (`WorkflowCapsule`, "the pill") entirely and re-points the
WP-03b tests to a kind-agnostic mechanism assertion — the specific A/B question about that specific
prop becomes structurally unaskable, but no rev ever states "the A/B is now moot because the prop is
gone." The comparison itself was never run.

**B-4. The enumerated `S1`…`S12` "standing principles" registry.** A numbered, cumulatively-restated
discipline ledger appears in full in `rev-c` through `worldprops-SOW-12-phase-wp-world-props.md`
(`grep -c "^- \*\*S" worldprops-SOW-12-*.md` → 14 lines). **The explicit numbered list is absent from
`SOW-13` onward** (`grep -c "^- \*\*S" worldprops-SOW-13-*.md worldprops-SOW-14-*.md` → 0, 2 —
SOW-14 has a partial, non-numbered mention only). `rev-t`/`rev-u` restate the underlying disciplines
in prose (`rev-u:60-77`, §A "The gate cadence") but without the S-number bookkeeping — a format that
was dropped without any rev naming the change.

## 3c — Claims asserted without a check

- **The Rev Q office-cityscape overclaim, self-corrected one rev later.**
  `worldprops-SOW-18-phase-wp-world-props.md:134` asserts the office control "reads as an office,
  NOT a skyline." `worldprops-SOW-19-phase-wp-world-props.md:19-22` (§A) names this precisely: "Rev Q
  section B asserted the office 'reads as an office, NOT a skyline'. The operator render showed a
  faint city silhouette still behind the desk… The claim was asserted from the EXPECTATION that the
  brick-three AtomicTree drop would resolve the cityscape, not READ off the pixels." A `SHIPPED`-style
  render claim with no render behind it, caught and named by the next rev — the chain's own
  discipline working, not a defect the archaeology found unaided.
- **The step-3 atmosphere-migration "byte-identical" claim, first asserted without proof.**
  `worldprops-SOW-18-phase-wp-world-props.md:164-166` (§D): "Step 3 was first committed byte-
  REASONED ('the value-match plus eyeball is the verdict'). Master corrected: the migration's
  acceptance condition is render-byte-identical *verified*… The proof script was run against the
  committed source after master's correction." Same pattern as the Rev Q overclaim — a claim asserted
  from reasoning, later forced to a runnable check by an external correction, one rev after the fact.
- **The 03b A/B "repulse is correct" framing, standing for many revs without the comparison it names
  itself as needing.** `rev-d:81-89` states plainly that "repulse is CONFIRMED CORRECT" is the wrong
  frame — "'repulse beats attenuate' is **not established**" — yet every later rev's status line
  (through SOW-12) continues to report cut-3b as `✅ SHIPPED` without re-flagging that the comparison
  its own §7-a decision required was never run (see B-3).

## 3d — Open questions answered in prose

- **§7-a, repulse-vs-attenuate.** Posed as an open operator decision at `rev-a:114-118`. No later
  file runs the promised A/B (3b/3c). Instead, the question is progressively answered *in prose only*
  — "repulse is confirmed correct" (`rev-d:84`) — until the underlying prop is retired
  (`worldprops-SOW-20-phase-wp-world-props.md:82-119`, §C) and the question becomes moot by
  construction rather than by ruling.
- **Whether `atmosphere:gradient-atmosphere` exists as a per-scene knob for the office GROW-2 work.**
  `rev-u:229-232` (§F) lists it as part of a planned change ("give office `atmosphere:gradient-
  atmosphere`") stated as if the knob already exists and only needs applying. This is flagged from
  OUTSIDE the chain, not resolved inside it: `projects/ducktyper/ruling/RULING-108-worldprops-merge-
  landed-and-the-baseline-was-wrong.md:82` (§6) names it explicitly: "whether `atmosphere:gradient-
  atmosphere` (Rev U §F, and **not present in `episode-visuals/src`** — unverified) is an existing
  per-scene knob worth extending" is listed among what RULING-108 does NOT decide — i.e. `rev-u`
  answered its own open question in prose (assumed the knob exists) and the ruling that reviewed it
  caught the assumption as unverified rather than confirming it.

## 3e — Blocked / held / deferred to a ruling, and whether a ruling landed

This chain is unusual among paste-relay-era chains: the overwhelming majority of its "master ruled X"
resolutions (the WP-03 split in `rev-b`, the Part-B floor-line decision in `rev-d`, the cut-2 golden
contract in `rev-h`/`rev-i`, the cut-2b shape in `rev-j`/`rev-k`, the brick-three architecture in
`rev-p`/`rev-q`, the office-framing conditional in `rev-r`, the two-worlds rule in `rev-s`, the
fixed-recipe-slot ruling in `rev-t`) are recorded ONLY as in-SOW prose — never as a filed
`ruling/*.md` document. `zeo --inbox worldprops` confirms zero ruling traffic ever attached formally.
This is consistent with the chain's own stated operating model (`rev-f:17-30`, `rev-u:12-24`):
Master's rulings were relayed to the implementing Claude by the human operator, never filed
separately, for the entire paste-relay portion of this program's life.

**The one item that DID reach a filed ruling** is the chain's final open question. `rev-u` §C
(`rev-u:123-159`) holds an integration merge (`cc37df4c`) as "LANDED-BUT-HELD… pending master's
ruling" on a gate-baseline finding (the frozen 7-red baseline was actually 19). `RULING-108-
worldprops-merge-landed-and-the-baseline-was-wrong.md` (filed 2026-08-03, ~11 days after `rev-u`'s
2026-07-23 filing per its own `requested_by:` field) answers this directly:
1. **The hold was moot when written** — the merge had already been on trunk since 2026-06-26, a
   month before `rev-u` described it as held (RULING-108 §1).
2. **The gate finding is RULED CORRECT** — the true baseline was 19, of which 11 were one suite-load
   failure misreported as 12 snapshot diffs (RULING-108 §2).
3. **`held/wp-rng-partition`** (the stashed rng-partition + width-aware-dispersion + PatchPanel work,
   `rev-u:181-212`, §E) is ruled **"REQUEUED, not tombstoned… the next worldprops seat's first act is
   to decide it"** (RULING-108 §3) — i.e. explicitly NOT resolved, handed to whoever picks the stream
   back up.
4. **`rev-u` §F's LIVE queue** (office `CeilingGrid` re-cut, GROW-2 propagation to lab/office, the
   marketplace skyline-depth float) is confirmed still outstanding and explicitly unblocked:
   "None of it is blocked by anything but a seat" (RULING-108 §4).
5. `RULING-097-scene-diversity-charter.md` AMENDMENT A1 separately binds further scene-diversity work
   to `worldprops` (correcting a ruling that had named a nonexistent stream), sequenced BEHIND
   RULING-108 §4's queue, not on top of it.

**Net: the chain's terminal blocker (the integration hold) is answered; its terminal STAFFING gap
(no seat has picked up the requeued work) is not, and RULING-108 says so explicitly** — this is the
basis for this recon's stub status (see the accompanying stub).
