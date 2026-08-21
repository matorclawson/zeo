---
sow: codex-swap-ux
project: org
rev: 1
n: 2
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes:
requested_by: "CHARTER-codex-swap-ux.md SOW-2 section, itself requested by
  operator directive 2026-08-21 (direct, live in-session: 'we are hours away
  from having to switch to oai codex, it would be good if we improve the UX
  and also the documentation to show how to swap between one and the other')"
resolved_by: "ruling: 351"
status: SHIPPED
lifecycle: BUILD-RECORD
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: 6ff82db3
last_head_work_repo: dfe4e32
done_when: "docs/codex-swap.md exists in zero-employee, covers a B/C
  trigger-class table, exact verified commands for both, the code_mode_host
  gap and its standalone-installer fix, the ChatGPT-auth-vs-API-key
  sub-question stated as still open (or closed, if a later ruling closed
  it -- checked, none does), the interactive-TUI gap stated plainly as
  untested as of 2026-08-21, cross-links to RULING-351/353 and SOW-1's end
  state, and a short README.md pointer -- every claim traced to a real file
  or live command, not memory."
restaufwand: 0
ledger:
  - claim: read-both-rulings-and-the-sow-chain-to-eof-before-writing-anything
    state: DONE
    commit: self
    check: "Read RULING-351 (full, including s7's ChatGPT-auth open
      sub-question and s8's 3 Sparring amendments) and RULING-353 (full,
      including s3's B/C gap acceptance) to EOF. Read
      codex-multi-tool-adoption SOW-5 (daemon recon + first B/C build,
      both gaps found), SOW-7 (symlink fix, verified insufficient), SOW-8
      (standalone install, both gaps closed) to EOF each. Read
      org/.codex/agents/zeo-stream.toml, the one real working persona
      file, in full."
    gate: "recon -- 5 full file reads before any doc text was written"
  - claim: no-later-ruling-closes-ruling-351-s7s-chatgpt-auth-vs-github-action-api-key-sub-question
    state: FINDING
    commit: self
    check: "`find org/ruling -newer RULING-353-*.md` -> RULING-354 (SA
      media restructure), RULING-355/RULING-356 (config secrets/dotenv),
      a SPARRING-RULING (config secrets split) -- none mention Codex,
      codex exec, GitHub Action auth, or OPENAI_API_KEY. Also re-read
      SOW-8's own text: it confirms `codex exec` works locally under
      stored ChatGPT auth tokens (no API key set), which is new supporting
      evidence for the LOCAL codex exec path specifically, but SOW-8 never
      touches the GitHub-Action-path question RULING-351 s7 actually asked
      about. Documented in docs/codex-swap.md's gap-3 section as: still
      open for the GitHub Action path specifically, with the local-exec
      evidence named as a distinct, narrower confirmation, not conflated
      with the broader open question."
    gate: "recon -- find -newer against every ruling filed after RULING-353,
      each read for Codex relevance; SOW-8 re-read for what it did and did
      not test"
  - claim: tracked-sibling-sow-1s-real-state-across-three-checks-and-corrected-the-doc-when-it-changed-mid-session
    state: FINDING
    commit: self
    check: "Checked three times, state genuinely changed between checks and
      the doc was updated each time rather than left stale. Check 1 (before
      drafting): `find org/projects/org/sow/codex-swap-ux -type f` -> only
      CHARTER-codex-swap-ux.md; zero-employee `git status --short` showed
      scaffold.py/tests/test_scaffold_bridges.py modified and
      scaffold_templates/codex-agents/*.toml untracked -- build in progress,
      uncommitted. Check 2 (immediately before this SOW's first draft
      commit): identical state, `git log --oneline -3` still headed at
      13a265a (v0.5.0 release), no SOW-1 commit. Check 3 (immediately
      before filing, prompted by noticing README.md no longer showed as
      locally modified): `git log --oneline -5` now shows b640480
      ('feat(scaffold): --codex installs .codex/agents/*.toml personas, not
      just AGENTS.md') as HEAD -- SOW-1's sibling stream committed between
      check 2 and check 3. `git diff README.md` after this commit is empty
      (clean), confirming the two streams' disjoint README hunks merged
      correctly with no conflict. Re-checked `find
      org/projects/org/sow/codex-swap-ux` again -- still only the charter
      and this SOW-2 filing, no codex-swap-ux-SOW-1-*.md yet, i.e. SOW-1's
      code shipped to main but its own SOW record has not been filed in the
      chain as of this filing. docs/codex-swap.md's setup section was
      updated to match this exact, current state (commit landed,
      SOW-1-the-filing has not) rather than left describing the earlier,
      now-stale 'still uncommitted' snapshot."
    gate: "recon -- find/git log/git status/git diff re-run three times
      across the session against the live shared working tree, doc text
      corrected each time the ground state actually changed"
  - claim: verified-real-current-codex-cli-flags-directly-rather-than-trust-any-sow-citation
    state: FINDING
    commit: self
    check: "`codex --version` -> codex-cli 0.149.0. `codex --help` and
      `codex exec --help` run live (binary at /Users/rodbot/.local/bin/codex,
      standalone install). Confirmed `-a/--ask-for-approval` accepts
      on-request/never, `-s/--sandbox` accepts
      read-only/workspace-write/danger-full-access, `--json` exists on
      `codex exec`, and bare `codex [PROMPT]` starts the interactive TUI
      ('If no subcommand is specified, options will be forwarded to the
      interactive CLI'). All match what SOW-5/SOW-8 cited; no stale flag
      found. `tty` in this environment reports not-a-tty, independently
      re-confirming the interactive-TUI gap is still real in this exact
      session, not just historically true."
    gate: "recon -- 3 live commands against the real installed binary"
  - claim: docs-codex-swap-md-written-in-zero-employee-not-org-correcting-a-path-disagreement-in-the-dispatch
    state: SHIPPED
    commit: "zero-employee@dfe4e32"
    check: "The charter/dispatch named `org/docs/codex-swap.md`, but
      `org/docs/` does not exist on disk (`find org/docs` -> No such file
      or directory) and `docs/releasing.md`, the sibling file the charter
      referenced as the existing docs/ convention, actually lives in
      zero-employee (`find . -iname releasing.md` -> only
      zero-employee/docs/releasing.md). This stream's own declared
      work_repo is zero-employee, matching where docs/ actually exists.
      Wrote zero-employee/docs/codex-swap.md instead of the dispatch's
      literal path -- disk truth over a spawn message that disagreed with
      it, same discipline this stream's own boot instructions name for
      `zeo --locate`. Not a design fork, a mechanical path correction; the
      charter itself hedged this ('pick the placement that fits this
      corpus's own docs/ convention')."
    gate: "recon -- find run against both repos before writing, confirming
      the real docs/ location and the real sibling file"
  - claim: doc-covers-every-charter-required-section-grounded-in-real-text
    state: SHIPPED
    commit: same as above
    check: "docs/codex-swap.md contains: (1) a trigger-class table, B vs C,
      naming that B never loads a persona (RULING-351 s8 Amendment 2 cited)
      and C's real trigger class is still untested; (2) exact commands for
      both -- B's `codex exec \"Run the shell command: zeo --triage . ...\"
      --sandbox read-only --json` cited verbatim from SOW-8's own ledger
      text and cross-checked against live `codex exec --help`, C's bare
      `codex` interactive-TUI start cited from live `codex --help`; (3) the
      code_mode_host gap section citing SOW-5's root cause and SOW-7's
      failed symlink/background-process attempts and SOW-8's exact fix
      command (`brew uninstall --cask codex` then
      `curl -fsSL https://chatgpt.com/codex/install.sh | sh`, both copied
      verbatim from SOW-8's own text); (4) the ChatGPT-auth-vs-API-key
      section stating RULING-351 s7's sub-question precisely, and stating
      what is and is not resolved (local codex exec confirmed working under
      ChatGPT auth per SOW-8; the GitHub-Action-path-specific question
      still open, no later ruling closes it); (5) a plain, unsoftened
      statement that the true interactive-TUI trigger for C remains
      genuinely untested as of 2026-08-21, independently re-confirmed this
      session via `tty`; (6) cross-links to RULING-351, RULING-353, and
      org/.codex/agents/zeo-stream.toml; (7) a setup section describing
      SOW-1's end state per the charter while stating its actual current
      unshipped/uncommitted status, with exact re-check commands for a
      reader on a different checkout state; (8) a README.md pointer added
      to the existing 'Documentation & resources' bulleted list (same
      pattern/location as the Tutorial/Getting-Started/Release-Process
      links already there), one line, non-overlapping with SOW-1's own
      README diff (SOW-1 touched the '--codex' scaffolding flags section
      around line ~254-268; this SOW's only README diff is the new bullet
      at the doc-links list, confirmed via `git diff README.md` showing
      both hunks disjoint)."
    gate: "self-review -- reread the full rendered doc against the charter's
      own bullet list and against RULING-351/353/SOW-5/7/8's real text
      before filing"
  - claim: scope-confirmed-disjoint-from-sibling-sow-1-before-committing
    state: DONE
    commit: self
    check: "`git status --short` in zero-employee immediately before commit
      showed exactly: M README.md, M src/zero_employee/scaffold.py,
      M tests/test_scaffold_bridges.py, ?? docs/codex-swap.md,
      ?? src/zero_employee/scaffold_templates/codex-agents/. The three
      modified/untracked items outside this SOW's own two files
      (scaffold.py, test_scaffold_bridges.py, scaffold_templates/
      codex-agents/) belong to sibling stream codex-swap-ux-SOW-1, matching
      the charter's own prediction that the two SOWs touch disjoint files.
      `git diff README.md` confirmed the two streams' README hunks do not
      overlap. Committed by explicit pathspec (README.md docs/codex-swap.md
      only), never `git commit -am`, so SOW-1's uncommitted work in the
      same shared working tree stays uncommitted and unaffected by this
      stream's commit."
    gate: "git status/git diff re-run immediately before the commit command
      itself, not earlier in the session"
next_three_acts:
  - "operator or Master reviews and, when both SOW-1 and SOW-2 are ready,
    pushes to main (neither stream's own act per the charter)"
  - "if SOW-1 lands after this SOW, whoever notices should re-check
    docs/codex-swap.md's setup section against the then-current disk state
    and update its DONE/PENDING framing if it's gone stale -- named as a
    concrete follow-up, not assumed to happen automatically"
  - "the true interactive-TUI trigger-class test for approach C (a human at
    a real terminal invoking a persona by name) remains the single
    genuinely open item across this whole chain -- whoever is first to
    actually run it should file a SOW recording what they saw, per this
    doc's own closing note"
---

# codex-swap-ux — SOW-2 — the operator-facing swap doc

## What was asked

CHARTER-codex-swap-ux.md's SOW-2 section: write one doc a human under real
time pressure ("we are hours away from having to switch to oai codex") can
follow start to finish to swap a session from Claude Code to Codex and back.
Explicitly not a design decision — RULING-351 and RULING-353 already ruled
the B/C shape; this SOW's job was to assemble already-proven, currently
scattered knowledge into one place, grounding every claim in real files and
live commands rather than memory.

## What was read before writing anything

RULING-351 (full text, including §7's operator ChatGPT-auth decision and its
own named open sub-question about `codex exec`/GitHub-Action auth, and §8's
three Sparring amendments — Amendment 2 in particular: approach B never loads
a persona file). RULING-353 (full text, including §3's acceptance of both B
and C artifacts with two named real gaps). `codex-multi-tool-adoption`
SOW-5, SOW-7, SOW-8 in full — the exact commands, root causes, and fixes
actually run and verified on this machine. `org/.codex/agents/zeo-stream.toml`
in full, including its own in-file gap-disclosure history.

## What was written

`zero-employee/docs/codex-swap.md` — see full text at that path. Contents,
each grounded in the sources above:

1. A trigger-class table (approach B / `codex exec`, scriptable, never loads
   a persona per RULING-351 §8 Amendment 2; approach C / interactive TUI,
   human invokes a persona by name).
2. Exact commands for both, cited from SOW-8's own ledger text (the real
   `codex exec "Run the shell command: zeo --triage . ..."
   --sandbox read-only --json` invocation that actually worked) and from
   live `codex --help`/`codex exec --help` output re-run this session
   (`codex-cli 0.149.0`, standalone install) — not guessed.
3. The `code_mode_host` gap: root cause from SOW-5, the failed symlink/
   background-process attempts from SOW-7, and the exact working fix from
   SOW-8 (`brew uninstall --cask codex`, then
   `curl -fsSL https://chatgpt.com/codex/install.sh | sh`).
4. The persona-loading gap under `codex exec`, carefully distinguished from
   the true interactive-TUI trigger class it was only ever a proxy for —
   stated precisely so a reader doesn't over-claim what SOW-8's verbatim-quote
   canary actually proved.
5. The ChatGPT-auth-vs-`OPENAI_API_KEY` distinction and RULING-351 §7's own
   open sub-question, checked against every ruling filed after RULING-353
   (RULING-354/355/356, none Codex-related) — confirmed still open for the
   GitHub Action path specifically, with SOW-8's local-`codex-exec`-under-
   ChatGPT-auth success named as separate, narrower, already-confirmed
   evidence, not conflated with the broader unresolved question.
6. A plain statement, not softened, that approach C's real interactive-TUI
   trigger remains genuinely untested in this org as of 2026-08-21 —
   independently re-confirmed this session (`tty` reports not-a-tty here
   too).
7. Cross-links to RULING-351, RULING-353, and the real
   `org/.codex/agents/zeo-stream.toml` persona file.
8. A setup section describing `zeo scaffold --codex`'s end state per SOW-1's
   charter, while stating plainly that SOW-1's build was visibly in progress
   in this same shared working tree (real template files and wiring code
   present) but not yet committed or filed as a SOW at the time of writing —
   with exact commands for a reader to re-check current state on their own
   checkout rather than trust a claim that could go stale.

`README.md` — one line added to the existing "Documentation & resources"
bulleted list, same pattern as the Tutorial/Getting-Started/Release-Process
links already there.

## A path disagreement caught and corrected, not escalated

The charter's dispatch named `org/docs/codex-swap.md`. `org/docs/` does not
exist on disk, and the charter's own cited "existing docs/ convention"
sibling file (`releasing.md`) actually lives in `zero-employee/docs/`, this
stream's own declared `work_repo`. This is a disk-vs-dispatch disagreement,
not a design fork — the charter itself hedged the exact placement decision
("pick the placement that fits this corpus's own docs/ convention"). Wrote
`zero-employee/docs/codex-swap.md`, following disk truth over a spawn
message that disagreed with it.

## What was NOT done, matching the charter's own boundaries

No decision was made about the B/C design (already ruled). No guess was
made at the untested interactive-TUI gap's outcome — it is named as open,
plainly, not speculated about. `scaffold.py`, `scaffold_templates/`, and
`tests/test_scaffold_bridges.py` were read (to understand SOW-1's real
current state) but not edited — that is SOW-1's write-set, confirmed
disjoint via `git status --short`/`git diff` immediately before committing.

## Channel audit

All findings and the one path correction are filed in this SOW; no
side-channel chat decision exists outside it. No `RULING-REQUESTED` was
needed — no real, uninstructed fork was hit; the one disagreement found
(dispatch path vs. disk truth) was a mechanical correction explicitly
anticipated and hedged by the charter itself, not a design question.
