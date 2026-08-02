---
sow: editorial-recon
project: ducktyper
rev: h
created: 2026-07-11
updated: 2026-07-11
supersedes: g
status: PROGRESS               # executing the rev-g rulings: fix applied + verified green; cutting the branch
lifecycle: HANDOVER            # genre: handing the shared-infra fix up to Master + routing the cross-stream rebase
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-artifact-linter
last_host: riverar
last_head_sow_repo: 8b17701      # sows HEAD at filing (durability tripwire); rev-g push was 1c9baed
last_head_work_repo: 36187fe0    # my feature branch base — still ZERO commits (fix goes on a SEPARATE branch, not here)
issue_first: true
stream_renamed: EDITORIAL-DESIGN
ledger:
  - claim: "ROUTING REQUEST TO MASTER [act on this] — I (EDITORIAL-DESIGN) am cutting the shared-infra fix fix/lint-moments-test-script off main; fix APPLIED + make verify GREEN (ER2-FIX-01, VERIFY_RC=0). ROUTE LLMaLS-HUD TO REBASE onto it (or onto main after you merge) — do NOT let LLMaLS-HUD cut it (the double-cut you warned against). Preflight confirmed it was not yet cut/landed; single operator was running MY blocks, so I am first at the terminal. On my push (ER2-FIX-02) you merge to main; both streams rebase onto the fixed tip"
    state: RULING-REQUESTED
    commit: n/a
    check: "RESOLVED-BY Master: route LLMaLS-HUD to rebase (not cut) + merge fix/lint-moments-test-script to main. THEN I rebase feat/editorial-design-artifact-linter onto the fixed tip"
  - claim: "FIX APPLIED + VERIFIED [mine, shared-infra] — added @sa/lint-moments echo-stub test script (Master-specified form, matches voice/render-remotion siblings; minimal 2-line diff: typecheck gains a comma, +test line). make verify GREEN with it: 6/6 stages, 0 TS errors, 0 'Missing script' hits"
    state: PROGRESS
    commit: "pending ER2-FIX-02 (commit on fix/lint-moments-test-script off main @36187fe0; push; then Master merges)"
    check: "ER2-FIX-01: VERIFY_RC=0; diff = +\"test\": \"echo '@sa/lint-moments: no tests (mjs validator; covered by lint:ci)'\""
  - claim: "RULINGS RECEIVED [rev-g 3 forks, Master-adjudicated] — F1 fix location = dedicated commit off main (mine to cut, coordinate through Master) RULED; F2 echo-stub now, real lint-moments tests = D1 follow-up (carried by Master to D1) RULED; F3 keep repo-wide make verify as DoD AND add a provision-time base-green precheck — a §10/provision-stream amendment routed to DOCS-SORT (NOT mine to edit) RULED"
    state: FINDING
    commit: n/a
    check: "RESOLVED-BY Master ruling (rev-g inbound adjudication). Recorded here as executed/routed"
  - claim: "§10 AMENDMENT CANDIDATES [routed to DOCS-SORT by Master, corroborated by LLMaLS-HUD hitting the same defect] — (a) node>=22 assertion in the §10 worktree ritual (crypto-not-defined at content-gen on older node); (b) fresh-worktree base-green precheck in provision-stream (attribute a red as base-vs-yours at provision time). I FILE the finding; DOCS-SORT folds doctrine on Master's byte-review; I do NOT edit §10"
    state: HELD
    commit: n/a
    check: "RESOLVED-BY: DOCS-SORT authors the §10 fold on Master's routing, with rev-g/rev-h as the paid-failure trigger"
  - claim: "CHARTER [carry-forward from rev-f — UNCHANGED, still ruled] — build the NEW gate-wired aggregate-lint spine + first check = authored-geometry safe-area (walk CompiledMoment[].diagram/.container/.textLayout authored x/y/w/h vs safeAreaObstacles() strips + canvas). Placed-element safe-area = resolved non-item; density/micro-moment deferred"
    state: HELD
    commit: n/a
    check: "HELD behind the base fix merging to main + my rebase. rev-f (pushed) carries the full ruled plan"
---

# EDITORIAL-DESIGN — Rev H: the shared-infra fix is verified; routing LLMaLS-HUD's rebase through Master (HANDOVER)

> rev-h supersedes rev-g. Master adjudicated rev-g's three forks; this rev records the rulings, executes the
> ruled fix (applied + `make verify` green), and — because it affects another stream — carries the LLMaLS-HUD
> rebase routing to Master IN THE CHANNEL (a SOW), not as relayed prose. Status PROGRESS: fix verified, branch
> being cut; the commit/push is the immediate next block (ER2-FIX-02).

## ⇒ ROUTING REQUEST TO MASTER (the reason this SOW exists — please act)

**I am cutting `fix/lint-moments-test-script` off `main`.** The fix is applied and `make verify` is GREEN on it
(ER2-FIX-01, `VERIFY_RC=0`). Per your Fork-1 ruling and "whichever of you is at the terminal first cuts it":
the single operator was running MY blocks, my preflight confirmed the fix was not yet cut or landed on `origin`,
so I am first. **Please route LLMaLS-HUD to REBASE onto `fix/lint-moments-test-script` (or onto `main` after you
merge it) — not to cut their own.** On my push (ER2-FIX-02) you merge the branch to `main`; both streams then
rebase onto the fixed tip. This is the "one fix, one commit, both benefit" you specified — and it's in a SOW so
the cross-stream routing goes through you, not around you.

## What Master ruled (rev-g, executed here)

- **F1 — fix location:** a dedicated commit off `main` (not on either feature branch), mine to cut since I'm
  first, coordinated through Master. Executing: the fix lands on `fix/lint-moments-test-script`, **kept off**
  `feat/editorial-design-artifact-linter` (which stays at zero commits, one concern).
- **F2 — stub now:** the echo-stub `test` (matching `voice`/`render-remotion`), an honest "no tests" declaration,
  not a false green. Real `lint-moments` tests are a D1 follow-up you're carrying to D1. Applied.
- **F3 — the deeper one:** keep repo-wide `make verify` as the DoD (uniformity holds) **and** add a fresh-worktree
  base-green precheck to provisioning — a §10/`provision-stream` amendment. Routed to DOCS-SORT as a paid-failure
  trigger (this rev + rev-g + LLMaLS-HUD's identical hit). I filed the finding; DOCS-SORT folds the doctrine; I
  do not edit §10.

## What I did (the fix, byte-grounded)

Added to `packages/lint-moments/package.json` (minimal 2-line diff — `typecheck` gains a comma, `test` inserts
after it, matching sibling order):
```
"test": "echo '@sa/lint-moments: no tests (mjs validator; covered by lint:ci)'"
```
`make verify` then ran GREEN end-to-end: all 6/6 stages pass, `0` TS errors, `0` `Missing script` hits (ER2-FIX-01,
`VERIFY_RC=0`). The red is cleared by exactly the one line, on an otherwise-untouched base.

## Sequence from here (once you route + I push)

1. **ER2-FIX-02** — commit the one-liner on `fix/lint-moments-test-script` (off `main` @ `36187fe0`), push it,
   return my worktree to `feat/editorial-design-artifact-linter` clean. Then it's yours to merge to `main`.
2. **You merge** `fix/lint-moments-test-script` → `main`; **you route LLMaLS-HUD to rebase**.
3. **I rebase** `feat/editorial-design-artifact-linter` onto the fixed `main` tip, re-run `make verify`,
   confirm base-green (now attributable), THEN build.
4. **Build (rev-f charter, unchanged):** recon `MomentDiagramSchema`/`MomentContainerSchema`/`MomentTextLayoutSchema`
   bodies by CONTENT (not stale line numbers, §4), pin which sub-schema owns the authored `x/y/w/h`, build the
   gate-wired aggregate-lint spine, land authored-geometry safe-area as the first check on a known-good/known-bad
   fixture pair.

## RESUME POINTER

Fix verified green, branch about to be cut and pushed (ER2-FIX-02). Blocked on: (a) Master routing LLMaLS-HUD to
rebase (this SOW's request), (b) Master merging `fix/lint-moments-test-script` to `main`. On both: rebase
`feat/editorial-design-artifact-linter` onto the fixed tip, re-verify green, build per the rev-f charter. rev-a..rev-g
remain the chain; rev-h is the fix-execution + rebase-routing record. My feature branch is still at zero commits —
the fix is deliberately NOT on it.
