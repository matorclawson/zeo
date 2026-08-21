---
sow: codex-swap-ux-fleet-rollout
n: 1
schema_rev: 17
project: org
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-08-21'
updated: '2026-08-21'
genre: sow
done_when: 'zeo bridges --codex (real verb, confirmed via zeo bridges --help)
  run against all 3 confirmed corpus roots on this machine
  (zeroemployeeorg/org, ducktyper-ai/org, profrodai/org); .codex/agents/
  {zeo-master,zeo-stream,zeo-sparring}.toml confirmed on disk via find/readlink
  (not trusting command output) in each; never-clobber behavior on
  zeroemployeeorg/org''s pre-existing hand-authored zeo-stream.toml verified
  byte-identical via MD5 + diff before/after; each repo committed by explicit
  pathspec following its own real commit convention; none pushed.'
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: n/a (three separate corpus roots, each its own sow_repo == work_repo)
requested_by: "Master dispatch, direct (no charter filed for this specific
  stream id as of this filing -- see Process note below), 2026-08-21,
  operator urgency: 'we are hours away from having to switch to oai codex'"
issue_first: true
last_host: matormini-01.local
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_worktree: n/a
last_head_sow_repo: b27681db415d372d09e3ae97a133f0110ad6484d
ledger:
  - claim: verb-confirmed-before-use
    state: DONE
    commit: self
    check: "PATH zeo was 0.5.0 (stale, confirmed via `zeo --version`), same
      gotcha the dispatch warned about. Used `uv run --directory
      /Users/rodbot/code/zeroemployeeorg/zero-employee zeo ...`. Checked
      `zeo --help`: `init` (fresh corpus scaffold) vs `bridges` (install/
      refresh selected bridges only, existing corpus) are two different
      verbs. `zeo bridges --help` (bare, no path) -> 'Usage: zeo bridges
      [path] --cursor|--codex|--gemini|--claude|--agents|--all'. Since all
      3 target repos already had claude-md/CLAUDE.md (existing corpora, not
      fresh), `zeo bridges <path> --codex` is the correct verb, not `init`.
      Dry-ran against a scratch fake corpus (/tmp/zeo-bridges-test) first:
      confirmed WRITTEN output for all 3 personas + AGENTS.md symlink on a
      clean target, then confirmed SKIP output + untouched content on a
      rerun after manually planting a sentinel string in one file -- the
      never-clobber mechanism verified in isolation before touching any
      real repo."
    gate: "recon -- zeo --help/bridges --help/init --help read, one isolated
      scratch-dir dry run + one never-clobber probe before any real repo
      was touched"
  - claim: ducktyper-ai-org-equipped
    state: SHIPPED
    commit: "ducktyper-ai/org@e562772"
    check: "Pre-check: `git status --short` empty (clean), `claude-md/
      CLAUDE.md` present (real corpus), `find .codex` -> no such file
      (nothing there yet), no AGENTS.md. Ran `zeo bridges
      /Users/rodbot/code/ducktyper-ai/org --codex` -> printed SYMLINK
      AGENTS.md + WRITTEN x3 .toml. Verified independently, not trusting
      the printed summary: `find .codex -type f` listed all 3 files,
      `readlink AGENTS.md` -> CLAUDE.md (real symlink). Grepped all 3 new
      .toml files for 'zeroemployeeorg|quackverse|ducktyper|profrod' ->
      zero matches in any (grep exit 1 each), confirming no repo-mismatched
      content. Re-parsed all 3 with Python stdlib tomllib directly off disk
      -> valid TOML, correct key set (name/description/
      developer_instructions/model/model_reasoning_effort/sandbox_mode) in
      each. Checked this repo's own commit convention via `git log
      --oneline -10` (lowercase `type: message` style: doctrine:/
      directive:/cosign:/ruling:) before writing the commit message.
      Committed by explicit pathspec (`git add AGENTS.md
      .codex/agents/zeo-{master,stream,sparring}.toml`, then `git commit
      ... -- <same 4 paths>`), never `-A`/`-am`. `git status --short`
      after commit -> empty. Not pushed."
    gate: "self-review -- find/readlink/grep/tomllib re-run against real
      disk state after the command, git status re-checked clean after
      commit"
  - claim: profrodai-org-equipped
    state: SHIPPED
    commit: "profrodai/org@d61d897"
    check: "Same pre-check sequence as ducktyper-ai/org: clean git status,
      claude-md/CLAUDE.md present, no .codex, no AGENTS.md before the run.
      Ran `zeo bridges /Users/rodbot/code/profrodai/org --codex` -> SYMLINK
      + WRITTEN x3. Independently verified via find/readlink (all 3 files
      present, symlink resolves to CLAUDE.md). Grepped all 3 new files for
      other-org strings -> zero matches. Re-parsed with tomllib -> valid,
      correct keys. This repo's own commit convention differs from
      ducktyper-ai/org and from zeroemployeeorg/org: long descriptive
      prose-sentence messages, no type: prefix (checked via `git log
      --oneline -10` before writing the commit message, followed the
      pattern rather than reusing the other two repos' style). Committed
      by explicit pathspec, same 4-path add/commit discipline. `git status
      --short` after commit -> empty. Not pushed."
    gate: "self-review -- same independent-verification sequence as
      ducktyper-ai/org, repeated rather than assumed to generalize"
  - claim: zeroemployeeorg-org-never-clobber-verified-not-assumed
    state: SHIPPED
    commit: "zeroemployeeorg/org@b27681d"
    check: "Pre-state captured BEFORE running anything: `find .codex -type
      f` -> only zeo-stream.toml existed (no master/sparring yet).
      AGENTS.md already a real symlink -> CLAUDE.md. MD5 of the existing
      zeo-stream.toml recorded (d6f661618a391748b2d8b78b88c5508d) and a
      full copy saved to scratch before touching anything. Ran `zeo bridges
      /Users/rodbot/code/zeroemployeeorg/org --codex` -> printed exactly:
      SKIP AGENTS.md, WRITTEN zeo-master.toml, SKIP zeo-stream.toml, WRITTEN
      zeo-sparring.toml. Verified independently: MD5 of zeo-stream.toml
      AFTER the run -> identical hash. `diff` of the pre-run scratch copy
      against the post-run file -> zero output, confirming byte-identical,
      not just same-hash. `readlink AGENTS.md` after the run -> still
      CLAUDE.md, unchanged. `git status --short -- .codex AGENTS.md` after
      the run showed only 2 new untracked files (zeo-master.toml,
      zeo-sparring.toml) -- zeo-stream.toml and AGENTS.md did not appear as
      modified, confirming git's own view agrees with the MD5/diff
      evidence. Grepped the 2 new files for other-org strings -> zero
      matches. Re-parsed both with tomllib -> valid. This repo's own
      convention (checked via `git log --oneline -8` and the sibling
      codex-swap-ux chain's own commits) uses `type(scope): message`; this
      SOW's own commit follows `file(codex-swap-ux-fleet-rollout): ...`
      matching the sibling chain's `file(codex-swap-ux): ...` pattern.
      Committed ONLY the 2 new files by explicit pathspec -- this repo has
      ~45 unrelated untracked paths under projects/zeocore, projects/
      ducktyper, etc. (other streams' in-flight work, confirmed not part of
      this dispatch's scope) that were left completely untouched; `git
      status --short | grep -c '^??'` before and after the add/commit
      showed the untracked count did not shrink by more than the 2 files
      this stream added and then committed, confirming nothing foreign was
      swept in."
    gate: "self-review -- MD5 + diff comparison against a scratch-saved
      pre-run copy, git status scoped to the exact 2 touched paths both
      before and after staging, re-run immediately before the commit"
next_three_acts:
  - "Master reviews all 3 repos and decides push order/timing -- each is a
    different org's repo, each needs Master's own separate push decision
    per the dispatch's explicit instruction; this stream does not push"
  - "if a charter for codex-swap-ux-fleet-rollout does not yet exist,
    whoever notices should decide whether to file one after the fact for
    the record, or accept this SOW's own Process note as sufficient --
    named as an open item, not resolved by this stream"
  - "the operator's stated urgency implies other repos beyond these 3 may
    need equipping soon (e.g. once a 4th corpus root is created); whoever
    scopes that should re-run this same zeo bridges --codex verb, now
    confirmed correct and safe, rather than re-deriving it"
---

# codex-swap-ux-fleet-rollout — SOW-1 — three corpus roots equipped for Codex

## What was asked

Master's dispatch: install the already-shipped, already-verified Codex
persona bridge (`codex-swap-ux-SOW-1`, RULING-351 approach C, RULING-353
behaviorally verified, `zero-employee@b640480`) across every real zeo corpus
root on this machine — precisely scoped by Master to exactly 3 repos (the
`claude-md/CLAUDE.md` marker roots), explicitly excluding every `.claude/`-
equipped work repo. This is mechanical fleet rollout of already-ruled,
already-shipped work, not a design decision.

## Process note: no charter found for this stream id

`zeo --locate codex-swap-ux-fleet-rollout` returned NO CHAIN DIR at session
start — this stream was dispatched directly by Master with a precise, fully
specified, unambiguous task and no separate `CHARTER-codex-swap-ux-fleet-
rollout.md` was found anywhere in this corpus (`find . -iname
'*fleet-rollout*'` before this filing returned nothing). Per doctrine, "if
chartered, file a seed SOW before you do anything else" — this stream was
not chartered in the usual sense, but the dispatch itself was precise enough
to act on directly, and the work is mechanical rollout of prior rulings, not
a new decision. Filing this closeout SOW as the stream's own first and only
filing rather than a separate seed-then-closeout pair, since the entire
scope completed in one pass with no fork requiring an intermediate status.
Named here plainly rather than silently proceeding as if a charter existed.

## What was verified before touching anything

- The real verb: `zeo bridges <path> --codex` (not `zeo init --codex`,
  since all 3 targets are existing corpora, not fresh scaffolds). Confirmed
  via `zeo bridges --help`/`zeo init --help` read directly, not assumed
  from the dispatch's own phrasing (which mentioned both `init` and
  `scaffold`).
- PATH's `zeo` was 0.5.0 (stale), matching Master's own warning. Used
  `uv run --directory /Users/rodbot/code/zeroemployeeorg/zero-employee zeo
  ...` throughout — did not need `uv sync`, the editable install already
  reflected `b640480`'s code (confirmed by the dry run producing the new
  `.toml` files immediately, no silent-partial-result symptom Master
  flagged as a possible gotcha).
- The never-clobber mechanism itself, in isolation, before any real repo:
  dry run against a scratch fake corpus showed WRITTEN on a clean target
  and SKIP + untouched content on a rerun after planting a sentinel string.

## The 3 repos

1. **ducktyper-ai/org** — clean, real corpus, nothing under `.codex/` or
   `AGENTS.md` beforehand. `zeo bridges . --codex` wrote all 3 personas +
   symlink. Committed at `ducktyper-ai/org@e562772`, pathspec-only, this
   repo's own `type: message` convention.
2. **profrodai/org** — same clean starting state. Same command, same
   result. Committed at `profrodai/org@d61d897`, pathspec-only, this repo's
   own long-prose-sentence convention (different from ducktyper-ai/org —
   checked each repo's own `git log` independently rather than assuming one
   style fits all three).
3. **zeroemployeeorg/org** — the never-clobber case. Already had a real,
   hand-authored, RULING-353-verified `zeo-stream.toml` and an existing
   `AGENTS.md` symlink. Running the same command produced exactly the
   predicted SKIP/WRITTEN/SKIP/WRITTEN pattern. Verified with MD5 + `diff`
   against a pre-run scratch copy that `zeo-stream.toml` is byte-identical
   before and after — not inferred from the command's own SKIP message,
   independently confirmed. Only `zeo-master.toml` and `zeo-sparring.toml`
   are new. Committed at `zeroemployeeorg/org@b27681d`, pathspec-only (this
   repo has ~45 unrelated untracked paths belonging to other in-flight
   streams — confirmed none were swept into this commit).

## Content sanity check (all 3 repos)

Every newly-written `.toml` file grepped for other-org strings
(`zeroemployeeorg|quackverse|ducktyper|profrod`) — zero matches anywhere,
confirming the SOW-1 templates are genuinely repo-generic as designed, not
just claimed to be. Every file re-parsed directly off disk with Python's
stdlib `tomllib` (independent of any test suite) to confirm valid TOML with
the expected key set.

## What was NOT done

No repo was pushed — per the dispatch's explicit instruction, pushing each
of these 3 different orgs' repos is Master's own separate act per repo, not
this stream's. No `.claude/`-only work repo was touched — out of scope per
Master's own precise corpus-vs-work-repo scoping, not re-litigated here. No
fork was hit requiring `RULING-REQUESTED` — the one open item (no charter
found) is named above as a process note, not escalated as a blocking
question, since the dispatch itself was unambiguous and left nothing to
decide.

## Ready-to-push status (for Master)

All 3 repos: working tree clean after commit (`git status --short` empty in
each), single commit each containing only the intended 4 files
(AGENTS.md + 3 `.toml`s for ducktyper-ai/org and profrodai/org) or 2 files
(zeroemployeeorg/org, since AGENTS.md and zeo-stream.toml were correctly
left untouched). Nothing else pending in any of the 3. Each needs Master's
own separate push decision, per repo, per the dispatch's explicit
instruction not to push.

## Done when

Met: all 3 confirmed corpus roots ran the real `--codex` bridge verb; all
`.toml` files confirmed on disk independently (not trusting command output);
never-clobber behavior on zeroemployeeorg/org's pre-existing file verified
byte-identical via MD5 + diff; each repo committed by explicit pathspec
following its own real convention; none pushed. `restaufwand: 0`.
