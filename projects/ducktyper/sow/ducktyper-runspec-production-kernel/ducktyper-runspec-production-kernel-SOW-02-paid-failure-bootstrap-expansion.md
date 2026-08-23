---
sow: ducktyper-runspec-production-kernel
rev: b
n: 2
schema_rev: 17
project: ducktyper
incarnation: 29b82e5c
resume_cost: 0
supersedes: a
status: DESIGN
lifecycle: DESIGN-MEMO
created: '2026-08-23'
updated: '2026-08-23'
genre: sow
done_when: "npm test -w @ducktyper/cli -- --run tests/boot.test.ts && npm test -w @sa/run-contract && npm run typecheck -w @ducktyper/cli && npm run typecheck -w @sa/run-contract && npm run lint:ci -w @ducktyper/cli && npm run lint:ci -w @sa/run-contract && make verify-full -> exit 0; dt boot fixtures prove linked-worktree setup, missing-media refusal, stale-link repair, safe rerun, approved-root confinement, JSON detail, and secret non-disclosure"
restaufwand: 10
abweichung: SCOPE-CHANGED
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-ducktyper-runspec-production-kernel-20260823
work_repo: zeroemployeeorg/ducktyper
work_worktree: /private/tmp/ducktyper-runspec-production-kernel-20260823
branch: stream/ducktyper-runspec-production-kernel-20260823
last_host: matormini-01.local
last_head_sow_repo: c5905c435ac2d80f0e0767867e60a8dd2e181a8a
last_head_work_repo: 46507b36b7e1b91d5115f8179e2b461587bd61db
requested_by: "operator directive 2026-08-23, rasa-hud#8"
issue_first: true
ledger: []
---

# SOW-02: paid-failure expansion — canonical `dt boot`

**Created:** 2026-08-23 · **Last-updated:** 2026-08-23 · **Status:** DESIGN

## Delta from SOW-01

The operator added a binding P0 production requirement after SOW-01 was filed.
SOW-01 remains immutable. This successor expands the first tranche with a single
canonical bootstrap command, `dt boot`, before the RunSpec kernel can be called
ready. The new dated v2 design records the exact contract.

## Paid failure and live ground

`rasa-hud#8` records that the correct 2026-08-22 ProfRod render reached Remotion
and failed on a 404 for an already-generated healthy `bed.wav`. The isolated
worktree lacked `packages/assets/public/media`; its fonts were also initially
absent. Full source gates passed because doctor checked vault bytes but not all
worktree-local bridges. The manually-created recovery tree had installed packages
without running the established aggregate provisioning path. No MP4 or manifest
was produced (`projects/ducktyper/sow/rasa-hud/rasa-hud-SOW-8-2026-08-22-profrod-render-held-media-link.md`).

Live DuckTyper bytes show `make setup` calls install/content/bundle/link steps but
soft-skips link failures; `dt worktree-provision` aggregates `.env`, npm install,
media, and fonts but requires callers to know target/setup details; and `dt doctor`
still instructs separate link commands. The namespace has no `boot` command.

## Expanded invariant

An agent invokes one idempotent `dt boot` for a current or freshly-linked
worktree before gates or renders. It installs/verifies required machine-local
bridges, reports structured actions/results/targets, and fails closed before
Production when any prerequisite is absent. It never reads a secret for output,
echoes env contents, mutates tracked bytes, calls providers, or renders.

The command must be linked-worktree-aware; confine resolved media/font targets to
the configured approved media root; repair missing, broken, or stale links; use a
lock-hash stamp to avoid redundant dependency work; and be safe on a second run.
The CLI JSON outcome is the operating API, so a subagent never has to know the
individual env/media/font/install commands.

## Added acceptance tests

- a fresh linked worktree receives the approved ignored env bridge, dependency
  readiness, all public media links, and all three font links;
- absent media configuration/target refuses without partial success;
- stale/broken links repair, while a target escaping the approved root refuses;
- a second run is green and reports cached/already-ready actions;
- output contains action, result, and resolved target fields but never a sentinel
  secret present in the source env;
- tracked status before/after remains identical;
- `dt boot --json` failure is nonzero and Production preflight can consume it.

The original RunSpec acceptance tests and cut line remain binding. No render or
provider call is authorized.

## Restaufwand

Ten blocks remain: boot core, boot fixtures, CLI registration/JSON, core commit,
workspace context/dirt, Episode staging/validation, progress/review, CLI/Studio
conformance, full gate, and resting successor filing.
