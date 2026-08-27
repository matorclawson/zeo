---
sow: cast-art-pipeline
project: ducktyper
n: 18
rev: 13
schema_rev: 17
incarnation: cast-svg-promotion-20260823
created: 2026-08-25
updated: 2026-08-25
supersedes: 17
requested_by: "Master bounded priority: repository-wide typecheck blocker triage and repair from session 27cddd86"
status: BLOCKED
lifecycle: HANDOVER
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-typecheck-integration-repair-20260825
branch: stream/typecheck-integration-repair-20260825
last_host: matormini-01
last_head_sow_repo: self
last_head_work_repo: f70e0965
done_when: "Master disposes the missing shiki lockfile/install contract and assigns the unrelated Preview/content-lint errors; then a successor reruns full make verify."
restaufwand: 2
next_three_acts:
  - "Master decides whether to repair the existing episode-compiler shiki dependency/lock mismatch under dependency governance."
  - "Assign Preview watcher-error typing and content-lint Zod API drift to their owning streams or explicitly authorize this stream."
  - "After those dispositions, rerun full make verify from the integrated head."
ledger:
  - claim: available-integrated-contract-errors-are-repaired
    state: SHIPPED
    commit: ducktyper@f70e0965
    check: "@sa/comic-primitives, @sa/covers, @ducktyper/cli, and @sa/image typechecks pass after source mappings expose current integrated contracts."
    gate: "targeted workspace typechecks and diff-check"
  - claim: remaining-repository-typecheck-blockers-are-not-safe-to-paper-over
    state: BLOCKED
    commit: ducktyper@f70e0965
    check: "Full typecheck exact errors are captured below; missing shiki has no installed/locked package payload despite an episode-compiler package declaration."
    gate: "full npm run typecheck"
---

# SOW-18 — Integrated-contract typecheck repair held

**Created:** 2026-08-25 · **Last-updated:** 2026-08-25 · **Status:** BLOCKED

Starting from `27cddd86`, `ducktyper@f70e0965` repairs only source-resolution
drift caused by the integrated session. The current source tree has the
contracts, while the shared workspace install points at an older checkout that
lacks them. The affected consumer TypeScript configurations now resolve their
in-tree sources for:

- Quackster V4 catalog / assets,
- cover trade-dress descriptor,
- episode descriptive-chrome infographics, and
- CLI run-contract and render-cli declarations.

No runtime logic, Episode 004 work, dependency version, lockfile, provider
call, or asset changed.

## Green targeted proof

`@sa/comic-primitives`, `@sa/covers`, `@ducktyper/cli`, and `@sa/image`
typecheck green. `npm run content:gen` completed before the image check.
`git diff --check` is green.

## Exact remaining full-typecheck ground

The resolved contract errors no longer appear. Full `npm run typecheck` still
fails on these independent defects:

1. `packages/episode-compiler/src/orchestrator.ts:15`:
   `TS2307 Cannot find module 'shiki'`. The package declares `"shiki":
   "^4.2.0"`, but neither `node_modules/shiki` nor a `node_modules/shiki`
   package-lock payload exists. Its downstream implicit-any errors at lines
   416–417 are consequences of that missing module. Installing or repairing
   this dependency/lock contract requires dependency-governance disposition.
2. `apps/preview/src/server/episode-preview-server.ts:280:64`:
   `TS18046: 'err' is of type 'unknown'` in the watcher error callback.
   This is not a contract-resolution error and has no connection to the
   integrated prop/cast work.
3. `packages/content-lint/src/checkers/ir.ts:13:7`:
   `TS2367` comparing a current Zod issue-code union with
   `invalid_enum_value`; and `src/checkers/zodMap.ts:99:44`:
   `TS2345 PropertyKey[]` is not assignable to `(string | number)[]`.
   This is Zod API/type drift outside this stream's owned integration scope.

`make verify` cannot reach green until these three causes are disposed. This
handover deliberately does not add a package, modify a lockfile, weaken type
checking, add ambient `any`, or change unrelated runtime code.
