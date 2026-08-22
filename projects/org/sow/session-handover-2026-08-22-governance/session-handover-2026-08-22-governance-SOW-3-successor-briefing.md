---
sow: session-handover-2026-08-22-governance
project: org
n: 3
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-22
updated: 2026-08-22
supersedes: 2
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: multiple — see body, one section per repo touched
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini
requested_by: "operator, live in-session 2026-08-22: 'write a new handover
  sow'"
resolved_by: null
done_when: "N/A — this filing's own job is to exist as the successor's
  entry point, not to close a work item."
restaufwand: 2
next_three_acts:
  - "Charter and dispatch the zeocore-quackverse-migration-tail stream
     (§4) — real, ruled, scoped work: bulk-correct project: quackverse ->
     project: zeocore across ~257 SOW files, reconcile stream-index.md's
     dual repo-hygiene entries, land the already-executed-on-disk
     RULING-363/364 renumber. Everything needed to scope this is in
     RULING-365 and zeocore-orphaned-rulings-renumber-SOW-1 — do not
     re-derive from scratch."
  - "Decide prevent_self_review: false on zero-employee's pypi GitHub
     Environment — now named for a FIFTH session. Still real, still the
     operator's own call, still not yours to flip unilaterally."
  - "File the formal Sparring cosigns RULING-361 and RULING-362 both
     said were owed and neither ever got (carried forward again from
     SOW-2, still real, still not done)."
ledger:
  - claim: session-shipped-a-second-doctrine-fix-a-generalized-open-source-feature-and-caught-its-own-two-real-mistakes-including-a-mid-review-catch
    state: SHIPPED
    commit: "see per-repo sections below — every commit independently
      re-verified by Master before landing or relaying. This session's
      own filed ruling (RULING-365) was itself caught containing a
      real, mechanically-checkable false claim by an independent
      Sparring review BEFORE merge, corrected in place, and the fix was
      independently re-verified before the same reviewer approved."
    check: "gh pr list --state open across all 5 actively-protected
      repos -> 3 open, all independently confirmed NOT this session's
      own work (two Codex-session PRs, one unrelated zero-employee PR);
      zeo --triage . -> NEEDS MASTER 0/0, INTAKE 0 open; zeo --version
      -> 0.7.0 matching curl https://pypi.org/pypi/zero-employee/json's
      own live read; .zeo/seats.toml confirmed live in all 7 repos
      Master/Sparring actually operate in"
    gate: "gh pr list (5 repos); curl pypi.org/pypi/zero-employee/json;
      zeo --version; zeo --triage .; direct file-existence check on 7
      .zeo/seats.toml paths"
---

# SOW-3 — Successor briefing: RULING-362 → `zeo seat` (a real open-source feature), RULING-365 (a self-corrected finding), fleet identity setup live

## 0 — THE ONE-PARAGRAPH VERSION

Continued from `session-handover-2026-08-22-governance-SOW-2` (same day).
Where `SOW-2` left off with `RULING-362` as a working mechanism on one
machine, this session's own real work was **generalizing it into `zeo
seat`** — a real, tested, documented, open-source CLI feature in
`zero-employee` (v0.7.0, live on PyPI) that any org can configure with
their own two accounts, per the operator's own direct instruction that a
machine-local hack "can't stay hardcoded... this is a public repo." Built
it, shipped a real release, then **it BLOCKED a real PR before merge** —
a genuinely independent Sparring review (running as a real, separate
`profrod-ai` identity) found 3 real bugs via actual mutation testing, the
worst being a false safety claim that would have let a user commit real
GitHub credentials to a public repo. Fixed, re-verified, merged. Then
built a matching "verify your own identity at boot" doctrine section into
every Master/Sparring persona file (`RULING-362`'s own follow-on), because
the operator asked a plain, correct question — "how does it know it must
follow zeo?" — and the honest answer was: nothing told it to, until this
session fixed that. Separately, chased down and resolved a real,
long-standing corpus hygiene incident (~112 uncommitted files sitting in
this session's own `org` clone since before the session started) that
turned into **a self-correcting story worth reading in full**: this
session's own first analysis of the incident was wrong (treated per-project
ruling-number reuse as a global collision), a dispatched stream caught the
wrong premise before doing any damage, Master ruled on the stream's
finding (`RULING-365`), and **Sparring's own independent review then
caught a real, mechanically-checkable false claim inside that ruling
itself** — fixed, re-verified, merged. Also hit and recovered cleanly
from a real, live shared-working-directory collision between two
background streams — no data lost, named plainly, not glossed over.

## 1 — WHERE EVERY REPO STANDS RIGHT NOW, VERIFY THIS YOURSELF FIRST

Don't trust this table — re-run these yourself as your own first act:

```
rodriveracom/org-zeroemployeeorg (the corpus, formerly zeroemployeeorg/org)
  main, 1 open PR: #23 "Ducktyper session records: compose coverage and
  inline handover" — NOT this session's own work, from a Codex session
  (branch codex/compose-phase-coverage-sow-20260822). Untouched, unread
  in detail — worth a look, not evaluated this session.

zeroemployeeorg/zero-employee
  main, 1 open PR: #12 "feat(execution): adopt Sandcastle execution
  contracts, not its engine" — NOT this session's own work, unrelated.
  Untouched. Live PyPI version: 0.7.0 (confirmed via
  curl https://pypi.org/pypi/zero-employee/json AND a fresh local
  `uv tool install`, not the local install alone). zeo seat is the
  headline new feature this release — see §2.

rodriveracom/ducktyper
  main, 1 open PR: #69 "Ducktyper session: ruled surface implementation
  and review gates" — NOT this session's own work, from a Codex session
  (branch codex/2026-08-22-session). Untouched.

rodriveracom/org-ducktyper-ai
  main, 0 open PRs. This is the repo whose own PR #3 (a real Sparring
  session's trunk-gate-deadlock finding) started this WHOLE session's
  RULING-360 chain — merged, confirmed via the correct authoritative
  gh api .../approvals endpoint this session learned to actually check
  (see §5). .zeo/seats.toml configured, live.

rodriveracom/org-profrodai
  main, 0 open PRs. .zeo/seats.toml configured, live.
```

**Every claim above independently re-confirmed by Master, this session**
— `gh pr list --state open` re-run fresh at filing time on all 5 repos,
each of the 3 remaining open PRs individually checked to confirm it is
genuinely unrelated to this session's own work, not assumed from a title
alone.

## 2 — `zeo seat`: THE REAL, SHIPPED, GENERALIZED VERSION OF RULING-362

`SOW-2` left `RULING-362` as a working mechanism (`profrod-ai` as a real,
separate identity, proven by 9+ real PR approvals) but built entirely as
machine-local shell config — a `~/.config/zeo-seat-account.sh` script and
a tmux window-name hook, hardcoded to this org's own two account names.
The operator named exactly why that couldn't stay: *"this shouldn't be
hardcoded in the project as this is a public repo, open source... only us
have those two users and accounts, but others should be able to do the
same."*

Built in response: `zeo seat` — `zeo seat init` (writes a commented-out
example `.zeo/seats.toml`, and — after a real bugfix, see below — actually
ensures `.zeo/` is gitignored the moment it runs, not dependent on a
separate `zeo hooks install`/`zeo init` having already happened), `zeo
seat use <name>` (prints `export ...` lines for
`eval "$(zeo seat use <name>)"`), bare `zeo seat` (shows current +
configured seats). **Zero hardcoded identity anywhere in the shipped
code** — every org configures its own `.zeo/seats.toml`, gitignored by
design. Full walkthrough in `docs/seats.md` (zero-employee repo).

**This is the best-tested real-world proof this session's own review
mechanism actually works, not theater.** `zeo seat`'s own PR (`zero-
employee#9`) went through a genuinely independent Sparring review before
merge — a real `CHANGES_REQUESTED`, mechanically enforced
(`reviewDecision`, not prose), found via ACTUAL MUTATION TESTING (Sparring
stripped `shlex.quote` calls and disabled the init no-clobber guard on a
scratch copy to confirm the new tests would actually catch a real
regression, not just pass trivially). The worst finding: docs and the
changelog both falsely claimed `.zeo/` was "gitignored automatically by
`zeo hooks install`" — untrue for the specific, real case of running `zeo
seat init` standalone with neither `zeo hooks install` nor `zeo init` ever
having run in that corpus. A user hitting that exact path could have
committed real GitHub account identifiers to a public repo. Fixed
(`zeo seat init` now calls `ensure_zeo_gitignore` itself, unconditionally),
re-verified independently (a real git repo + real `git check-ignore`, not
a string check), re-reviewed, merged. **Even the fix's own test docstring
had a small overreach Sparring caught on its own re-review** (claimed `zeo
hooks install` doesn't gitignore `.zeo/` at all — false, it does, via a
different real mechanism; the actual gap was narrower) — corrected before
merge, not left standing.

Shipped as **v0.7.0**, live on real PyPI, DoD-verified against a genuine
fresh install (including running `zeo seat` itself against the real
published wheel, not just a local dev checkout).

## 3 — LIVE ON MATORMINI RIGHT NOW: `.zeo/seats.toml` IN EVERY REAL REPO, NOT JUST THE 3 CORPUS ROOTS

A real gap surfaced live: the operator tried `zeo seat init` inside
`ducktyper` (a work repo, not a corpus — no `claude-md/CLAUDE.md`) and got
a correct warning that the gitignore couldn't be auto-confirmed there.
This session fixed the gap properly — not just for `ducktyper`, but
checked and fixed **every real work repo Master/Sparring actually operate
in**, since the original setup only accounted for the 3 corpus roots:

```
Corpora (auto-gitignored via zeo seat init):
  /Users/rodbot/code/zeroemployeeorg/org
  /Users/rodbot/code/ducktyper-ai/org
  /Users/rodbot/code/profrodai/org

Work repos (had NO .gitignore entry for .zeo/ before this session —
fixed explicitly, each repo's own .gitignore, since these have no
claude-md/CLAUDE.md for zeo's own auto-ensure to key off):
  /Users/rodbot/code/zeroemployeeorg/ducktyper
  /Users/rodbot/code/zeroemployeeorg/zeocore
  /Users/rodbot/code/zeroemployeeorg/zero-employee
  /Users/rodbot/code/profrodai/profrod-site
```

All 7 confirmed live, `git check-ignore` returning genuinely clean on
every one, `zeo seat` correctly listing `master (matorclawson)` /
`sparring (profrod-ai)` in every one. `~/.tmux.conf`/`~/.zshrc` migrated
from the retired ad hoc script to the real `zeo seat use <name>` command,
keyed off **tmux SESSION name** (matching this machine's real convention
— `zeroemployee`/`zeroemployeesparring`, `ducktyper`/`ducktypersparring`,
etc. — not the window-name scheme this session first guessed wrong and
had to correct).

**A follow-on doctrine gap, found and fixed the same session**: the
operator asked, correctly, *"how does it know it must follow zeo
[seat]?"* — and the honest answer, checked directly against
`zeo-master.toml`'s real shipped content, was: nothing did. `codex`/
`claude` inherit the identity by pure shell-environment accident (a
subprocess inherits `$GH_CONFIG_DIR`), but no persona file told either
seat to verify its own identity, or what to do about a mismatch. Fixed:
a new "VERIFY YOUR OWN GITHUB IDENTITY AT BOOT" doctrine section, landed
in both canonical seat files, both Claude scaffold templates, both Codex
`.toml` templates, and every already-installed copy across the fleet —
`gh auth status` + `zeo seat` as a mandatory first/second act, stop and
tell the operator on mismatch.

## 4 — THE ZEOCORE INCIDENT: A REAL FINDING, A WRONG FIRST GUESS, TWO REAL SELF-CORRECTIONS

Investigating why the `org` clone had ~112 untracked files (real
governance content, some dated back to August 6th, never committed to
this repo's history — the operator's own instruction: "it can't stay
there"), **this session's own first analysis was wrong.** Master read 68
`projects/zeocore/ruling/*.md` files' own `ruling:` frontmatter numbers,
found them colliding with already-committed content under different
topics, and dispatched a stream to renumber all 68 into the org's global
range.

**The dispatched stream caught the wrong premise before doing any
damage.** Verified live, before touching a single file:
`RULING-200-namespace-band.md` (already ratified, on `main`) explicitly
legalizes per-project ruling counters — the "collision" was two different
project scopes legitimately reusing an integer, not a real collision at
all. The stream also found, via direct blob-hash search against the
corpus's full git object history (not just trusting a prior commit
message), that these 68 files plus 265 of 266 untracked SOW files are
byte-identical duplicates of content a **prior real session** (2026-08-21)
had already found and half-cleaned-up: it deleted a redundant
`quackverse/ruling/` directory but never committed zeocore's own copy of
the same content — which is exactly why it sat untracked. The stream
found and fixed ONE real, narrow issue independent of the false premise
(`RULING-001`/`002`, genuinely org-scope, genuinely predating `RULING-200`,
genuinely never landed — renumbered to `RULING-363`/`364`) and correctly
escalated rather than guessing at the real remaining work (a genuine,
corpus-wide, single-cause migration-completion gap — 257 of 275 zeocore
SOW files carrying a stale `project: quackverse` field).

Master ruled on the stream's finding (`RULING-365`) — **and Sparring's
own independent review then caught a real, mechanically-checkable false
claim inside the ruling itself**: it stated the `RULING-363`/`364`
renumber was "committed" when it was genuinely still sitting untracked on
disk (the SOW it was ratifying had said so correctly; the ruling
contradicted the very filing it was ratifying). Sparring withheld
approval with real teeth, named the exact fix, Master corrected every
instance of the wrong claim, and Sparring's re-review — re-checking the
underlying git facts directly, not just re-reading the prose — confirmed
the fix was real before approving and merging.

**Read `RULING-365` and `zeocore-orphaned-rulings-renumber-SOW-1` in full
if you want to see what "verify before relaying, even your own ruling's
own claims" looks like under real conditions.** Neither correction was
hidden or glossed over in either filing.

**Real, chartered, NOT built**: `zeocore-quackverse-migration-tail` — the
actual remaining fix (bulk `project:` field correction across ~257 files,
`stream-index.md` reconciliation, landing the already-executed-on-disk
`RULING-363`/`364` renumber). Scoped precisely in `RULING-365` §3. Do not
re-derive from scratch; read that ruling first.

## 5 — A REAL, LIVE CONCURRENCY INCIDENT, NAMED PLAINLY

While committing the boot-identity-check doctrine, a background stream's
own `git checkout` (in the SAME shared `org` working directory, since it
was not dispatched with worktree isolation) silently switched the active
branch mid-commit — Master's commit landed on the stream's own branch
instead of the intended one. Caught quickly (a transient `git cat-file`
lookup failure was the tell), recovered cleanly with `git branch -f`
(moves a ref only, touches neither the working tree nor the index, so the
live stream's own 337-file staged work was never disturbed), pushed
safely. No data lost. **Lesson for next time, stated plainly rather than
left implicit**: a stream doing real, substantial multi-file work in the
shared `org` clone should be dispatched with `isolation: "worktree"` if
Master intends to do ANY work in that same directory concurrently — this
session judged (wrongly, once) that a "just add a few doctrine lines"
dispatch didn't need isolation, then went and used the same directory
itself moments later.

## 6 — CARRIED FORWARD, STILL GENUINELY OPEN

- **`RULING-361` and `RULING-362` both said a formal Sparring cosign was
  owed — neither has one, still, third time this is named** (`SOW-2`
  named it once already). `RULING-360` and `RULING-365` both got real,
  independently-verified Sparring review before/during merge — these two
  did not get the SAME formal cosign treatment. Real gap.
- **`prevent_self_review: false`** on zero-employee's `pypi` Environment —
  **fifth session naming this now** (SOW-1 2026-08-21, -SOW-2, this
  session's own zeo-release SOW-15/16, this session's own SOW-2, now
  here). Still real, still the operator's own call.
- **`zeocore-quackverse-migration-tail`** (§4) — real, scoped, ruled,
  never built.
- **`RULING-361`'s own minimal-relay authorization** (a follow-on charter
  to build the name-registry + `codex queue` wrapper) — still never
  chartered.
- Everything named in `SOW-2` §7 not repeated above (the `RULING-347`
  cosign follow-ups, the Sparring-per-project org-scope-cosign
  sub-question) — untouched again, still real if it comes up.

## 7 — HOW TO VERIFY THIS HANDOVER RATHER THAN TRUST IT

`zeo --triage .` for the current open-question list. `gh pr list -R
<repo> --state open` on each of the 5 repos named in §1 — check each
open PR's own branch name/author before assuming it's yours to act on,
same as this session had to do three times. `curl
https://pypi.org/pypi/zero-employee/json` for the real live version.
`RULING-360`, `RULING-361`, `RULING-362`, `RULING-365` for full reasoning,
not this summary. `gh api repos/<owner>/<repo>/actions/runs/<id>/
approvals` — the ONE correct endpoint for checking whether a production
publish genuinely required and received human approval; a status poll or
job-step log will mislead you, as this session's own predecessor found
out the hard way (see `SOW-2` §3). `zeo seat` from inside any of the 7
repos named in §3 to confirm the two-account setup is genuinely live, not
just described here.

## Channel audit

All rulings, charters, and decisions this session made are filed in the
corpus, cited above by artifact — none exist only in chat. Every real
mistake this session made — the wrong zeocore-collision premise, the
false "committed" claim in `RULING-365`, the shared-worktree collision —
is filed in the record where it happened, corrected in place, not
smoothed over or omitted from this handover. This handover itself is the
final filing.

— GOVERNANCE Master, 2026-08-22
