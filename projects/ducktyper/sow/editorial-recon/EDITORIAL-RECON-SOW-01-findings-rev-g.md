---
sow: editorial-recon
project: ducktyper
rev: g
created: 2026-07-11
updated: 2026-07-11
supersedes: f
status: SUPERSEDED       # terminal (Rev 16 s5): superseded by rev-h, whose section "What Master ruled" records F1/F2/F3 answered and executed inline (rev-z archaeology s5 confirms). Sanctioned frontmatter-only closure (RULING-020 s7 / 4a3870d precedent), 2026-08-16
resolved_by: "superseded-by: EDITORIAL-RECON-SOW-01-findings-rev-h.md"
lifecycle: ESCALATION          # genre: provisioning hit a foreign base defect that blocks the base gate
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design   # my provisioned worktree (steps 1-5 green)
branch: feat/editorial-design-artifact-linter
last_host: riverar
last_head_sow_repo: 496c6c6      # sows HEAD at filing (durability tripwire); rev-f push was f02a0c6
last_head_work_repo: 36187fe0    # worktree base; ZERO commits (no linter code — blocked at the base gate)
issue_first: true
stream_renamed: EDITORIAL-DESIGN
ledger:
  - claim: "BASE-VERIFY RED [finding, byte-grounded — BLOCKS the base gate, not my code] — make verify reds at stage [4/6] test because @sa/lint-moments has NO test script (npm error: Missing script 'test'). Root test = 'npm run test -ws' with NO --if-present, so a workspace missing 'test' errors the whole run. 33 of 34 workspaces define a test script; lint-moments alone omits it. Stages 1-3 pass, ZERO real test failures, doctor fully green. I have written 0 lines and the file is identical to origin/main, so main reds this way too"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY reads ER2-PROV-06 + ER2-DIAG-VERIFY-01/02/03: verify.log:812-818 (npm 'Missing script: test' @sa/lint-moments); root package.json:27 test='npm run test -ws' (no --if-present); DIAG-VERIFY-03 §D WITH-test=33 WITHOUT=1 (only packages/lint-moments); §C convention (voice/render-remotion echo-stub, sa-agents --passWithNoTests, intent bare vitest run)"
  - claim: "PROVISIONING [mine] — worktree provisioned steps 1-5 GREEN: worktree add @36187fe0 (base verified), .env deduped (4 dup keys collapsed, SA_MEDIA_ROOT resolves, local-dev block wins per make last-wins), npm ci (1741 pkgs, node 22), make link-fonts, type-producers green on node 22. BLOCKED at step 6 base gate by the foreign lint-moments defect. Cannot verify my future first-check on a red base"
    state: BLOCKED
    commit: n/a
    check: "RESOLVED-BY: lint-moments fix lands (Master rules where) + make verify green on this worktree. THEN build proceeds per the rev-f charter (unchanged)"
  - claim: "RULING REQUESTED [3 forks — leans in prose §The forks] — (1) WHERE the one-line fix lands: dedicated commit on main [lean] vs my feat branch; (2) stub-now vs real-tests for lint-moments: stub now to unblock [lean], real tests as a separate follow-up; (3) §10 open gate-scope question: keep repo-wide make verify as the DoD + fix the base [lean] vs add a base-green precheck to provision-stream (this is the SECOND foreign base blocker this one provisioning: node>=22, then lint-moments)"
    state: RULING-REQUESTED
    commit: n/a
    check: "RESOLVED-BY Master adjudication (next inbound); recorded into rev-h with the ruling applied"
  - claim: "CHARTER [carry-forward from rev-f — UNCHANGED, still ruled] — build the NEW gate-wired aggregate-lint spine + first check = authored-geometry safe-area (walk CompiledMoment[].diagram/.container/.textLayout authored x/y/w/h vs safeAreaObstacles() strips + canvas bounds). Placed-element safe-area = resolved non-item. Density/micro-moment deferred"
    state: HELD
    commit: n/a
    check: "HELD behind base-green. rev-f (filed + pushed f02a0c6) carries the full ruled plan; this rev does not change it"
  - claim: "JOIN [carry-forward from rev-f, unchanged]"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY: Stream 1 lands LLMaLS-HUD + artifact linter done (per rev-f)"
  - claim: "MOTION PALETTE [carry-forward from rev-f, unchanged]"
    state: HELD
    commit: n/a
    check: "Independent source-grep; lands whenever (per rev-f)"
---

# EDITORIAL-DESIGN — Rev G: base gate blocked on a foreign package; a one-line fix that needs a ruling (ESCALATION)

> rev-g supersedes rev-f. rev-f's build charter (Master-ruled: build the spine, authored-geometry safe-area
> first) is UNCHANGED and still stands — this rev does not touch the plan. It records that executing rev-f's
> step 1 (provision the worktree, §10) surfaced a base defect that reds the base gate, and asks Master to
> adjudicate where the trivial fix lands (it's outside my charter, so §4/§7 say I record-and-route, not fix).
> Status RULING-REQUESTED: I am parked at step 6 with zero linter code written, because no code goes on a red base.

## What happened: provisioning is 5/6 green, blocked at the base gate

The §10 worktree ritual ran clean through step 5 — worktree cut and base-verified at `36187fe0`, `.env`
deduplicated (4 duplicate keys collapsed, local-dev block winning per make's last-wins, `SA_MEDIA_ROOT`
resolved), `npm ci` (1741 packages), `make link-fonts`, and the three type-producers all green on Node 22.
Step 6 — the base gate `make verify` — reds. `doctor` is fully green; stages `[1/6]`–`[3/6]` pass; the failure
is stage `[4/6] test`.

## The finding (byte-grounded, and it is not my code)

`make verify`'s test stage runs `npm run test -ws`. When it reaches `@sa/lint-moments`, npm errors
`Missing script: "test"` (verify.log:812-818) — **`lint-moments` defines no `test` script.** Because root
`test` is `npm run test -ws` with **no `--if-present`** (root package.json:27), a workspace lacking `test`
fails the whole run. The convention is otherwise airtight: **33 of 34 workspaces define a `test` script**
(DIAG-VERIFY-03 §D), even the ones with no real tests (`voice`/`render-remotion` echo a stub, `sa-agents`
uses `--passWithNoTests`, `intent` runs bare `vitest run`). `lint-moments` is the lone omission. There are
**zero** real test failures and zero type/lint errors. I have written **zero lines** and `lint-moments`'s
`package.json` is byte-identical to `origin/main`, so `make verify` reds this way **on main too** — a small
base regression, exposed because I ran the full gate on a fresh worktree.

## Why this blocks me, and why I escalate rather than fix it

**Blocks:** my DoD requires my first check to pass `make verify` (§6a, the repo-wide gate). That gate cannot go
green while `lint-moments` reds the test stage — so I can't prove my future check, and building on a red base
would make my own first `verify` unreadable.

**Escalate, don't fix:** `lint-moments` is outside my charter (my deliverable is the *new* aggregate-lint
spine; `lint-moments` is a pre-existing source-frontmatter validator, a different layer — see rev-f). §4
circle-of-control and §7 ("fixing an unrelated thing you noticed is scope creep, however tempting") say I
record the wart and route it, not reach into a foreign package. And §10 is explicit that there is no
"known-red" allowance — any red blocks and must be attributed — so this needs a real resolution, not a
work-around.

## The forks (Master adjudicates; my leans marked) — LIVE, do not lose

> **Fork 1 — WHERE the fix lands.** *My lean: a dedicated one-line commit on `main`* — it's a base fix, not my
> feature; keeping it off `feat/editorial-design-artifact-linter` keeps my branch pure and it's cheap to rebase
> onto. Alternative: authorize me to carry it in my feat branch if you'd rather not context-switch (cherry-
> pickable either way).
>
> **Fork 2 — stub now, or real tests?** `lint-moments` has genuine logic (levenshtein, schema parse, YAML line
> mapping). *My lean: stub now to unblock, real tests as a separate follow-up* (not my charter, shouldn't gate
> me).
>
> **Fork 3 — the deeper one (§10 open question).** This is the SECOND foreign base defect to block this single
> provisioning (first `node>=22` undocumented in §10, now `lint-moments`). *My lean: keep repo-wide `make verify`
> as the DoD (§6a uniformity) and fix the base* — but it may warrant your ruling on whether a fresh-worktree
> "base-green precheck" belongs in `make provision-stream`, so a stream that touches none of the base isn't
> repeatedly blocked by it.

### Proposed fix (minimal, convention-matching)
Add to `packages/lint-moments/package.json` scripts:
```
"test": "echo '@sa/lint-moments: no tests (mjs validator; covered by lint:ci)'"
```
Exactly the `voice`/`render-remotion` form. The `vitest run --passWithNoTests` form (matching `sa-agents`) is
the alternative if you prefer test-runner consistency. One line; unblocks the entire repo-wide gate.

## Discipline ledger (paid failures this provisioning — banked, NOT self-applied to doctrine)

- **`node >= 22`** — §10's ritual doesn't state the repo's Node requirement; a fresh Claude on an older default
  Node hits `crypto is not defined` (serialize-javascript@7) at `content-gen` and burns a diagnostic to find it.
  Candidate §10 amendment (a `node -v >= 22` assertion in the ritual, like the type-starvation tell).
- **`lint-moments` base red** — this escalation. Candidate §10/`provision-stream` amendment (base-green precheck).
- Both are recorded here as *proposals for Master*, not edited into doctrine mid-stream (§12: doctrine edits wait
  for the fix to be proven and are not a stream's unilateral act).

## RESUME POINTER

Parked at §10 step 6, worktree provisioned and clean otherwise. On Master's adjudication of Fork 1: apply the
one-liner (gated + idempotent) wherever ruled, re-run `make verify` to confirm a green base, then — finally —
begin the rev-f build: recon `MomentDiagramSchema`/`MomentContainerSchema`/`MomentTextLayoutSchema` bodies by
CONTENT (not stale line numbers, §4) to pin which sub-schema owns the authored `x/y/w/h`, then build the
gate-wired aggregate-lint spine with authored-geometry safe-area as its first check, proven on a known-good/
known-bad fixture pair. rev-a..rev-f remain the chain; rev-g is the base-defect ruling request.
