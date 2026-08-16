---
sow: llmals-ls
project: ducktyper
n: 1
rev: a
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: none
status: FINDING
lifecycle: RECON
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01
last_head_sow_repo: f8f059cca5e34acd7246dce7a83b4bcc05286f7a
last_head_work_repo: 65e5f31e1a65e7592a7cf8285d1a5a57347e1a33
issue_first: true
# CHAIN-ARCHAEOLOGY (RULING-241), DARK-TIER pass — a genuinely separate, never-registered
# stream. 33 files, `SOW-phase-ls-llm-language-server*.md`, filed physically inside
# projects/ducktyper/sow/llmals/ (a dir that IS board-visible under the UNRELATED stream
# `llmals-hud`, already archaeologized this session at llmals-hud-SOW-58, which explicitly
# scoped this cluster OUT of its own recon — see s0 below). True identity determined from
# content + a landed ruling, not inferred: RULING-054 (2026-07-22) names this cluster
# "llmals-ls / the LS lane" and directs that new filings from it keep their own prefix in
# the SAME dir — the dir does not split. This filing is that first prefixed filing.
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'the extension slot was DROPPED (rule-of-three ruling)' projects/ducktyper/sow/llmals/SOW-phase-ls-llm-language-server-rev-c.md -> hit at line 9"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# llmals-ls SOW-1 — archaeology RECON (RULING-241, DARK-tier)

## 0 — Identity: why `llmals-ls`, why this dir, why not ep01's chain

**The cluster.** 33 files, `find projects/ducktyper/sow/llmals -iname "SOW-phase-ls-*"` (this
session, verified count = 33: `SOW-phase-ls-llm-language-server.md` [no letter, the founding
Master Guide] + rev-a through rev-ag, skipping `j` and `w` — see s3b-1). All 33 share ONE git
birth commit, `2995b5d9c630187e6caa4800239f95980a2828c1` ("adding all the sows that were before
there", 2026-06-16), found via `git log --follow --diff-filter=A -- <file>` for every file — a
plain (non-`--follow`) `git log --diff-filter=A` on these paths instead returns `9ea53bc`
(2026-08-02, the `projects/` restructure commit) because the file *moved* then; `--follow`
recovers the true origin. This is the oldest git-attributed material touched by this program's
work this session. **No file carries YAML frontmatter** — pre-schema in full, genre-classified
as SOWs per RULING-098 because every file's body records work-state (status banners, shipped
tarball ledgers, acceptance criteria, open decisions) exactly like a schema-era chain.

**Why not `ep01`'s own history.** `projects/ducktyper/sow/ep01/EP01-SOW-06-archaeology-recon.md`
(ep01's own tier-2 archaeology, filed earlier this session) does not cite this cluster at all —
confirmed: `grep -rli "SOW-phase-ls\|phase-ls" projects/ducktyper/sow/ep01/*.md` returns zero
hits. RULING-043 (`ducktyper/ruling/RULING-043-ep01-sfx-and-render-path.md`, s5) does route an
"LLMaLS/EP-01 comparison" question to Sparring and does say ep01 "does NOT begin the comparison
work" — but s5 is about a *comparison run consuming ep01's rendered episode as a reference*, a
piece of work that (per every file read this session) never actually starts inside either
chain. It is not a claim that this 33-file engineering chain — an entirely separate, far larger,
much earlier-born body of implementation work with its own SOW-numbered tarball ledger — IS
ep01's material. ep01's archaeology missing it is exactly the gap this filing exists to close,
not evidence the material belongs under `ep01`.

**Why not `llmals-hud`'s chain either — ruled, not inferred.** `llmals-hud`'s own
`LLMALS-HUD-SOW-15-resync-ep01-reception.md:59-62` flags the shared-dir hazard directly: *"both
stream-ids file into the same `org/ducktyper/sow/llmals/` dir — `LLMALS-HUD-SOW-*` (mine, 14
SOWs) and `SOW-phase-ls-*` (the language server, 33 files) ... My stream renders HUD short-form
video; different corpus, different pipeline."* `projects/ducktyper/ruling/
RULING-054-llmals-namespace-disposition.md` (2026-07-22, `authority: master`, `scope:
project:ducktyper`) rules on exactly this flag: s1(a) *"In NEW rulings, notices, rounds, and
charters, the bare label llmals is DEPRECATED: write llmals-hud ... or llmals-ls / the LS lane
(the language server)"*; s1(c) *"The dir does NOT split and no landed file renames ... New
filings from both streams keep their existing prefixes."* `llmals-hud-SOW-58-archaeology-recon.md`
(this session's tier-2 pass on `llmals-hud`) independently reaches the same conclusion at its
own s0: it names this cluster *"the LLM-as-Language-Server / ep01 lineage"* and states it is
*"not archaeologized here (out of this stream's chartered scope)."*

**The call, explicit.** This IS a genuinely separate DARK stream. Its ruled name is `llmals-ls`
(RULING-054 s1a). Per RULING-054 s1(c) the dir does not split and no file renames — so this
filing goes into the SAME `projects/ducktyper/sow/llmals/` directory, under the `llmals-ls-`
prefix, exactly as `llmals-hud-SOW-*` and the bare `SOW-phase-ls-*` files already coexist there.
A brand-new sibling directory would recreate the conflation RULING-054 was minted to end.

**A tool-visibility note.** `zeo --locate llmals-ls` (this session) returns "NO CHAIN DIR named
'llmals-ls' under any `<project>/sow/`" and `zeo --inbox llmals-ls` / `zeo --inbox phase-ls`
both return zero coverage — the stream identity RULING-054 minted over a year of engineering
work has never once been used as a filing prefix until now.

## 1 — Method: 33 files read to EOF, oldest first (by git birth + internal rev-letter order)

All 33 files share one git birth commit (s0), so **internal chronology is established by
rev-letter** (`a, b, c, ... z, aa, ab, ... ag`, the founding no-letter file first) — this is the
only ordering signal the chain itself supplies, and every file's own "Supersedes:" line
(prose, no frontmatter) corroborates it unbroken end to end (each rev names the prior rev by
letter). N = 33, read in full: `SOW-phase-ls-llm-language-server.md` (no letter, 483 lines),
rev-a (491), rev-b (255), rev-c (175), rev-d (276), rev-e (228), rev-f-proposal (197), rev-f
(129), rev-g (86), rev-h (93), rev-i (296), rev-k (140), rev-l (94), rev-m (40), rev-n (123),
rev-o (153), rev-p (86), rev-q (62), rev-r (69), rev-s (88), rev-t (82), rev-u (75), rev-v (57),
rev-x (112), rev-y (79), rev-z (61), rev-aa (61), rev-ab (38), rev-ac (40), rev-ad (40), rev-ae
(39), rev-af (38), rev-ag (38) — 4339 lines total, matching `wc -l` on the glob. No truncation:
every Read call above completed to its file's EOF this session.

`zeo --inbox llmals-ls` / `--inbox phase-ls`: zero coverage (s0). No `learnings/llmals-ls/` or
`learnings/phase-ls/` dir exists (`ls learnings/ | grep -i "llmals\|phase-ls"` → empty). Cited
rulings RULING-043 and RULING-054 read to EOF this session (s0); the Sparring round
`ruling/MASTER-TO-SPARRING-llmals-ep01-comparison-round.md` read to EOF (s0's ep01 disposition
draws on it).

## 2 — A chain-integrity break found in the reading itself: Rev J is cited but never existed

Before the extraction sections: `SOW-phase-ls-llm-language-server-rev-k.md` opens (`rev-k.md:3,5`)
*"Rev K is a doctrine correction ... Supersedes: Rev J. Carries forward verbatim Rev J's review
(§X — affirmed below)"* and its own `rev-k.md:19` section is titled *"## X. (carried from Rev J —
AFFIRMED) implementer's review"*, describing Rev J's content in detail (LS-09a/b shipped, a
rule-of-three pushback on a premature inert-WARN framework, and the explicit-path-commit
doctrine's origin-incident catch about a `characterBand.test.ts` deletion). **No `rev-j` file
exists anywhere in this dir or this repo's history:** `ls` of the dir and `git log --all
--diff-filter=A --name-only -- "*rev-j*"` (this session) both return nothing. Rev K's `rev:` letter
sequence (`i, k, l, ...`) also skips straight from `i` to `k` with no `j` ever minted. Rev J's
actual content is therefore recoverable ONLY second-hand, through what Rev K chose to quote and
affirm at `rev-k.md:19-24` — the review's original text, and whatever it said that Rev K did
NOT carry forward, is lost. This is a genuine gap in the record, not a reading artifact of this
recon: the citing document is unambiguous that a prior numbered revision was authored, reviewed,
and superseded, and its bytes are absent from disk and absent from git history alike.

## 3 — Extraction (RULING-241 s2 a–e)

### 3a — DoD: first stated vs. last rev's claim

**First stated** (`SOW-phase-ls-llm-language-server.md:17,19,21,24`): the north-star is "the
author writes only the story, and a deterministic compiler infers all imperative presentation";
"this SOW is only the first half" — labeling only, with lowering explicitly out of scope except
one proof-of-seam; the mechanism stated once at line 24: "the LLM does the labeling; the compiler
does the lowering ... its accepted output is frozen as ordinary source text."

**Last rev's claim** (`SOW-phase-ls-llm-language-server-rev-ag.md:3,9-17,18-27`): "Merged, proven
on integration, at a clean documented rest ... not 'done forever'; it is 'at rest with three
named triggers.'" The compiler-side spine (`@sa/intent`, the emphasis proof-of-seam), the full
authoring loop (suggester → labels sidecar → human review → trust ledger), the notation
extraction+selection contract, and a `SuggestionProvider` seam are all shipped and squash-merged
to the integration branch (`aaffb5cd`, 199 tests green). Three items are named as the chain's
only remaining open work, each gated on a DIFFERENT lane returning something: the HUD-LS thin
adapter (gated on HUD freezing `DailyVideoSchema`), LS-12c visual-intent rendering (gated on the
scene-engine's stage-able-vocabulary recon), and the notation-narrator materializer wiring
(gated on the MS lane picking it up) — `rev-ag.md:22-26`.

### 3b — Ideas/directions raised then dropped (cited, with last-appears / vanishes / stated-reason)

1. **The `#!backend` extension slot (Decision D-4, `phase-ls-05-extension-slot`).** Raised as a
   DECIDED architecture item and its own planned tarball at `SOW-phase-ls-llm-language-server-rev-b.md:171`
   (`LS-05 | phase-ls-05-extension-slot`). Vanishes, with a stated reason, at
   `SOW-phase-ls-llm-language-server-rev-c.md:9`: "The extension slot was DROPPED (rule-of-three
   ruling) ... `extensions:` is deferred indefinitely, to reappear only if a *second*
   field-meaning lowering ever does." Never reappears as a live item in any later rev (only as
   retrospective divergence-log history).
2. **A dedicated `04.5-apply-legacy-lowerings` compiler stage.** Raised and planned at
   `SOW-phase-ls-llm-language-server-rev-b.md:9` (a whole new stage file, mirroring
   `05.4-narrate-code.ts`). Vanishes, with a stated reason, at
   `SOW-phase-ls-llm-language-server-rev-c.md:8`: "The proof-of-seam is a function in
   `04-resolve`, not a new `04.5` stage ... there is no `04.5-apply-legacy-lowerings.ts`."
3. **Weave/gather (Decision F, ink-style conditionally-skipped narrative branches).** Raised as a
   DECIDED-with-open-scope item at `SOW-phase-ls-llm-language-server-rev-b.md:48,120,222` ("F1:
   surface syntax now, gate runtime later"). Absent from every rev from `rev-c` onward — confirmed
   by `grep -l "weave\|gather"` across all 33 files, which returns only the base file, rev-a, and
   rev-b. No later rev states a reason; it simply stops being carried forward.
4. **The standalone "Live-Action Design Proposal Rev A"** (a whole separate document,
   `SOW-phase-ls-llm-language-server-rev-f-proposal.md`, proposing a new character species
   `recording` + a new `audio.kind: recording` enum value). Superseded with a stated reason at
   `SOW-phase-ls-llm-language-server-rev-g.md:7`: "the standalone *Live-Action Design Proposal Rev
   A* ... is **retired and bannered SUPERSEDED**. The live, correct live-action design is §L of
   this Master Guide only ... there is no `recording` species and no `recording` audio kind."
5. **The "human-frozen gold set" eval-corpus framing (Decision D, LS-10 scoped as "build a
   gold-set eval harness").** Carried from the base file's `SOW-phase-ls-llm-language-server.md`
   Decision D through `rev-i.md` §U. Retracted with a stated reason at
   `SOW-phase-ls-llm-language-server-rev-k.md:5`: "every 'human-frozen gold set' / 'human-authored
   rubric' reference is **retracted** and replaced by §Y" — the authoring ledger, on the grounds
   (`rev-k.md:12-15`) that a hand-labeled corpus is "the linear-pipeline assumption wearing the
   Pixar costume."
6. **"Carry the writer's verbatim paragraph as the spoken text" (§F.1.a, §Z.15).** Ratified as the
   fix for a KaTeX-corruption bug at `SOW-phase-ls-llm-language-server-rev-x.md:11-15`. Found, by
   building against it, to collide with the real committed `923` episode at
   `SOW-phase-ls-llm-language-server-rev-y.md:31-44` ("the shipped spoken text is the **quoted
   content**... 'carry the verbatim paragraph' would put the stage direction *into the TTS*").
   Replaced with "the model SELECTS a verbatim-verified span" at
   `SOW-phase-ls-llm-language-server-rev-z.md:3,9`.
7. **Live-action / the `LA-0..LA-3` cut sequence.** A multi-rev design (`rev-f-proposal`, `rev-f`
   §L, `rev-g` §L amendments, `rev-h`, carried through every roadmap table) still explicitly
   carried at `SOW-phase-ls-llm-language-server-rev-y.md:5` ("Carries forward verbatim ... the
   live-action §L"). Absent from every roadmap table from `rev-z` onward (`grep -c "LA-0\|LA-1\|
   LA-2\|live-action"` on rev-z through rev-ag = 0 for all eight files). No rev states it closed,
   blocked, or dropped — it simply stops being listed. **Notably absent from rev-ag's own
   three-item "what's gated, on whom" closing table** (`rev-ag.md:18-27`), which is presented as
   an exhaustive account of everything still open.
8. **`§K.1` — the cc-directory-correction hygiene item** (repoint the stale `content/protocols`
   cc collection, dedupe a duplicated `001` file). Last carried at
   `SOW-phase-ls-llm-language-server-rev-p.md:80` ("hygiene | §K.1 | cc-directory-correction. |
   Other-episode frontmatter recon."). Zero mentions in rev-q through rev-ag (16 later files).
9. **The `emphasis-flip` seam activation** — the single decision the entire multi-rev
   authoring-ledger/trust-query/review-shell subsystem (`rev-l` through `rev-v`, §Y/§Z, LS-10a
   through LS-10j) was explicitly built to gate. Last carried at
   `SOW-phase-ls-llm-language-server-rev-aa.md:57` ("LS·op | trust accumulation / emphasis-flip /
   ..."). Zero mentions in rev-ab through rev-ag (7 later files) — even though `rev-v.md:27,49`
   states plainly that the seam stays deferred "until a run of accepted cycles" and the chain
   never records that run happening. The machinery that exists to answer this question is
   shipped; the question itself drops out of the roster before being answered or re-affirmed as
   still-open.

### 3c — Claims asserted without a check, later found wrong on a re-read

1. `SOW-phase-ls-llm-language-server-rev-e.md:24,152` states "923 exercises a *different* slice
   than 920" and "923 exercises it" (the `emphasis → size` seam) as settled fact, with no
   re-render behind the claim. Found false and corrected at
   `SOW-phase-ls-llm-language-server-rev-h.md:37`: "923 does **NOT** exercise it ... *(This
   corrects the Rev E overstatement; the claim is now matched to the IR and the render.)*"
2. `SOW-phase-ls-llm-language-server-rev-n.md:70` asserts, as the load-bearing evidence for an
   architectural ruling (the label-sidecar boundary), that "line 1366 confirms `content/episodes`
   is a cc collection" — without reading past the truncated grep that produced the line number.
   Found to be a misread of a *comment*, not a collection definition, at
   `SOW-phase-ls-llm-language-server-rev-q.md:13`: "Rev N §Z.3 wrote ... The full-tree read
   corrects this on the mechanism ... there is no `episodes` content collection."
3. `SOW-phase-ls-llm-language-server-rev-o.md:55` asserts as the load-bearing premise of an
   entire spec'd cut (Piece A) that "the labels are already in hand at the `briefToEpisode` call
   site ... so this is purely additive" — without checking whether that call site exists in
   committed code. Found false at `SOW-phase-ls-llm-language-server-rev-r.md:3,15`: "`@sa/
   narrative-author` has **zero production importers** ... nothing in the tree writes
   `content/episodes/<slug>.md` from a brief."
4. `SOW-phase-ls-llm-language-server-rev-m.md:27,40` twice asserts the authoring-ledger's
   validation contract as "a standalone zod schema in `@sa/narrative-author`" as settled design,
   without checking sandbox install behavior. Corrected at
   `SOW-phase-ls-llm-language-server-rev-n.md:23-24`: "Rev L and Rev M both wrote 'zod schema in
   `@sa/narrative-author`.' As-built, this is corrected" — the shipped validator is a
   dependency-free JSON-Schema interpreter instead, because `npm install` in the sandbox prunes
   workspace symlinks and zod is unreachable there.

### 3d — Open questions answered in prose (question line → answering line)

- Question: `SOW-phase-ls-llm-language-server-rev-c.md:118` "## D. The open decision LS-07
  needs — the cast model **[for the architect]**". Answer:
  `SOW-phase-ls-llm-language-server-rev-d.md:122` "## D. The cast model — **RULED (a)**".
- Question: `SOW-phase-ls-llm-language-server-rev-r.md:29-52` (§Z.10, three re-scope options A/B/C
  for the missing generation-orchestration call site, "put to Master Claude for ruling, not
  taken"). Answer: `SOW-phase-ls-llm-language-server-rev-s.md:3,13` "Option C is ruled and built
  ... Master Claude ruled C 'because it's the only option that respects the freeze line.'"
- Question: `SOW-phase-ls-llm-language-server-rev-t.md:22-36` (§Z.11, whether an incomplete
  emphasis review should `throw` or record a hollow `reviewed:[]`, "the ask: ratify `throw`, or
  direct a revert"). Answer: `SOW-phase-ls-llm-language-server-rev-u.md:3,11` "Master Claude
  **ratified §Z.11 — `throw`**."
- Question: `SOW-phase-ls-llm-language-server-rev-y.md:46-63` (§F.2, whether the model SELECTS the
  spoken span from a richer paragraph, or the brief format changes so the paragraph IS the
  spoken line — "escalated, not coded around"). Answer:
  `SOW-phase-ls-llm-language-server-rev-z.md:3` "§F.2(a) ruling ... The model now SELECTS the
  spoken span."
- Question: `SOW-phase-ls-llm-language-server-rev-x.md:73-77` (§N.2, whether `code-narrator`
  runs at authoring time or materialize time, "recon owed first"). Answer:
  `SOW-phase-ls-llm-language-server-rev-y.md:22-27` "code-narrator recon — RESULT: §N.2 resolves
  to option (ii) ... code-narration is materialize-time, not authoring-time."

### 3e — Blocked / held / deferred items, and ruling disposition

- **The emphasis-flip seam activation** (s3b-9 above): deferred at
  `SOW-phase-ls-llm-language-server-rev-h.md:19-20` ("Ruling: (i) suppress `emphasis` emission on
  generated paths now ... (ii) keep the single-owner seam as the designed path, flip it on after
  LS-10"), pursued across ten subsequent revisions of ledger/trust/review-shell machinery, reaches
  its first real human-reviewed cycle at `SOW-phase-ls-llm-language-server-rev-v.md:3,23-27`
  ("Outcome: `corrected` ... emphasis remains **untrusted**"), and then drops out of the roadmap
  entirely (s3b-9) with no ruling ever landing on whether/when trust was subsequently earned. No
  `RULING-*` document in `ruling/` or `projects/ducktyper/ruling/` addresses it by name.
- **Live-action (`LA-0..LA-3`)** (s3b-7): repeatedly self-gated inside the chain on "render a
  video-human on the current schema first" (`SOW-phase-ls-llm-language-server-rev-g.md:50-51`,
  §L.7/§E.7 elevated to a hard gate) and never un-gated — no rev records that render happening.
  Drops from the roadmap after `rev-y` with no closing statement.
- **§K.1 cc-directory-correction** (s3b-8): held on "other-episode frontmatter recon" from
  `SOW-phase-ls-llm-language-server-rev-h.md:87` onward through `rev-p`; the migration-gap finding
  behind it is itself resolved with bytes at `SOW-phase-ls-llm-language-server-rev-e.md:177-182`
  (§J.2, "the MIGRATION GAP, not a deliberate split"), but the correction cut itself is never
  scheduled, built, or explicitly abandoned — it is dropped from the roster (s3b-8), not ruled.
- **HUD-LS instance, LS-12c visual-intent render, notation-narrator wiring** — the three items the
  chain's own last rev names as its full remaining open work
  (`SOW-phase-ls-llm-language-server-rev-ag.md:22-26`), each explicitly gated on a named external
  trigger (HUD's schema freeze; the scene-engine's stage-able-vocabulary recon; the MS lane
  picking up the wiring) and none is ruled or landed as of this file's git-birth commit
  (`9ea53bc`, 2026-08-02) or this session's read.
- **Rev J** (s2): not held or deferred but genuinely lost — cited by Rev K as landed, superseded,
  and reviewed, with no corresponding bytes anywhere in the repository's git history.
- **RULING-043** and **RULING-054**, the two landed rulings that bear directly on this chain's
  identity and disposition (s0), are never cited BY this chain itself — unsurprising, since the
  chain is pre-schema and has no `binds`/citation mechanism, but it means the ruling that renamed
  this stream `llmals-ls` (RULING-054, landed 2026-07-22, mid-chain relative to this cluster's
  `rev-g`/`rev-h` dates) never propagated back into the 25 subsequent revisions' own self-
  description — every later rev still calls itself "SOW — Phase LS · LLM-as-Language-Server," not
  `llmals-ls`.

## 5 — Not obscure: this chain already has citation traffic from board-visible streams

This 33-file cluster, despite never having a board identity, is not isolated from the rest of
the corpus — it is already cited BY NAME as authoritative source material by at least one
separate, already-archaeologized, board-visible stream, `projects/ducktyper/sow/ls-notation/`
(and, downstream of that, by `RULING-080`). `ls-notation` and `notation-reconcile` are distinct
execution/branch-custody streams for the notation-narrator work this chain's rev-x through
rev-ag narrate — not this chain itself, and no file-level overlap exists (confirmed:
`SOW-phase-ls-llm-language-server*` filenames appear nowhere under `sow/ls-notation/` or
`sow/notation-reconcile/`, and vice versa) — but the two lineages interlock:

`ls-notation/LS-NOTATION-SOW-01-held-disposition.md:22-23,34,68` treats this chain's own last
claim — `SOW-phase-ls-llm-language-server-rev-ag.md:3,11` ("Merged, proven on integration ...
`feat/54-arxiv` (`aaffb5cd`, 199 green on the integration tree)") — as a checkable factual
assertion, and at the time of that SOW's authoring FOUND IT WRONG ("the integration branch the
llmals rev-ag SOW claimed ... is GONE ... aaffb5cd unreachable — a dangling ref"). That
correction was itself later found wrong: `ls-notation/LS-NOTATION-SOW-2-archaeology-recon.md:56-58,131`
and `RULING-080-notation-lane-disposed.md:32-33` ("ls-notation SOW-01 s C asserted 'aaffb5cd
unreachable' ... **FALSIFIED** — aaffb5cd is an ancestor of main") both confirm `aaffb5cd` DID
reach `main` via squash, vindicating this chain's rev-ag claim on the merits, while diagnosing
the intervening false correction as a commit-presence-vs-content-presence instrument error one
layer downstream of anything this cluster itself asserted. **Net effect for this recon:** the
one externally-checked factual claim in this chain's entire 33-file run held up; the material
is neither obscure nor untrustworthy for having sat un-frontmattered — it was already being
read, cited, and fact-checked by neighboring streams before this filing gave it a board row.

## 6 — Self-check

Every citation above was re-grepped against the live files in this session before filing (the
exact commands and their hits are reproduced inline through s2-s3e). The `chain-archaeology-
recorded` ledger claim's check command was re-run immediately before this file was written and
returned a hit.

llmals-ls-SOW-01-archaeology-recon
