---
sow: quackverse-lint-ann-fs-core
project: quackverse
rev: 2
n: 2
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: quackverse-lint-ann-fs-core-SOW-01-fs-core-contracts-paths-cluster-shipped.md
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: rodbot
last_head_sow_repo: fe6b421f
last_head_work_repo: fe6b421f
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    check: "grep -n 'core/fs/normalize.py' projects/quackverse/sow/lint-ann-fs-core/quackverse-lint-ann-fs-core-SOW-01-fs-core-contracts-paths-cluster-shipped.md → hit at line 182 (restaufwand) and 373 (summary); same grep against lines 36-49 (next_three_acts block) → no hit"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — quackverse/lint-ann-fs-core (fs/core/contracts/paths ANN001/201/202/401 cluster)

RULING-241 chain-archaeology program. This stream is **NOT dark** — already board-visible
(`zeo --board` shows `quackverse-lint-ann-fs-core`, rev 1, `SHIPPED`, updated 2026-08-16) and
`zeo --inbox lint-ann-fs-core` returns 0 open / 0 answered-by-ruling / 0 resolved / 0
by-supersession. This RECON does not change status and files no stub — per the archaeology
Master's variant instructions for already-resting streams, it records what the chain contains.

**1 file, birth order:** `quackverse-lint-ann-fs-core-SOW-01-fs-core-contracts-paths-cluster-shipped.md`,
added in a single commit `9314938 2026-08-16` (`git log --diff-filter=A --format='%h %ad %s'
--date=short -- <file>`). No prior rev exists; this is the whole chain to date.

## 3a — DoD as first stated, and what the last rev claims

Single-rev chain: the DoD-as-first-stated and the last-rev-claim are the same document.
`done_when` (SOW-01:50-68) requires: (1) `ruff check` across 10 named paths with
`--select ANN001,ANN201,ANN202,ANN401` outputs exactly `All checks passed!`; (2) the full
`quack-core` pytest run (via the Makefile's `PYTHONPATH`-based invocation) outputs exactly
`135 failed, 1063 passed, 4 skipped`. Line 68: `# Run this session, 2026-08-16: PASS.` The
ledger's terminal claim, `full-charter-scope-zero-ann-findings-zero-test-regression`
(SOW-01:317-327), asserts `state: SHIPPED` with a `check` reproducing both conditions verbatim
(0 ANN findings across all 10 paths; `135 failed/1063 passed/4 skipped/14 errors`,
"byte-identical to the fresh pre-work baseline"). No divergence between stated DoD and claimed
result within this single document.

## 3b — Ideas raised and dropped

Single-rev chain, so nothing is dropped rev-to-rev. Two items are raised in the body
(`restaufwand`) but are ABSENT from `next_three_acts` (SOW-01:36-49), the field this schema
uses as the structured carry-forward a resuming stream reads first:

**i. The `core/fs/normalize.py` (3) + `core/fs/protocols.py` (2) ANN401 boundary finding —
raised, never entered the actionable list.** SOW-01:178-187 ("SCOPE BOUNDARY FINDING, not
fixed... reporting the exact count (5) so Master can assign it if it's meant to be someone's")
and restated in the summary at SOW-01:372-374. `grep -n "normalize.py\|protocols.py"
quackverse-lint-ann-fs-core-SOW-01-*.md` → hits only at lines 182 and 373 — neither line falls
inside `next_three_acts` (lines 36-49, the three items are: confirm contracts/test_contracts
zero-state, sequence the test_utils.py merge, and re-scan for a "next slice" — none names
`core/fs/normalize.py` or `core/fs/protocols.py`). A reader who consults only the structured
carry-forward field, not the full `restaufwand` prose, would miss this 5-site gap entirely.

**ii. The git-stash near-miss and its corrected practice — raised, never entered the
actionable list either.** SOW-01:198-213 narrates a mid-session `git stash` run in a
multi-worktree repo (`refs/stash` is one ref shared across all worktrees off a single `.git`;
the sibling `lint-mypy-backlog` chain hit an actual cross-worktree collision from the same
pattern) and states the corrected practice going forward: use `git show HEAD:<path>` or a
disposable detached worktree, "never `git stash`, full stop." `grep -n "stash"
quackverse-lint-ann-fs-core-SOW-01-*.md` → all 8 hits fall between lines 164-233 and 375-378
(restaufwand + summary); none fall inside `next_three_acts` (lines 36-49). The doc's own words
say this is "recorded here so a fresh Claude resuming this chain does not repeat it"
(line 208) — but the mechanism the schema provides for a resuming Claude to find carried
warnings without reading the full narrative is exactly the field this warning is absent from.

## 3c — Claims asserted without a check

**i. `mime.py`, `registry.py`, `jobs.py` — included in the chartered scope and the terminal
aggregate check, never individually narrated.** These three files appear in `done_when`
(SOW-01:60-62, part of the 10-path `ruff check` invocation) and in the terminal ledger claim's
check text (SOW-01:324, "serialization.py, mime.py, registry.py, jobs.py"). `grep -n
"mime.py\|registry.py\|jobs.py"` against the full file → exactly those two locations (lines
60-62 and 324) for all three filenames combined — zero individual narrative anywhere in
`restaufwand` (SOW-01:69-251) describing a pre-existing hit count, a fix, or an explicit
already-zero confirmation for any of the three. This contrasts with every other chartered
path: `standalone.py` (51→0, commit 1), `test_fs/` (55→0, commit 2), `paths/_internal/utils.py`
(8→0, commit 3), `serialization.py` (4 sites individually reasoned, commit 4),
`test_paths/test_utils.py` (5→0, commit 5), and `contracts/`/`test_contracts/` (given their own
explicit "ALREADY-ZERO CONFIRMATION" paragraph, SOW-01:189-196, stating they were "scanned at 0
... hits fresh this session, against this worktree's own origin/main base," not merely assumed
from the aggregate run). No commit touches `mime.py`, `registry.py`, or `jobs.py` (the 5
commits listed, SOW-01:70-251, cover only the 5 files above) — so either these three were
already at zero, or the aggregate final-check absorbed a silent fix with no per-file record.
The terminal aggregate check (`ruff check <all 10 paths> ... → 0 findings`) does cover them
technically, but unlike every other path in the same document, there is no per-file citation
establishing what state they started in.

## 3d — Open questions answered in prose

None found. `grep -n "?" quackverse-lint-ann-fs-core-SOW-01-*.md` → zero hits (no literal
question mark anywhere in the document). The document poses no open question in prose to
later answer — everything it raises (the scope-boundary finding, the stash incident, the
merge-coordination flag) is stated as a finding or a directive to Master, not as a posed
question later resolved in the same text.

## 3e — Blocked / held / deferred to a ruling

Nothing in this single-rev chain is deferred as an open ruling-request; `zeo --inbox
lint-ann-fs-core` (run this session) returns `0 truly open · 0 answered-by-ruling · 0
resolved · 0 by-supersession` — no ruling has landed for this stream, and none is pending.
Three items are explicitly handed to Master without a ruling number attached:

- **contracts/ + test_contracts/ zero-state confirmation** (`next_three_acts` item 1,
  SOW-01:37-40) — asked of Master as a pre-merge check, not phrased as a ruling request.
- **test_utils.py merge-sequencing against the sibling `test-fix-paths-plugins` stream**
  (`next_three_acts` item 2, SOW-01:41-45) — a coordination flag, not a ruling request; the
  doc itself notes no race occurred this session (`origin/main` still at `df4f9278` when this
  stream landed its commit, SOW-01:384-385).
- **The `core/fs/normalize.py`/`protocols.py` 5-site boundary finding** (SOW-01:178-187,
  see 3b.i) — "flagged for Master to assign," no owner named, no ruling cited.

One ruling IS invoked as already-landed authority, for contrast: `RULING-007` standing
durability-push clearance is cited (SOW-01:241, "RULING-007 standing clearance — no push to
main, no merge, no rebase attempted") as grounds for pushing the stream's own branch to
origin. Checked: `RULING-007` exists at
`projects/ducktyper/ruling/RULING-007-durability-push.md` (filed under a different project's
ruling dir than this stream's `quackverse`) with frontmatter `scope: org`, `binds:
[all-streams, master]` (lines 5, 11) — an org-wide ruling correctly applicable across
projects despite living in `ducktyper/ruling/`, not a scope mismatch.

— archaeology fact-finder, quackverse-lint-ann-fs-core, 2026-08-16
