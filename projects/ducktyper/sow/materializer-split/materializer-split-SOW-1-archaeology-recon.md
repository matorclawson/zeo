---
sow: materializer-split
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: SOW-phase-ms-materializer-split-rev-D-closeout.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 87703cb
last_head_work_repo: 87703cb
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'MS-10' projects/ducktyper/sow/materializer-split/SOW-Phase-MS-Materializer-Split-Implementation-Guide.md → 3 hits (named OPEN, §11/§13); grep -n 'MS-10' projects/ducktyper/sow/materializer-split/SOW-phase-ms-materializer-split-rev-D-closeout.md → 0 hits, despite line 213's 'Nothing in the compiler/materializer split is outstanding'"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — materializer-split (`phase-ms-materializer-split`, Rev A → Implementation Guide → Rev C → Rev D closeout)

RULING-241 chain-archaeology program. This stream is DARK on the board (`zeo --triage`/`zeo --board`
shows no `materializer-split` row at all; `zeo --inbox materializer-split` confirms `COVERAGE: 4
documents · 0 readable · 4 INVISIBLE (pre-schema)`). It is also one of the seven streams CLAUDE.md
§14 itself names as a source the canonical SOW schema was harvested from. **4 files, ALL 4 read to
EOF this session.** `ls` confirms the count from disk; no truncation.

## Birth order (git birth-commit LIES on this chain — confirmed, not merely expected)

`git log --diff-filter=A --format='%h %ad %s' --date=short` on each of the 4 files returns the
**identical single commit**, `9ea53bc 2026-08-02` ("restructure sovereignagents org under
projects/..."), and `git log --follow` traces all 4 back to one earlier identical bulk-import
commit, `2995b5d 2026-06-16` ("adding all the sows that were before there"). Git supplies **zero**
ordering information — all 4 files share the same two commits, byte-for-byte. True order is
established from content alone:

1. **`SOW-phase-ms-materializer-status-rev-A.md`** ("Rev A") — self-titled "Implementation Status &
   Handoff (Rev A)" (line 1). States `translate` (05.5) is still **PENDING** (line 481: "no
   `src/translate/` module exists"), `SCHEMA_VERSION` is **unverified, "probably 5"** (lines
   57-58, 207-219), and `resolve-overlays` is gated on **T6** (line 482, "PENDING, gated on T6").
   Earliest state observable in this dir.
2. **`SOW-Phase-MS-Materializer-Split-Implementation-Guide.md`** — no rev letter in its own title
   or status line, but Rev C (item 3 below) explicitly names its predecessor "Rev B" and states its
   own §§2-4 are "unchanged from Rev B" (`SOW-phase-ms-materializer-split-master.md:13`) — content
   matching this file's §0-2 diagram/doctrine/as-built-architecture exactly. **Recorded mismatch:**
   this file is functionally "Rev B" per its successor's own citation, but neither its title nor its
   status line ever states a rev letter — never fixed here, per RULING-241 §6 (the seat records, it
   does not rename or re-frontmatter). Content confirms it is later than Rev A: `translate` is
   **shipped** (line 150, "MS-07l ... Applied green"), `SCHEMA_VERSION = 7` is **pinned from the live
   constant** (line 109, `packages/episode-ir/src/constants.ts:213`), and OV portability is proposed
   as a **7→8** bump gated on "E6" (line 226, "Gated on E6 settling") — same collision program Rev A
   called "T6" (see the T6/E6/T10 naming drift noted below).
3. **`SOW-phase-ms-materializer-split-master.md`** ("Rev C") — self-titled "Master Implementation
   Guide Rev C" (line 1), status line: "Supersedes Rev B and the Rev A handoff" (line 2). Content
   confirms it is later still: `SCHEMA_VERSION` is now **8** (line 5, bumped by a *different* program,
   "T10's phase-e7-auto-variety bumped 7→8", not by MS itself — Rev B's plan to own the bump is
   declared "dead"), the "E6" gate is reported **lifted** via a "T10" relay (lines 7, 11-12), and OV
   is re-planned **8→9** (§9). The collision-program name has drifted again, T6 (Rev A) → E6
   (Guide/"Rev B") → T10 (this file) — recorded as terminology drift across the chain's own external
   references, not resolved by any file in this dir.
4. **`SOW-phase-ms-materializer-split-rev-D-closeout.md`** ("Rev D") — self-titled "Master
   Implementation Guide **Rev D (MS-09 Closeout)**" (line 1), status line: "Supersedes Rev C" (line
   6). Status: **COMPLETE** (line 3). This is the chain's true tail — no file in this dir or the
   corpus supersedes it.

`zeo --inbox materializer-split`: 4 documents, 0 readable, 0 open · 0 answered-by-ruling · 0
resolved · 0 by-supersession — the tool's ruling-tracking machinery never engaged with this stream
at all (see 3e). No `learnings/materializer-split/` directory exists on disk.

## 3a — The DoD as first stated, and what the last rev claims

**First stated**, Rev A:30-32: "`@sa/episode-compiler` is being split into a pure compiler + an
effectful `@sa/episode-materializer`. The materializer is being built **stage by stage** as small
tarballs; each stage move lands independently green before the next." Sharpened one file later into
a crisper goal statement, Implementation-Guide:6: "make `compile()` pure by extracting every
effectful materialization step into a new effectful package `@sa/episode-materializer`, without
changing the IR (one deliberate exception: the overlay-portability bump, §9)."

**What the last rev (Rev D) claims:** DONE. Rev D:3-7: "The `@sa/episode-compiler →
@sa/episode-materializer` split is finished, structural, and enforced. The compiler is pure and
locked; the materializer owns every effect and the materialize CLI; the dependency points the right
way." Backed by a live-gate run, not merely asserted: Rev D §3 (lines 112-144) reports
`make episode-materialize episode=001-memory-architecture` observed **warm: 0 API / 0 ffmpeg calls**,
byte-identical music-exit timing, `schemaVersion: 8`, all invariants green — the chain's own stated
MS-08 hard gate (Rev A §7, "0 API / 0 ffmpeg calls"), closed on live bytes. Rev D:213 states flatly:
"**MS proper is done.** Nothing in the compiler/materializer split is outstanding." Rev D:272-273
closes: "**MS is closed.** Compiler pure and protected; materializer owns every effect; the
dependency points the right way; the IR never moved off v8."

## 3b — Ideas raised and dropped (cited, with the grep proving absence from every later rev)

**B-1. `07-emit-actions-json` disputed scope — raised, disputed, never resolved, then silently
drops out of the record.** Raised Rev A:52 ("`emit-actions-json` (07) is **disputed scope**") and
detailed Rev A:491-497 (§10): the as-built barrel comment lists it as a materializer move, but "the
Rev 2 / reviewed planning SOWs explicitly keep it in the compiler." Listed as an open VERIFY item,
Rev A:532: "`emit-actions-json` scope — barrel comment vs Rev 2 disagree (§10). Ask." Carried into
the Implementation Guide, still unresolved: line 250 ("Confirm with the operator; do not port it as
part of MS. (Open follow-up: a future `StudioActionsPort` to make it in-memory-pure — deferred.)")
and the open-decisions table at line 263 ("`07-emit-actions-json` scope | recommend leave in
compiler; confirm with operator"). **Absent from both Rev C and Rev D:**
`grep -n "emit-actions-json" SOW-phase-ms-materializer-split-master.md
SOW-phase-ms-materializer-split-rev-D-closeout.md` → zero hits in either file. No rev ever records the
operator confirming the recommendation, and Rev D's completion claim (3a) never mentions it —
the question is never asked again, in this chain, after the Implementation Guide.

**B-2. `MS-10` (immutable hand-off) — named OPEN across two files, then vanishes exactly where a
closeout would need to account for it.** Raised Rev A:50 ("optionally **MS-10** (immutable
hand-off)") and detailed Rev A:516 ("MS-10 — immutable hand-off (optional, gated on the operator's
Decision B)... Only if the operator wants it"). Carried into the Implementation Guide as an
explicitly open decision: line 244 ("MS-10 is the 'B2/B3' upgrade. Only if the operator wants it.")
and the decisions table at line 261 ("Immutable vs in-place hand-off | **OPEN** — gates MS-10 only;
ship in-place now"). **Absent from both Rev C and Rev D:**
`grep -n "MS-10" SOW-phase-ms-materializer-split-master.md
SOW-phase-ms-materializer-split-rev-D-closeout.md` → zero hits in either file. Rev D's own cut ledger
(§1, lines 50-67) enumerates every landed tarball by number (`phase-ms-10-flip`, `phase-ms-09a`,
`phase-ms-09-cut2`, `phase-ms-09b`) — note `phase-ms-10-flip` REUSES the numeral 10 for the MS-08
flip tarball, a different thing than the "MS-10 immutable hand-off" decision named in Rev A/Guide.
No rev ever states the immutable-hand-off decision was made, deferred with a trigger, or retired —
it is simply never mentioned again after the Implementation Guide, the same drop pattern as B-1.

**B-3. The heavy-nested-schema field dump (a concrete, scripted groundwork task) — assigned, never
confirmed done, never retracted.** Raised Rev A:538-541 (§11 item 6): "The heavy nested schemas
(`ResolvedVisual`, `ResolvedCharacter`, `CoverConfig`, `CtaConfig`, `DebugSummary`) — dump these
before MS-08 so the sandbox fake `CompiledEpisode` can be made strict." Escalated to a literal,
ready-to-run shell script in the Implementation Guide (lines 290-301, §15 item 1: a `for s in
DebugSummary CoverConfig CtaConfig EpisodeMeta ResolvedVisual ResolvedCharacter` dump loop),
presented as "Non-E6 groundwork available NOW." **Absent from Rev C and Rev D:**
`grep -n "DebugSummary\|ResolvedVisual\|CoverConfig\|CtaConfig\|ResolvedCharacter"
SOW-phase-ms-materializer-split-master.md SOW-phase-ms-materializer-split-rev-D-closeout.md` → zero
hits in Rev C; Rev D's only related hit is an unrelated import name, `buildDebugSummary` (lines
61, 88 — a function that IMPORTS across the compiler/materializer boundary, not the schema-dump
task). The dump was never reported run, and the strict-fixture problem it was meant to fix was
instead resolved a different way — Rev C's `phase-ms-08-test-support-fix-2` (line 26) patches the
existing fixture's SEED value directly against `minimal-ir.json`, sidestepping the need for the
full heavy-schema dump. No rev states the dump task is now moot; it is simply never mentioned again.

## 3c — Claims asserted without a check

- **Rev D's completion claim (3a) is filed with two previously-OPEN decisions (B-1, B-2) never
  reconciled.** Rev D:213 ("Nothing in the compiler/materializer split is outstanding") follows
  directly from a cut ledger (§1) and a resolved-questions section (§6) that account for every
  question Rev C itself raised — but neither section, nor anywhere else in Rev D, mentions
  `07-emit-actions-json` or `MS-10`, both of which the Implementation Guide's own decisions table
  (lines 261, 263) still listed as OPEN one file earlier. The completion claim is not false on its
  own stated scope (the compiler/materializer boundary split, narrowly), but it is filed without
  acknowledging that two items the chain itself once called open decisions were dropped rather than
  decided.
- **The sandbox test count is asserted without a companion check string.** Rev A:327: "Current
  sandbox test count: **83/83** green." No command, no file, no gate is named alongside the number —
  contrast with Rev D's later live-gate claims (§3), which name the exact `make` target run and the
  exact observed counters (0 API calls, `26ms`, `musicEvents: 2`). Rev A's own doctrine (§9, line
  452) explicitly warns against exactly this pattern for the *live* gate ("Never claim the cross-repo
  gate is green when the log shows `Error 2`"); the sandbox number is not that violation (it is
  correctly scoped to "sandbox," not the live tree), but it is still a bare count with no runnable
  check attached in the document itself.

## 3d — Open questions answered in prose

- **Whether `resolve-overlays`' `ScreenshotPort`/capture route still matters — answered by asserting
  a sibling stream's own pivot, with no citation into that stream's artifacts.** Implementation
  Guide:217 (§9): "The screenshot/`ScreenshotPort`/`paper-anchor` capture route is **vestigial
  post-T6-pivot** (T6 made `paper-anchor` a thin `arxiv` source-card preset rendered via `@sa/image`
  SSR→PNG; capture is dead code)." The rest of §9's finding is grounded in this chain's own repo
  reads (the orchestrator comment, `04-resolve.ts`, `05-emit`, the dumped `OverlayVisualEventSchema`)
  — but the "vestigial post-T6-pivot" clause specifically names an external stream's (T6's) design
  decision as settled fact with no T6 file, line, or commit cited anywhere in this chain. No later
  file in this dir revisits or verifies it independently.
- **The Rev A `SCHEMA_VERSION` dispute is flagged for verification, then answered by citing another
  document's read rather than this chain's own re-grep.** Rev A:207-219 (§4) states the honest
  position — "re-grep before trusting; probably 5" — but its "best evidence" is "Rev 3's *direct
  read*" (a document outside this dir), not a grep run inside Rev A itself. The Implementation Guide
  later does re-grep it directly (line 109, citing `constants.ts:213`) and settles it at 7 — so this
  one resolves cleanly one file later, but Rev A's own contribution to the question was prose
  ("the direct read (5) is the best evidence on hand") rather than a check it ran itself.

## 3e — Blocked / held / deferred to a ruling, and whether a ruling landed

**No ruling was ever filed for this stream.** `zeo --inbox materializer-split` reports zero open,
zero answered-by-ruling, zero resolved, zero by-supersession — the formal ruling system never
touched this chain at any point. Every cross-stream blocker the chain names was instead resolved by
a direct **relay** between implementing streams, never a Master ruling:

- **resolve-overlays / OV, gated on the T6→E6→T10 collision program** (Rev A:482 "gated on T6";
  Implementation-Guide:226 "Gated on E6 settling"; Rev C:7 "The E6/T10 gate is LIFTED... The T10
  Claude's §9.1 relay... is received and adopted"). The gate was lifted by reading another stream's
  own SOW and adopting its stated convention (an additive schema bump), not by a ruling resolving a
  dispute between the two streams.
- **The MS-08 flip, deferred pending the E6 collision settling** (Rev A §10 "resolve-overlays...
  gated on T6"; Implementation-Guide §10 "Defer the flip until E6 lands + commits + a fresh `git`
  check"; Rev C §10 "No longer E6-gated"). Same pattern — resolved by re-reading the live tree, not
  by a ruling.
- **Two items remain explicitly open at the chain's own tail without any blocking mechanism named**
  (Rev D §8, lines 227-236): OV 8→9 portability ("independent of the split; still open") and the
  `video-human` live fixture (`recordings/rod/intro.mp4` + `closing.mp4` "still missing" — this
  exact live blocker is named in **every one of the 4 files**: Rev A:506, Implementation-Guide:201/
  234/264/303, Rev C:30-31, Rev D:233/269 — the only idea in this chain carried, unbroken, from the
  first file to the last, never dropped and never resolved). Neither is blocked on a ruling; both are
  simply unstaffed continuations the chain hands forward.

The B-1/B-2/B-3 items in 3b are, by contrast, never named as blocked, held, or deferred to anything
— they are not "awaiting a ruling"; they stop being mentioned, which is a different failure mode than
the ones this chain does explicitly track (§9's careful "gated on X, re-confirm at flip" language).
