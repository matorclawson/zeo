---
sow: seam
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: SEAM-01-SOW-Brand-Engine-Seam-Rev9.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: 8bbebf5
last_head_work_repo: 8bbebf5
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'CLOSING SOW' projects/ducktyper/sow/seam/SEAM-01-SOW-Brand-Engine-Seam-Rev9.md → hit at line 1; grep -n 'One chartered cut remains' same file → hit at line 10"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — seam (SEAM-01: the brand/engine seam)

RULING-241 chain-archaeology program. This stream was DARK (pre-schema, 9 files, invisible to
`zeo --triage`/`zeo --board`). Read all 9 files to EOF this session — count matches disk (`ls`
confirms 9 `SEAM-01-SOW-Brand-Engine-Seam-Rev{1..9}.md` files, no others). `zeo --inbox seam`
returns 9 documents, 0 readable (pre-schema, not counted), 0 open/answered/resolved — no
`RULING-NNN` traffic touches this chain anywhere (its own internal "R1"–"R6" rulings are
Master-in-SOW rulings, a different, pre-dating mechanism — see 3e). No `learnings/seam/` dir
exists (confirmed via `ls learnings/`).

**Note on this stream's role in doctrine (context, not a finding):** canonical `claude-md/CLAUDE.md`
cites a "SEAM" precedent twice — the §3 assumption-delta example ("the SEAM series-field ruling —
'is this a brand fact or content?'") and §14's illustrative ledger entry `claim:
the-seam-is-complete / check: <empty> # ← This is the SEAM failure. Rejected." Both are grounded in
this chain's own bytes, cited below (3b for the series field; 3c for the completion claim).

## Birth order (schema check first, RULING-098 not needed — this chain IS schema-shaped prose:
titled `SOW`, carries an explicit `## Revision line` continuity protocol in every rev from Rev 2
on, and states its own status/DoD per rev — read and cited as a SOW chain, just pre-`YAML-frontmatter`
era)

`git log --all --diff-filter=A --format='%h %ad %s' --date=short` on the CURRENT path
(`projects/ducktyper/sow/seam/...`) returns one identical commit, `9ea53bc 2026-08-02` (the
`projects/` restructure), for all 9 files — that commit is a bulk mechanical move, not authorship.
Following with `--all` to the PRE-restructure path (`sow/seam/...`) recovers true birth: Rev1–4 born
together at `a100dc2` (2026-07-07T01:58:25-07:00, "adding various sows"), Rev5–7 together at
`7c6cfec` (2026-07-08T19:10:47+01:00), Rev8 at `a51e2bd` (2026-07-08T20:12:18+01:00), Rev9 at
`5e052f0` (2026-07-08T21:52:58+01:00, commit subject itself: "SEAM-01 SOW Rev9 (closing): merge
landed, SHA mapping, W3 closed, retirement ritual"). Strict chronological order across all four
birth commits matches the filename order Rev1→Rev9 exactly — this is the rare chain where the
filenames do NOT lie, confirmed by re-deriving from timestamps rather than trusting the numbers.
9 files, birth order: Rev1, Rev2, Rev3, Rev4, Rev5, Rev6, Rev7, Rev8, Rev9.

## 3a — The DoD as first stated, and what the last rev claims

First-stated DoD (`Rev1:250-255`, §6): "descriptor + fail-closed loader landed with tests; HUD
fully descriptor-driven with byte-identical migration proven; the two-brand render judged PASS by
the operator; W1–W4 retired or explicitly re-chartered with evidence; BRAND-SEAM.md filed; platform
`verify-full` at the then-current pin; rebased + `--no-ff` merged on Master's clearance; handoff
note with warts/lessons. No push without Master."

Last rev's claim (`Rev9:1,6-10`): title is "**Rev 9: CLOSING SOW** (stream complete)"; body:
"MERGED, certified, retiring. Merge `1c0d6314` (--no-ff), double verify-full green at full depth,
zero variance, pushed to arxiv and fast-forwarded to main in the same breath. feat/54-arxiv
retired; all future branches cut from main. **One chartered cut remains (R6 atom), then retirement
ritual.**" Cross-checked against the DoD's own bar: merge ✓ (`Rev9:7`), verify-full double-green ✓
(`Rev9:7`), BRAND-SEAM.md filed ✓ (`Rev6:33`, "docs/BRAND-SEAM.md committed"), two-brand render PASS
✓ (`Rev8:24`, "operator-confirmed: cannot be mistaken for the same brand"), byte-identical migration
✓ (`Rev4:28-30` sha256 match, reproven `Rev8:17-19` against the same hash at the post-Gate-2b tip) —
but "W1–W4 retired or explicitly re-chartered" is only PARTIALLY true at the moment Rev9 declares
the stream complete: W4 is neither retired nor merely re-chartered-and-shelved, it is chartered,
approved, and fully designed (`Rev9:85-99`, §R6) **but explicitly not yet built** — see 3c.

## 3b — Ideas raised and dropped

**i. The `series` content field's brand-vs-content disposition — raised Rev5, answered Rev6, the
chain's own doctrine-shaped moment.** Raised `Rev5:86-97` (§F, F-1, RULING REQUESTED): the video
schema's required `series` field had silently been carrying a brand fact (the HUD nameplate) that
survived a full brand-as-data migration undetected by any green gate — only exposed when a SECOND
brand rendered and still said "SOVEREIGN AGENTS" (`Rev5:43-54`, §L, "the render's own discovery").
Three options given (`Rev5:88-90`): retire from schema, repurpose as genuine content, or leave
inert. Answered `Rev6:11-17` (§P4, commit `664d34e0`): `series` made OPTIONAL content metadata in
all three schema homes, with a code-side brand default (`cc.ts:451`, `default("Sovereign Agents")`)
removed as part of the same ruling. Grepped forward: `series` does not recur as an OPEN question
anywhere after Rev6 (`grep -n series SEAM-01-SOW-Brand-Engine-Seam-Rev7.md
SEAM-01-SOW-Brand-Engine-Seam-Rev8.md SEAM-01-SOW-Brand-Engine-Seam-Rev9.md` → zero hits in Rev7/
Rev8, three in Rev9 at lines 18/108/110 — all three RETROSPECTIVE: a commit label "Part 4A series"
and two references to "the series-nameplate leak" in §RECORD's closing lesson list, not a reopened
question) — fully closed, not dropped. (This is the incident canonical CLAUDE.md's §3 assumption-delta example names
directly.)

**ii. F-3 (TopChrome/template-interior `colors.*`/`fonts.*` still on the `@sa/brand` barrel,
outside the descriptor) — raised Rev5, PARTIALLY pulled into scope Rev7, its remainder never
mentioned again.** Raised `Rev5:98-104` (§F, "recorded, remaining migration surface... required
knowledge for the next brand with a different ground"). Rev7 (`Rev7:45-52`, §D3) pulls the SHELL
slice in (VideoShell/TopChrome's `ground.*`) but draws an explicit "SCOPE FENCE": "template-interior
`colors.*` beyond the shell remains F-3-remainder, recorded not built." Grepped Rev8 and Rev9 for
"F-3": zero hits in either file (`grep -n 'F-3' SEAM-01-SOW-Brand-Engine-Seam-Rev8.md
SEAM-01-SOW-Brand-Engine-Seam-Rev9.md` → empty). The remainder is never retracted, closed, or
re-chartered by name after Rev7 — it simply stops being mentioned, with no ruling and no successor
stream named to inherit it in this chain.

**iii. FORK-COLORS (the deprecated `colors.ts` vs canonical `designTokens.ts`, drifted keys and
values) — raised Rev2, chartered with a trigger Rev3, folded into the standing-doc record Rev4–6,
never triggered inside this chain.** Raised `Rev2:55-80` (§F, F1, "the material discovery"). Ruled
`Rev3:26-32` (§M, R1c): explicitly OUT of scope, "unify AFTER SB's phase lands," filed as a named
wart with the full consumer map. Re-confirmed as a standing filing at `Rev4:168`, `Rev5:120`,
`Rev6:38`. No later rev in this chain reports SB's phase landing or the trigger firing — the
unification cut is named and current-with-a-condition, never dropped-without-reason, but also never
executed within this chain's 9 files.

**iv. The zod version split (`episode-ir` on `^3.23.0` vs the hoisted `4.3.6`) — raised once Rev4,
never mentioned again.** `Rev4:158-159` (§W): "NEW (observation, not SEAM's lane): episode-ir
declares zod ^3.23.0 while the hoisted install is 4.3.6 — possible dual-zod/stale range; for
PH1/MH." Grepped Rev5 through Rev9 for "zod": zero hits (`grep -n zod SEAM-01-SOW-Brand-Engine-Seam-Rev5.md
SEAM-01-SOW-Brand-Engine-Seam-Rev6.md SEAM-01-SOW-Brand-Engine-Seam-Rev7.md
SEAM-01-SOW-Brand-Engine-Seam-Rev8.md SEAM-01-SOW-Brand-Engine-Seam-Rev9.md` → empty). Correctly
handed off outside SEAM's own lane at the moment it was raised, but this chain carries no record of
PH1/MH ever receiving or closing it — a clean handoff with no receipt.

**v. "Novel faces" (a display face outside the already-vaulted set) for AIPE — raised Rev7,
implicitly avoided (not resolved) by Rev9.** `Rev7:57-58` (§D3): AIPE's display face uses "an
ALREADY-vaulted family... novel faces are a PH1-Part-C coordinated add, flagged not built." Rev9's
`§FONTS` (`Rev9:78-83`) reports AIPE's Source Serif face resolving through the existing vault
system — confirming the novel-face path was never exercised, not that it was resolved. The
PH1-Part-C coordination item raised in Rev7 has no disposition anywhere in Rev8 or Rev9.

## 3c — Claims asserted without a check

**The flagship instance — Rev9's own "stream complete" framing contradicts its own body.**
`Rev9:1`: "# SOW — SEAM-01 — **Rev 9: CLOSING SOW** (stream complete)". `Rev9:6-10`: "MERGED,
certified, retiring... **One chartered cut remains (R6 atom), then retirement ritual.**"
`Rev9:101-104` (§RETIRE): "## §RETIRE. Ritual (**after the atom lands**) Nothing held...; worktree
removed; branch refs deleted; SOW chain Rev 1–9 filed here as the stream's permanent record" — i.e.
the retirement ritual described is conditional and, on this chain's own words, had NOT yet executed
at the moment the title declares the stream "complete." §R6 (`Rev9:85-99`) is a fully-designed,
Master-approved build plan for a fresh worktree (`feat/seam-format-atom` off `origin/main` at
`1c0d6314`) — not a landed change. No Rev 10 (or any later file) exists in this 9-file dir recording
R6's landing, its commit, or its gate result. This chain is the concrete ground for canonical
CLAUDE.md §14's illustrative example (`claim: the-seam-is-complete / check: <empty> # This is the
SEAM failure. Rejected`): a completion claim made before the chain's own stated bar (Rev1's DoD:
"W1–W4 retired or explicitly re-chartered") was fully met, with no subsequent SOW closing the gap.

**Secondary instance — several in-chain rulings (R5, D1–D6) are acted on with no ruling text ever
recorded in this SOW chain.** Contrast Rev3 (`Rev3:19-85`, §M), which explicitly transcribes
Master's R1–R4 rulings into the chain ("they arrived via operator relay; this Rev makes the SOW
lineage the authority," `Rev3:9-10`) — a deliberate practice this chain itself names. R5 (Gate-2
brand-selection mechanism, asked `Rev4:97-119`) has no equivalent recorded ruling anywhere in
Rev5–9; Rev5 simply proceeds as built ("Constraint-1 field proof (R5a)", `Rev5:33`), implying option
(a) was approved, but the approval itself is never transcribed. Same pattern for D1–D6 (asked
`Rev7:88-92`, "Ask: Rule D1–D5... SEAM builds on receipt"): Rev8 reports "GATE 2b PASSED" as if
ruled, with no recorded ruling text. Grepped for any "Master rules D1" / "R5 approved" style line in
Rev5 or Rev8: none found.

## 3d — Open questions answered in prose

- `Rev2:243-244` (§R, R1 sub-question): "does the VALUE drift (F1: foregroundDim differs) raise (c)
  into scope, or is recorded-and-chartered enough?" → answered `Rev3:26-32` (§M, R1): recorded-and-
  chartered is enough — FORK-COLORS filed with a trigger, unification stays out of scope.
- `Rev2:245` (R2), `Rev2:246-251` (R3), `Rev2:252-253` (R4) → each answered directly in `Rev3:43-75`
  with explicit "APPROVED" / "APPROVED with rider" language naming the section.
- `Rev8:77-79`: "Curation Q for Master: the social stripe is a separate commit... keep as its own
  line, or squash into Gate 2b pre-merge? SEAM has no preference." **Never answered in prose
  anywhere in Rev9** — only inferable from the SHA-mapping table (`Rev9:15-24`), where both
  `137a6006`→`a2a94008` and `2bf1008b`→`a5c4fa08` survive as distinct post-rebase commits, implying
  "kept separate" was the outcome, but no rev states the decision in words.
- `Rev1:114` (§4 Part 1): "Report the surface to Master with a proposed descriptor shape BEFORE
  building" — the surface report and proposal are `Rev2` in full (§F/§P); the ruling response is
  `Rev3`. Not a dropped question, cited here only because it is the chain's clearest recon→ruling
  round-trip example.

## 3e — Blocked, held, or deferred, and whether a ruling landed

- `Rev2:9-11` states `Status: BLOCKED on Master's rulings (§R)` — resolved by `Rev3`'s recorded R1–R4
  rulings (`Rev3:19-85`), which explicitly document that they "arrived via operator relay" and this
  Rev "makes the SOW lineage the authority" (`Rev3:9-10`) — i.e. the block was real and the ruling
  landed IN this chain's own record, unlike R5/D1-D6 (see 3c).
- `Rev4:11` states `Status: blocked only on R5` — R5 (`Rev4:97-119`) is never recorded as ruled
  in-chain (see 3c secondary instance); Rev5 simply proceeds built on option (a).
- FORK-COLORS (`Rev3:120-128`, §W): explicitly deferred to a NAMED TRIGGER ("unify AFTER SB's phase
  lands"), not to a ruling-request — no `RULING-NNN` traffic exists for this chain (`zeo --inbox
  seam` confirms 0 open/answered/resolved), and no later rev in this chain reports the trigger
  firing.
- R6/the vocabulary atom (`Rev6:43-64` asked, `Rev9:85-99` re-stated as approved-and-designed):
  this is the chain's one item explicitly "deferred past merge for focus" (`Rev9:85`) with a named
  future branch — genuinely open at the chain's end, not resolved and not abandoned; see 3c and the
  stub's `carry_forward:`.
