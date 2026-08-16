---
sow: T-5
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 1f0cb0c
last_head_work_repo: 1f0cb0c
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'videoShape species cross-check' projects/ducktyper/sow/T-5/T5-COMPLETE.md → hit at line 91; grep -n 'species cross-check' projects/ducktyper/sow/T-5/SOW-T5-phase-e1-video-overlay-CLOSEOUT.md → no match (absent from the later, more complete chain document)"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — T-5 (`phase-e1-video-overlay`)

RULING-241 chain-archaeology program. This stream was DARK (`UNKNOWN-rev`, invisible to
`zeo --triage`, confirmed `UNKNOWN-rev ducktyper/T-5` this session; `zeo --locate T-5` reports
"latest: none carry an integer n: - walk the chain by hand"). 2 files, both already carrying
schema frontmatter from an earlier auto-migration (`migrated_by: gemma4:latest · 2026-08-02 ·
sow-lint 0.26.0`) — but the migration stamped placeholder literals (`n: unknown - pre-schema
prose`, `work_repo: unknown - pre-schema prose`, `requested_by: unknown - pre-schema prose`)
that a board parser cannot read as a numeric `n:`, which is why the stream stayed dark despite
having frontmatter. Both files read to EOF this session (364 lines + 102 lines) — count matches
disk (`ls` shows exactly 2 files in the dir).

`zeo --inbox T-5`: 2 documents, 0 open · 0 answered-by-ruling · 0 resolved · 0 by-supersession —
no ruling-request machinery ever touched this chain. No `learnings/T-5/` dir exists (checked via
`ls`).

## Birth order — git-corpus-entry order LIES here; content order is the ground

`git log --diff-filter=A --format='%h %ad %s' --date=short` per file:
- `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md` → `9ea53bc 2026-08-02` (the projects/ restructure
  commit) — but its actual first entry into the corpus is the bulk-import commit
  `2995b5d 2026-06-16 "adding all the sows that were before there"` (the restructure only moved
  it; `git log --all` on the path resolves to `2995b5d` before `9ea53bc`).
- `T5-COMPLETE.md` → first entered this corpus at `f990395 2026-07-09 "docs-sort: add 9
  relocated process docs to sows"`.

So by **corpus-entry date**, the CLOSEOUT file (2026-06-16) predates COMPLETE (2026-07-09). But
this is a false order: `T5-COMPLETE.md:15-17` carries a `MOVED-FROM` provenance comment —
`sovereignagents-platform/docs/sow/T5-COMPLETE.md`, `last-code-commit: e7c02fbf`, `moved-by:
DOCS-SORT (SOW-02-Rev2)`, 2026-07-09 — proving it lived in a **different repo** until DOCS-SORT
relocated it; its corpus-entry date measures the move, not the authoring. The file's own dated
status header (`T5-COMPLETE.md:18`) states `**Created:** 2026-05-31 · **Last-updated:**
2026-05-31`, and its body never mentions the `videoShape` mechanism at all. The CLOSEOUT file's
own **Status date** (`SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:17`) is `2026-06-01`, and its
body documents `videoShape` shipping as the terminal cut (`…-videoshape-thread`,
`2026-06-01T16:47Z`, line 108). **True content order: `T5-COMPLETE.md` (2026-05-31, pre-
videoShape) → `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md` (2026-06-01, videoShape shipped)** —
the reverse of both files' corpus-entry dates. This is exactly the fx-6-precedent trap: git
entry-order and filenames both lie; only the documents' own internal dated claims order them.

**Referenced-but-absent documents, recorded not chased (out of this stream's dir, per circle of
control):** `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:19-22` says it "Supersedes for ongoing
work: SOW Rev 20 (the plan)… and `SOW-videoshape-thread.md` (the final cut — now shipped)."
`T5-COMPLETE.md:24-26` cites `SOW-Rev20-AmendmentA-audio-pipeline.md` and
`SOW-Rev20-AmendmentB-t5-acceptance.md` as "authoritative acceptance." None of these three named
files live in `T-5/`. A corpus-wide grep (this session) finds the two Amendment docs living under
`projects/ducktyper/sow/master/` (`SOW-Rev20-AmendmentA-audio-pipeline.md`,
`SOW-Rev20-AmendmentB-t5-acceptance.md`) and the "Rev 20" plan content inside
`projects/ducktyper/sow/master/SOW-Historic.md` — that is a **different stream's** chain
(`master`), not T-5's, so this fact-finder does not read it further; recorded here as a
traceability pointer only. A literal file named `SOW-videoshape-thread.md` does not exist
anywhere in the corpus (grepped, zero hits) — the CLOSEOUT's "Supersedes" line names a document
that was never filed as its own file; the actual work it describes survives only as one line in
the CLOSEOUT's own §1 tarball trail (line 108).

## 3a — The DoD as first stated, and what the last rev claims

First-stated (content-earliest, `T5-COMPLETE.md`): no formal DoD line — it is itself a completion
record — but it names the chain's one open item, `T5-COMPLETE.md:78-84`: **"The one remaining
hand-off. `--allow-placeholders` CLI surface"** — the *behavior* ships, the CLI *flag* does not,
because "`cli.ts` calls `compile()`, and `compile()` does not run materialization." Stated as "the
only item between T5-as-shipped and the full original deliverable list."

Last rev's claim (content-latest, `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:35,45`): **"T5 is
functionally and cosmetically complete"** / **"Nothing in T5 is outstanding."** This resolves
`T5-COMPLETE.md`'s flagged gap: the tarball trail lists a
`phase-e1-video-overlay-allow-placeholders` cut (`CLOSEOUT:84`) and acceptance criterion 10
(`CLOSEOUT:255`) reads "missing MP4 → E default, W with `--allow-placeholders` ✅ (Seam 2)" — so
within this chain the one item COMPLETE flagged as remaining is claimed shipped by CLOSEOUT.

## 3b — Ideas raised and dropped

`T5-COMPLETE.md:89-95` ("Other tracked follow-ups (out of T5 by design)") names three items that
do **not** appear anywhere in the later, more complete `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md`
— grepped for each key phrase, zero hits in the later file, and none of `CLOSEOUT`'s own §6/§7
follow-up lists (lines 263-296) restates them under any name:

**i. `videoShape` species cross-check in compiler cross-validate.** Raised `T5-COMPLETE.md:91-92`:
"not in content-collections — species isn't loaded there. Amendment B §B.2 #8." `grep -n "species
cross-check" SOW-T5-phase-e1-video-overlay-CLOSEOUT.md` → no match, despite that file having an
entire §2/§3 devoted to the videoShape mechanism (lines 117-189) — the cross-check idea is not
among the "divergences" or the §7 follow-ups list.

**ii. `.placeholder` marker for missing clips.** Raised `T5-COMPLETE.md:93`: "if useful. Amendment
B §B.1.3." `grep -n "placeholder" SOW-T5-phase-e1-video-overlay-CLOSEOUT.md` matches only
`allow-placeholders` (the CLI flag, a *different*, already-shipped mechanism — a boolean gate, not
a marker file for a missing clip). The `.placeholder`-marker idea itself is absent.

**iii. Amendment A's four deferred audio seams.** Raised `T5-COMPLETE.md:94-95`: "05.66
audio-postprocess, 05.9 transcript artifact, re-mux, long-form." `grep -n "05.66\|audio-postprocess\|re-mux\|long-form\|transcript artifact"
SOW-T5-phase-e1-video-overlay-CLOSEOUT.md` → no match. CLOSEOUT's own §7 "Scheduled follow-ups"
(lines 284-296) lists a different set (`convention-scaffolding-generator`,
`convention-variant-coverage-invariant`, a T16 hygiene revert, and Rev 20 §12.2's Case C/D +
`suppressBubble`/`suppressCaptions` + `voice.yaml` optionality + MP4 metadata-cache + build-time
codegen) — none of these four seam names appear among them.

No reason for the drop is stated anywhere in either file; the later document simply supersedes the
earlier one (per its own line 19-22 supersession claim) without carrying these three items forward
or explaining their absence. All three are only traceable via `T5-COMPLETE.md`'s citations to
`SOW-Rev20-AmendmentA/B` documents, which live in the `master/` stream's dir, outside T-5's own
chain (see birth-order section above).

## 3c — Claims asserted without a check

- `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:42-43`: "The tree is **green**: `make verify-full` /
  `tsc -b` and `make lint:ci` (`--max-warnings=0`) pass as of the last applied cut" — asserted with
  no pasted command output or log anywhere in the file.
- `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:244-256` (§5 acceptance table): eleven criteria marked
  ✅, including "1 `typecheck` 0 ✅", "4 `make verify` 0 ✅", "5 harness `video-overlay/default`
  renders ✅" — all asserted, none accompanied by a pasted run in this document.
- `T5-COMPLETE.md:99`: "`make verify-full` green; `.sa-applied-tarballs.log` contains the T5 cuts."
  — same pattern, asserted-unverified within this file.
Consistent with genre (pre-schema completion-record prose, not a `ledger:`-bearing SOW), but per
RULING-241 §2c these are recorded as SHIPPED/done claims carrying no runnable proof inside the
chain itself.

## 3d — Open questions answered in prose

- `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:173-177` (Divergence 3): the implicit question "is the
  video-character bubble showing the right text (authored line vs. ASR transcript)?" is answered
  in prose, not by a check: "The operator reports the bubble as 'correct,' so this is **an open
  product decision (§6), not a bug**." The answering line is an operator verbal report, recorded
  here as prose, with no ticket/ruling attached.
- `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:278-280` (§6 item 4, "Rod's role"): the question
  "is Rod (video-human) a teacher or a host?" — raised by "Rev 20 §6.1's draft bible said `role:
  teacher`" — is answered directly in this file's own prose: "as-built role is host/narrator...
  Do not merge them or 'fix' Rod into a teacher." No ruling is cited; the answer is asserted as
  locked cast by the document itself.

## 3e — Blocked / held / deferred to a ruling

`zeo --inbox T-5` returns 0 open · 0 answered-by-ruling · 0 resolved · 0 by-supersession — no
ruling ever engaged this chain (consistent with its content predating the ruling/ledger regime;
both files are pre-schema prose auto-migrated later). `SOW-T5-phase-e1-video-overlay-CLOSEOUT.md`
§6 ("Deferred product decisions") explicitly defers three items to **the operator**, not to a
formal ruling, and none is closed anywhere in this two-file chain:
1. Bubble text source for video characters (`CLOSEOUT:265-270`) — "confirm first" language, still
   open at chain's end.
2. Reveal drift when authored ≠ spoken (`CLOSEOUT:271-273`) — "watch it if a future script/take
   diverge a lot," no resolution recorded.
3. `RodVariant` seed is just `"default"` (`CLOSEOUT:274-277`) — "to make the Seam-1 typecheck guard
   actually constrain real variants, add `intro`/`closing`..." — not done anywhere in this chain.
The chain's own closing instructions confirm these are still open at the tail:
`SOW-T5-phase-e1-video-overlay-CLOSEOUT.md:350-351` ("If the operator wants to act on §6..., those
are small, well-scoped cuts — raise them, don't guess the decision"). No later file in this dir
picks any of the three up.
