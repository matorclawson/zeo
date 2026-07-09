# SOW · D1 · Authoring Tooling — Rev 4 (ESCALATION 2: E-a did NOT resolve it; root cause re-narrowed with evidence)

**Rev 3's escalation (§E) stands as history. This Rev 4 reports that the E-a fix FAILED,
falsifies the shared "unbuilt generated types" diagnosis with bytes, and hands Master a
narrowed root cause. D1-A content remains COMPLETE and non-blocking; D1 has NOT touched
any foreign package and is STOPPING further self-diagnosis per the analysis-paralysis guard.**

<!--
REVISION HISTORY (§5).
Rev 1 recon+contract. Rev 2 ruling folded. Rev 3 escalation (gate red, hypothesized
  unbuilt-types). Rev 4 (this) — TRIGGER: E-a ruling executed and FAILED; the producer
  trio ran green but the gate stayed byte-identically red, falsifying the unbuilt-types
  root cause. Re-narrowed to a lint-infra condition (whole-package `eslint .` +
  projectService), which is foreign to D1 and Master's to rule on.
-->

## §E2. THE E-a FIX FAILED — with the falsification chain

**Executed exactly as ruled (minimal producer set, verified worktree path):**
`make prisma-generate content-gen build-brand` → `producers rc=0` (build-brand emitted
its `dist/*.d.ts`; prisma+content-gen succeeded). Then `make verify` →
**`rc=2`, byte-identical 596-line log, same 298 errors, same rule histogram (156
no-unsafe-assignment / 140 no-unsafe-member-access / 2 no-op-diagram / 1 no-unsafe-call
/ 1 no-redundant-type-constituents), same file set.** Generating the types moved the
error count by ZERO. **The unbuilt-generated-types diagnosis is falsified.**

**Four hypotheses now tested and killed (each by the next experiment — reported, not hidden):**
1. Stale eslint cache → killed: survived `rm -rf node_modules/.cache/eslint`.
2. Unbuilt generated types (the E-a premise) → killed: producers ran green, gate
   unchanged.
3. Missing `.tsbuildinfo` / project graph → killed: d1 HAS 15 `.tsbuildinfo` files
   (main has 21); and `episode-visuals` does NOT import `@sa/db`, so there is no
   Prisma-`any` chain into it.
4. The file itself → killed: `theorem-box/default.tsx` (one of the 294) lints **GREEN**
   (a) targeted `--no-cache`, (b) in the MAIN worktree, AND (c) **from inside
   `packages/episode-visuals` with `ESLINT_STRICT=1` — the EXACT env+CWD the failing
   `lint:ci` uses.** Same file, same strict config, same projectService: green alone,
   red in the whole-package run.

## §E2.1 NARROWED ROOT CAUSE (evidence-backed, not a fourth guess)

The only remaining variable is **the whole-package `eslint .` run under
`projectService: true`** (eslint.config.mjs:66,76 — `recommendedTypeChecked` +
`projectService`, gated on `ESLINT_STRICT=1`). Single-file invocations resolve that
file's tsconfig project cleanly → typed rules work → green. The whole-package `eslint .`
run (what `lint:ci` executes) has files falling back to a **program-less parse** → every
type reads `any` → `no-unsafe-*` floods. This is a known `typescript-eslint`
projectService failure shape (files not included by a resolvable project, or exceeding
the service's default file allowance, silently lose type info in a bulk run).

**This is a repo LINT-INFRASTRUCTURE condition** (projectService/tsconfig `include`
coverage for `db` + `episode-visuals` under a bulk `eslint .`), reproducible on ANY
fresh worktree, NOT fixed by producers, NOT caused by D1's change (a docs `.md`), and NOT
present in main only because main's lint cache/state predates the condition or its bulk
run resolved differently. It is foreign to D1 and I will not touch it.

## §E2.2 WHY D1 IS STOPPING SELF-DIAGNOSIS HERE
Four read-only diagnostics past the point the analysis-paralysis guard (§3) names a hard
stop; the last two falsified Master's ruling premise and my own follow-up. Continuing to
probe shared lint infra is (a) outside D1's circle of control, (b) past the issue-first
line for a NON-BLOCKING docs file, and (c) exactly the "re-reading the same wall" §9
degradation tell. The correct move is to hand Master the narrowed cause, not a fifth theory.

## §E2.3 RULING REQUESTED
The root cause is in shared lint config / project inclusion, which only Master (or whoever
owns the lint gate) should change. Options as I see them (Master's call):
- **F-a:** Someone with the lint-infra charter fixes projectService/tsconfig `include`
  coverage so bulk `eslint .` resolves every file to a program (the real fix; not D1's).
- **F-b:** Confirm whether the CERTIFIED base actually passes `make verify` on a FRESH
  worktree at all — if main only "passes" because of pre-existing cache/state, the
  per-stream commit gate on a fresh tree may be mis-specified (this would revise the Rev-3
  E-b doctrine fix, which was written against the now-falsified unbuilt-types cause —
  **E-b should NOT land as written**).
- **F-c:** Rule that D1-A commits are gated on the SCOPED lint of D1's own change (which is
  green — the file is a docs `.md` no workspace type-lints) rather than a repo-wide
  `make verify` that fails on pre-existing foreign conditions. This unblocks D1-A tonight
  without anyone touching foreign code.

## §E2.4 ISSUE-FIRST / D1-A STATUS (unchanged, the important part)
D1-A does NOT block issue #1. Skill file COMPLETE, correct, schema-traced, in the worktree
at `docs/authoring/moments-markdown-SKILL.md` (sha256
`586529394eb49825f89dce3bc76965ab243627065515ed24e53cf6890d21e5a7`, 343 lines, all 8
formats + both riders + glob hazard, guard-verified, staged). The operator can author from
it TODAY. Only the repo-wide-gate-green commit step is blocked, by a foreign condition.

## §E2.5 D1-B
Still held. Its build-step-1 import-resolution gate is INDEPENDENT of this lint condition
(it's a `.ts` value-import question, not a bulk-lint question), so once Master rules F-a/b/c,
D1-B can start regardless. Recommend: rule F-c (or scoped-gate) to unblock D1-A commit, and
let D1-B build-step-1 proceed since it does not depend on the foreign lint red.

**NOTE to Master on E-b (Rev 3):** the CLAUDE.md Rev 4 doctrine step "run the type-producers
before the gate" was written against the unbuilt-types cause that is now FALSIFIED. Running
the producers does NOT make a fresh worktree pass `make verify`. E-b as written will not
prevent the next stream from hitting this wall — the real fix is the lint-infra one (F-a) or
a scoped commit gate (F-c). Flagging so the doctrine edit isn't shipped against a dead cause.
