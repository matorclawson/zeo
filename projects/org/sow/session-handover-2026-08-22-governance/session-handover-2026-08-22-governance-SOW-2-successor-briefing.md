---
sow: session-handover-2026-08-22-governance
project: org
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-22
updated: 2026-08-22
supersedes: 1
status: HANDOVER
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: multiple — see body, one section per repo touched
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini
requested_by: "operator, live in-session 2026-08-22: 'we will do it first
  with you, provide a handover sow for your successor'"
resolved_by: null
done_when: "N/A — this filing's own job is to exist as the successor's
  entry point, not to close a work item."
restaufwand: 3
next_three_acts:
  - "File the formal Sparring cosigns RULING-361 and RULING-362 both said
     were owed and neither ever got — a real, named gap this session
     leaves open, not a formality. Route both back to Sparring the same
     way RULING-360's cosign was actually obtained (a dedicated round,
     genuine independent re-verification, filed as its own artifact)."
  - "Decide prevent_self_review: false on zero-employee's pypi GitHub
     Environment — named for a FOURTH session now (SOW-1 2026-08-21,
     -SOW-2, this session's own SOW-15/16 release closeouts, this
     handover). Still real, still the operator's own call."
  - "RULING-358's still-unbuilt compat resolver (music/sfx manifest
     path fork) — real, ruled, dispatchable work in ducktyper, verified
     genuinely unbuilt this session (§2's own dispatchable item), never
     picked up."
ledger:
  - claim: session-shipped-a-real-review-mechanism-two-releases-a-doctrine-reconciliation-and-caught-its-own-mistakes-twice
    state: SHIPPED
    commit: "see per-repo sections below — every commit independently
      re-verified by Master before landing or relaying, including a
      self-caught wrong finding (a fabricated 'gate did not fire' claim
      in a release closeout, corrected live after the operator directly
      challenged it) and a real defect a genuinely independent Sparring
      review caught and blocked before merge (a false gitignore-safety
      claim in zeo seat's own first draft)"
    check: "gh pr list --state open across all 5 actively-protected
      repos -> 0 everywhere, re-run fresh at filing time, not trusted
      from an earlier check this same session; zeo --version -> 0.7.0,
      matching curl https://pypi.org/pypi/zero-employee/json's own live
      read; zeo --triage . -> NEEDS MASTER 0/0, INTAKE 0 open"
    gate: "gh pr list (5 repos); curl pypi.org/pypi/zero-employee/json;
      zeo --version; zeo --triage ."
---

# SOW-2 — Successor briefing: RULING-360/361/362, two real releases (v0.6.0 → v0.7.0), the two-account review mechanism actually built and proven

## 0 — THE ONE-PARAGRAPH VERSION

Continued from `session-handover-2026-08-22-governance-SOW-1` (that
session's own handover, same day — this is a same-day continuation, not a
fresh session cold-starting). Reconciled a real, live doctrine conflict
between `RULING-324`'s trunk-only pre-commit gate and `RULING-359`'s
session-branch cadence (`RULING-360`), ruled on the `codex-relay-
architecture` design fork the prior handover left open (`RULING-361` —
doctrine fix shipped immediately, minimal relay authorized for later, MCP
server/worktree/persona work deferred pending real usage signal), and
built + shipped a REAL, working two-account GitHub review mechanism
(`RULING-362`, then generalized into `zeo seat`, a real open-source
feature — v0.7.0) to replace the toggle-workaround the operator correctly
called "review theater." Shipped two real PyPI releases (v0.6.0, v0.7.0),
each following the full documented checklist, each independently DoD-
verified against genuine production PyPI. **Caught two of its own real
mistakes this session, both self-corrected rather than left standing**:
a fabricated "the production gate didn't fire" finding (the operator
challenged it directly; re-investigation found the real, authoritative
API endpoint I'd never checked, and both this release AND the prior one
had genuine human approvals all along), and a Sparring review that first
overreached on its own finding before correcting itself on re-review. A
genuinely independent Sparring review (running as a real, separate
`profrod-ai` GitHub identity — not this session's own Master voice)
BLOCKED a real PR (`zeo seat`) before merge, found 3 real bugs via actual
mutation testing, the most serious being a false safety claim that would
have let a user commit real GitHub account credentials to a public repo.
**All 5 actively-protected repos: 0 open PRs, verified fresh at filing
time.**

## 1 — WHERE EVERY REPO STANDS RIGHT NOW, VERIFY THIS YOURSELF FIRST

Don't trust this table — re-run these yourself as your own first act,
same discipline SOW-1 already asked of you:

```
rodriveracom/org-zeroemployeeorg (the corpus, formerly zeroemployeeorg/org)
  main, 0 open PRs (was 4 mid-session — #13/14/15/16 RULING-360 chain,
    #17 RULING-361, #18 intake closeout, #19/20 v0.6.0 release + its own
    self-correction, #21 v0.7.0 release closeout — ALL merged, verified
    fresh via `gh pr list --state open` at filing time)

zeroemployeeorg/zero-employee
  main, 0 open PRs. Live PyPI version: 0.7.0 (confirmed via
  `curl https://pypi.org/pypi/zero-employee/json`, not the local
  install's own --version alone, though both agree). #6 (RULING-360
  code fix), #7 (RULING-361 templates), #8 (v0.6.0 release), #9 (zeo
  seat — merged only after a real Sparring CHANGES_REQUESTED round),
  #10 (v0.7.0 release) — all merged.

rodriveracom/ducktyper
  main, 0 open PRs. #67 (dt doctor symlink-check teeth, RULING-358 §3),
  #68 (RULING-361 template distribution) — both merged.

rodriveracom/org-ducktyper-ai
  main, 0 open PRs. #3 (the ORIGINAL Sparring trunk-gate-deadlock finding
  that started RULING-360's whole chain — reviewed and merged by
  profrod-ai's real identity, not self-approved), #4 (RULING-361
  templates) — both merged. `.zeo/seats.toml` now configured on this
  machine (see §6).

rodriveracom/org-profrodai
  main, 0 open PRs. #3 (RULING-361 templates) merged. `.zeo/seats.toml`
  now configured on this machine (see §6) — this repo's own `.zeo/` was
  NOT gitignored before `zeo seat init` ran here (real, live proof the
  RULING-362/zeo-seat gitignore fix does real work, not just a fixed
  test).
```

**Every claim above independently re-confirmed by Master, this session**
— `gh pr list --state open` re-run fresh on all 5 repos at filing time,
not carried forward from an earlier check in the same session.

## 2 — THE FULL RULING LEDGER THIS SESSION (chronological)

| Artifact | What it did | Status |
|---|---|---|
| `RULING-360` | Reconciles `RULING-324`'s trunk-only pre-commit gate vs. `RULING-359`'s session-branch cadence — the gate demotes from fail-closed block to a warning. Found because `org-ducktyper-ai` PR #3's own Sparring session hit the live deadlock filing its own handoff. Sparring-reviewed and co-signed (with one real amendment, landed) BEFORE merge. | Shipped, merged, code fix live on real PyPI since v0.6.0 |
| `RULING-361` | The `codex-relay-architecture` design fork SOW-1 left open. Ships the zero-cost doctrine fix ("seat names are constructors, not addresses") immediately in both canonical seat files + all scaffold templates + every installed copy across 5 repos. Authorizes a narrowly-scoped minimal relay for later (name registry + `codex queue`/`resume` wrapper), explicitly defers the MCP server/worktree/persona/skills work pending real usage friction. Sparring-reviewed before ruling (independently re-verified the single most load-bearing claim against raw Codex rollout JSONL bytes). | **Ruled and doctrine-distributed, but NO FORMAL COSIGN WAS EVER FILED** — see §7, real gap |
| `RULING-362` | `profrod-ai` becomes a real, live, separately-authenticated GitHub identity for Sparring — retires the `required_approving_review_count` toggle-workaround the operator correctly called "review theater" (nobody was reviewing, a number just moved down and back up). Proven working THIS session: 9+ real approvals across every PR from this point forward, each with a substantive written body. | Shipped, then GENERALIZED into `zeo seat` (v0.7.0), a real open-source feature, per direct operator instruction ("this shouldn't be hardcoded... a public repo... others should be able to do the same"). **No formal cosign filed** — see §7 |
| `zeo seat` build | The generalized, org-agnostic version of `RULING-362`'s mechanism: `zeo seat init`/`use <name>`/bare, a `.zeo/seats.toml` config any org edits with their own accounts, zero hardcoded identity anywhere in the shipped code. | Shipped v0.7.0, live on real PyPI, Sparring **BLOCKED it once** (real `CHANGES_REQUESTED`, 3 real bugs found via mutation testing) before it merged — see §3 |
| `zeo-release SOW-15` (v0.6.0) | Real release: `--codex` persona-install fixes, the `RULING-360` gate fix, `RULING-359`/`361` template distribution. Filed a wrong finding ("the production gate didn't fire") that the operator directly caught and challenged; corrected in place, wrong claim left visible and labeled, not hidden. | Shipped, live |
| `zeo-release SOW-16` (v0.7.0) | `zeo seat` released. Used the CORRECT approval-check methodology this time (`gh api .../approvals`, not coarse polling or job-step logs), per SOW-15's own self-correction. | Shipped, live |
| `sa-media-doctor-symlink-check` (ducktyper) | RULING-358 §3's dispatched check turned out to ALREADY EXIST (landed `ducktyper@2df3e512`, 2 days before `RULING-358` was even filed — the original recon looked in the wrong file). Added the one real gap: integration-seam tests. Master's own earlier closure note claiming it was unbuilt was WRONG and self-corrected in the record. | Shipped, merged |
| 3 stale `NEEDS MASTER` closures | `compose-phase9-merge-review-SOW-1`, `sa-media-restructure-SOW-5`/`-SOW-6` — all three questions were already answered by prior rulings/merged work, never marked closed. Closed mechanically, verified against real commit history first. | Shipped, merged |

## 3 — A REAL SELF-CORRECTION, WORTH READING IN FULL: THE OPERATOR CAUGHT MASTER BEING WRONG, TWICE, AND BOTH TIMES IT HELD

**Instance 1 — the fabricated "gate didn't fire" finding.** `zeo-release
SOW-15`'s first draft claimed `v0.6.0`'s production PyPI publish shipped
without a human approval, root-causing it to `prevent_self_review: false`.
The operator directly challenged it: *"we had to manually approve on
github to run the workflow for the pypi release, so i don't know what you
mean here."* Re-investigated rather than defended: the claim was built
from two wrong artifacts (a coarse ~15s status poll that never happened to
catch a fast `waiting` state; a job-step log that doesn't surface the
environment-approval event at all). The correct, authoritative endpoint —
`gh api repos/<owner>/<repo>/actions/runs/<id>/approvals` — was never
checked. Run against BOTH the challenged release and its own precedent:
identical real approvals from `rodriveracom` on both. There was never a
difference. Corrected in place, wrong claim left visible and labeled
(`state: CORRECTED` on the ledger entry, a full explanation appended), not
silently edited away. **This exact correct methodology is what `SOW-16`
used from the start** — checked the endpoint returned an empty array while
the run was genuinely waiting, then confirmed the real approval landed,
both independently, not taken on the operator's chat message alone.

**Instance 2 — Sparring catching its own overreach.** Reviewing `zeo
seat`'s bugfix commit, Sparring's own re-verification found that ITS OWN
first-pass finding had overreached: `zeo hooks install` genuinely DOES
gitignore `.zeo/` (via a real, pre-existing mechanism,
`ensure_board_gitignore`) — the real, narrower gap was `zeo seat init`
run standalone. Folded that correction back into the shipped test code's
own docstring rather than let a known-wrong claim stand just because it
didn't block the underlying fix.

**If you inherit nothing else from this session, inherit this: being
wrong and catching it, in public, in the record, is not a failure this
org's own discipline treats as embarrassing — it's the discipline
working.** Read `zeo-release SOW-15`'s own CORRECTION section and
`org-ducktyper-ai`'s `SPARRING-COSIGN-RULING-360...` for what that looks
like in practice, not just as a stated rule.

## 4 — THE REAL REVIEW MECHANISM: BUILT, PROVEN, THEN SHIPPED AS AN OPEN-SOURCE FEATURE

The operator watched `RULING-360`'s own PRs land via a
`required_approving_review_count` toggle (an admin drops it to 0, merges,
restores it to 1) and named exactly why that's wrong: *"we aren't really
doing any review, we are just lying to ourselves."* Fixed properly:
`profrod-ai` is now a real, separate, `write`-permission GitHub
collaborator on all 5 repos, its own isolated SSH key + `gh` auth on this
machine, proven working by 9+ real approvals this session — including
BLOCKING a real PR once (`zeo seat`, found 3 real bugs via mutation
testing) and requiring genuine re-fixes before a second, real approval let
it merge.

The operator then correctly named that this couldn't stay hardcoded shell
config on one machine, for one org's own two private accounts, in a
public open-source repo. Built `zeo seat` in response — a real,
tested (27 new tests, `make verify` green), documented (`docs/seats.md`)
CLI feature any org can configure with their own accounts. Zero hardcoded
identity anywhere in the shipped code — confirmed by grep sweep, part of
this feature's own design contract.

**Set up live on this machine (matormini)**, this session, for real: `.zeo/
seats.toml` configured in all 3 corpora Master/Sparring actually work from
(`org`, `ducktyper-ai/org`, `profrodai/org`), `.zshrc` migrated to call the
real `zeo seat use master`/`zeo seat use sparring` instead of the ad hoc
`~/.config/zeo-seat-account.sh` script (deleted), `.tmux.conf`'s window-
name convention unchanged (it only ever propagated the window name, the
switching logic lived in `.zshrc`). Verify: `zeo seat` from inside any of
the 3 corpora should list `master (matorclawson)` and `sparring
(profrod-ai)`.

## 5 — THE `codex-relay-architecture` FORK, RULED (`RULING-361`)

Read `RULING-361` in full for the actual reasoning; the short version:
shipped the zero-cost "seat names are constructors, not addresses"
doctrine fix immediately (stops the one real, paid failure this org hit —
a Codex Master session spawning a fresh Sparring subagent and reporting
the result as a real consult), authorized a narrowly-scoped minimal relay
(name registry + thin `codex queue`/`codex exec resume` wrapper,
Master↔Sparring only — NOT the external review's full generic message-bus
spec) via a follow-on charter, explicitly deferred the MCP server,
`.codex/config.toml`, worktree lifecycle, persona shortening, and skills
conversion pending real usage friction — same right-sizing discipline
`RULING-359`/`360` already used, not building infrastructure from one
external opinion's enthusiasm (a re-pasted version of the same review
arrived mid-session with an added "only 3% quota left, go now" urgency
claim — correctly routed through the same review gate rather than
fast-tracked, per the operator's own direct confirmation when asked).

**The minimal relay itself is NOT built** — `RULING-361` only authorizes
a follow-on charter to build it, Sparring-reviewed before code lands. Real
work, still owed, not started.

## 6 — TWO-ACCOUNT SETUP ON MATORMINI, EXACT CURRENT STATE

```
~/.config/gh-matorclawson/   — matorclawson's real, isolated gh auth
~/.config/gh-profrodai/      — profrod-ai's real, isolated gh auth
~/.ssh/id_ed25519             — matorclawson's SSH key
~/.ssh/id_ed25519_profrodai   — profrod-ai's SSH key, registered on that account
~/.zshrc                      — sources `zeo seat use master`/`use sparring`
                                 based on $TMUX_WINDOW_NAME, at shell start
~/.tmux.conf                  — propagates window name into new panes;
                                 window named "sparring*" -> sparring seat
.zeo/seats.toml (3 corpora)   — org, ducktyper-ai/org, profrodai/org, all
                                 configured with the same [seats.master]/
                                 [seats.sparring] entries
```

`profrod-ai`'s `gh` token scope is broader than strictly minimal
(inherited `admin:public_key`, `gist`, `read:org`, `repo` from the OAuth
device flow) — named, not fixed, since it can't touch branch-protection
rulesets regardless (that needs repo/org ADMIN role, not token scope) so
the actual security boundary (can this identity approve its own work) is
intact either way.

## 7 — CARRIED FORWARD, STILL GENUINELY OPEN, NAMED FOR THIS SESSION

- **`RULING-361` and `RULING-362` both explicitly said a formal Sparring
  cosign was owed — NEITHER got one.** `RULING-360` did (a real, filed
  `SPARRING-COSIGN-RULING-360...` with one substantive amendment, landed).
  This is a real, plain gap, not a formality — both rulings are doctrine-
  level and cross-repo/cross-tool, the same bar that earned `RULING-360`
  its own dedicated cosign round. Named, not filed here, since a rushed
  cosign at session-close would be exactly the rubber-stamp this whole
  session's own discipline argues against.
- **`prevent_self_review: false` on zero-employee's `pypi` GitHub
  Environment.** Named in `session-handover-2026-08-21-governance-SOW-1`,
  carried through `-SOW-2`, carried through THIS session's own `SOW-1`,
  named again in `zeo-release SOW-15`/`SOW-16`, and now here. **Fourth
  session naming it. Still real, still the operator's own call, still
  not changed unilaterally.**
- **`RULING-358`'s music/sfx manifest compat resolver** — real, ruled
  (§2), dispatchable work in `ducktyper`. Verified genuinely unbuilt this
  session (direct grep, no compat-resolver function found anywhere) when
  correcting an earlier, wrong closure claim about a DIFFERENT part of
  the same ruling. Never picked up.
- **`RULING-361`'s own minimal-relay authorization** — a follow-on
  charter to actually build the name-registry + `codex queue` wrapper is
  named as owed, never chartered.
- **The board-cache CI gap `RULING-360` §5 names** — `zeo.yml` has no
  check on tracked board-cache files, so a commit that accidentally
  staged a generated board artifact isn't caught by CI. Named, not fixed.
- **`zeo doctor`'s `genre: design` validation gap** — `RULING-361` §6
  names this: the installed `zeo doctor` validator rejects a correctly-
  authored `genre: design` filing, reproduced against a sibling precedent
  filing with the identical failure. A future stream should charter the
  fix directly.
- **The other carried-forward items from `SOW-1`** (the `RULING-347`
  cosign's two small Sparring-flagged follow-ups on dormant-issue
  cleanup; the Sparring-per-project org-scope-cosign sub-question) —
  untouched again this session, still real if they come up.

## 8 — HOW TO VERIFY THIS HANDOVER RATHER THAN TRUST IT

Per this org's own standing discipline, applied to this document: `zeo
--triage .` in `org` for the current open-question list (will differ from
what's written above by the time you read it). `gh pr list -R <repo>
--state open` for each of the 5 repos named in §1, for the real current
PR state, not this table's snapshot. `curl
https://pypi.org/pypi/zero-employee/json` for the real live version.
`RULING-360`, `RULING-361`, `RULING-362` for the full reasoning behind
each decision, not this summary. `gh api repos/<owner>/<repo>/actions/
runs/<id>/approvals` if you ever need to check whether a production
publish run genuinely required and received a human approval — this is
the ONE endpoint that actually answers that question; a status poll or a
job-step log will mislead you, the way they misled this session once.
`zeo seat` from inside `org`/`ducktyper-ai/org`/`profrodai/org` to confirm
the two-account setup is genuinely live on this machine, not just
described here.

## Channel audit

All rulings, charters, and decisions this session made are filed in the
corpus, cited above by artifact — none exist only in chat. Two real
mistakes this session made are filed in the record where they happened
(`zeo-release SOW-15`'s own CORRECTION section; the `zeo seat` test
docstring's own correction), not smoothed over or omitted from this
handover. This handover itself is the final filing.

— GOVERNANCE Master, 2026-08-22
