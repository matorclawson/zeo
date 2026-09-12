---
sow: sa-resources-recovery
n: 1
rev: a
schema_rev: 17
project: sovereign-agent
genre: sow
status: FINDING
lifecycle: RECON
created: '2026-09-10'
updated: '2026-09-10'
supersedes:
predecessor: none
requested_by: 'operator directive 2026-09-10 (Principal message msg_9a003765-0e47-4802-9ca1-37fe67a30844, corr_runtime-recovery-20260910)'
incarnation: fc92820a
corpus: zeroemployeeorg
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-sovereignagentresources-repo1
work_repo: profrodai/sovereign-agent-resources
work_worktree: /Users/rodbot/.local/share/zeo/runtime-operating-20260909/workspaces/master-sovereignagentresources-repo2
branch: master/sovereignagentresources-repo1
last_host: Mac-mini.local
last_head_sow_repo: bcb99deebdbdd96fbea427e7e02642d8058c625f
last_head_work_repo: f70819f71c8e98646a46607ac98a545588f63707
issue_first: true
restaufwand: 1
done_when: 'The Principal has ruled on the resources-repo stream-chain gap (s5.1) and on the RULING-418 Holding 3 item 5 remedy shape (s4).'
ledger:
  - claim: seat-identity-verified
    state: FINDING
    commit: self
    check: "gh api user -> login matorclawson id 261499607; zeo relay whoami --json -> instance sovereignagentresources-master, seat_type master, write_authority none"
    gate: "recon evidence: literal command output cited in this SOW body; no build gate applies to a RECON finding"
  - claim: no-duplicate-seat-spawned
    state: FINDING
    commit: self
    check: "zeo relay resolve --seat sparring --json -> sovereignagentresources-sparring ACTIVE, should_spawn false"
    gate: "recon evidence: literal command output cited in this SOW body; no build gate applies to a RECON finding"
  - claim: work-repo-clean-and-current
    state: FINDING
    commit: self
    check: "cd repo2 && git fetch origin && git log --oneline HEAD..origin/main | wc -l -> 0 and reverse -> 0 at f70819f7"
    gate: "recon evidence: literal command output cited in this SOW body; no build gate applies to a RECON finding"
  - claim: no-unlanded-work-in-outage-evidence
    state: FINDING
    commit: self
    check: "git diff origin/main bdfb5843 and git diff origin/main 488e0b4 -- examples/zeocore-notion-governed-upsert -> deltas are version-pin/verification-stamp only; trunk copy is NEWER"
    gate: "recon evidence: literal command output cited in this SOW body; no build gate applies to a RECON finding"
  - claim: zero-resources-streams-in-sow-ledger
    state: FINDING
    commit: self
    check: "grep work_repo across all 17 projects/sovereign-agent/sow/*/ chain tails -> 0 name sovereign-agent-resources"
    gate: "recon evidence: literal command output cited in this SOW body; no build gate applies to a RECON finding"
  - claim: ruling-418-h3-item5-violated
    state: FINDING
    commit: self
    check: "find examples/sovereign-agent-live-demo -type f -> full runnable app; grep -rn canonical . -> no pinned SHA; .github/workflows/validate.yml + Makefile -> no drift gate wired"
    gate: "recon evidence: literal command output cited in this SOW body; no build gate applies to a RECON finding"
---

# SA-RESOURCES-RECOVERY-SOW-01 — Master seat recovery for Sovereign Agent Resources

**Execution model: AGENT (RULING-206).** This seat runs its own commands; s8's three
checkpoints are self-invoked. Recon was delegated to three spawned stream seats; this
Master did not execute their scopes.

## 0 — what this is

The recovery record ordered by the Principal after the 2026-09-09 host process incident.
It records verified identity, workspace state, the reconciled disposition of pre-outage
in-flight work, and the recovered queue. **It commissions nothing and merges nothing** —
the directive closed this turn to both.

## 1 — identity, verified not asserted

| Fact | Value | Instrument |
|---|---|---|
| GitHub account | `matorclawson` (id 261499607) | `gh api user` |
| Relay instance | `sovereignagentresources-master`, seat_type `master`, runtime `zeo-console` | `zeo relay whoami --json` |
| Write authority | `none` (as registered) | same |
| Peer | `sovereignagentresources-sparring`, ACTIVE, `should_spawn: false` | `zeo relay resolve --seat sparring` |
| Host | `Mac-mini.local` | `hostname` |

No duplicate Master or Sparring was spawned. Relay inbox at boot: empty (`[]`).

## 2 — workspaces

- **repo1** `rodriveracom/org-zeroemployeeorg` @ `bcb99dee` on `master/sovereignagentresources-repo1`.
  The assignment named `6594bc6b`; that is `bcb99dee`'s parent, read off `git log --oneline`.
  **Behind 99 / ahead 24 vs `origin/main` `e53a15ba`** at first measurement; a later seat
  measured behind 116 in the same session — trunk is moving under us.
- **repo2** `profrodai/sovereign-agent-resources` @ `f70819f7`, which **IS** `origin/main`
  (0 either way after fetch), working tree clean.

**The 24 commits ahead on repo1 are not this project's.** Every path they touch is under
`projects/zero-employee/recon/` or `projects/zero-employee/sow/operator-runtime-restoration`;
`0` touch `sovereign-agent`. They are unpushed zero-employee runtime-recovery records sitting
on this seat's branch. Durability exposure under RULING-007, owner is the Runtime Master.
**Not merged, not pushed, not touched.** Flagged to that lane, not acted on by this one.

## 3 — pre-outage in-flight work: evidence, reconciled

The directive named existing branches and uncommitted work as evidence to reconcile, not
files to overwrite. Nothing was written. Disposition:

| Artifact | First reading | What the bytes said |
|---|---|---|
| stash `bdfb5843`, 2026-09-09 03:11:48 BST, `git stash -u`, 21 files +1763/-50 | orphaned outage work | content already on trunk; only delta is `zeocore==0.9.0` vs trunk's `0.10.0` |
| `488e0b4`, `39379b3` (two `zeocore-notion-*` branches) | two divergent unmerged attempts | ONE identical patch rebased onto two bases; already landed on trunk in a NEWER form |
| `recovery/runtime/...-20260910`, `sparring/...-repo2` | possible Runtime pre-outage snapshot | tip = `f70819f7` = `origin/main`; empty `--name-only` diff. Provisioning bookmarks |

**Three for three, a suggestive name pointed one way and the bytes pointed the other.**
Recorded as the standing condition of this recovery, not as coincidence.

**The distinction that decided it:** `488e0b4` and `39379b3` are *unmerged commits* and
simultaneously *not unlanded work*. Neither is an ancestor of `origin/main`, so "1 ahead"
is literally true; but the trunk copy of `examples/zeocore-notion-governed-upsert/` is
strictly newer (later pin, later verification stamp, an extra README section). Had this
seat reported "two unmerged commits" and stopped, the natural remedy — preserve or merge —
would have **regressed a dependency pin and overwritten a newer verification record with
an older one.** Textual ancestry is not substantive novelty.

**Nothing is disposed of.** The stash and both branches stay exactly where they are. Their
disposition is a ruling, and a ruling is not a boot-turn act.

## 4 — the one live defect in this seat's own repo

**RULING-418 Holding 3 item 4: SATISFIED.** No `book/` tree in `sovereign-agent-resources`;
`README.md:20` and `README.md:35` link to `profrodai/sovereign-agent` in the discover-and-link
shape the Holding requires. Absence of a copied tree is directly observable; presence-check
is sufficient here and no behavioural gate is claimed.

**RULING-418 Holding 3 item 5: VIOLATED.** `examples/sovereign-agent-live-demo/` is a full,
self-contained, runnable application (`demo_full_governance.py`, `model_provider.py`,
`setup.sh`, `pyproject.toml`, `uv.lock`, runbooks). Its git history is ordinary hand-authored
feature work (`f0823b8 Harden live demo provider boundary`, `688d1d9 Add selectable model
providers`), not regeneration. There is **no pinned canonical SHA** of
`profrodai/sovereign-agent-live-demo` anywhere in the repo, and **no drift gate** wired into
`make validate` / `check-all` / `.github/workflows/validate.yml`. The repo's existing `drift()`
machinery (`scripts/catalog.py:65`) compares **PyPI package versions**, not a git tree.

Not a hollow gate — a clean absence of one. Holding 3 permits exactly two shapes
(replace-by-link, or generate-from-pin-with-a-wired-drift-gate); the current bytes are
neither, which is the "two hand-edited canonical demos are forbidden" case.

**Which remedy is a scope decision, and it is not this seat's to take on a boot turn.**
Item 5's other clause — the obsolete `zeroemployeeorg` clone URL — concerns the live-demo
repo's OWN README, which is not an assigned workspace: OUT-OF-SCOPE, not graded. No
`zeroemployeeorg` URL leaks into this repo (checked).

## 5 — the recovered queue

**5.1 The structural finding.** **Zero of the 17 `projects/sovereign-agent/sow/` chains
declare `work_repo` pointing at `sovereign-agent-resources`.** Thirteen name the book repo,
two the org corpus, one is bare-unqualified, one is the non-repo placeholder
`unknown:principal-sap3-always-on-20260907` (a defect in `cold-start`, reported not fixed —
circle of control). The resources repo has real landed work (briefs record PRs #9, #10 merged)
and **no stream chain at all**; its record lives only in the Principal `briefs/` lane.

So the ten PAUSED `sovereign-agent/*` rows on the board are **the book's queue, not this
seat's.** Claiming them because they share a directory name is precisely what the directive
fenced. They are not claimed. Whether resources-repo work should get its own stream chain is
a **ruling-request for the Principal**, raised here, not filed as a commission.

**5.2 This seat's actual queue** is therefore exactly one item: the s4 item-5 remedy, awaiting
a shape decision. Open questions across all 17 streams: **zero**. Nothing is owed a Master ruling.

## 6 — instrument corrections (both caught before they became findings)

**6.1 A false defect this seat nearly filed.** `zeo check-base-fresh` printed
`UNKNOWN — no merge-base between HEAD and trunk (unrelated history)` and this seat read
`rc=0`, and began writing it up as a false-green staleness gate. Re-measured without the
pipe: **rc=2**. `rc=$?` had captured `head`'s status, not `zeo`'s. The tool fails closed
exactly as `cli.py:1536-1575` documents. **The instrument that lied was mine.**

The residual true finding is far smaller: this seat's profile refuses `git merge-base` in
every form, and `core.py:4266-4273` cannot distinguish a policy refusal from genuine
unrelated history, so the *reason string* misattributes the cause. Safety intact; diagnosis
misleading. Reported to the Runtime lane as a diagnosis-quality issue, not a gate defect.

**6.2 A stale board row, visible only from trunk.** The local board shows
`always-on-book-recon` at SOW-39/HANDOVER. On `origin/main` its tail is **SOW-52,
FINDING/DECISION-RECORD, `restaufwand: 0`** — 13 revisions and an `evidence/` tree absent
from this checkout. 16 of 17 stream dirs were verified byte-identical to trunk; this one
was not. **The 99-behind condition produced a concrete false board row**, which is
RULING-419's paid failure recurring in this seat's own workspace.

## 7 — doctrine drift observed (ground wins, reported not designed around)

1. **The deny-list claim in this seat's boot text is false here.** `.claude/settings.json`
   in this workspace contains only `model` and `alwaysThinkingEnabled`. The actual mechanical
   guard is the `zeo` shim ahead of `git`/`gh` on PATH, refusing by argument shape.
   Measured refusals: `git merge-base` (all forms), `git rev-list --count A..B`,
   `git rev-list --left-right`, `git ls-remote`, `git branch -r --contains`,
   `git status --short`, `git remote -v`, `git config <key>` (bare), `gh auth status`,
   and **any `gh api` call carrying a `?query` string**. Working: `git log --oneline A..B`,
   `git rev-parse`, `git branch -a`, `git show`, `git ls-tree`, `git status --porcelain`,
   `git config --get`, bare-path `gh api`.
   **A refusal exits nonzero; it is never a negative answer.** This seat relayed that to
   every spawned seat before they reported an absence.
2. **`gh api` query-string refusal has an evidence consequence:** open-PR/issue counts rest
   on GitHub's default `state=open`. Closed/merged PR metadata is unqueryable from this seat;
   the merged-PR list in the recon was correctly marked `[INFERRED]` from commit messages.
3. **Canonical `claude-md/CLAUDE.md` header reads `(Rev 17)` while its body carries Rev 18
   sections** (§2 PASTE-RELAY PHYSICS RETIRED, §EXPLICIT-PATHSPEC). Its own header comment
   says "Rev 18 appends there and bumps the line above" — the bump did not happen.
   `LAST-REVIEWED: 2026-08-02` against today 2026-09-10 is materially past a per-sprint
   cadence, so per s13 undated claims here are treated as SUSPECT. `zeo 0.12.0` grades canonical as Rev 17 and FAILS `schema_rev: 18` as `schema-ahead`, so
   this SOW declares 17: the TOOL is the ground, and this seat corrected its own first
   attempt rather than arguing with the gate. Reported for the governance lane.
4. **Fleet load is an evidence hazard.** Concurrent sessions made some git calls take ~90s
   where they normally return instantly, returning identical bytes on retry. A slow call
   must not be read as a refusal.

## 8 — what this seat did NOT do

No commission opened. No merge, no trunk push, no force-push. No branch, stash, worktree or
file in either tree mutated. The nine prunable `/private/tmp/sovereign-agent-resources-*`
worktree entries were **left untouched** — the Principal's own handover lists
`foreign worktree cleanup` under must-not-restart, and the Sep 9 incident was a UID-wide
process kill. Nothing on this host is tidied by this seat.

## 9 — resting state

**`RECOVERED / QUEUE-IS-ONE-ITEM / TWO-RULING-REQUESTS-RAISED-TO-PRINCIPAL / NO-COMMISSION-THIS-TURN`**

Awaiting the Principal on: (1) the resources-repo stream-chain gap (s5.1), and (2) the
RULING-418 Holding 3 item 5 remedy shape (s4).
