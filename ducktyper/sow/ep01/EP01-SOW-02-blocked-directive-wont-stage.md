---
project: ducktyper
sow: ep01
rev: b
n: 2
schema_rev: 14
created: 2026-07-20
updated: 2026-07-20
supersedes: a
status: BLOCKED
lifecycle: ESCALATION
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/ducktyper
branch: main
last_host: ENG-UK-0006
last_head_sow_repo: 12b089947fd5c20b2794d18096004f0f10c10c65
last_head_work_repo: 5cfe8ea4c173d5c8ff9e3b4f537199366d866caf
issue_first: true
ledger: []
---

# SOW — EP 01 · Rev b — BLOCKED: the Sparring directive will not stage in git (ESCALATION to Master)

> **Created:** 2026-07-20 · **Last-updated:** 2026-07-20 · **Status:** BLOCKED
> Supersedes rev-a (SOW-01, DESIGN). This rev is an ESCALATION: a repo-state anomaly in
> `ducktyper/ruling/` — Master's space, not a stream's — is blocking rev-b's citation receipt.
> It carries the blocker WITH the fully-ready rev-b design so no work is lost. `ledger: []` —
> no completion claim; this is a blocked escalation, not shipped work.

## 0. The one-line ask

**Master: the operator-authored Sparring directive for EP 01 exists on disk in `ducktyper/ruling/`
but `git add` refuses to stage it (rc=0, stages nothing), under either filename casing, with no
ignore rule, no nested repo, no sparse-checkout. It is not durable. rev-b's SOW must cite it as
its reception receipt, and a receipt pointing at an un-committed file is unwalkable — so rev-b is
BLOCKED on this file landing. This is a `ruling/`-space git anomaly above stream scope. Please
land the directive (or tell me the cause) so ep01 can cite it and proceed.**

## 1. The file, and what it is

`ducktyper/ruling/SPARRING-DIRECTIVE-EP01-GOLDEN-EPISODE.md` (note: UPPERCASE `EP01-GOLDEN-EPISODE`),
9819 bytes, mtime 2026-07-20 01:07. It is the operator's binding Sparring directive for EP 01 (the
golden episode) — authored in-session by the operator, refined and saved by the operator, awaiting
Master ratification at seat. Its own text: *"Lands in: ducktyper/ruling/ ... DuckTyper Master
ratifies at seat; the stream's next SOW cites this file by name."* Content is present and correct;
only its git durability is unresolved.

## 2. The blocker, with exact evidence (byte-grounded, per §3)

Diagnosed across four read-only blocks (DIAG-01/02/03, VERIFY-02). Findings, each from git's own output:

- **Not ignored.** `git check-ignore -v --no-index <path>` → rc=1 (no match). No `.gitignore`,
  `.git/info/exclude`, or nested `.gitignore` in the chain names it (`org/`, `org/ducktyper/`,
  `org/ducktyper/ruling/` — all absent-or-no-relevant-line).
- **Not a nested repo.** No inner `.git` at `org/ducktyper/.git` or `org/ducktyper/ruling/.git`;
  `git -C org/ducktyper/ruling rev-parse --show-toplevel` and the same on `sow/ep01` both return
  the SAME `org` toplevel. One repo.
- **Not sparse.** `git sparse-checkout list` → "fatal: this worktree is not sparse".
- **The repo DOES track `ducktyper/ruling/`** — `git ls-files ducktyper/ruling/` returns 50 files.
  So the directory is not excluded; other ruling files are tracked normally.
- **The path is invisible to git as untracked.** `git status -uall --porcelain -- ducktyper/ruling/`
  does NOT list the directive (an untracked file should show `??`). `git status --porcelain <path>`
  returns empty (not `??`).
- **`git add` succeeds but stages nothing.** `git add -v <path>` → rc=0, no `add '<path>'` line
  emitted; `git diff --cached` does not contain the path. `git add -f <path>` → rc=0, also stages
  nothing (which rules out a silent ignore, since `-f` would override one).
- **Not in HEAD.** `git cat-file -e HEAD:<path>` → "exists on disk, but not in HEAD";
  `git log --all -- <path>` → empty (no commit on any ref).
- **A CASING TRAP compounded the confusion (and is a real finding):** the real file is UPPERCASE
  `SPARRING-DIRECTIVE-EP01-GOLDEN-EPISODE.md`; earlier blocks used a lowercase name. macOS's
  case-INSENSITIVE FS let `ls`/`shasum`/`cat` resolve the lowercase name to the uppercase file
  (reads succeeded, fingerprint matched), while git — case-SENSITIVE in the index — refused the
  mismatched name. BUT: switching to the correct uppercase name in `git add` STILL staged nothing
  (COMMIT-03 [2] aborted at the staging-proof gate). So casing was A cause of the wasted motion,
  not THE cause of the stage-refusal. The stage-refusal on the correct-cased path is unexplained
  and is what this escalates.

**What I did NOT do:** I did not force, reset hard, re-init, or otherwise mutate repo state to
"work around" it (§4 mutation safety; a wrong workaround in `ruling/` poisons downstream). The
index was left clean (`git reset -q` after the force-add test). The file sits on disk, intact.

## 3. Master's likely levers (named, not executed — this is yours)

Offered as candidates for Master, who owns `ruling/`; I did not run these:
- Inspect `.git/index` health / `git status` at the `org` root for a broader index anomaly (the
  stage-refusal may not be path-specific — worth checking whether ANY new file in `ruling/` stages).
- Check for a case-collision GHOST in the index: if a lowercase variant was ever half-added, the
  index may hold a conflicting case entry on a case-insensitive FS (`git ls-files | grep -i sparring-directive-ep01`).
- `git update-index --add --cacheinfo` or a fresh `git add` after `git rm --cached` of any ghost.
- Confirm `core.ignorecase` is `true` (macOS default) and whether an index case-ghost is the cause.

## 4. rev-b's WORK IS READY (so the git bug does not hold the episode hostage)

Everything below is authored and waiting; it files the moment the directive lands and I can cite it.

### 4a. DoD — three deliverables (directive §5, §0)
1. **The episode script** conforming to the directive: compiles end-to-end in `ducktyper`.
2. **Template notes** — what every future episode inherits (structure, register, length) and why;
   EP 01 is the mold.
3. **Measurement handoff** — the artifact that lets editorial-recon run the operator-minutes count
   (AUTHORED vs MANUAL-OPS split, per RULING-033 §1.8). Episode is DONE only when it renders AND the
   integer is logged.

### 4b. The plan — the binding five-beat template (directive §1)
1. **THE OLD PROBLEM** — why meetings emerged (info at the speed of bodies; the meeting as
   synchronization mechanism; Chesterton's fence, tied to our own don't-delete-what-you-can't-explain
   doctrine).
2. **THE HIDDEN ASSUMPTION** — Coase (1937, one sentence) + Thompson (pooled/sequential/reciprocal;
   meetings live where work is reciprocal). Two theorists MAX, metaphor before definition, credited.
3. **THE DISRUPTION** — Company A (500 employees, meetings) vs Company B (one human, a fleet of
   agents); "coordination didn't disappear, it changed address" (the one permitted coinage).
4. **THE NEW FRONTIER** — the receipts beat: our own newsroom — SOW chains, rulings, the generated
   board — shown as what actually runs, nothing claimed beyond it; the honest cost (the bill moved to
   one verifier; whether it shrinks is the open question we are MEASURING, never asserted).
5. **WHAT REMAINS HUMAN** — judgment, dissent, trust, the authority to say no; end unresolved.
6. **Serial hook** — "if meetings can become files... why do we need managers?"

### 4c. Coverage checklist — bent to the beats, grounded in the FIXTURE corpus (not basic 001)
Read the 33 `9xx-fixture-*` files' capability index (RECON via ep01-fixtures-recon-v1). Key findings
that shape coverage (showcase value is highest where the corpus is THIN):
- **splitScreen lives in exactly ONE fixture (`002-loops-forever`, `effects.splitScreen`)** — the
  academy-vs-street visual split (beats 2–3) studies 002 in full at authoring time; it is a
  lightly-exercised capability, so using it well is high-value.
- **`office` scene used only 5× across all fixtures; `lab` 107×** — the meeting-room setting is real
  but under-shown; the golden episode leaning into `office`/`server-room`/`marketplace` adds coverage.
- **`sfx` and `music` appear in only 002/900; rare bubble styles (`narrator`/`caption`/`ambient`)
  once each** — exercising these *well* adds more than re-covering the worn `speech`/`lab`/`explainer` path.
- **Camera reality:** `hold` dominates (209×), `push-in`/`pull-back` are the emphasis moves;
  **`pan-left` appears in ZERO fixtures** — flagged as an untested authoring path; coverage will not
  lean on it without a compile check first.
- **Authoring syntax captured** for beat-critical blocks: notation `equation` (latex + `termBindings`),
  `glossary` (entries), diagram `matrix` (`rowLabels`×`colLabels` + `cells`, E274 on grid mismatch) —
  real syntax for the Coase/Thompson citation beat and the meeting-cost-matrix beat (beat 3).
Full feature vocabulary was enumerated from `episode-ir/src/constants.ts` + `schema.ts` at rev-a §3;
that enumeration stands and is refined here against real fixture usage.

### 4d. Binding constraints (directive §2–§4 — review gates, not style)
No hype vocabulary; NO exclamation points in Prof Rod's voice (Quackster may be playful); honesty
about difficulty is content; never anti-labor; credit Coase/Thompson, claim no coinage beyond the one;
**ZEO term ABSENT** (D19 gate not stated cleared in-session — directive §3); lens line *organizations
are becoming programmable* may appear once; NO employer content (Rasa/Maestro). Banned shapes: listicle,
rant, "meetings are dead", claimed-victory, three-theorist seminar, tool demo.

## 5. Dependency context (recorded, not acted on — circle of control)
- **voice-cast is active:** `RULING-036-voice-cast-sow-01-disposition.md` is now in `ruling/` (Master
  ruled voice-cast's SOW-01). Consistent with RULING-033 §3. ep01 still does NOT set voiceIds; the
  recast (egbert/pilaster per RULING-011 R1) resolves from `voice.yaml` at compile and is voice-cast's
  path via the R2 audition sitting. Flagged for the render verdict downstream; no ep01 action.
- **The `org` trunk moves between blocks** (afb6a03 → 2298087 → ddaf95b → 94ffa0f → 12b0899 across
  this session) — §SHARED-MAIN; all git-facts here are content-addressed reads, not remembered SHAs.

## 6. Paid lessons (for the diary once unblocked — learnings/)
1. **A clean working tree is NOT proof of a commit.** I twice reported the directive filed by reading
   "working tree clean / up to date with origin"; the content-addressed `git log origin/main -- <path>`
   falsified it both times. TELL: confirm a specific path by `git log -- <path>` / `git cat-file -e
   HEAD:<path>`, never by working-tree state. (§6 instrument-vs-ground at the record layer.)
2. **A case-insensitive FS masks a case-mismatched path.** `ls`/`shasum`/`cat` on a lowercase name
   resolved to the uppercase file (reads lied); `git add` — case-sensitive — silently no-op'd (rc=0).
   TELL: when `git add` returns 0 but stages nothing and the file "exists", check the EXACT casing in
   the index vs disk before theorizing.
3. **Escalate sooner.** I ran ~5 diagnostic blocks chasing a `ruling/`-space git bug that is above my
   scope. The §3 analysis-paralysis guard (3 read-only blocks with no decision → stop) should have
   fired at block 3 and routed to Master. This escalation is that route, filed late.

## Channel audit
All findings, the blocker, the ready design, and the paid lessons are filed HERE, in the SOW chain —
none left in chat. The producer note IS answered (the directive is the brief); the only open item is
the git durability of that directive, which is this escalation.

## Resume pointer
When Master lands the directive (confirms it on `origin/main` by path): ep01 files rev-c that (a) cites
`SPARRING-DIRECTIVE-EP01-GOLDEN-EPISODE.md` by name — the receipt, (b) sets the three-deliverable DoD,
(c) carries the five-beat plan + fixtures-grounded coverage from §4 above, (d) provisions a `feat/ep01`
worktree off `ducktyper` and begins authoring moments (studying 002 for splitScreen, 905/907 for
notation/diagram syntax, per-beat). Nothing is committed to `ducktyper` yet.
