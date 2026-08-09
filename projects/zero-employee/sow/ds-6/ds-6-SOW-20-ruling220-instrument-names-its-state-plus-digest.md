---
sow: ds-6
n: 20
rev: a
schema_rev: 17
project: governance-layer
seat: TOOLSMITH
status: SHIPPED
lifecycle: DECISION-RECORD
created: 2026-08-07
updated: 2026-08-07
supersedes: 19
issue_first: true
requested_by: ruling/RULING-220-an-instrument-names-the-state-it-read.md
done_when: "sow-lint --inbox and --locate print which ref/commit/dirty-state they read, before their answer, on every invocation including early returns; --board/--ruling-index/--stream-index carry the same disclosure without their own write contaminating it; --digest [since] reproduces tools/hooks/zeo-digest.sh's real bytes on the real org corpus, section for section; and a real, previously-unknown-to-me third branch (ds-6/ruling-218-airgap-mint) is proven, not assumed, to be conflict-free against this branch via an actual cherry-pick plus a full green test run, not a file-level guess"
restaufwand: "0 for RULING-220 s2/s3's own scope, both fully shipped and tested. --session (item C's second half) is explicitly SPLIT RECOMMENDED, not built - see s3 below. The HOW-a-seat-asks-for-the-fleet's-view question (s5) is answered as a design decision (s2 below) rather than new code, by choice - stated with reasoning, open to being overridden."
sow_repo: org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: sow-lint
work_worktree: /Users/rodbot/code/sovereignagents/sow-lint
branch: main
last_host: matormini-01
last_head_sow_repo: 830e356
last_head_work_repo: f50d3de
ledger:
  - claim: ruling220-s2-inbox-and-locate-name-their-ref
    state: SHIPPED
    commit: "sow-lint@26baf9e"
    check: "verified the ruling's own citation at core.py:2291 before building anything - locate_stream is zero-git pathlib, confirmed, matching RULING-220 s1's claim exactly. git_ref_state/format_ref_disclosure added; both --inbox and --locate print the disclosure BEFORE their answer, including on --locate's AMBIGUOUS/NO-CHAIN-DIR early returns. 12 new tests using a REAL bare origin remote and real branches (not simulated): the exact profrodai shape is reproduced - a stream filed on an unpushed branch - and --inbox is shown printing 'NOT contained in origin/main' for it. uv run pytest -q -> 433 passed, make verify GREEN."
  - claim: ruling220-s3-applied-to-the-three-generator-verbs-not-just-the-two-named-verbs
    state: SHIPPED
    commit: "sow-lint@25c5068"
    check: "RULING-220 s5 explicitly left board/stream-index's discharge of s3 an open question, not an assumption. Read the actual header line before deciding: 'Generated from sows@<sha>' names a commit (more precise than a branch name) but never says whether the tree was DIRTY when generated, and all three write from the working tree via pathlib, not git blobs at that sha - so a dirty generation could silently claim a clean snapshot. Extended the same disclosure to --board/--ruling-index/--stream-index. Building it surfaced a REAL bug of my own: all three computed the disclosure AFTER their own write, so a genuinely clean corpus reported dirty on every run (the tool's own fresh output file is itself uncommitted the instant it lands). Fixed by capturing state before the write. One test runs all three back to back, committing each artifact in turn, asserting none ever falsely claims dirty from its own output. uv run pytest -q -> 437 passed, make verify GREEN. Verified against the real org corpus: a clean tree read clean even though the command itself wrote a new file mid-run."
  - claim: ruling220-s5-design-decision-how-a-seat-asks-for-the-fleet-view
    state: SHIPPED
    commit: self
    check: "none — a documented design decision, not a runnable claim. See s2 of this SOW's body for the full reasoning; the decision is that the EXISTING positional path argument (already accepted by every verb here) IS the answer, pointed at any trunk-tracking checkout a seat already has (worktree or otherwise) - no new --ref flag or separate verb, because the disclosure work in this same SOW already makes the choice self-verifying (the output states which ref/containment it got)."
  - claim: digest-item4-first-half-shipped-session-launcher-split-recommended
    state: SHIPPED
    commit: "sow-lint@e7e3d16"
    check: "zeo --digest [since] [path] ports tools/hooks/zeo-digest.sh section by section, bounding logic translated not reinvented (verified: the author-boundary walk is the same awk loop restated in Python, an explicit --since window is the same bash branch). Verified TWO ways: (1) 8 new tests, including one that copies the REAL script's bytes from the sibling org repo into a scratch fixture at test time and diffs its output against the port on an identical commit range, byte for byte outside one stated, deliberate indentation difference; (2) run directly against the real org corpus with a since window and diffed by eye against the real bash script run from the same cwd, matching commit for commit. uv run pytest -q -> 445 passed, make verify GREEN. --session is NOT built - SPLIT RECOMMENDED, see s3 of this SOW's body."
  - claim: third-concurrent-branch-discovered-and-proven-conflict-free-not-assumed
    state: FINDING
    commit: self
    check: "sow-lint --locate ds-6 surfaced ds-6-SOW-19, filed by a DIFFERENT session of this same seat identity on branch ds-6/ruling-218-airgap-mint (a9e7fc0, unmerged, pushed to origin), working RULING-218's --mint hardening concurrently with this session's RULING-220 work - neither session knew about the other while working. Rather than assume a conflict from 'both branches touch core.py/cli.py' (the coordinator's own named fifth-wrong-first-measurement class from tonight), built a disposable throwaway branch from MY branch's actual tip, cherry-picked a9e7fc0 onto it, grepped for real conflict markers (zero), ran the full test suite (454 passed, both branches' tests included), and then discarded the throwaway branch and its residue completely - confirmed via git status showing this branch's tree unchanged after cleanup, and a re-run of make verify (445 passed, this branch's own count, unaffected). Reported as a FINDING for the coordinator's merge sequencing, not acted on further - the merge order across three now-unmerged sow-lint branches (214/resync's stale pre-fix originals aside) is the coordinator's call, not mine to force."
---

# ds-6-SOW-20 — RULING-220: an instrument names the state it read, plus item 4's safer half

## 0 — what shipped, in ruling order

**§2 (RULED, narrow):** `--inbox`/`--locate` name the ref they read, every invocation, before
their answer. Verified the ruling's own claim about `locate_stream` at its cited line
(`core.py:2291`) before writing a line of code — confirmed zero git, confirmed the docstring,
confirmed the defect is real (reproduced the exact profrodai shape: a stream filed on an
unpushed branch reads its own tail with nothing distinguishing it from a trunk read).

**§3 (RULED, general):** applied beyond the two verbs it names. `--board`/`--ruling-index`/
`--stream-index` already stamp a commit SHA in their header — genuinely more precise
disclosure than a branch name — but never said whether the tree was *dirty* at generation
time, which the ruling's own logic (a claim that would read the same in two different worlds
must say which one) still catches. Extended the same helper. **Building it caught a bug of my
own**, in the same spirit as §3 itself: all three generators computed their disclosure *after*
writing their own output file, so a clean corpus reported dirty on every single run — the
freshly-written `STATE.md`/`ruling-index.md`/`stream-index.md` is itself an uncommitted change
the moment it lands. Fixed by capturing state before the write, pinned with a dedicated
regression test running all three back to back.

**§5 (left to me, stated not defaulted):** see §2 below.

## 1 — the profrodai defect, reproduced and shown fixed

Real fixture, real bare `origin` remote, real branches — not simulated:

```
$ (on branch feat/my-work, a real commit main has never seen)
$ sow-lint --inbox demo-stream .
INBOX: demo-stream
  ref: feat/my-work @1a2b3c4 (clean) - NOT contained in origin/main (this state is NOT yet visible to the fleet)
  ...
```

Before this SOW, that second line did not exist — the answer below it was silently the same
either way. The fix does not change what gets read (§2's hard boundary): a seat's own
uncommitted work stays visible to `locate_stream`, pinned by a dedicated test
(`test_disclosure_never_changes_what_locate_stream_reads`).

## 2 — §5: how a seat asks for the fleet's view (the decision, stated)

**Chosen: the existing positional path argument, not a new `--ref` flag or a separate verb.**
Every verb here already accepts an explicit root path (`_discover_root(positional[0]
if positional else None)` — the same convention `--restaufwand`/`--progress`/etc. all use). A
seat that wants the fleet's view already has the tool to get it: point that same argument at
any trunk-tracking checkout — a dedicated main worktree (this org's own established
`sow_worktree`/`work_worktree` convention already implies most seats have one reachable), or a
throwaway `git worktree add /tmp/trunk-view origin/main` on demand. This costs **zero new
code** and is **fully general** — it works for any ref a seat has locally, not only
`origin/<trunk>` — and this SOW's own disclosure work makes it **self-verifying**: the seat
can *confirm* it got the fleet's view by reading the printed line, rather than trusting its own
intent. A dedicated `--ref` flag that reads arbitrary git-blob content without a checkout
would require rebuilding the file-enumeration path several other functions share (`iter_sow_files`,
`build_stream_index`, …) around git plumbing instead of `pathlib` — a much larger, riskier
change for a capability the existing path argument already provides. Stated here for Master/
Sparring to override if this reasoning is wrong; not defaulted-past silently.

## 3 — item C: `--digest` shipped, `--session` SPLIT RECOMMENDED

`--digest [since] [path]` ports `tools/hooks/zeo-digest.sh` faithfully — the bounding logic
(*a session is one author's commits since the last commit by someone else; an explicit `since`
window is the fallback*) is translated line-for-line into Python, not reinterpreted. Verified
two ways: a byte-fidelity test that copies the **real script's own bytes** from the sibling org
repo into a scratch fixture at test time and diffs its output against the port on an identical
commit range (matching outside one stated, deliberate formatting difference — the `WHAT IS
OWED NOW` block gets a uniform indent for visual consistency with every other section, which
the original does not do); and a direct run against the real org corpus, matching commit for
commit against the real bash script.

**`--session` is not built.** It launches processes (tmux, an unlock flow, `cd`, then `claude`)
— categorically higher-risk than a read-only digest, and the coordinator's own account says
session-launcher logic of this shape has already cost three paid failures in one day, with
*"no schedule pressure on C."* Rushing it at the tail of a session that has already required
careful, multi-round conflict resolution and three found-by-verification bugs this same night
is exactly the shape that produces a fourth. **SPLIT RECOMMENDED**, cut line stated: `--digest`
ships now; `--session` waits for a fresh, unrushed session of its own.

## 4 — a third branch, found and proven conflict-free rather than assumed

`sow-lint --locate ds-6` (run to check my own next `n:`) surfaced `ds-6-SOW-19` — filed by a
**different session of this same seat identity**, on `ds-6/ruling-218-airgap-mint` (`a9e7fc0`,
pushed to origin, unmerged), working RULING-218's `--mint` hardening **concurrently with this
session's RULING-220 work**. Neither session knew about the other.

This is precisely the shape of the coordinator's own closing caution: *"my first grep counted
'changed in both' and would have had me reporting a cross-branch conflict that did not exist…
I checked for actual conflict markers before saying it."* Rather than note "both branches touch
`core.py`/`cli.py`" and leave the risk unresolved or, worse, assume a conflict that isn't there:
built a disposable throwaway branch from my own branch's real tip, cherry-picked `a9e7fc0` onto
it, grepped for actual `<<<<<<<` markers (**zero**), ran the full suite (**454 passed**, both
branches' tests included), then discarded the throwaway branch and its residue completely —
confirmed via `git status`/`make verify` on my real branch afterward (**445 passed**, unchanged).
**The two branches do not conflict, verified, not assumed.** Reported as a finding; not acted on
further — sequencing a third unmerged branch is the coordinator's call.

## 5 — what shipped, where

`sow-lint@e7e3d16` (branch `ds-6/ruling220-instrument-names-its-state`, unmerged): `git_ref_state`,
`format_ref_disclosure`, the `--inbox`/`--locate` wiring, the three-generator-verb extension
(with its own self-inflicted-bug fix), and `_digest`/`--digest`. **445 tests pass**, `make verify`
GREEN. `org@0a04249` carries the regenerated `ruling-index.md`/`stream-index.md` artifacts from
verification runs (trivial SHA-stamp refreshes, no content change beyond that).

## 6 — what was NOT touched

`ds-6/ruling-218-airgap-mint` itself — read only to characterize (not resolve) its relationship
to this branch, per §4. `--session` — SPLIT RECOMMENDED, §3. The old, pre-fix `785c56e`/`d0b2748`
branches — still left as unforced history, untouched again this session.
