---
sow: d1
rev: b
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 1
status: FINDING
lifecycle: RECON
project: ducktyper
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01.local
last_head_sow_repo: 690b5bf3de3e798c5eb51e0fb5b2466acd75c899
last_head_work_repo: 690b5bf3de3e798c5eb51e0fb5b2466acd75c899
issue_first: true
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'R1 (module extraction)' projects/ducktyper/sow/d1/D1-authoring-tooling-Rev2.md -> D1-authoring-tooling-Rev2.md:24:  wraps the identical object). lint imports the PURE Zod consts only. **R1 (module extraction)"
  - claim: d1-chain-never-cites-D1-C-obligation-that-D2-chain-charters-to-it
    state: FINDING
    commit: self
    check: "grep -rn 'D1-C' projects/ducktyper/sow/d1/*.md -> no output (exit 1); grep -n 'D1-C' projects/ducktyper/sow/d2/SOW-phase-d2b-watcher-Rev-2.md -> line 17: '§5 The six surface items are now D1-C's OWED interface contract to D2-B (Master-routed).'"
---

# D1-SOW-2 — archaeology recon (RECON-ONLY; D1 remains status CLOSEOUT per D1-SOW-1, unchanged by this filing)

D1-SOW-1 already made this stream board-visible (RESTING, CLOSEOUT) on 2026-08-07. This
SOW does not change that status — it is a second, deeper read of the full pre-schema chain
(`D1-authoring-tooling-Rev1.md` through `Rev8.md`, all 8 authored 2026-07-09, commit birth
order verified below) plus the schema-era `D1-SOW-1-schema-closeout-merge-verified.md`,
filed per RULING-241's chain-archaeology program. It extracts what D1-SOW-1's closeout pass
did not extract: dropped ideas, unchecked claims, prose-answered questions, and a cross-stream
silence D2's own archaeology (`D2-SOW-3-archaeology-recon.md`) surfaced from the other side.

## 0. Birth order (git birth-commit order lies; verified with `--follow` + commit timestamps)
All 8 Rev files' visible add-commit is the `projects/` restructure (`9ea53bc`, 2026-08-02),
which moved pre-existing files and is NOT their birth. `--follow` plus each origin commit's
`git show -s --format='%ci'` gives the true order, all 2026-07-09:
1. `9afe567` 13:10:08 +0100 → Rev1, Rev2 (same commit)
2. `8293445` 16:47:22 +0100 → Rev3, Rev4 (same commit)
3. `4242092` 17:19:41 +0100 → Rev5
4. `212df36` 17:56:54 +0100 → Rev6, Rev7, Rev8 (same commit)
5. `261fbea` 2026-08-07 → `D1-SOW-1-schema-closeout-merge-verified.md` (schema-era)
9 files read to EOF, none truncated.

## 1. 3a — DoD as first stated vs. what the last rev claims
**First stated**, `D1-authoring-tooling-Rev1.md:17`: "D1-A — operator authors ONE NEW
daily-post `.md` COLD against the skill, no source reading, and it compiles + renders.
D1-B — a malformed post yields a located, suggestioned error <1s; a valid post exits 0."

**Last rev claims**, `D1-authoring-tooling-Rev8.md:63`: "D1 STATUS: DONE. Engineering
complete, merge landed + honestly measured + record corrected to the bytes. No further D1
blocks." But the same file, two lines earlier (`Rev8.md:60-61`), names the actual DoD as
still outstanding: "Operator DoD (D1-A cold-authoring render, D1-B loop-use) and issue #1
unchanged and unblocked." **DONE is declared for engineering, not for the stated DoD.**
`D1-SOW-1-schema-closeout-merge-verified.md:104-105` (the schema-era closeout) independently
confirms the gap at filing time: "the operator's two DoD renders (D1-A cold-authoring, D1-B
loop-use - perceptual, §8 checkpoint 1, never self-graded)." A corpus-wide grep for
`cold-authoring` outside `sow/d1/` returns nothing — no operator confirmation of the actual
DoD exists anywhere in the ducktyper corpus as of this read.

## 2. 3b — dropped ideas (raised, then absent from every later rev; grepped, not remembered)
**(i) R1 module-extraction seam-cleanup.** Raised `D1-authoring-tooling-Rev2.md:25-26`
("R1 (module extraction) is QUEUED as a named seam-cleanup charter, brief = Rev 1 Finding
2"), carried as a WHAT-REMAINS line through `Rev5.md:93`, `Rev7.md:74`, and
`D1-SOW-1-...md:107`. Never delivered inside this chain. `grep -rln "format-vocabulary
triplication" projects/ducktyper/sow/` outside `d1/`/`d2/` hits only
`platform/PH1-UPDATE-002-A1-closed-A2-diagnosis.md` and
`platform/platform-SOW-1-archaeology-recon.md` — incidental mentions, not a landed fix. No
chartered dir found under this name; open as of this read.

**(ii) `content-collections.ts` type-unchecked gate gap (`TS2769`).** Raised
`D1-authoring-tooling-Rev5.md:71-75`, repeated `Rev6.md:68-71` — then absent: `grep -n
"type-unchecked\|TS2769" Rev7.md Rev8.md D1-SOW-1-...md` → no output. Dropped from the
closing rev and from the schema-era closeout without resolution or re-affirmation.

**(iii) `eslint.config.mjs` insert cosmetic** (misplaced node-globals block). Raised
`Rev5.md:77-79`, repeated `Rev6.md:72-74` — then absent identically from `Rev7.md`,
`Rev8.md`, `D1-SOW-1-...md` (same grep as ii, zero hits). Dropped the same way.

**(iv) §13 dated-status-header retro-fit on Rev1–4.** Flagged `Rev5.md:7-11` ("they should
get the retro-fit header appended... Flagged for Master"), carried WHAT-REMAINS at
`Rev5.md:93`, `Rev7.md:74`, `D1-SOW-1-...md:107-108` ("recorded, not performed here"). Direct
read confirms it: `Rev1.md`, `Rev2.md`, `Rev3.md`, `Rev4.md` carry no `**Created:**` header
at all — `grep -n "^\*\*Created:\*\*" projects/ducktyper/sow/d1/*.md` hits only `Rev5.md:3`,
`Rev6.md:3`, `Rev7.md:3`, `Rev8.md:3`. Never delivered.

**(v) Cross-stream — the "D1-C owed interface contract" is invisible to D1's own chain.**
`D2`'s chain charters an obligation TO D1 (Postiz scheduler surface: base URL, auth+`.env`
key, schedule endpoint+payload, channel-identity mapping, idempotency-key support, 2h-cadence
anchor), Master-routed, per `projects/ducktyper/sow/d2/SOW-phase-d2b-watcher-Rev-2.md:17,40-41`:
"§5 The six surface items are now D1-C's OWED interface contract to D2-B (Master-routed)."
This charter **never appears anywhere in D1's own 9-file chain**: `grep -rn "D1-C"
projects/ducktyper/sow/d1/*.md` → zero hits; `grep -n -i "schedule endpoint\|base url\|
idempotency\|channel identity\|2h-cadence" projects/ducktyper/sow/d1/*.md` → zero hits.
`D1-authoring-tooling-Rev1.md:16` names D1's charters as "D1-A + D1-B" only, and every
subsequent rev repeats only those two. D2's own archaeology independently confirms the same
absence from its side, `D2-SOW-3-archaeology-recon.md:108-112`: "Never delivered by D1-C to
either chain (no grep hit for any of 5.a-5.f being satisfied anywhere in
`projects/ducktyper/`); mooted rather than resolved when c4 was shelved." This recon confirms
from D1's own bytes: the chain does not merely fail to deliver D1-C — it never once
acknowledges the obligation exists, and closes out DONE/CLOSEOUT without mentioning it.

## 3. 3c — claims asserted without a check
**(i) The DONE/CLOSEOUT status rests on "engineering complete," not the stated DoD** — see
§1 above; `D1-authoring-tooling-Rev8.md:63` and `D1-SOW-1-...md:9` (`status: CLOSEOUT`) both
assert a resting/finished state while the behavioral acceptance criterion
(`D1-authoring-tooling-Rev1.md:17`) has no recorded check anywhere in the corpus.

**(ii) "Master accepted the merge on the P-b delta" / "Master F-c" / "Master ruled P-b" are
asserted without a citable ruling artifact.** `D1-authoring-tooling-Rev8.md:4-5`,
`Rev7.md:11`, and `Rev5.md:81` each state a Master decision as settled fact; none cites a
`ruling/RULING-NNN` file or quotes a decision line. `grep -rl "P-b\|a7f1cb4d"
projects/ducktyper/ruling/` → only `RULING-112-d2-was-reseated-not-abandoned.md`, unrelated to
D1. `D1-SOW-1-schema-closeout-merge-verified.md:111-117` (§F) already names this exact gap as
its "one soft spot": the acceptance is "recorded as a chat-ruling folded into the SOW body...
rather than a numbered `ruling/RULING-NNN` artifact." This recon independently re-confirms the
gap still holds at this later read.

**(iii) Rev7's own F-b measurement instrument was itself a false green, self-caught one rev
later.** `D1-authoring-tooling-Rev7.md`'s red-set diff step [4] reported "IDENTICAL: real
error set unchanged, 0 vs 0" — `D1-authoring-tooling-Rev8.md:46-55` (§8.1c) names it outright:
"a FALSE GREEN: its `  error  ` spacing filter matched NOTHING, so it compared two empty
sets... Caught because 0-vs-0 did not reconcile with the 66 rule-hits in the adjacent
section." The underlying F-b verdict (D1 introduced zero new red) survives re-derivation, but
the claim as first written (Rev7) was an unverified/wrong-instrument PASS for one full
revision before a second instrument disagreement caught it.

## 4. 3d — open questions answered in prose (inline, no separate ruling doc)
- Q at `D1-authoring-tooling-Rev1.md:191-194` (§8, three questions: export-fork R3 vs R1,
  skill path, lint-moments home) → A at `D1-authoring-tooling-Rev2.md:20-34` (§1 MASTER'S
  RULINGS: R-1/R-2/R-3). Clean same-chain Q&A, no artifact needed (CLAUDE.md's own
  §CHANNEL-DISCIPLINE crash test passes — it IS in the chain).
- Q at `D1-authoring-tooling-Rev4.md:64-77` (§E2.3, F-a/F-b/F-c ruling requested) → A referred
  to only as "Master F-c, applied throughout" at `Rev5.md:81` — no ruling text quoted; see
  §3-ii above.
- Q at `D1-authoring-tooling-Rev6.md:17-26` (§M, clear the merge + choose the F-b protocol
  P-a/P-b/P-c) → A referred to only as "Master ruled P-b" at `Rev7.md:11` — same pattern, no
  ruling text quoted; see §3-ii above.

## 5. 3e — blocked/deferred items, and whether a ruling landed
- **Rev3's escalation (E-a/E-b/E-c, gate-red root cause), `Rev3.md:53-61`.** E-a was chosen
  and EXECUTED (`Rev4.md:19-25`) but FAILED and falsified the diagnosis it was chosen against;
  superseded by a second ask (F-a/F-b/F-c, `Rev4.md:64-77`). No numbered ruling ever landed for
  either ask — both resolved only as in-chain prose citations (§4 above).
- **F-a (the real projectService lint-infra fix) — still fully open.** Named "the true
  sprint-wide merge gate" at `Rev7.md:62-63`, given a baseline data point at `Rev8.md:34-42`,
  "handoff clean for F-a" at `Rev8.md:65`. `find`/`grep` across `projects/ducktyper/sow/` and
  `projects/ducktyper/ruling/` for a chartered lint-infra stream or a ruling citing F-a → none
  found. Open as of this read.
- **§13 retro-fit header on Rev1–4** — flagged `Rev5.md:7-11`, never executed (§2-iv above).
  No ruling landed either way.
- **R1 module-extraction seam-cleanup** — queued `Rev2.md:25-26`, never picked up by any
  located stream (§2-i above). No ruling landed.
- **D1-C interface contract (cross-stream).** Per D2's own archaeology
  (`D2-SOW-3-archaeology-recon.md:169`): "never delivered; effectively mooted rather than
  resolved when c4 was shelved by RULING-112 §3." From D1's side, this recon confirms D1's
  chain shows no record of ever being asked, tasked, or blocked on it (§2-v above) — the two
  chains' accounts of this obligation do not merely disagree on delivery, one of them (D1) has
  no record the obligation was ever routed to it at all.

## 6. Self-check
Every citation above was re-grepped in this session immediately before filing; the commands
and their outputs are pasted inline above, not paraphrased from memory.
