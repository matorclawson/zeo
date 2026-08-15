---
sow: quackverse-repo-hygiene
project: quackverse
rev: 51
n: 52
schema_rev: 17
created: 2026-08-15
updated: 2026-08-15
supersedes: 51
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: quackverse
work_worktree: /Users/rodbot/code/zeroemployeeorg/quackverse
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: 43d383f2
done_when: |
  # RECON+CHARTER rev: no work_repo edit lands here. done_when is this filing's own
  # self-consistency, not a code predicate.
  test -f /Users/rodbot/code/zeroemployeeorg/org/projects/quackverse/sow/repo-hygiene/quackverse-repo-hygiene-SOW-52-claude-agents-doctrine-drift-recon.md && \
  grep -c "sow-lint" /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/agents/zeo-stream.md \
    /Users/rodbot/code/zeroemployeeorg/quackverse/.claude/agents/zeo-master.md \
    /Users/rodbot/code/zeroemployeeorg/quackverse/.agents/profiles/zeo-stream.md \
    /Users/rodbot/code/zeroemployeeorg/quackverse/.agents/profiles/zeo-master.md 2>&1 | grep -c ":1$" | grep -q "^4$" && \
  echo "DONE_WHEN: PASS (all 4 sow-lint hits this rev found are still present, unfixed --
    confirms this rev did recon only, no drift-by-silent-edit)"
restaufwand: |
  - EVERYTHING in this SOW's "Proposed replacements" section is UNEXECUTED. This rev
    changed no file in quackverse. A follow-on stream must be spawned to apply the
    four sow-lint->zeo edits and resolve the .agents/config.json question below.
  - The .claude/worktrees/*/. agents and .claude/worktrees/*/.claude/agents copies
    (repo-hygiene-prompt-registry, -test-tools-fix, -ann-plan, -security-lint, and
    others measured but not individually listed) carry the IDENTICAL sow-lint and
    Gemini-3.6-Flash drift by inheritance -- same root cause, not independently
    verified content-by-content here per the spawn brief's explicit instruction not
    to touch or dwell on worktrees. A follow-on fix stream should confirm whether
    fixing the two root files is sufficient (worktrees are throwaway branches cut
    from main, so a fresh worktree cut AFTER the fix lands would inherit the
    corrected text automatically) or whether any LIVE worktree needs its own edit
    before it's merged/discarded.
  - docs/releasing.md inside the zero-employee tool's OWN repo
    (/Users/rodbot/code/zeroemployeeorg/zero-employee/docs/releasing.md:59,74) still
    references `sow-lint --help` in its release checklist prose. Out of scope for a
    quackverse-facing fix stream (different repo, different owner), named here only
    for completeness since it corroborates the drift is real and not fully scrubbed
    even at the source.
  - Did not verify whether any OTHER quackverse-adjacent repo (sa-site, brand,
    ducktyper, ducktyper-props, ducktyper-animated-variants, sovereign-agent) carries
    the same .claude/agents mirroring and the same sow-lint/model drift -- spawn
    brief scoped this recon to quackverse only. Worth a Master decision on whether
    the eventual fix (and this recon) should widen to the whole fleet, since
    WORK-REPO.md's own git log documents the mirroring as a repo-wide convention
    ("every repo carries .claude/agents"), not a quackverse-specific one.
ledger:
  - claim: sow-lint-is-a-real-runnable-binary-not-a-typo-and-zeo-is-the-current-name
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "which zeo sow-lint; zeo help --all; cat pyproject.toml in both
      /Users/rodbot/code/zeroemployeeorg/sow-lint and
      /Users/rodbot/code/zeroemployeeorg/zero-employee"
    check: "`which sow-lint` -> not found. `which zeo` -> /Users/rodbot/.local/bin/zeo,
      a uv-tool shim whose uv-receipt.toml (~/.local/share/uv/tools/zero-employee/
      uv-receipt.toml) points to an EDITABLE install of
      /Users/rodbot/code/zeroemployeeorg/zero-employee (module zero_employee, NOT
      sow_lint). That repo's pyproject.toml (name='zero-employee', version 0.1.7,
      2026-08-10 per CHANGELOG.md) registers exactly ONE console script:
      `zeo = \"zero_employee.cli:main\"` -- no sow-lint entry point exists in the
      currently-installed package. A SEPARATE, older sibling repo,
      /Users/rodbot/code/zeroemployeeorg/sow-lint (module sow_lint, remote
      sovereignagents/sow-lint), is a distinct, earlier-generation codebase whose OWN
      pyproject.toml registers BOTH `zeo` and `sow-lint` as scripts pointing at
      sow_lint.cli:main, with an explicit code comment: '# sow-lint is RETAINED,
      never deprecated. 227 IMMUTABLE references name it - 64 in landed rulings, 163
      in filed SOWs... RULING-093 legacy_name reasoning, applied to a command.' That
      comment is true of the SOW-LINT REPO's own doctrine but describes a decision
      that predates the zero-employee repo -- zero-employee's CHANGELOG documents a
      full CLI rewrite (v0.1.5 through v0.1.7: 'Orientation OS', 'Subcommand
      Aliases: canonical CLI verbs alongside legacy flag forms') and its
      pyproject.toml, the one actually installed and running, dropped the sow-lint
      script entry entirely. zero-employee's own README states: 'use the zeo CLI
      (the zeo command is retained as a permanent alias)' -- 'alias' language
      migrated from sow-lint to zeo, not the reverse. CONCLUSION: sow-lint was the
      original name; zeo is the current, sole-installed name; the doctrine text's
      `sow-lint --triage`/`sow-lint --locate` invocations are STALE, not a typo for
      something else and not still independently valid."
  - claim: four-sow-lint-hits-in-quackverse-doctrine-all-mechanically-fixable
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "grep -rn sow-lint /Users/rodbot/code/zeroemployeeorg/quackverse -i
      (excluding .claude/worktrees/ and binary git-internal files)"
    check: "Exactly 4 hits, in 2 files mirrored twice each (byte-identical content,
      confirmed via diff, zero drift between the .claude/agents/ and
      .agents/profiles/ copies):
      quackverse/.claude/agents/zeo-stream.md:8 and
      quackverse/.agents/profiles/zeo-stream.md:8 --
      'FIRST ACT, ALWAYS: `sow-lint --locate <your-stream>` then `sow-lint --inbox
      <your-stream>`.'
      quackverse/.claude/agents/zeo-master.md:8 and
      quackverse/.agents/profiles/zeo-master.md:8 --
      'FIRST ACT: `sow-lint --triage .` then read the open questions oldest-first,
      TO EOF.'
      zeo-sparring.md (both copies) has NO first-act tool invocation line at all --
      not drifted, genuinely tool-free by design. quackverse/.claude/settings.json
      has zero sow-lint references (its only content is Claude Code's own
      {model, alwaysThinkingEnabled} schema, unrelated). Both `--locate` and
      `--triage` ARE real, current zeo verbs (confirmed by zeo help --all output and
      by successfully running `zeo --locate quackverse-repo-hygiene .` and
      `zeo --inbox repo-hygiene` live this session) -- the fix is a straight binary
      -name substitution, sow-lint -> zeo, with NO subcommand-shape change needed.
      One live corroboration this rev also produced: `zeo --triage`'s canonical
      subcommand form is `zeo triage` per `zeo help --all`; both forms work
      (legacy flags are explicitly retained), so either `zeo --triage .` or
      `zeo triage` would be a faithful replacement -- recommending the flag form
      (`zeo --triage .` / `zeo --locate <stream>` / `zeo --inbox <stream>`) since it
      changes the fewest characters and matches the exact shape every other
      doctrine file in this same corpus already uses (roles/BOOT-MASTER.md,
      roles/BOOT-LITTLE-CLAUDE.md were not re-read this rev but are the likely next
      site to check -- named in restaufwand's fleet-width question)."
  - claim: locate-flag-itself-works-but-wants-the-QUALIFIED-stream-id-not-the-bare-one
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "zeo --locate repo-hygiene . vs zeo --locate quackverse-repo-hygiene ."
    check: "`zeo --locate repo-hygiene .` (the bare id the doctrine line's own
      <your-stream> placeholder would literally produce for this stream, and what
      this rev's own spawn message specified) returns 'NO CHAIN DIR named
      repo-hygiene' -- exit 1 -- even though the chain dir
      projects/quackverse/sow/repo-hygiene/ demonstrably holds 50 files. Root cause:
      this chain's SOWs declare `sow: quackverse-repo-hygiene` in frontmatter, and
      zero_employee's locate_stream() keys on the DECLARED sow: id, not the
      directory name, once a declaration exists (documented in the tool's own test
      suite, sow-lint repo tests/test_locate_declared.py, GM-DS6-214: 'a stream is
      what it DECLARES, not where it sits'). `zeo --locate quackverse-repo-hygiene .`
      returns the correct, full record (n:52/supersedes:51 at time of this write).
      This is a SEPARATE, smaller drift from the binary-name issue: even after
      sow-lint->zeo, the doctrine boot line's <your-stream> placeholder invites a
      new stream to pass the bare directory-shaped id (exactly what SOW-35's session
      is referenced elsewhere in this chain as having hit as a --locate defect, and
      what this rev's own spawn message did). Whether to word the boot line as
      'your DECLARED sow: id (check the chain dir's most recent file's frontmatter
      if unsure), not the bare directory name' is a wording judgment call, not
      purely mechanical -- named as part of this rev's RULING-REQUESTED status."
  - claim: agents-config-json-model-and-seat-values-are-orphaned-and-wrong-genuine-judgment-call
    state: FINDING
    commit: DERIVE-AT-COMMIT
    gate: "cat quackverse/.agents/config.json; grep -rl '.agents/config.json'
      quackverse (excluding .git internals); git log -p --follow -- .agents/config.json"
    check: "quackverse/.agents/config.json (introduced TODAY, commit 9e6484f9
      'adding changes', 2026-08-15 -- not part of the deliberate WORK-REPO.md
      seat-mirroring commits bb311152/1990de25) reads:
      {\"seat\": \"SUBAGENT\", \"default_model\": \"Gemini 3.6 Flash\", \"effort\":
      \"medium\"}. Every actual seat-vocabulary source in this repo disagrees on
      both axes: the six real agent definitions (.claude/agents/{zeo-master,
      zeo-sparring,zeo-stream}.md and their byte-identical .agents/profiles/ mirrors)
      use frontmatter `model: opus` (Master, Sparring) / `model: sonnet` (Stream) --
      Claude Code's own model tags, never a Gemini string -- and self-identify by
      seat name MASTER / SPARRING / STREAM (a little-Claude), never 'SUBAGENT'.
      The string 'Gemini' does not appear ANYWHERE ELSE in the entire quackverse
      tree (grep -rli gemini, one hit total: this file). grep for any reader of
      .agents/config.json across the whole repo (excluding .git/worktrees/*/index
      binary internals, which are git plumbing, not content) returns ZERO matches --
      nothing in quackverse consumes this file. GENUINE JUDGMENT CALL, not
      mechanical: (a) should the file be corrected in place to match the doctrine's
      real values (plausibly {\"seat\": \"STREAM\", \"default_model\": \"sonnet\",
      \"effort\": \"medium\"} as a STREAM-seat default, mirroring
      .claude/settings.json's own {\"model\": \"sonnet\"}), or (b) should it be
      deleted outright as a stray, un-wired file that adds a second, disagreeing
      source of truth for values .claude/agents/*.md and .claude/settings.json
      already own? This rev does not have grounds to pick between 'fix the values'
      and 'delete the file' -- both make the repo internally consistent, and nothing
      in WORK-REPO.md or any other doctrine file names .agents/config.json as a
      required artifact. Recommend (b) unless a follow-on stream finds a real
      consumer (e.g. a non-Claude-Code agent harness that reads this specific path
      by convention) that (a) would then need to serve correctly instead."
resolved_by: "ruling: 227"
---

# SOW — Repo Hygiene — Rev 51 (n:52) — RULING-REQUESTED: `.claude`/`.agents` doctrine in quackverse names a dead binary (`sow-lint`) and carries an orphaned, wrong-valued `.agents/config.json`; recon complete, charter for a follow-on fix stream

**Created:** 2026-08-15 — **Last-updated:** 2026-08-15 — **Status:** RULING-REQUESTED — **Lifecycle:** ESCALATION — **Supersedes:** Rev 50 (n:51, `quackverse-repo-hygiene-SOW-51-test-collection-unblocked-merged.md`)

> Spawned by Master on a recon-only charter: the operator noticed quackverse's
> `.claude`/`.agents` doctrine looks stale enough to confuse a fresh session. Two
> symptoms were named going in (a `sow-lint` binary that doesn't exist on PATH, and a
> `.agents/config.json` claiming `"default_model": "Gemini 3.6 Flash"`); this rev
> chased both to ground truth, found the exact site list, and is filing the charter
> for a follow-on fix stream rather than editing anything itself (recon-only scope,
> honored — zero files changed in `work_repo` this rev).

## A. `sow-lint` vs `zeo`: not a typo, a real rename, evidence in two sibling repos

`which sow-lint` finds nothing; `which zeo` resolves to a `uv tool` shim whose
receipt (`~/.local/share/uv/tools/zero-employee/uv-receipt.toml`) points at an
**editable install of `/Users/rodbot/code/zeroemployeeorg/zero-employee`** — a
distinct, actively-developed sibling repo (module `zero_employee`, PyPI package
`zero-employee`, currently v0.1.7 per its `CHANGELOG.md`, dated 2026-08-10). Its
`pyproject.toml` registers **exactly one** console script: `zeo =
"zero_employee.cli:main"`. No `sow-lint` entry point exists in the package that is
actually installed and running.

A **second, older** sibling repo, `/Users/rodbot/code/zeroemployeeorg/sow-lint`
(module `sow_lint`, remote `sovereignagents/sow-lint`), is where the `sow-lint`
name lives as real, tested code — its own `pyproject.toml` registers both `zeo`
and `sow-lint` as scripts, with a comment insisting `sow-lint` is "RETAINED, never
deprecated... 227 IMMUTABLE references." That comment is true of *that* repo's own
doctrine, but describes a decision `zero-employee` inherited and then diverged
from: `zero-employee`'s own README says plainly *"use the `zeo` CLI (the `zeo`
command is retained as a permanent alias)"* — the alias language moved from
`sow-lint` to `zeo`, not the other way. `zero-employee`'s CHANGELOG documents a
real CLI rewrite across v0.1.5–v0.1.7 (SOW authoring ergonomics, intake capture, an
"Orientation OS," canonical subcommand verbs). The currently-running tool simply
does not ship the old name as a binary anymore, even though its own maintainers'
`docs/releasing.md` (inside the `zero-employee` repo itself, lines 59/74) still
says `sow-lint --help` in release-checklist prose — stale prose, not a counter-
example; still evidence the drift is real and not even fully scrubbed at the
source.

**Conclusion, with evidence, not assumption:** `sow-lint` was the original name.
`zeo` is the current, sole-installed name. Doctrine text in quackverse that says
`sow-lint --triage`/`sow-lint --locate` is stale.

## B. The four sites, file:line, mechanical fix

```
quackverse/.claude/agents/zeo-stream.md:8
quackverse/.agents/profiles/zeo-stream.md:8
  FIRST ACT, ALWAYS: `sow-lint --locate <your-stream>` then `sow-lint --inbox <your-stream>`.
  -> FIRST ACT, ALWAYS: `zeo --locate <your-stream>` then `zeo --inbox <your-stream>`.

quackverse/.claude/agents/zeo-master.md:8
quackverse/.agents/profiles/zeo-master.md:8
  FIRST ACT: `sow-lint --triage .` then read the open questions oldest-first, TO EOF.
  -> FIRST ACT: `zeo --triage .` then read the open questions oldest-first, TO EOF.
```

The two mirrored pairs (`.claude/agents/` vs `.agents/profiles/`) are byte-identical
today (`diff` returns nothing) — the drift is uniform, not a case of one copy
already fixed and the other lagging. `zeo-sparring.md` (both copies) has no
first-act tool line at all; not drifted, genuinely tool-free by design.
`quackverse/.claude/settings.json` has zero `sow-lint` references — its only
content is Claude Code's own `{model, alwaysThinkingEnabled}` schema, an unrelated
namespace. Both `--locate` and `--triage` are real, live `zeo` verbs — confirmed
this session by actually running `zeo --locate quackverse-repo-hygiene .` and `zeo
--inbox repo-hygiene` successfully. **The fix is a pure binary-name substitution,
`sow-lint` → `zeo`, no subcommand-shape change required.**

## C. A second, smaller drift found riding along: the bare-vs-declared stream id

`zeo --locate repo-hygiene .` — exactly what a fresh stream would run if it took
the doctrine line's `<your-stream>` placeholder literally against a stream whose
directory is `sow/repo-hygiene/` — returns `NO CHAIN DIR named 'repo-hygiene'`,
**even though the chain holds 50 files.** Root cause, confirmed against the tool's
own test suite (`sow-lint` repo's `tests/test_locate_declared.py`, citing
`GM-DS6-214`, "a stream is what it DECLARES, not where it sits"): every SOW in this
chain declares `sow: quackverse-repo-hygiene` in frontmatter, and `locate_stream()`
keys on that declared id once one exists, not the directory name. `zeo --locate
quackverse-repo-hygiene .` returns the full, correct record. This is not the same
bug as A/B — it survives the `sow-lint`→`zeo` rename intact — but it's the same
"a fresh stream can't trust the doctrine text's literal example" failure mode, and
it's the specific defect prior sessions in this same chain (SOW-37's chain-position
note references a `--locate` defect hit by "SOW-35's session") have already been
bitten by.

## D. `.agents/config.json`: orphaned, wrong-valued, genuine judgment call

`quackverse/.agents/config.json` — introduced **today**, commit `9e6484f9 "adding
changes"`, not part of the deliberate seat-mirroring commits (`bb311152`,
`1990de25`) that document why `.claude/agents/` ships in every repo — reads:

```json
{
  "seat": "SUBAGENT",
  "default_model": "Gemini 3.6 Flash",
  "effort": "medium"
}
```

Every real seat-vocabulary source in this repo disagrees on both fields. The six
actual agent definitions (`.claude/agents/{zeo-master,zeo-sparring,zeo-stream}.md`
and their byte-identical `.agents/profiles/` mirrors) use `model: opus` (Master,
Sparring) / `model: sonnet` (Stream) — Claude Code's own model tags, never a Gemini
string — and self-identify as `MASTER (CTO)`, `SPARRING (strategy review)`, and `A
STREAM Claude` / "a little-Claude," never `"SUBAGENT"`. The string `"Gemini"`
appears **nowhere else** in the entire quackverse tree (`grep -rli gemini` — one
hit total, this file). And nothing reads `.agents/config.json` at all — a
repo-wide grep for any reference to that path (excluding `.git/worktrees/*/index`,
which is git plumbing, not content) is empty.

This is where I'm asking for a ruling rather than proposing a mechanical fix: the
file is internally wrong AND has no confirmed consumer, so there are two equally
defensible dispositions —

1. **Fix the values in place** to something that matches doctrine, e.g. `{"seat":
   "STREAM", "default_model": "sonnet", "effort": "medium"}`, treating the file as
   a STREAM-seat default mirroring `.claude/settings.json`'s own `{"model":
   "sonnet"}`; or
2. **Delete it outright** as a stray, un-wired file that only adds a second,
   disagreeing source of truth for values `.claude/agents/*.md` and
   `.claude/settings.json` already own.

Nothing in `WORK-REPO.md` or any other doctrine file I read names
`.agents/config.json` as a required artifact. My recommendation, absent evidence of
a real consumer, is **(2) delete** — but I don't have grounds to rule that out on
my own authority, since a non-Claude-Code agent harness reading this exact path by
convention would flip the answer to (1). Flagging as the RULING-REQUESTED core of
this filing.

## E. What is charterable as mechanical vs what needs a ruling

- **Sections B and C** (the four `sow-lint`→`zeo` sites, and the bare-vs-declared
  `<your-stream>` wording) are mechanical, evidence-complete, and ready to build
  without further judgment — a follow-on stream can apply them directly. Section
  C's exact wording is a minor style choice (how to phrase "use your declared `sow:`
  id, not the directory name" concisely inside an already-terse boot line) but not a
  scope fork.
- **Section D** (`.agents/config.json`) needs a ruling on disposition-1-vs-2 before
  a follow-on stream touches it, per the reasoning above.
- **Restaufwand's fleet-width question** (does this same drift exist in
  quackverse's sibling repos — sa-site, brand, ducktyper, ducktyper-props,
  ducktyper-animated-variants, sovereign-agent — since `WORK-REPO.md`'s own commit
  log documents `.claude/agents` mirroring as a repo-wide convention, not
  quackverse-specific) is also named for Master, not resolved here — this recon's
  spawn brief scoped it to quackverse only.

## Self-lint

`sow-lint` not on `PATH` this session (consistent with every prior rev in this
chain's own finding, and now root-caused rather than merely repeated). `zeo` is on
`PATH` and used throughout this recon: `zeo --locate quackverse-repo-hygiene
/Users/rodbot/code/zeroemployeeorg/org` re-run immediately before writing this
file's frontmatter (not trusting a pre-fetched `n:`, per SOW-37's own s0 lesson) —
returned `n:52, supersedes:51` against `origin/main @a8e1cf4`, matching what is
written above. No file in `work_repo` (`quackverse`) was edited, added, or staged
this rev — confirmed via `git status --short` in that tree showing no changes
attributable to this session before filing.

## Channel audit

Every finding (the two-repo rename evidence, the four file:line sites, the
bare-vs-declared `--locate` defect, and the `.agents/config.json` orphan-and-wrong-
values finding with its two-way disposition fork) is filed here. Nothing stranded
in chat. Reporting back to Master: this SOW's path, its `RULING-REQUESTED` status,
and a top-3 summary, per the spawning message's explicit ask.

— repo-hygiene Claude, 2026-08-15
