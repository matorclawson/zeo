---
sow: zeo-release
project: zero-employee
rev: a
n: 1
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: ZEO-RELEASE-CHARTER-01-pypi-publish.md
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
    check: "grep -n 'Status:\\*\\* CHARTERED' governance-layer/ruling/RULING-225-intake-resolution-sweep.md → hit at line 32, under the zeo-release entry opened at line 30"
    gate: "none — recon citation re-grep, not a project verify gate"
---

# RECON — zeo-release (`ZEO-RELEASE-CHARTER-01` — publish `zero-employee` to PyPI, command `zeo`)

RULING-241 chain-archaeology program. This stream was DARK: `zeo --board` shows
`zero-employee zeo-release UNKNOWN UNKNOWN -` and `zeo --triage` reports `UNKNOWN-rev
zero-employee/zeo-release`, confirmed this session. `zeo --inbox zeo-release` returns **1
document, all readable, 0 truly open, 0 answered-by-ruling, 0 resolved, 0 by-supersession**. No
`learnings/zeo-release/` directory exists (checked, absent).

## Birth order — 1 file, read to EOF this session; count matches disk

`ls projects/zero-employee/sow/zeo-release/` returns exactly one file:
`ZEO-RELEASE-CHARTER-01-pypi-publish.md` (179 lines, read in full). `git log --diff-filter=A` on
its current path shows only the rename commit (`c245a51 2026-08-09 "rename governance-layer
project to zero-employee"`); `git log --follow` recovers its true birth: **added**
`0308b33 2026-08-07` at `projects/governance-layer/sow/zeo-release/ZEO-RELEASE-CHARTER-01-pypi-publish.md`
(commit message: "GOV-MASTER SOW-14 ... the first intake converted"), then **pure-renamed**
(`R100`, zero content diff, confirmed via `git show --stat c245a51 | grep zeo-release` → `... | 0`)
to its current path in `c245a51 2026-08-09`. One file, one birth, one rename. **N=1.**

**Genre-first (RULING-098).** The file's own frontmatter reads `genre: charter`, not `genre: sow`
(`ZEO-RELEASE-CHARTER-01-pypi-publish.md:2`) — a work-order issued to a stream, not a record of
work performed. No `ZEO-RELEASE-SOW-<NN>` file has ever existed in this dir despite the charter's
own naming instruction (`:39-40`, "Your SOWs file here as `ZEO-RELEASE-SOW-<NN>-<slug>.md`, `n`
from 1") and its own sequence step 2 ("file **ZEO-RELEASE-SOW-01**...", `:143`). `zeo --inbox
zeo-release`'s "1 document" is this charter; nothing else was ever filed. This RECON/stub pair is
therefore the first SOW-numbered pair this stream has ever had.

**Frontmatter drift, recorded not fixed (circle of control).** The charter's own frontmatter still
declares `project: governance-layer` (`:5`), a name that predates the `c245a51` rename this same
file survived. The live path is `projects/zero-employee/sow/zeo-release/`. The field was never
updated across the rename (append-don't-revert governs paths, not stale fields inside a file no one
re-opened) — noted here, not corrected.

## 3a — The DoD as first stated, and what the last (only) rev claims

First stated, verbatim from the intake and repeated in the charter: **"`uv tool install
zero-employee` on a clean machine yields a working `zeo --board`"**
(`intake/2026-08-07-zeo-release.md:11`; quoted again at `ZEO-RELEASE-CHARTER-01-pypi-publish.md:32`
and restated as the DoD header at `:58`).

There is no later rev to claim anything different — the charter is both the first and the only
word. Its own §4 sequence (`:138-153`) opens with step 1 "Boot" and step 2 "file
**ZEO-RELEASE-SOW-01**... **HALT**" (`:142-144`); no evidence in this dir, in `zeo --inbox
zeo-release`, or on the board shows step 1 was ever executed. The chain's last claim about its own
DoD is therefore: not attempted.

**External corroboration, one day later, confirming no progress.** `governance-layer/ruling/RULING-225-intake-resolution-sweep.md:30-32`
(dated 2026-08-08, one day after the charter's `created: 2026-08-07`) records the sweep's
resolution table entry for this exact intake item:
```
6. **`2026-08-07-zeo-release.md`**
   - **Resolved By:** `ZEO-RELEASE-CHARTER-01-pypi-publish.md`
   - **Status:** CHARTERED
```
Five of the six sibling intake items in the same sweep carry `RESOLVED` or `SHIPPED` in their
status line (`:11-28`); this is the only one left at bare `CHARTERED` — an independent, org-level
read from the day after filing agreeing with what this dir shows nine days later: chartered, never
begun.

## 3b — Ideas raised and dropped

**Not applicable — N=1, no later rev exists to check a carry-forward against.** "Dropped" requires
an idea present in one rev and absent from a subsequent one; this chain has exactly one file and no
sibling ever superseded it (`ls projects/zero-employee/sow/zeo-release/` → one entry, confirmed
above). Nothing can be shown "absent from the next rev's carry-forward" because there is no next
rev. The charter's own content (the leak-scan's three classes, the no-corpus edge case, the
explicit exclusions) is all still live inside its single, unexecuted rev — recorded as carry-forward
in the stub, not as "dropped" here.

## 3c — Claims asserted without a check

Genre is `charter`, not `sow` — there is no `ledger:` field and, correctly per genre, no `SHIPPED`
claim anywhere in the file. The claims below are factual assertions stated as ground with no
runnable check inside this document (the cited repo/commit is outside this corpus):

- `:97` — "absolute `/Users/` paths | **0** | already clean — sow-lint@c13b77f" — a zero-count
  claim pinned to a commit in `sow-lint` (the `work_repo`), which is not present in this org corpus
  and cannot be re-grepped from here.
- `:82-83` — "227 immutable corpus references depend on it [the `sow-lint` alias]" — a specific
  count asserted with no check cited anywhere in the file.
- `:94-101` — the full leak-scan table (90 `RULING-NNN` refs, ~35 stream/project tokens, 3 real
  identities, a 25-line manifest), measured "at `40251b3`" (`:103`). The charter itself flags this
  as an instrument rather than ground ("Re-derive every one of these yourself off live bytes",
  `:102`) — self-flagged-unverified, but still stated as fact with specific numbers and zero check
  in this document.
- `:68` — "`zeo` auto-discovers the sows repo by walking up to a `claude-md/CLAUDE.md`
  marker... — sow-lint@c13b77f" — an implementation claim about the CLI's boot behavior, cited to a
  commit in the same absent `work_repo`.

## 3d — Open questions answered in prose

- **Question:** which project does this stream belong to — the intake says `project: zeo` (the
  content lane), but the charter is seated under `governance-layer`/`zero-employee` (the tool lane)?
  Answered in prose at `:49-54`: **"Master routed you here and recorded the collision rather than
  renaming anything (landed names are frozen — RULING-016 §5, RULING-208 §1)."** Resolved by
  citation to two prior rulings, not by a fresh ruling-request filed from this chain.
- **Question:** what does "a working `zeo --board`" mean on a clean machine that has no corpus to
  board — an edge the intake's `DONE WHEN` line could not have specified? Stated at `:66` ("A clean
  machine has no corpus... there is **no marker, no repo, and nothing to board**") and answered in
  the same breath at `:70-76`: **"Master's reading, which you build against unless the operator
  says otherwise: The installed command runs, resolves its entry point, and — finding no corpus —
  FAILS HONESTLY... Then, given a corpus... it boards it."** A binding interpretation stated as the
  charter author's own prose, never separately ruled on or tested against the live CLI by this
  chain.

## 3e — Blocked / held / deferred to a ruling

Nothing in the chain is stated as blocked, and nothing was ever actually submitted for a ruling.
`:144` names two prospective checkpoints that filing SOW-01 would trigger — "checkpoint 3
[Master's ruling]" (the leak-scan classification) and "checkpoint 2 [the operator's call] on class
2 and 3" — but SOW-01 was never filed (3a), so neither checkpoint was ever reached. `zeo --inbox
zeo-release`'s `0 truly open · 0 answered-by-ruling · 0 resolved` confirms: nothing was ever
deferred to a ruling because nothing was ever submitted for one. The one standing constraint in the
file, "No new dependency without Master" (`:172-173`), is a rule for future work, not an active
deferral.
