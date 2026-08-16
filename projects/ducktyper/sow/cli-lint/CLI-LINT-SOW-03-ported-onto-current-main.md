---
sow: cli-lint
project: ducktyper
n: 3
rev: a
schema_rev: 17
incarnation: 2c0069a0
created: 2026-08-16
updated: 2026-08-16
supersedes: 2
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
requested_by: self (cli-lint stream, executing CLI-LINT-CHARTER-01), relieved by Master's in-session port instruction + escalation rulings
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-cli-lint-v2
branch: feat/cli-lint-v2
last_host: matormini-01
last_head_work_repo: b5b5039552446d3df0868c94031a4117cee505c7
standdown_cause: RELIEVED
standdown_ground: "Master's in-session message ruled both SOW-02 escalations and confirmed remaining scope was exactly the 18 packages/cli errors on origin/main c4003799; that scope is now shipped and gate-verified below."
next_three_acts: ["Master relays feat/cli-lint-v2 @ b5b50395 for merge (no push attempted per policy)", "once merged, a fresh stream re-verifies origin/main's packages/cli gate one more time post-merge as the durability check", "close CLI-LINT-CHARTER-01 itself once merged and verified"]
ledger:
  - claim: sow-02-eslint-config-block-OBE
    state: SHIPPED
    commit: b5b50395
    check: "none — a self-correction record, not a behavioral claim. See prose: SOW-02's eslint.config.mjs node-globals block (commit f427ff0a, branch feat/cli-lint) is superseded by upstream's own equivalent (bd5c690a/7b06d503); f427ff0a will not be merged."
  - claim: cli-archive-residual-ported-onto-current-main
    state: SHIPPED
    commit: b5b50395
    check: "cd ducktyper-cli-lint-v2 && npx eslint packages/cli --max-warnings=0 → exit 0 (was 18 errors on fresh origin/main c4003799, all under packages/cli/archive)"
    gate: "npx eslint packages/cli --max-warnings=0 (this charter's own stated gate)"
  - claim: cli-real-strict-gate-green-on-current-main
    state: SHIPPED
    commit: b5b50395
    check: "cd ducktyper-cli-lint-v2/packages/cli && ESLINT_STRICT=1 npx eslint src tests vitest.config.ts --max-warnings=0 --no-cache → exit 0, 0 errors, 0 warnings"
    gate: "npm run lint:ci for @ducktyper/cli — the actual .husky/pre-push step"
  - claim: playwright-browser-globals-reconciled
    state: SHIPPED
    commit: b5b50395
    check: "eslint.config.mjs gained one block scoped to packages/cli/archive/render-organic-{baseline,shout}.mjs (document + getComputedStyle, readonly) — upstream's node-globals coverage for archive/ didn't include these two browser-context sites; confirmed by re-reading both files' page.evaluate() closures, unchanged from SOW-02's investigation"
    gate: "npx eslint packages/cli --max-warnings=0"
  - claim: workspace-lane-gates-green-on-current-main
    state: SHIPPED
    commit: b5b50395
    check: "cd ducktyper-cli-lint-v2 && npm run lint:ci -> exit 0 (all workspaces); npm run typecheck -ws --if-present -> exit 0 (after make build-brand); npm test -> exit 0; make hygiene-check / sfx-enum-check / help-check / viz-discovery-audit / verify-variant-coverage -> all exit 0"
    gate: "every make verify stage in this charter's lane (capabilities-check and content-lint-changed excluded per Master's ruling below)"
---

# SOW — cli-lint Rev a (n:3) — ported onto current main; charter's lane is green; CLOSEOUT

## Why this rev exists

Mid-flight during SOW-02, Master reported the ground had moved: origin/main
advanced to `c4003799` while this stream worked, and parallel operator-lane
commits (`76c3e73d`, `7b06d503`, merged at `bd5c690a`) had independently
landed their own fix for the same `packages/cli` eslint-gate problem this
charter targets. This rev is the port: verify what actually happened,
reconcile rather than duplicate, fix what's still red on the current base,
and record the two SOW-02 escalations now that Master has ruled them.

## Correcting Master's first message before building on it

Master's first mid-flight message said local base `ca208dff` was "REWRITTEN
out of main's history." Before acting on that I checked it myself:

```
git fetch origin
git merge-base --is-ancestor ca208dff origin/main   # exit 0 = true
git log --oneline ca208dff..origin/main             # 5 commits, ca208dff still the root
```

`ca208dff` **is** an ancestor of `origin/main` — this was a fast-forward
with five new commits on top, not a rewrite. Master sent a follow-up
correcting this independently before I reported it ("my earlier claim came
from reading a 4-line log window — my instrument error, not a fact"), so
both readings agree now. Recorded here per CLAUDE.md §3
(charter-cause/instrument-claims get falsified against live bytes, not
assumed) — the corrected framing ("behind, not orphaned") is what this SOW
uses throughout.

## SELF-CORRECTION: SOW-02's eslint.config.mjs block is OBE

SOW-02 (commit `f427ff0a`, branch `feat/cli-lint`, base `ca208dff`) shipped
a `packages/cli` node-globals block plus scoped overrides for
require-await, no-duplicate-string, and one targeted cognitive-complexity
disable — genuinely correct fixes **against the base they were built on**.
But `origin/main` moved past that base with its own independent fix for the
exact same problem (`bd5c690a`/`7b06d503`, config diff at
`76c3e73d:eslint.config.mjs`), and that fix landed first. Upstream's
version is blunter than mine (file/package-level rule-offs rather than
narrow single-file/single-line scoping) but it is what's on trunk now, and
Master's ruling is to reconcile with it, not replace it. **`f427ff0a` /
`feat/cli-lint` will not be merged** — everything in it that still matters
is re-applied here on top of the current base; the branch itself is now a
dead end and I am not asking anyone to land it.

What upstream's fix covers (verified by reading `eslint.config.mjs` on
`origin/main` directly, not assumed from the commit message):
- `packages/cli/**/*.{ts,tsx}` → node globals, `no-console: off`,
  `sonarjs/no-duplicate-string: off`, `@typescript-eslint/require-await:
  off` (all package-wide, not scoped to the specific files that needed it).
- `packages/cli/src/parse.ts` + `main.ts` → `sonarjs/cognitive-complexity:
  off` (whole-file, both files — this already covers the 69-vs-15
  `parseArgv` finding from SOW-02; my single-line targeted disable there is
  now redundant and was never ported to this branch).
- `packages/cli/src/ops/**`, `archive/**`, `bin/**` → node globals +
  `no-console: off` + `no-require-imports: off`.
- `packages/cli/src/ops/**/*.{ts,tsx}`, `archive/**/*.{ts,tsx}` →
  `tseslint.configs.disableTypeChecked` (turns off type-aware rules
  entirely for the ops/.ts-in-archive edge case SOW-02 found via
  `episode-lint.ts`'s tsconfig-exclude gap — upstream took the "disable
  type-aware linting there" route instead of SOW-02's tsconfig-`include`
  fix; both close the same hole, upstream's is now what's live).

What upstream's fix did **not** cover: `packages/cli/archive/**` for the
specific residual categories SOW-02 already diagnosed (unused vars, empty
catches, one no-redeclare, and the two Playwright browser-globals files).
That gap is exactly the 18 errors Master measured on `origin/main`, and it
is exactly SOW-02's archive-side work, unchanged, since `git diff ca208dff
origin/main -- packages/cli/archive/` is empty — upstream never touched
`archive/` at all.

## What shipped this rev

Cut `feat/cli-lint-v2` fresh from `origin/main c4003799` (not a rebase —
denied by policy; ported by `git diff ca208dff..f427ff0a --
packages/cli/archive/` piped through `git apply`, which applied clean since
`archive/` was untouched upstream). Landed as `b5b50395`:

- **7 archive files, same fixes as SOW-02, re-applied byte-for-byte**:
  `extract-memory/extract.mjs` (2 unused imports), `extract-memory/
  review.mjs` (4 unused imports/vars, incl. one genuinely dead
  `pendingFile`), `hardened-batch-render.mjs` (1 unused import),
  `render-organic-shout.mjs` (1 dead `fmt()` function),
  `sa-find-node-imports.mjs` (2 empty catches, given a one-line intent
  comment each), `sa-probe-harness.mjs` (1 now-redundant `/* global
  console, process */` directive removed — it now collides with the
  package-wide node-globals block as a `no-redeclare`), `voice-migration/
  migrate-rime-config.mjs` (1 unused import).
- **1 new `eslint.config.mjs` block**, reconciled with upstream's shape
  (added after upstream's archive block, not replacing it): `document` +
  `getComputedStyle` as readonly globals, scoped to exactly
  `render-organic-baseline.mjs` and `render-organic-shout.mjs`. Re-read
  both files again on this base to confirm nothing changed since SOW-02's
  investigation — they still call `document.querySelector` /
  `getComputedStyle` only inside `page.evaluate(() => {...})` closures,
  which Playwright runs in the browser page, not Node. Still not a bug.

## Gates, both commands, on the committed HEAD

```
$ cd ducktyper-cli-lint-v2 && npx eslint packages/cli --max-warnings=0
(exit 0)

$ cd packages/cli && ESLINT_STRICT=1 npx eslint src tests vitest.config.ts --max-warnings=0 --no-cache
(exit 0, 0 warnings)
```

Full lane-scoped verify: `make hygiene-check`, `npm run lint:ci` (all
workspaces), `npm run typecheck -ws` (all workspaces, after `make
build-brand` — same CLAUDE.md §10 type-producer step as SOW-02), `npm test`
(all workspaces), `make sfx-enum-check`, `make help-check`, `make
viz-discovery-audit`, `make verify-variant-coverage` — all exit 0.

## Escalation answers (Master's in-session ruling, cited)

Master's message during this rev's authoring answered both SOW-02
escalations directly:

1. **`parse.ts` cognitive-complexity (69 vs 15)**: "your lean is RULED
   CORRECT — keep the single targeted, justified suppression for this
   charter... Follow-up is chartered separately, gated on parser tests
   FIRST, refactor second. Do not touch it further." Moot in practice on
   this branch — upstream's own `sonarjs/cognitive-complexity: off` block
   for `parse.ts`/`main.ts` already covers it, so no line-level disable was
   needed here. The ruling still stands as the governing answer for the
   follow-up ticket Master is chartering.
2. **`capabilities-check` + `content-lint-changed` reds**: "CONFIRMED OUT
   OF YOUR LANE — do not touch... Your job is only packages/cli green on
   the current base." Neither touched this rev. `capabilities-check` gets
   its own charter from Master (a second stream, voice-cast, hit the same
   drift independently). The `why-meetings.actions.json` IR errors are a
   Master-level trunk finding, tracked separately.

Master said the formal ruling note will be landed separately — this SOW
cites the in-session message as the ruling ground per RULING-206's escalate
doctrine; no `resolved_by:` target is claimed here since the formal record
doesn't exist yet as a citable file (a fabricated target would fail as
`resolved_by-ghost`).

## Standing down

Everything named in CLI-LINT-CHARTER-01 that is in this stream's lane —
`packages/cli` eslint green, both the charter's literal command and the
real `lint:ci` gate — is shipped and gate-verified on `feat/cli-lint-v2 @
b5b50395`, cut from `origin/main c4003799`. Not pushed (policy). The two
items that would be needed for a literal "full `make verify` green" are
Master-confirmed out of this lane and separately chartered. `restaufwand`
from here is zero within this charter's scope; what's left is Master
relaying the branch and, eventually, a post-merge re-verify — hence
`next_three_acts` names that handoff rather than more work for this
stream.

Channel audit: all decisions, corrections, and ruling citations this
session are filed in this SOW chain (n:1 charter, n:2 escalation, n:3
this closeout); none left only in chat.
