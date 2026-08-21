---
sow: agent-copy-resync
project: org
n: 1
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
genre: sow
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: true
requested_by: "operator directive 2026-08-21 (peer-session-confirmed RULING-308 drift in ducktyper/.claude/agents/zeo-stream.md)"
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper, zero-employee, quackverse (cross-repo doctrine sync — see ledger for per-repo refs)
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper (primary; two more repos touched, see ledger)
branch: main
last_host: rodbot
last_head_sow_repo: dc341ebca6a97b36b2b95c69422a37ac34adcee6
done_when: "grep -L 'RULING-308' {ducktyper,zero-employee/src/zero_employee/scaffold_templates,quackverse}/.claude*/agents/zeo-stream.md* -> EMPTY (every shipped zeo-stream.md teaches the long-running-Bash section)"
restaufwand: 0
ledger:
  - claim: ducktyper-agent-copies-resynced
    state: SHIPPED
    commit: "ducktyper@fe901d5f"
    check: "diff <(grep -v derived: org/roles/agents/zeo-stream.md) <(grep -v derived: ducktyper/.claude/agents/zeo-stream.md) -> only the @-import-vs-cross-repo-pointer delta (ducktyper's own documented adaptation, .claude/WORK-REPO.md); same diff-shape check run for zeo-master.md and zeo-sparring.md, all clean"
  - claim: zero-employee-agent-copies-resynced
    state: SHIPPED
    commit: "zero-employee@2f09c884"
    check: "make verify -> 880 passed, GREEN, run after the edit. NOTE: the originally-named target (zero-employee/.claude/agents/*.md) is gitignored in this repo (.claude/ since v0.1.0) and was never a trackable artifact; the real fix landed at src/zero_employee/scaffold_templates/agents/{zeo-stream,zeo-sparring}.md, the tracked source zeo equip/zeo scaffold actually ship. zeo-master.md template was already at canonical parity, left untouched."
  - claim: quackverse-agent-copies-resynced
    state: SHIPPED
    commit: "quackverse@a943a398"
    check: "diff <(grep -v derived: org/roles/agents/zeo-stream.md) <(grep -v derived: quackverse/.claude/agents/zeo-stream.md) -> clean (no repo-specific adaptation needed, unlike ducktyper: quackverse has no claude-md/ dir, same as zero-employee, so plain @-imports carried over unmodified); same for zeo-master.md and zeo-sparring.md. Filed on branch agent-copy-resync/zeo-agents-doctrine-sync (main was at parity with origin/main so a branch cost nothing) and pushed to origin."
open_questions:
  - id: q1-ducktyper-trunk-commit
    text: "ducktyper@fe901d5f landed directly on main via a plain checkout, not a worktree/branch, violating .claude/WORK-REPO.md's own worktree ritual (s10-equivalent: 'one worktree per stream, cut from origin/main'). Caught after the fact, not before — I do not have write access to fix it without a rebase/reset-class op this seat's permissions correctly deny, and it is NOT pushed (origin/main is 4 commits behind local main, 3 of them pre-existing and not mine). Flagging for Master: land as-is (content is inert prose, no collision risk) or have Master cherry-pick it onto a proper branch before push. Unresolved as of this filing."
    status: resolved
    resolved_by: RULING-344
---

# agent-copy-resync SOW-01: RULING-308 doctrine resync, three repos

## Why this stream exists

Dispatched by GOVERNANCE/org Master with a peer-session-confirmed real finding: a
peer session hit `ducktyper/.claude/agents/zeo-stream.md`'s missing "STARTING
SOMETHING LONG-RUNNING YOURSELF" section (RULING-308, narrowed by RULING-314) three
times across two streams, stalling on a backgrounded Bash call each time before a
human corrected it by hand. That section teaches: `run_in_background: true`
already delivers a reliable notification, so a stream should not poll or say it is
"waiting" — canonical `org/roles/agents/zeo-stream.md` has taught this since
RULING-308 landed (2026-08-19), but the shipped copy in ducktyper never got it.

My job: verify the drift directly against canonical bytes (not take the peer
session's report on faith — RULING-292's own lesson), find every other copy of
`zeo-stream.md`/`zeo-master.md`/`zeo-sparring.md` across the fleet's work repos
with the same class of drift, and resync each one that is genuinely stale —
preserving real repo-specific adaptations, not overwriting them.

## What I found, verified against canonical bytes directly

Canonical shas at time of read (`git log -1 --format=%H -- roles/agents/<file>.md`
in `org`, HEAD `dc341eb`):
- `zeo-stream.md` — `af8e58415bc522e79823904102cb77efb355a1b1`
- `zeo-master.md` — `af6a2cb1a514806fa5741549e0f054c35b223ea7`
- `zeo-sparring.md` — `776abd5f8490c9de17b8e4e231e4a5f0e8427984`

**ducktyper** — real drift on all three, confirmed by direct diff:
- `zeo-stream.md`: `derived:` pointed at `BOOT-LITTLE-CLAUDE.md` (should cite the
  file's own canonical home, `roles/agents/zeo-stream.md`), stale sha `07b88da`,
  still taught `sow-lint --locate`/`--inbox` instead of `zeo`, missing the entire
  RULING-308 section plus the "A CHARTER ASSIGNS" and "NEVER git commit -am"
  paragraphs.
- `zeo-master.md`: same wrong-target `derived:` pattern (pointed at
  `BOOT-MASTER.md`), stale sha, missing the design-genre paragraph/import
  (RULING-286) and the round-start merge-base rebase-check paragraph. Ducktyper's
  own hook-gated trunk-permissions section — a real, different fact about this
  repo's `.claude/hooks/check-trunk-guard.sh` (push/merge on trunk are
  hook-gated-ALLOWED here, not blanket-denied like canonical's generic model) —
  is preserved unmodified; it is a deliberate repo-specific adaptation, not
  drift, confirmed by reading the hook's own inline reasoning.
- `zeo-sparring.md`: `model: opus` (canonical is now `model: fable`, changed this
  cycle per the operator's 2026-08-20 instruction — this repo's copy predates
  that), no `tools:`/`disallowedTools:` frontmatter allowlist at all, missing the
  "MECHANICALLY, NOT JUST BY PROSE" paragraph explaining that allowlist is real
  mechanism, missing the fifth-genre-adoption and gate-refusal paragraphs.

All three ducktyper files keep their own cross-repo prose pointers
(`org/roles/BOOT-*.md` fetched via `zeo --locate` or read directly, not
`@`-imported) in place of canonical's bare `@`-import lines — confirmed as
deliberate, not drift: this repo's own `/CLAUDE.md` explicitly forbids a
`claude-md/` directory ever existing here, and `.claude/WORK-REPO.md` states the
same "your seat is here, your chain is not" model these prose blocks describe.
Preserved verbatim.

**zero-employee** — drift confirmed, but the originally-named target turned out
to be a dead end: `zero-employee/.claude/agents/*.md` is entirely **gitignored**
(`.claude/` has been in `.gitignore` since the `0.1.0` initial public release —
confirmed via `git check-ignore -v` and `git log -- .gitignore`). Editing files
there produces nothing durable; they are local scratch, never committed, never
fleet-visible. I edited them anyway (harmless, matches canonical better locally)
but there is nothing to commit there and I am not counting that as the fix.

The real shipped source is `src/zero_employee/scaffold_templates/agents/*.md` —
tracked, actively maintained by other streams as ordinary feature work (e.g. the
RULING-286 fifth-genre implementation touched these same files), and the actual
templates `zeo equip`/`zeo scaffold` stamp into every future work repo. Checked
each against canonical:
- `zeo-stream.md`: already close to current (has the fifth-genre paragraph,
  the "NEVER git commit -am" line, etc.) but missing the RULING-308 section —
  the same real gap as ducktyper, just less severe. Fixed. Note: this template
  deliberately imports `@roles/BOOT-SUBAGENT.md`, not canonical's
  `@roles/BOOT-LITTLE-CLAUDE.md` — that is RULING-223's platform-agnostic rename
  applied here, a pre-existing and unrelated divergence from canonical (which
  itself still says `BOOT-LITTLE-CLAUDE.md`). Left alone; out of this stream's
  scope.
- `zeo-master.md`: already at full parity with canonical's body. No `derived:`
  line — expected; a shipped template is closer to a second source than a
  "derived copy" in the RULING-319/`--resync-check` sense. Left untouched.
- `zeo-sparring.md`: same drift class as ducktyper's copy — `model: opus`,
  missing the tools allowlist and its explanatory paragraph. Fixed.

**quackverse** — different drift shape than the other two: no `derived:` line on
any of the three files at all (unlike ducktyper/zero-employee, which had one,
just wrong-pointed or stale), and no `sow-lint` string surviving either — this
reads as an older lineage snapshot that was never synced at all, rather than a
copy that drifted after being synced once. Read all three in full before acting,
per the dispatch's own caution not to assume it needed the same treatment; it
turned out to need the same content fixes as ducktyper/zero-employee (RULING-308
section, sparring model+tools, design-genre paragraphs) but with plain
`@`-imports left as-is — quackverse has no `claude-md/` dir and no root
`CLAUDE.md`, same absence as zero-employee, so there is no basis to invent
ducktyper-style cross-repo prose here; its own `.claude/WORK-REPO.md` already
states the identical "seat is here, chain is not" fact in its own words,
confirming this repo's model matches zero-employee's, not ducktyper's.

## Gates checked, honestly

None of the three repos has a doctrine/frontmatter linter that validates
`.claude/agents/*.md` content — confirmed by grep, not assumed: ducktyper's
`lint:ci`/`make verify` cover `packages/`, `scripts/`, episode content; quackverse's
`make verify` is the same shape (ruff/mypy/hygiene/tests over its own Python
source); neither references `.claude/agents` anywhere in their lint tooling.
zero-employee's `make verify` DOES touch this area indirectly (scaffold.py reads
`.claude/agents/` templates at install time, and `tests/test_scaffold_equip.py`
asserts the install copies land correctly) — ran it after editing
`scaffold_templates/agents/`: **880 passed, GREEN**. No test hardcodes a model
string or paragraph content, so the resync did not need any test changes.

`zeo --resync-check`, the mechanism `zeo-master.md`'s own canonical header
describes as the grader for `derived:` lines, does not exist in the installed
`zero_employee` package yet (confirmed: `zeo --help` has no such flag, and
`tools/doctrine/README.md` in `org` describes it as aspirational — "WHEN TO RUN:
`sow-lint --resync-check` reports a stale `UPSTREAM-SHA`" is prose describing an
intended future check, not a present one, and itself still names the retired
`sow-lint` verb). This resync was done by hand, diff-verified against canonical
bytes directly rather than by a mechanized gate — stated honestly per the
behavioral-vs-textual distinction (RULING-205 A2): every check above is a real
`diff`/`grep`/`make verify` run, not a claim taken on memory.

## A process deviation I need to flag (q1, see open_questions)

`ducktyper@fe901d5f` landed on a plain `main` checkout, not a worktree on its own
branch — this repo's own `.claude/WORK-REPO.md` (which I read as part of this
same work, and should have followed) states the worktree ritual applies because
"this repo holds CODE that genuinely collides." I caught this only after the
commit had already landed locally. It is **not pushed** — `origin/main` sits 4
commits behind local `main`, 3 of which predate my session and are not mine to
touch. I did not attempt a `reset`/rebase-class fix myself: those are
irreversible-class operations this seat's own permission model correctly denies,
and touching commits ahead of mine that I did not author risks exactly the
`git commit -am`-style foreign-work collision this corpus has a named incident
for (c591b46). Quackverse's equivalent commit (`a943a398`) was done correctly —
branched first, since `main` there was at parity with `origin/main` and a branch
cost nothing — after I caught my own ducktyper mistake and self-corrected before
repeating it. Escalating the ducktyper commit's disposition to Master rather than
silently deciding it myself.

## Discipline ledger

- Verified the peer session's claim against canonical bytes directly (three
  separate `diff`/`grep` passes) before acting on it — did not take the report on
  faith, per RULING-292's own lesson about citing without reading.
- Found and corrected a real premise gap in my own dispatch (zero-employee's
  `.claude/agents/` target was gitignored and untrackable) rather than silently
  producing a no-op edit and reporting success.
- Caught my own worktree-discipline violation in ducktyper after the fact,
  self-corrected the same mistake before repeating it in quackverse, and reported
  the miss plainly rather than burying it (RULING-206's self-correction-is-first-
  class spirit).
- Did not touch `org/roles/agents/*.md` (canonical) — one-way sync confirmed
  throughout, per the dispatch's explicit instruction.
- Did not expand into editing `zero_employee`'s other scaffold templates
  (`zeo-architect.md`, `zeo-claimant.md`, `zeo-verifier.md`) — out of the named
  scope (stream/master/sparring only) and not examined for drift this round.

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: yes,
except the ducktyper trunk-commit disposition question, which is filed here as
`open_questions.q1-ducktyper-trunk-commit` rather than a separate
`RULING-REQUESTED` filing, since it is a single, narrow, already-fully-described
question rather than a fork needing its own document.

## Resume pointer

Nothing outstanding for this SOW's own scope — `restaufwand: 0`, `status:
SHIPPED`. The one open item is `q1-ducktyper-trunk-commit` (Master's call: land
as-is or rebase onto a proper branch before push). A natural, unscoped follow-up
noticed but not chartered here: `zero_employee/src/zero_employee/scaffold_templates/agents/{zeo-architect,zeo-claimant,zeo-verifier}.md` were not checked against any
canonical counterpart (none currently exists in `org/roles/agents/` for those
three role names) and may be worth a future stream's look if those roles are
ever activated.
