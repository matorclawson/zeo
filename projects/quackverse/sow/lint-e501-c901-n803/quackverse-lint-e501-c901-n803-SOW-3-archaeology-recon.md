---
sow: quackverse-lint-e501-c901-n803
project: quackverse
rev: 3
n: 3
schema_rev: 17
created: 2026-08-16
updated: 2026-08-16
supersedes: 2
status: FINDING
lifecycle: RECON
issue_first: true
requested_by: "RULING-241 chain-archaeology program (RECON-ONLY variant: stream is already
  board-visible, RESTING, CLOSEOUT -- no stub filed, no status change, recon-only pass over
  the existing 2-file chain)"
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: quackverse-lint-e501-c901-n803/main
last_host: rodbot
last_head_sow_repo: 7de3d285
last_head_work_repo: b6a6aca3
ledger:
  - claim: chain-archaeology-recorded
    state: FINDING
    commit: self
    gate: "manual read-to-EOF + grep re-check of every citation (RULING-241 s1.2), no code gate applies to a recon"
    check: "grep -n 'fully closed' projects/quackverse/ruling/RULING-233-n803-fileid-protocol-mock-cluster-scoped-ignore.md -> hit at line 115 ('fully closed -- no further N803 work remains without a fresh charter.'), matching SOW-2:26-29's standdown_ground quote verbatim"
---

# SOW — quackverse-lint-e501-c901-n803 — Rev 3 (archaeology recon, RECON-ONLY, no stub)

> **Stream:** `quackverse-lint-e501-c901-n803` · **SOW:** this file, rev 3, n:3, supersedes
> n:2 · **DoD:** read this stream's entire 2-file chain to EOF in birth order, extract 3a-3e
> per RULING-241, file as a RECON with grep-checked citations. No stub filed — this stream
> is already board-visible (RESTING, CLOSEOUT) per the operator's RECON-ONLY variant.

## 0 — chain read, birth order, coverage

2 files, birth order (by `git log --diff-filter=A --format='%h %ad %s' --date=short`):
1. `quackverse-lint-e501-c901-n803-SOW-1-e501-c901-n803-first-pass.md` (`4a76ed0`, 2026-08-16)
2. `quackverse-lint-e501-c901-n803-SOW-2-ruling-233-executed-closeout.md` (`c6d230e`, 2026-08-16)

Both read to EOF (442 and 181 lines respectively). `zeo --inbox lint-e501-c901-n803` →
0 open / 0 answered-by-ruling / 0 resolved / 0 by-supersession (the inbox instrument tracks
ruling-requests specifically; see s3e below for why this reads empty despite a ruling having
in fact landed and been executed within the chain). No `learnings/lint-e501-c901-n803/` dir
exists under that short id; the real diary lives at the full stream-id path,
`learnings/quackverse-lint-e501-c901-n803/2026-08-16-quackverse-lint-e501-c901-n803.md` (3
entries, all `kind: doctrine-candidate` or `craft`/`gotcha`, all already filed — no new diary
entry is added by this recon, per RULING-241 s5, since no new doctrine-shaped idea is found
absent from what those 3 entries already record). RULING-233 read in full
(`projects/quackverse/ruling/RULING-233-n803-fileid-protocol-mock-cluster-scoped-ignore.md`).
RULING-231 and RULING-232 (both cited by SOW-1) read for the sections SOW-1 quotes.

## 3a — DoD as first stated vs. what the last rev claims

**First stated** (SOW-1:67-71): "drive E501 (real long lines) and C901 (cyclomatic
complexity) to 0 in `quack-core/src`, `quack-core/tests`, `examples/`; resolve N803's 18
`fileId` sites by safe rename where callers permit it, and escalate the rest with evidence
rather than force a rename that breaks a live keyword-argument call site."

**Last rev claims** (SOW-2:10, 26-29, 50-53): `status: CLOSEOUT`. `standdown_ground` quotes
RULING-233 s5 verbatim: *"this chain's chartered scope (E501, C901, N803) is fully closed —
no further N803 work remains without a fresh charter. All three rule classes at 0 real hits
in this stream's own branch, independently re-verified this rev, not just claimed."*
Re-grepped and confirmed true against RULING-233's own text
(`projects/quackverse/ruling/RULING-233-n803-fileid-protocol-mock-cluster-scoped-ignore.md:115`
→ hit, byte-identical to the quote).

**Ground-truth beyond the chain's own last word (git, not SOW prose):** SOW-2's own terminal
state (s3, s5) names ONE unresolved item — a merge-readiness gap against `origin/main`, 6 real
test-file conflicts, explicitly deferred to "whoever sequences merges" / Master
(SOW-2:171-177, `next_three_acts` line 32-33). This chain's own dir has no Rev 4 recording
what happened to that gap. Checking the `quackverse` work repo directly: the gap WAS closed —
`git merge-base --is-ancestor quackverse-lint-e501-c901-n803/main origin/main` → true; the
stream's branch (final commit `b6a6aca3`) was merged via commit `7937d38e` ("Merge
quackverse-lint-e501-c901-n803: E501 266->0, C901 24->0, N803 18->0 (6 renamed, 12
scoped-ignored per RULING-233)", authored by Mator Clawson [Master], 2026-08-16 04:42:10
+0100), preceded by two Master fixup commits on the stream's own branch (`b6a6aca3` "Master
fixup: C901 extract test_partial_implementations' 3 nested classes into helper methods",
`4de65059` "Master merge-fixup: 3 small lint findings surfaced by rebase (I001, F401, E501)")
that resolved exactly the rebase-surfaced conflicts SOW-2:127-148 named as needing human/Master
judgment (the `test_email.py::mock_gmail_service` conflict SOW-2 read in full as its
representative sample). **This resolution is real and verified on disk, but it was never
recorded back into this stream's own SOW chain** — SOW-2 remains the terminal rev and still
reads, on its own bytes, as if the merge-readiness gap is open. This is the one material gap
between "what the chain says" and "what is true," and is why `zeo --inbox` shows 0 items in
every category (the inbox instrument reasons over ruling-requests in the SOW chain; a
Master-executed merge that never got written back as a chain rev is invisible to it by
construction, not a bug in the instrument).

## 3b — dropped ideas (raised in one rev, absent from every later rev)

**One dropped idea found.** SOW-1 s6 (lines 406-422) proposes a fleet-wide mechanism: *"a
`pre-commit`/wrapper-level block on `git stash` inside any `.claude/worktrees/*` path, since
the prose warning alone did not hold across three tries"* — raised after three independent
actors (the stream Claude itself plus two of its own background sub-agents) ran `git stash`
in a shared-`.git` worktree despite a documented repo warning, framed explicitly as meeting
BOOT-SUBAGENT.md's own recurrence bar for "a rule that keeps biting the fleet earns a gate
instead of a re-statement."

**Absence confirmed by grep.** `grep -n "stash" quackverse-lint-e501-c901-n803-SOW-2-*.md` →
one hit only, line 82 ("`git worktree add`, never `git stash` — this stream's own diary entry
from Rev 1 named that hazard, and this rev holds the line"), which restates the discipline but
does NOT propose, reference, or confirm the wrapper/pre-commit mechanism itself. No mention of
"wrapper", "pre-commit", or "hook" anywhere in SOW-2 (`grep -n "wrapper\|pre-commit\|hook"
quackverse-lint-e501-c901-n803-SOW-2-*.md` → no hits). The mechanism proposal appears once (SOW-1
s6) and nowhere again in this chain — it is preserved in this stream's own diary entry
(`learnings/quackverse-lint-e501-c901-n803/2026-08-16-...md`, first `doctrine-candidate` entry)
but never became a chain carry-forward item or a ledger claim in this stream's own SOW-2.

## 3c — claims asserted without a check (SHIPPED with no runnable proof, or a narrower proof than the claim)

Both instances are within the SAME ledger claim (`c901-complexity-refactor-repo-wide`,
SOW-1:49-53, `state: SHIPPED`), which as a whole IS backed by a repo-wide `ruff check --select
C901` gate — but two of the 24 individual sites it covers have no pytest-level regression
proof, disclosed in-line rather than silently passed:

- `core/serialization.py::normalize_for_json` (SOW-1:178-188): *"No test file exists for
  this module at all (`grep -rln normalize_for_json quack-core/tests/` → empty)... only the
  docstring's own 4 doctests were run... no pytest regression check was possible because none
  exists to run."* Explicitly named as "the one C901 site in my own six with a real, named
  verification gap."
- `prompt/_internal/selector.py::select_best_strategy` (SOW-1:265-271): *"No dedicated test
  file exists for this function or its module anywhere in `quack-core/tests/`... the agent
  additionally hand-verified all 7 branches manually against a live `StrategyRegistry`
  instance as a non-pytest behavioral check, but this is NOT a pytest regression proof and is
  named as the honest gap it is."*

Both are disclosed within the prose (not a silent PASS), but the governing ledger row's
`check:` field (SOW-1:53) does not carry a `"none — <reason>"` clause naming these two sites
specifically — the disclosure lives only in body prose, not in the machine-readable claim.

## 3d — open questions answered in prose

**None found.** `grep -n "?" ` against both SOW files returns zero hits in each — no literal
question is posed and answered within the chain's own prose. The one genuine fork in the
chain (SOW-1 s4c, lines 359-393: rename Class B's 12 N803 sites anyway vs. leave as-is with a
scoped ignore) was explicitly escalated as a `RULING-REQUESTED` ledger claim
(SOW-1:59-62) rather than self-answered — the stream states its recommendation but does not
treat its own recommendation as the resolution; RULING-233 (a real ruling, not a prose
self-answer) is what closed it, executed in SOW-2 s1 (lines 55-101).

## 3e — blocked / held / deferred items, and ruling status

1. **N803 12-site cluster (`protocols.py` + `mocks/*.py`), fenced pending ruling**
   (SOW-1 s4, lines 291-393; ledger claim `n803-fileid-protocol-mock-cluster-ruling-request`,
   `state: RULING-REQUESTED`, SOW-1:59-62). **Ruling landed:** RULING-233
   (`projects/quackverse/ruling/RULING-233-n803-fileid-protocol-mock-cluster-scoped-ignore.md`,
   confirmed present on disk), disposing it exactly per the stream's own recommendation
   (scoped `per-file-ignores`, no rename). Executed in SOW-2 s1 (lines 55-101), commit
   `b5cb6117`, re-verified via a (file,rule) set-diff and full behavioral re-check
   (138 passed/10 failed/2 errors, byte-identical to pre-change baseline, SOW-2:96-100).
   **Fully closed within the chain.**
2. **Merge-readiness gap against `origin/main`** (SOW-2 s3/s5, lines 116-177): 6 real content
   conflicts (`test_integrations/github/test_integration.py`,
   `test_integrations/google/mail/operations/test_email.py`,
   `test_integrations/llms/clients/test_ollama.py`, `test_paths/test_resolvers.py`,
   `test_paths/test_service.py`, `test_paths/test_utils.py`), named as a genuine ESCALATE
   per CLAUDE.md s7 and explicitly deferred to "whoever sequences merges" (SOW-2:177) /
   Master (`next_three_acts`, SOW-2:32-33). **No ruling was requested or landed for this item**
   (it names a merge-sequencing act, not a design-fork ruling) — but as recorded in s3a above,
   it WAS resolved by direct Master action (merge commit `7937d38e` in the `quackverse` work
   repo, same day) that this stream's own SOW chain never recorded. The chain's own bytes
   (SOW-2, still the terminal rev) present this as an open item; the work-repo git log shows
   it closed. This gap between chain-record and work-repo-ground is the single most
   consequential finding of this recon.

## 4 — self-check (citations re-grepped before filing)

- `grep -n "fully closed" projects/quackverse/ruling/RULING-233-*.md` → line 115, hit.
- `grep -n "stash" .../SOW-2-*.md` → line 82 only, hit (confirms s3b's absence claim).
- `grep -n "wrapper\|pre-commit\|hook" .../SOW-2-*.md` → no hits (confirms s3b).
- `grep -n "?" .../SOW-1-*.md .../SOW-2-*.md` → no hits (confirms s3d).
- `git merge-base --is-ancestor quackverse-lint-e501-c901-n803/main origin/main` (in
  `/Users/rodbot/code/zeroemployeeorg/quackverse`) → exit 0, true (confirms s3a/s3e-2).
- `git log --oneline -1 7937d38e` (same repo) → confirmed merge commit exists, subject
  matches as quoted.

**Channel audit:** this recon's findings are filed here, none left in chat prose — yes. No
stub filed (RECON-ONLY variant per operator instruction — stream is already board-visible,
RESTING, CLOSEOUT; status is not changed by this filing). No new diary entry filed — the one
recoverable doctrine-shaped idea (s3b, the `git stash` wrapper proposal) is already recorded
in this stream's own existing diary at
`learnings/quackverse-lint-e501-c901-n803/2026-08-16-quackverse-lint-e501-c901-n803.md`.
