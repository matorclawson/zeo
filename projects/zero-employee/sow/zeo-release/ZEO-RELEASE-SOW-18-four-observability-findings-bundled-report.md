---
sow: zeo-release
project: zero-employee
n: 18
schema_rev: 17
status: HELD
lifecycle: ESCALATION
created: '2026-08-31'
updated: '2026-08-31'
genre: sow
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zero-employee
branch: master/ducktyper-p1-window-and-incidents-20260831
last_head_sow_repo: 3d91214341096879f5d8998f3584dd73dd5c68aa
last_head_work_repo: unknown-at-filing
last_host: matormini-01.local
issue_first: true
resume_cost: 1
standdown_cause: HUMAN-REVIEW
standdown_ground: "Request and receipt only. The Python belongs to this stream; the DuckTyper Master seat neither writes nor schedules it."
next_three_acts: ["zeo-release owner accepts or declines each finding independently", "implement and behaviourally verify the accepted ones", "file the receipt naming the release that carries them"]
supersedes: 17
requested_by: "Sparring (DuckTyper) direction to file ONE zeo-release report per RULING-379 bundling the findings, extended to four"
---

# ZEO-RELEASE SOW-18 — four observability findings, one report

**Created:** 2026-08-31 · **Last-updated:** 2026-08-31 · **Status:** HELD

Supersedes SOW-17, which carried only finding 1. Sparring directed **one**
report bundling the findings rather than a request per defect; this is it.

**Request only.** The DuckTyper Master seat does not write the Python, choose
severities, or schedule a release. Each finding can be accepted or declined
independently.

**They share one shape:** every one is a state the corpus can be in that no gate
can see. That is the class this org keeps paying for — a blank verdict, a runner
that computed `FAIL` and exited 0, an acceptance layer that reported an
abstention beside `overall: PASS`. **A state that cannot be observed cannot be
gated.**

## Finding 1 — empty tracked `ruling/` files pass the gate

REPRODUCED. `sow-lint` **skips** frontmatter-less files, so a one-byte ruling
exits 0 as `0 passed · 0 failed · 0 cannot-grade · 1 skipped (no frontmatter)`.

Five such artifacts exist under `ruling/`, all hashing the empty-file SHA-256
`01ba4719c80b6fe911b091a7c05124b64eeece964e09c058ef8f9805daca546b`, across three
sessions and two projects: the ZERO-EMPLOYEE PR26 verdict, both PR83
RULING-383-hold verdicts, the DUCKTYPER D5-P0 SOW33 verdict, and the D5-P0 SOW40
verdict. One of them sat in trunk with **nothing on disk pointing to its
replacement**, so a reader following the citation reached silence.

**Requested:** fail on any tracked file under `ruling/` whose content is empty or
whitespace-only, rather than skipping it. Note the known-debt exemption is
consulted only in the per-file loop, **after** the destructive check, so
placement matters if the existing five must not retro-block.

## Finding 2 — `core.bare=true` on a repo with a working tree hides everything

REPRODUCED, and this one hid 491 staged files. `/Users/rodbot/code/zeroemployeeorg/ducktyper`
has `core.bare=true` with a full 30-entry working tree including `package.json`.
`git status` there returns `fatal: this operation must be run in a work tree`, so
**no gate, hook, or human passing through can see repository state at all.**

What it hid: 491 files staged in the index against HEAD — 264 modified, 226
deleted, 1 added, 2,378 insertions and 152,772 deletions — including
`package.json`, `package-lock.json`, and staged deletions of Fixture 994
artifacts that no ruling authorized. Found only because a seat was directed to
diagnose it explicitly. It is now captured forensically at DuckTyper branch
`archive/canonical-index-drift-20260831`, commit
`2fffdc4d8a85c734d997d4d8a38b468913a75547`.

**Requested:** fail loudly when a repository with a working tree on disk has
`core.bare=true`, or has a nonempty index parked against HEAD. Either condition
alone is a legitimate configuration in some setups; the combination with a
populated working tree is the trap.

## Finding 3 — `genre: brief` is graded as a SOW, or not at all

REPRODUCED both halves. `sow-lint` on a brief reports
`0 passed · 0 failed · 0 cannot-grade · 1 skipped (no frontmatter)`. `zeo doctor`
on the same file reports `SOW NOT READY … ✗ no frontmatter` — it grades a brief
against the SOW schema and fails it for lacking SOW frontmatter.

Consequence, live right now: the DuckTyper Principal briefs carry
`status: ESTATE-PERSUASIVE` and `genre: brief`. `ESTATE-PERSUASIVE` is not in the
SOW status enum and there is no brief grader, so **that status is an assertion no
mechanism can falsify.** The treatment is substantively correct — body preserved
verbatim, binding force disclaimed, RULING-400 named as what governs — but
nothing checks it.

**Requested:** either a real `genre: brief` grader with its own status vocabulary,
or an explicit, visible `unsupported-genre` result. What should not persist is a
document that is silently skipped by one command and misclassified by another.

## Finding 4 — board CLI on `.git/worktrees/*.md` — RELAYED, NOT REPRODUCED BY ME

Sparring observed a board CLI crash on `.md` files under `.git/worktrees/`. **I
could not reproduce it and I am not asserting it.**

What I ran: built a probe corpus at `/tmp/zeo-board-probe` with a valid
`claude-md/CLAUDE.md` marker and a stray frontmatter-bearing `stray.md` under
`.git/worktrees/x/`, then ran `sow-lint --triage` against it. Exit **0**, clean
output, zero streams — no crash, and the stray file was not ingested. I also
checked the live org corpus: 10 worktree directories under `.git/worktrees`, no
`.md` among them.

Installed build here is `zeo 0.10.0`. RULING-271's own operational note records
that `uv tool install --force` has reported success while installing stale code,
so a version difference between my installed bytes and Sparring's is a live
possibility. **This finding needs Sparring's exact reproduction — corpus path,
command, version — before the stream should spend effort on it.** Recording a
non-reproduction rather than passing the claim along as verified.

## Verification note for whichever findings are accepted

Per this corpus's standing rule and RULING-271's operational note: verify
**behaviourally** against a real corpus, not by unit test alone, and check the
**installed** bytes rather than the working tree — the gate runs what is
installed. For finding 1, confirm the five known blanks fail and a normal ruling
still passes. For findings 2 and 3, each needs a control proving the check passes
when it should; a check never shown to fail is not evidence.

## Receipt owed back

When any of these ship, the receipt names the release version and shows the check
firing on a real instance and passing a real control. Until then this rests HELD.
