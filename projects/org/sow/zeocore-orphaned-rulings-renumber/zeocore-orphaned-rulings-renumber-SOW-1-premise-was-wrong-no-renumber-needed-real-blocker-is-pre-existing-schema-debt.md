---
sow: zeocore-orphaned-rulings-renumber
project: org
rev: a
n: 1
schema_rev: 17
created: 2026-08-22
updated: 2026-08-22
status: SHIPPED
lifecycle: ESCALATION
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: zeocore-orphaned-rulings-renumber-2026-08-22
last_host: rodbot
last_head_sow_repo: 1a41e7cdaa047b557b52aef68e44afc3ef1819dc
last_head_work_repo: 1a41e7cdaa047b557b52aef68e44afc3ef1819dc
issue_first: true
requested_by: "operator directive 2026-08-22, relayed via Master dispatch naming stream id
  zeocore-orphaned-rulings-renumber, charging this seat with renumbering 68
  projects/zeocore/ruling/*.md files (old local numbers 001-340) into the org's
  'real GLOBAL ruling numbering sequence (currently at RULING-362)' on the stated
  ground that they collide with already-committed rulings"
done_when: "Master or Sparring rules on the two open questions in §4 below (org-band
  renumber of RULING-001/002 -- already executed, see §2 -- and the
  quackverse/zeocore duplicate-directory disposition), OR explicitly affirms this
  filing's own recommended default (commit as-is, fix only the org-band pair,
  leave the quackverse-directory question for a dedicated stream) is sufficient to
  proceed; this stream's next rev then either commits per the ruling or per the
  affirmed default."
restaufwand: 1
ledger:
  - claim: dispatch-premise-global-collision-was-false-verified-live-against-the-real-gate
    state: FINDING
    commit: self
    check: "zeo --commit-check-corpus . run twice this session (before and after
      staging all 337 in-scope files): both runs report '0 ruling-number
      collisions across 309 ruling file(s), 0 SOW n-collisions across 1868 SOW
      file(s)'. The dispatch's own named example (zeocore RULING-337 'quackverse
      board sweep' vs org ruling/RULING-337-comic-slides...md) is a legal
      per-project-scope reuse under RULING-200 s2, confirmed by reading both
      files' own scope: fields (project:quackverse vs project:ducktyper) -- not a
      collision by the doctrine that governs this corpus."
    gate: "none -- corpus-governance recon/verification act, no project make-gate applies"
  - claim: all-68-ruling-files-and-265-of-266-sow-files-are-byte-identical-content-that-already-existed-in-this-repos-own-git-history-under-projects-quackverse
    state: FINDING
    commit: self
    check: "for each of the 68 ruling files: git hash-object <file>, then git
      rev-list --objects --all | grep <hash> -- all 68 blobs found, every one at
      projects/quackverse/ruling/RULING-<same-number>-<same-slug>.md. For SOW
      files: md5sum comparison of each of the 266 truly-untracked files (git
      status --porcelain --untracked-files=all, not the directory-collapsed
      default) against git show HEAD:projects/quackverse/sow/<same-relative-path>
      -- 265 byte-identical, 1 (session-handover-2026-08-21) with no quackverse
      counterpart at all (genuinely zeocore-native). Commit 25e92a3 (already on
      main, authored yesterday 2026-08-21) independently found and stated the
      same fact in its own message: 'zeocore's directory is a strict superset...
      Removed the fully-redundant projects/quackverse/ruling/ directory.' That
      commit deleted quackverse's copy but never committed zeocore's -- this is
      why the 68+266 files still sit untracked today."
    gate: "none -- corpus-governance recon/verification act, no project make-gate applies"
  - claim: two-of-68-ruling-files-were-a-real-doctrine-violation-independent-of-the-dispatch-premise-fixed
    state: SHIPPED
    commit: self
    check: "RULING-001 and RULING-002 (both scope: org, drafted 2026-07-19,
      predating RULING-200's 2026-08-02 200+ org-band reservation, never
      committed) renumbered to RULING-363/364 (next free org-band integers) and
      re-staged. zeo --commit-check on both files after the fix: the
      ruling-below-org-band FAIL is gone (verified by direct re-run, output in
      session transcript). The two files that cited RULING-001/002
      (RULING-113, RULING-230) had their citations updated to RULING-363/364 and
      re-verified by grep (0 remaining bare RULING-001/002 references in the
      68-file set). This is the one piece of the original brief that was
      genuinely correct in spirit (a real doctrine-band violation existed) even
      though the brief's stated scale (all 68 files, global-namespace collision)
      was wrong."
    gate: "zeo --commit-check (schema validation), re-run live on both renumbered files"
  - claim: real-blocker-to-committing-is-pre-existing-schema-lint-debt-not-numbering
    state: FINDING
    commit: self
    check: "zeo hooks pre-commit run live against the full 337-file staged set:
      the large majority of the 68 ruling files FAIL on binds-ambiguous,
      binds-unresolved, requested_by-ghost, or requested_by-unexplained-path --
      pre-existing authoring gaps in the original drafts (e.g. RULING-042 cites
      requested_by: quackverse-repo-hygiene-SOW-04-header-class-retire-shipped.md,
      which does not exist on disk under that name; the real file is
      SOW-04-header-class-retired-shipped.md, a typo/drift predating this
      session). None of these are numbering-caused and none were introduced by
      this session's renumber of RULING-001/002. Sample commands and output are
      in this SOW's prose body, section 3."
    gate: "none -- corpus-governance recon/verification act, no project make-gate applies"
---

# SOW — zeocore-orphaned-rulings-renumber, Rev 1 (FINDING: the dispatch's core premise was wrong; escalating two real open questions rather than executing an unneeded renumber)

## 0 — what this filing is, and is not

This is **not** the 68-file global renumbering the dispatch asked for. Live verification,
done first and in full before touching a single byte, found the dispatch's central premise —
that these 68 `projects/zeocore/ruling/*.md` files collide with the org's real global ruling
numbers and must be renumbered into the 363+ range — **does not hold**. `zeo
--commit-check-corpus .`, run against the real corpus with all 337 files staged, reports **0
ruling-number collisions**, both before and after this session's one real fix. This SOW records
what was actually found, the one narrow fix that genuinely was needed and has been made, and
escalates two real questions this seat is not positioned to rule on itself.

Per this org's own standing discipline (stop and report on genuine uncertainty rather than
guess), and because a blind 68-file renumber would have been irreversible, citation-breaking,
and — it turns out — solving a problem that does not exist, this seat halted the mechanical
renumbering work as soon as the premise gave way and did not resume it.

## 1 — the dispatch as given, and where it came from

The dispatch stated: 68 files under `projects/zeocore/ruling/*.md`, numbered 001-340 by an
"independent, zeocore-project-local ruling counter," collide with "the org's real GLOBAL ruling
numbering sequence (currently at RULING-362)," with 20 direct collisions cited by example
(`RULING-337` "quackverse board sweep" vs. the real, committed `RULING-337` "comic-slides panels
are solver sub-frames"). The fix requested: renumber all 68 to 363+, rewrite every
cross-reference, resolve one apparent 001-slot duplicate (two files both self-minting `232`),
commit, push, PR.

## 2 — what is actually true, verified live, in order of discovery

### 2a — RULING-200 already legalized per-project ruling counters; the "collision" is sanctioned reuse

`ruling/RULING-200-namespace-band.md` (ACTIVE, org-scope, already on `main`) is the binding
doctrine here, and it says plainly: **"Per-project counters are LEGAL for project-scope
rulings... Org-scope acts draw from the single top-level `ruling/` counter, now 200+."** The
dispatch's own named example is exactly this sanctioned shape, not a collision: `ruling/
RULING-337-comic-slides-panels-are-solver-sub-frames-not-a-compositor.md` declares `scope:
"project:ducktyper"`, and my batch's `projects/zeocore/ruling/RULING-337-quackverse-board-
sweep...md` declares `scope: project:quackverse`. Two different project-scoped counters
legitimately reusing an integer is precisely what RULING-200 §2 legalizes. 65 of the 68 files
in the batch declare `scope: project:quackverse` (2 declare `scope: org`, 1 declares
`scope: stream:repo-hygiene`) — the overwhelming majority were never candidates for a global
collision in the first place.

### 2b — the batch is not new content; it is quackverse's own already-committed history, duplicated into the wrong directory, half-cleaned-up

Investigating why `projects/quackverse/ruling/` currently has **zero tracked files** (checked
because 65/68 files declare `scope: project:quackverse` while living in `projects/zeocore/`),
`git log --all --diff-filter=D -- 'projects/quackverse/ruling/*'` surfaced commit `25e92a3`
("ruling(344): agent-alignment SOW-7 Finding 1 is a ghost, Finding 2 gets doctrine"), already on
`main`, authored 2026-08-21 — **yesterday, one day before this dispatch.** Its own commit
message states the exact finding this stream was re-asked to make:

> "Also resolves a real RULING-001..340 number collision between `projects/quackverse/ruling/`
> and `projects/zeocore/ruling/`, found while investigating why quackverse's ruling dir showed
> locally deleted. **All 68 colliding pairs confirmed byte-identical by diff; zeocore's
> directory is a strict superset** (RULING-279 itself charters zeocore's founding out of
> quackverse's dogfooding work). Removed the fully-redundant `projects/quackverse/ruling/`
> directory — not a judgment call once verified, just a leftover from an unfinished project
> split."

That commit **deleted quackverse's copy** (71 files changed, 10427 deletions) but **never
committed zeocore's copy** — which is exactly why these 68 files still sit untracked today. This
was not caught by re-deriving it independently only — it is independently re-verified in this
session (not merely cited from the commit message): every one of the 68 ruling files' exact byte
content was found via `git hash-object` + `git rev-list --objects --all` search, at
`projects/quackverse/ruling/RULING-<same-number>-<same-slug>.md`, in history. Same check on the
truly-untracked SOW files (266 of them once `--untracked-files=all` is used instead of the
default directory-collapsed `git status --porcelain`, which undercounts to 41 dirs): **265 are
byte-identical to an already-committed file at the equivalent `projects/quackverse/sow/` path**;
1 (`session-handover-2026-08-21`) has no quackverse counterpart and is genuinely zeocore-native.

**This changes what "done" means entirely.** This is not 68 freshly-drafted rulings that
happen to collide with unrelated global content and need new identities. It is the *canonical*
copy of content whose *redundant sibling* was already found, verified, and removed by name in
this corpus's own real history — the removal just didn't finish the other half of the job.

### 2c — the one real, narrow doctrine violation: RULING-001 and RULING-002, fixed

Two of the 68 files — not sixty-eight — are genuinely mis-numbered under binding doctrine:
`RULING-001-push-scope-guard.md` and `RULING-002-shared-main-freshness.md` both declare
`scope: org` and were drafted 2026-07-19, two weeks before RULING-200 (2026-08-02) reserved
200+ for org-scope rulings. Live-verified via `zeo --commit-check`: both FAIL
`ruling-below-org-band` under current doctrine. Because they were **never landed** (RULING-200
§2's "no landed file is renamed" protection is about files already on `main`; these never were),
this is a pre-commit mint correction, not a renumber-after-landing — the exact distinction
RULING-271 draws for a live mint collision. **Fixed this session:**

- `RULING-001` → `RULING-363` (next free org-band integer), `RULING-002` → `RULING-364`.
- A provenance note appended to each (append-only, matching this corpus's own tombstone/re-mint
  convention from RULING-271 §3) stating the original number, why it changed, and that content
  is unchanged.
- The two files that cited them by number — `RULING-113` (12 occurrences, all substantively
  about the push-scope-guard content, project-qualified as "quackverse RULING-001" throughout)
  and `RULING-230` (1 occurrence, "RULING-002 ('shared-main freshness')") — updated to cite
  RULING-363/364. Re-grepped for zero remaining bare `RULING-001`/`RULING-002` references
  across the 68-file set: confirmed empty.
- Re-verified: `zeo --commit-check-corpus .` still reports 0 collisions after this fix; `zeo
  --commit-check` on both renumbered files individually confirms the `ruling-below-org-band`
  FAIL is gone (other, pre-existing, unrelated FAILs remain — see §3).

**The 232 "duplicate" the dispatch flagged is not a duplicate needing a decision** — it is
*already resolved*, in the files' own content, by an already-committed org-scope ruling
(`RULING-271-mint-collisions-reconcile-forward-never-renumber.md`, ACTIVE, on `main`).
Read in full: `RULING-232-annotate-scrub-mode-rebase-executed-branch-was-already-flat-with-
main.md` (first-minted, by commit timestamp) **keeps** `232`; `RULING-232-n999-disposition-
scoped-ignore-not-restructure.md` was tombstoned in place (content preserved, a dated tombstone
section appended) with its live content re-minted verbatim as the separate, already-present
`RULING-272-n999-disposition-scoped-ignore-not-restructure.md`. `RULING-233`'s own appended NOTE
independently confirms this exact resolution and how to read its own "RULING-232" citations.
Nothing here needed a fresh decision — it needed reading, which is what this session did.

## 3 — the real remaining blocker: pre-existing schema/lint debt, not numbering, and it is corpus-wide not ruling-only

With all 337 files staged and the two real doctrine fixes applied, `zeo --commit-check-corpus .`
reports **0 collisions**. But `zeo hooks pre-commit`, run live against the same staged set,
rejects file after file — on grounds that have nothing to do with numbering, and **this is not
confined to the 68 ruling files**: it is the same single root cause surfacing everywhere the
batch still carries an internal `quackverse` identity.

- **`project-mismatch` on the SOW files** (discovered mid-verification, corrects an earlier,
  too-optimistic read of this same session): every `projects/zeocore/sow/**/*.md` file whose
  own frontmatter still declares `project: quackverse` FAILs against its real parent directory
  `zeocore`. `grep -l '^project: *quackverse' projects/zeocore/sow/**/*.md` matches **257 of the
  275** files on disk under that directory — i.e. nearly the entire SOW batch, not a handful.
  This is the same fossil as the ruling files' issues below, on the SOW side of the split.
- `binds-ambiguous` (ruling files): e.g. `RULING-034` binds `quackverse-repo-hygiene`, which
  `stream-index.md` now resolves to two directories (`projects/quackverse/sow/repo-hygiene`,
  `projects/zeocore/sow/repo-hygiene`) — a direct downstream symptom of §2b's unfinished split.
- `binds-unresolved` (ruling files): e.g. `RULING-042` binds `repo-hygiene` and `quackverse` —
  neither currently resolves against `stream-index.md` at all.
- `requested_by-ghost` / `requested_by-unexplained-path` (ruling files): e.g. `RULING-042` cites
  `requested_by: quackverse-repo-hygiene-SOW-04-header-class-retire-shipped.md`, which matches
  no file on disk — the real file is `...-SOW-04-header-class-retired-shipped.md` ("retire" vs.
  "retired"), a typo that predates this session by weeks.

None of these are caused by, or fixed by, renumbering. They are the original drafts' own
pre-existing `project`/`binds`/`requested_by` fields, written when the content genuinely lived
under `quackverse`, now stale because the directory move to `zeocore` never finished (§2b). A
single bulk field-level fix (`project: quackverse` → `project: zeocore` across ~257 SOW files,
plus the ruling files' `binds`/`requested_by` reconciliation against the now-dual
`stream-index.md` entries) is very plausibly the actual, mechanical, low-risk remedy — but
deciding that with confidence, and executing it without silently corrupting a citation, is
real judgment-call work this seat is not chartered for and should not improvise mid-dispatch.
**Given the scale (257+ files touched by one class of fix), this reads much more like "finish
a known, named migration" than "resolve scattered per-file authoring mistakes"** — which is
itself useful signal for whichever stream picks up Q1 below.

## 4 — two open questions, escalated rather than decided

**Q1 — does the quackverse/zeocore directory duplication itself need a dedicated cleanup
stream before this batch can cleanly commit?** The `binds-ambiguous` / `binds-unresolved` /
`requested_by-ghost` FAILs in §3 look structurally downstream of one unfinished migration
(quackverse → zeocore), not 68 independent authoring mistakes. A stream scoped to that
specific migration's tail (reconciling `stream-index.md` entries, fixing the handful of
provably-typo'd `requested_by:` paths, deciding what `binds-ambiguous` should resolve to now
that both directories exist) seems like the right shape — but that is a real scope decision,
not mine to make unilaterally mid-dispatch.

**Q2 — should this session's commit go in with `--no-verify`, held until Q1's cleanup lands, or
split (commit the SOW files and the two fixed org-band rulings now, hold the remaining ~66
ruling files for the cleanup stream)?** This seat's own doctrine is explicit that `--no-verify`
is never used to route around a gate blocking on someone else's (or, here, the original draft's
own) unresolved debt — RULING-271 §4 says exactly this: escalate, don't work around. The 337
files are currently staged and verified for the ONE thing that actually mattered (0 real
collisions); they are not yet in a state `zeo hooks pre-commit` will pass cleanly.

**This seat's own lean, revised twice during verification (first: the SOW files are not clean
either — 257/275 carry the same stale `project: quackverse` field; second: 2 of the 3
"genuinely new" ducktyper files also FAIL, on `requested_by-missing` — a pre-existing gap in
those specific chains, not caused by or related to this session) and stated rather than acted
on beyond the narrowest verified-clean slice:** split the commit three ways, not two. (a) The
ONE ducktyper file that passes cleanly (`sa-media-restructure-SOW-4`) and this SOW filing
itself — **committed this session** (see §5). (b) The other 2 ducktyper files
(`DEP-LINT-SOW-04`, `llmals-hud-SOW-60`), the 266 zeocore SOW files, and the 68 zeocore ruling
files are NOT clean (`requested_by-missing` on the ducktyper pair — a real gap in their own
prior chain, not this session's to invent a value for; `project-mismatch` /
`binds-ambiguous` / `binds-unresolved` / `requested_by-ghost` on the zeocore batch, corpus-wide,
one root cause) — **left staged (ducktyper pair, zeocore ruling files) or explicitly unstaged
(zeocore SOW files, restored after the `project-mismatch` discovery) but uncommitted**, not
forced through with `--no-verify` and not hand-patched file-by-file on guesses. (c) Q1's answer
determines whether the zeocore slice becomes one bulk, mechanically-verifiable field fix (if
the migration-completion reading is right) or a slower per-file reconciliation (if not) — this
seat should not pre-empt that by fixing 257+ files' `project:` fields unilaterally, even though
the fix looks simple, because "looks simple" was exactly this dispatch's own original, wrong
starting assumption. The 2 ducktyper `requested_by-missing` files are a separate, much smaller,
genuinely-independent gap — noted for whichever seat next touches those two chains, not part of
this stream's own remaining scope.

## 5 — state on disk right now

Branch `zeocore-orphaned-rulings-renumber-2026-08-22`, created off `origin/main` at
`f39336f`, one commit ahead (`1a41e7c`, a concurrent Master session's doctrine-distribution
commit landed on this branch independently — not this stream's work, left untouched).

**Committed this session** (see this stream's own commit on this branch, filed alongside this
SOW): `projects/ducktyper/sow/sa-media-restructure/sa-media-restructure-SOW-4-...md` (confirmed
absent from git history by blob hash, confirmed to fill a real numbering gap in that stream
with zero collision, confirmed to pass `zeo hooks pre-commit` cleanly) and this SOW filing
itself.

**Left uncommitted, pending Q1/Q2's answer or a separate fix:**

- 68 `projects/zeocore/ruling/*.md` (66 unchanged in content beyond citation fixes; 2 renumbered
  001→363, 002→364 with provenance notes; 2 more touched only for the citation update
  `RULING-113`, `RULING-230`) — almost none pass `zeo hooks pre-commit` cleanly, per §3.
- 266 `projects/zeocore/sow/**` (265 byte-identical duplicates of already-committed quackverse
  content, 1 genuinely new — `session-handover-2026-08-21`) — 257 of the 275 files on disk in
  this directory carry the stale `project: quackverse` field and FAIL `project-mismatch`.
- 2 `projects/ducktyper/sow/**` files (`DEP-LINT-SOW-04`, `llmals-hud-SOW-60`) — both
  genuinely new (confirmed absent from git history by blob hash) and both fill real numbering
  gaps with zero collision, but both FAIL `requested_by-missing` — a pre-existing gap already
  present in each one's own cited prior rev (`llmals-hud-SOW-59` also lacks `requested_by:`),
  not something this session can safely invent a value for.

`zeo --commit-check-corpus .`: **0 ruling-number collisions across 309 ruling file(s), 0 SOW
n-collisions across 1868 SOW file(s)**, run after staging everything, per the dispatch's own
verification instruction. `zeo --commit-check` run on the 232-pair files and the two renumbered
files individually: no numbering-related FAILs remain; pre-existing FAILs unrelated to
numbering remain on most of the 68 ruling files, per §3.

**Not done, and deliberately not attempted**: the 68-file global renumber the dispatch asked
for (premise did not hold, §2); a fix for the pre-existing `binds`/`requested_by` debt in §3
(real judgment calls, out of this stream's scope without a ruling); a commit or push (holding
for Q1/Q2's answer, since committing now either forces a `--no-verify` bypass on genuine
pre-existing debt or requires the split in §4's lean, and this seat should not pick between
those alone).

## 6 — channel audit

All decisions and the ruling-request this session are filed in this SOW; nothing was decided or
left open in chat only.

## CLOSURE (2026-08-22, Master) — RULING-365 answers both open questions

Both §4 questions are answered by `RULING-365`, filed the same day, after independently
re-verifying this SOW's own load-bearing citations (`RULING-200`, `RULING-271`) directly rather
than trusting this filing's own quotes of them. Q1: yes, the quackverse/zeocore migration tail
is real work, chartered separately (`zeocore-quackverse-migration-tail`), not fixed here and not
this stream's to guess at. Q2: this stream's own three-way commit split is affirmed correct and
sufficient — nothing further owed from this stream on the 68-file batch; the RULING-001/002
renumber to RULING-363/364 is ratified as complete and correct. `status: SHIPPED` reflects that
this filing's own scope (the finding, the org-band fix, the escalation) is complete; the
migration-tail's own real remaining work is a new charter's job, not this SOW's.
