---
sow: ds-6
n: 8
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 7
issue_first: true
requested_by: RULING-214 s6 (chat charter, spawn message; RULING-214 itself binds [ds-6] at f99e175/b8b46cd)
done_when: "sow-lint --inbox docs-sort reports 0 truly-open (RULING-032 s3's own stated predicate: 'on the fix landing, the docs-sort open column reads ZERO'), and sow-lint --triage . 's total open-question count drops by at least 6 off the same corpus, both measured by RUNNING the tool before and after against the real org corpus, not asserted from a diff"
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: f54a252
last_head_work_repo: 4175a38
ledger:
  - claim: item1-superseded-by-kind-hardcoded-ducktyper-path-fixed
    state: SHIPPED
    commit: "sow-lint@4175a38"
    check: "cd sow-lint && uv run python -m pytest -q tests/test_resolvedby_paths.py -> new tests test_a_PROJECT_scoped_superseded_by_resolves, test_the_LEGACY_flat_superseded_by_still_resolves, test_a_GENUINELY_absent_superseded_by_target_still_FAILS_closed all pass; docs-sort/SOW-46 (resolved_by: superseded-by SOW-49) moved from OPEN to RESOLVED-BY-SUPERSESSION in `sow-lint --inbox docs-sort`, reproduced live before/after below"
  - claim: item1-relative-root-broke-commit-kind-sibling-lookup-fixed
    state: SHIPPED
    commit: "sow-lint@4175a38"
    check: "new test test_commit_kind_resolves_with_a_RELATIVE_root (tmp_path, git-inits a sibling repo, chdir's into a sibling 'org' dir, calls check_resolved_by with Path('.')) passes; live reproduction: `sow-lint --triage .` and `sow-lint --triage` (auto-discovered absolute) gave DIFFERENT docs-sort open counts (4 vs 1) off the identical corpus before the fix, IDENTICAL (0 vs 0) after"
  - claim: item1-docs-sort-open-column-reads-zero-ruling032-predicate-met
    state: SHIPPED
    commit: "sow-lint@4175a38"
    check: "sow-lint --inbox docs-sort (this checkout, uv run) -> '0 truly open · 8 answered-by-ruling · 16 resolved · 1 by-supersession', OPEN section '(none)' -- matches RULING-032 s3 verbatim: 'on the fix landing, the docs-sort open column reads ZERO'"
  - claim: item2-ruling034-requested-by-ghost-backfilled-on-sow03
    state: SHIPPED
    commit: "org@f54a252 (local, unpushed — see restaufwand)"
    check: "check_resolved_by({'resolved_by':'ruling: RULING-034', ...}, org_root) -> ('ruling','RULING-034',True,'ruling file present'); frontmatter re-parsed as YAML post-edit before commit per RULING-032 s3's parse-verified method; sow-lint quackverse-repo-hygiene-SOW-03-...md -> 1 passed 0 failed (only pre-existing schema-stale WARN, unrelated)"
  - claim: item2-ruling025-requested-by-ghost-backfilled-on-sow33
    state: SHIPPED
    commit: "org@f54a252 (local, unpushed — see restaufwand)"
    check: "check_resolved_by({'resolved_by':'ruling: RULING-034', ...}, org_root) -> ('ruling','RULING-034',True,'ruling file present'); same parse-verify + lint as above; sow-lint quackverse-repo-hygiene-SOW-33-baseline.md -> 1 passed 0 failed"
  - claim: total-open-questions-drop-by-at-least-6
    state: SHIPPED
    commit: "sow-lint@4175a38 + org@f54a252"
    check: "sow-lint --triage . (relative path, the operator's own invocation shape): BEFORE 20 open questions across 6 streams, AFTER 14 open questions across 6 streams -- delta -6, meeting the stated floor exactly. Numbers below are the full before/after transcripts, not summarized"
  - claim: gate-green-full-depth-sow-lint
    state: SHIPPED
    commit: "sow-lint@4175a38"
    check: "cd sow-lint && make verify -> 329 passed (325 pre-existing + 4 new: 3 superseded-by tests + 1 relative-root commit-kind test), zero red"
---

# DS6-SOW-08 - RULING-214 s6, the board reads resolved_by for real, two SOWs backfilled

> **Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** SHIPPED

Execution model: **AGENT** (RULING-206). `sow-lint --locate ds-6` at boot: chain dir
`projects/governance-layer/sow/ds-6`, 8 files, latest `ds-6-SOW-07...SHIPPED`, **YOUR
NEXT n: 8 supersedes: 7**. `sow-lint --inbox ds-6` at boot: 0 open · 0
answered-by-ruling · 0 resolved · 0 by-supersession — nothing was waiting on a
ruling for this stream; the charter arrived as a spawn message (RULING-214 s6),
read and executed per s0's own instruction ("THE BOARD GOES TO DS-6 NOT TO A
RULING because it needs a reader not an adjudicator").

Two repos this session, cleanly separated by claim: **Item 1** is code, in
`sow-lint` (work_repo); **Item 2** is frontmatter backfill, in `org` (sow_repo)
itself — the same kind of act every stream already performs on its own SOWs
(§SOW-COMMIT), just applied to two SOWs in a different stream's chain, per
explicit charter. Noted here rather than silently assumed, since CLAUDE.md §15's
one-work-repo-per-SOW hard rule is written against code-scope explosion across
two work repos, not against a governance stream backfilling a metadata field its
own charter commissions.

**Confirmed before touching anything:** `ds-6/commit-check-fixtures` (710adf5) in
sow-lint is NOT an ancestor of `origin/main` (`git merge-base --is-ancestor
ds-6/commit-check-fixtures HEAD` → false, checked at boot). Not built on, not
merged, not touched.

## A. WHAT I FOUND BEFORE BUILDING (recon, not assumption)

`check_resolved_by` (`core.py:2027`) already existed and already handled three of
the charter's four named docs-sort rows (SOW-16/19/22, `resolved_by: "commit:
sow-lint@dd71fd0"`) correctly **when invoked with an auto-discovered absolute
root** (`sow-lint --inbox docs-sort` with no path). Direct Python calls to
`check_resolved_by` on all four rows before any edit:

```
SOW-16 -> ('commit', 'sow-lint@dd71fd0', True, 'sha resolves')
SOW-19 -> ('commit', 'sow-lint@dd71fd0', True, 'sha resolves')
SOW-22 -> ('commit', 'sow-lint@dd71fd0', True, 'sha resolves')
SOW-46 -> ('superseded-by', 'SOW-49', False, 'no such SOW in stream')
```

So the charter's "four docs-sort rows render OPEN" claim was **half already
fixed and half a live defect**, and the difference between the two live symptoms
traced to two distinct bugs, not one:

1. **`superseded-by` kind hardcoded `root / "ducktyper" / "sow" / sid`** —
   pre-restructure, the exact same bug family `check_resolved_by`'s own `ruling`
   kind comment already documents fixing once (GM-DS6-203). docs-sort's
   `superseded-by: SOW-49` on SOW-46 checked a path
   (`ducktyper/sow/docs-sort/`) that has never existed post-restructure, while
   `projects/governance-layer/sow/docs-sort/DOCS-SORT-SOW-49-v1-shipped.md` sat
   on disk the whole time.
2. **A lexically relative root broke the `commit:` kind's sibling-repo lookup.**
   `root.parent / repo` is how `commit:` reaches a sibling checkout
   (`sow-lint@<sha>` → `root.parent / "sow-lint"`). `Path(".").parent == "."`,
   not the real parent directory — so `sow-lint --triage .`, the exact
   invocation named in the charter's own proof standard, silently broke the
   `commit:` resolver for SOW-16/19/22 while `sow-lint --triage` (no path,
   auto-discovered absolute) did not. Reproduced live before touching code:

```
$ sow-lint --triage . | grep -A20 'NEEDS MASTER'          # relative path
NEEDS MASTER - a ruling is owed (6 streams, 20 open questions)
     OPEN  docs-sort SOW-16  asked 2026-07-10
     OPEN  docs-sort SOW-19  asked 2026-07-10
     OPEN  docs-sort SOW-22  asked 2026-07-11
     OPEN  docs-sort SOW-46  asked 2026-07-12
     ... (+ archive-arch x5, quackverse-repo-hygiene x11)

$ sow-lint --triage | grep -A20 'NEEDS MASTER'             # auto-discovered absolute
NEEDS MASTER - a ruling is owed (6 streams, 17 open questions)
     OPEN  docs-sort SOW-46  asked 2026-07-12
     ... (+ archive-arch x5, quackverse-repo-hygiene x11)
```

Same corpus, same instant, different answer depending on argv spelling — an
instrument whose verdict depends on how it was invoked is the exact failure
class CLAUDE.md §6 exists to catch. Both bugs fixed together (below), since both
are the same underlying claim ("the board honours resolved_by") failing two
different ways.

## B. THE BUILD — `sow-lint@4175a38`, branch `ds-6/board-resolved-by-honour`

Cut from `origin/main` (`af14bdc`, pulled fresh — main had moved since SOW-07;
confirmed `git rev-parse HEAD origin/main` identical before branching).

1. `check_resolved_by`'s `superseded-by` kind now globs
   `root.glob(f"projects/*/sow/{sid}")` and `root.glob(f"*/sow/{sid}")` — the
   identical pattern the `ruling` kind above it already uses for org-scope and
   project-scope homes, plus the legacy flat layout.
2. `check_resolved_by` now does `root = pathlib.Path(root).resolve()` once at
   entry, before any kind-specific branch runs, so every downstream `root.parent`
   / `root.glob` call operates on an absolute path regardless of what the caller
   passed.

Both changes are inside `check_resolved_by` only — `cli.py`'s root-discovery
(`_discover_root`) is untouched, so the fix holds for every caller
(`--triage`, `--inbox`, and any future consumer) without needing to touch each
call site.

Tests added to `tests/test_resolvedby_paths.py` (the file that already carried
the `ruling`-kind version of this exact bug class, GM-DS6-203 — extended, not
duplicated): `test_a_PROJECT_scoped_superseded_by_resolves`,
`test_the_LEGACY_flat_superseded_by_still_resolves`,
`test_a_GENUINELY_absent_superseded_by_target_still_FAILS_closed`,
`test_commit_kind_resolves_with_a_RELATIVE_root` (git-inits a real sibling repo
under `tmp_path`, `monkeypatch.chdir`s into a sibling directory, calls
`check_resolved_by` with `pathlib.Path(".")` — reproduces the exact shape of
`sow-lint --triage .` rather than asserting the fix abstractly).

`make verify` → **329 passed** (325 pre-existing + 4 new), zero red.

## C. THE BACKFILL — `org@f54a252` (Item 2)

`RULING-034-retire-qvllm-header-class.md:8` names
`quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-3-retire-header-class.md`;
the file on disk is `quackverse-repo-hygiene-SOW-03-header-class-retire-escalation.md`
(`rev: 24, n: 3`). `RULING-025-banner-class-e501-disposition.md:9` names
`quackverse/sow/repo-hygiene/SOW-RepoHygiene-baseline-Rev21.md`; no file on disk
carries that `legacy_name`, but `quackverse-repo-hygiene-SOW-33-baseline.md`
carries `rev: 21` and its body (§B, "THE FORK... the QV-LLM generated-banner
E501 class... 77 `# exports:` rows") is verbatim the same fork RULING-025's own
text disposes ("Banner-class E501 disposition... suppress the QV-LLM generated
export banners transitionally"). That is the Rev-21 file.

`requested_by` is not one of RULING-004's four mutable-in-place fields on a
landed ruling (`status`, `superseded_by`, `updated`, `landing_commit`) — neither
ruling file is touched. `resolved_by` is added to both SOWs instead, per the
charter's explicit instruction.

**Both point at `ruling: RULING-034`, not `RULING-025`, on purpose.** RULING-034
explicitly `supersedes: "025"` and its own recon (`## The bytes it was ruled
against`) re-derives the identical banner class RULING-025 was asked to dispose
(RULING-034: "**Class blunter than 025 modeled:** gate-shaped ruff... 80 rows...
42 of the firing rows are the `neighbors` line, not `exports`" — the same
multi-line QV-LLM header block SOW-33 §B describes as "77 `# exports:`
generated-banner E501 rows"). RULING-034 is the *current* operative answer to
both forks (retire the header/banner block at source; RULING-025's
suppress-transitionally disposition and its `qvllm-stamper-banner-width` charter
are both explicitly voided by 034 §4). Pointing SOW-33 at the superseded 025
would tell a future reader to go execute a disposition RULING-034 already
overrode.

Parse-verified per RULING-032 s3's method before landing: both files re-read
with `extract_frontmatter` post-edit (both parsed to dicts, `resolved_by` read
back as the exact quoted string), then `check_resolved_by` run against both —
`('ruling', 'RULING-034', True, 'ruling file present')` on both, before the
commit was made.

**Independent corroboration this isn't a stretch:** the Master's own prior
commit on this trunk (`edb316f`, landed before I started) says of the
quackverse-repo-hygiene OPEN rows: *"no ruling disposes them yet"* — the exact
blind spot Item 2 targets. The Master was reading the same broken
`requested_by` pointers I found; a ruling did dispose SOW-3 and SOW-33, the
matcher just couldn't reach it. This SOW's fix and that commit's finding
describe the same defect from two directions.

## D. THE PROOF — behavioural, before/after, against the real corpus

**`--inbox docs-sort`, before (installed 0.33.0) vs after (this branch):**
```
BEFORE: 1 truly open · 8 answered-by-ruling · 16 resolved · 0 by-supersession
        OPEN: SOW-46 asked 2026-07-12
AFTER:  0 truly open · 8 answered-by-ruling · 16 resolved · 1 by-supersession
        OPEN: (none)
```
Matches RULING-032 s3 verbatim: *"on the fix landing, the docs-sort open column
reads ZERO."*

**`--inbox quackverse-repo-hygiene`, after:**
```
9 truly open · 2 answered-by-ruling · 2 resolved · 0 by-supersession
OPEN: SOW-13, SOW-14, SOW-15, SOW-18, SOW-20, SOW-21, SOW-25, SOW-26, SOW-27
RESOLVED: SOW-3 <- ruling: RULING-034 · SOW-33 <- ruling: RULING-034
```
The 9 remaining OPEN rows are exactly, by number, the nine repo-hygiene rows
the charter named out of scope (§E below) — a second-instance check that my fix
didn't over-reach into rows it wasn't supposed to touch.

**`--triage .` (the charter's own invocation), full before/after:**
```
BEFORE: NEEDS MASTER - a ruling is owed (6 streams, 20 open questions)
AFTER:  NEEDS MASTER - a ruling is owed (6 streams, 14 open questions)
```
Delta **-6**, meeting "the total must drop by at least 6" exactly. (The
charter's stated baseline was 23; my own fresh measurement at boot was 20 — the
gap is `edb316f`, a Master commit that landed between the charter being
drafted and my boot, independently backfilling 3 unrelated track-A/B/C rows,
23→20, confirmed by reading that commit's own message on this trunk. Reporting
my own measured number rather than forcing agreement with a now-stale one, per
§6's instrument-vs-ground rule.)

**Gate:** `cd sow-lint && make verify` → 329 passed, zero red, both before
committing.

## E. NOT IN SCOPE — the nine chat-ruled rows, confirmed and left alone

`quackverse-repo-hygiene` SOW-13/14/15/18/20/21/25/26/27 (9 rows, verified: none
carry a `resolved_by` field, `grep -c resolved_by` on each → 0) render OPEN and
stay OPEN. Per the charter: these were ruled by a Master in chat and transcribed
into successor SOWs, never minted as `RULING-NNN`; there is no legal resolver
shape for a chat-delivered ruling, and inventing one would mechanize the exact
§CHANNEL-DISCIPLINE breach the charter names. Not touched. Recorded, not fixed.

## F. OTHER FINDINGS RECORDED, NOT FIXED (circle of control)

- `check_resolved_by`'s `ruling` kind (`core.py:2044-2056`) checks only that a
  `RULING-NNN-*.md` file exists on disk — it does not check the ruling's own
  `status:` field. A `resolved_by: "ruling: RULING-025"` would resolve `True`
  even though RULING-025 is `status: SUPERSEDED`. Not a defect I hit this
  session (I deliberately cited 034, not 025, for exactly this reason — see C
  above), but a latent gap: a future backfill that cites a superseded ruling by
  number would pass the gate while pointing a reader at an overridden
  disposition. Flagged for Master/a future ds-6 item, not fixed here (out of
  this charter's two named items).
- `_triage`'s `NEEDS MASTER` header list (`by_status("RULING-REQUESTED")`, from
  `board_rows`, per-stream latest-row status) still lists `docs-sort` and
  `quackverse-repo-hygiene` even after this fix — **this is correct, not a
  residual bug**: `status: RULING-REQUESTED` is append-don't-revert (RULING-032
  s3), `resolved_by` is an additive closure marker, not a status mutation. The
  `NEEDS A SUCCESSOR` bucket already exists to tell the operator "ruled, maybe
  unread" for exactly this shape, and both streams' latest answered SOWs
  correctly appear there in the live `--triage` output. Named here so the
  header-list count is never mistaken for the item-1 acceptance predicate — the
  OPEN row list is.

## G. RESTAUFWAND — what is LEFT

- **`sow-lint@ds-6/board-resolved-by-honour` (4175a38) pushed to `origin`, NOT
  merged to `main`.** Master's merge ritual per RULING-007, `make verify`
  re-run post-merge as the twice-certification check.
- **`org@f54a252` (the resolved_by backfill) is committed to local `main` and
  NOT pushed.** `git push origin main` is mechanically denied in this repo's
  `.claude/settings.json` (`"Bash(git push origin main:*)"` in `deny`) —
  confirmed by attempting it, not assumed. `git merge-base --is-ancestor
  origin/main HEAD` → true (fast-forwardable, zero divergence risk). This is
  the s15 durability tripwire firing as designed: the record exists, the push
  to origin is Master's or the operator's act, not mine to route around.
- `ds-6/commit-check-fixtures` (710adf5, sow-lint) remains outstanding,
  unmerged, untouched, per the spawn message's explicit instruction — still not
  an ancestor of `main` (re-checked post-fix: unchanged).
- The latent `ruling`-kind status-blindness (F above): unscoped, awaits a
  ruling or a future ds-6 item.
- The nine chat-ruled repo-hygiene rows (E above): awaiting Master's ruling on
  a resolver shape for chat-delivered decisions, explicitly not ds-6's to
  invent.

`done_when` (frontmatter) is satisfied: `sow-lint --inbox docs-sort` reads 0
truly-open (RULING-032 s3's own predicate, met verbatim) and `sow-lint --triage
.`'s total dropped by exactly 6 (≥6 required), both measured by running the
tool against the real corpus before and after, transcripts in §D above, not
asserted from the diff.

DS6-SOW08-FINAL-1
