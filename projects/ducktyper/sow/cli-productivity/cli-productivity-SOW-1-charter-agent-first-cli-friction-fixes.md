---
sow: cli-productivity
project: ducktyper
n: 1
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-20
updated: 2026-08-20
supersedes:
status: DESIGN
lifecycle: DESIGN-MEMO
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: rodbot
last_head_work_repo: 6f670cb0
requested_by: "operator, live in-session 2026-08-20: 'this requires a sow
  and a dedicated workstream... the cli should be what claude use to
  navigate and be productive in ducktyper, it can't be the bottleneck,
  investigate and prepare everything for another claude to take care of
  fixing this and improving it based on your experiences'"
resolved_by: null
done_when: |
  Each item below has a real, behavioral fix (not a docs-only note) or an
  explicit, reasoned decision NOT to fix it, landed on ducktyper main,
  gated, and independently re-verified the same way every merge this
  session was verified: the actual failure mode reproduced BEFORE the
  fix, and confirmed absent AFTER, not inferred from a code read alone.
restaufwand: 5   # the five items below, all real, all independently
  # confirmed by direct investigation this session, none yet started
next_three_acts:
  - "Item 1 first (SA_MEDIA_ROOT / dt doctor): highest-value, root-caused
     already (see s1), smallest real fix. Land it, verify by reproducing
     the exact failure this SOW's own s0 describes, THEN move to the
     rest -- do not batch all five into one commit, checkpoint each."
  - "Item 5 (pre-push hook on tag pushes) second: also small, also
     root-caused, real time cost every tag push this session paid."
  - "Items 2-4 (Playwright bootstrap, git branch -d false warnings, dt as
     the actual navigation surface) after 1 and 5 land and are verified --
     read s2-s4 below for what's already known about each before
     re-investigating from scratch."
ledger: []
---

# SOW — cli-productivity, Rev 1 (charter: agent-first `dt` CLI friction, from a real session's own experience)

## Why this exists

`AGENTS.md`'s own standing instruction is that `dt` is the primary
operator/agent surface for this repo — "Prefer `dt` over `make`... Run
`dt commands --json` before guessing at a command." This session hit five
real, concrete friction points where that surface either silently did the
wrong thing, was inconsistent with itself, or cost real wall-clock time
for no real benefit. Each is investigated below with file:line evidence,
not vibes. The operator's own instruction: this repo's CLI must be what
an agent uses to navigate and be productive here — it cannot be a
bottleneck a session has to route around by hand, the way this session
did five separate times.

**A hard constraint on how this charter is investigated further:** the
implementing stream can read `.env` directly (this session's own Master
seat could not — a tool-level guard blocked even `test -f .env`). One
finding below (item 1) is root-caused down to the exact command
(`dt doctor`'s own `doctorHandler`) but NOT down to whether `.env` itself
actually contains `SA_MEDIA_ROOT` — that one fact needs the implementing
stream's own direct read, not this charter's guess.

## Item 1 — `dt doctor` never loads `.env`, ever, by design gap (highest priority)

**What happened, real, this session:** a direct `npx dt comic-slides-render`
call, run in the main checkout (not through an interactive shell that had
already sourced `.env`), silently wrote its output to a plain local
`renders/` directory inside the git worktree instead of the intended
`$SA_MEDIA_ROOT` vault path. The operator caught this by checking the real
vault directory directly and finding it empty — Master had reported the
render as "done" without independently confirming the actual destination
path first. `dt doctor` was run to diagnose it and reported
`SA_MEDIA_ROOT: unset` even though `.env` at the repo root is documented
(`AGENTS.md`) as the place this variable lives.

**Root cause, confirmed by direct code read (an Explore-agent dispatch
this session, file:line cited):**

- `dt doctor` is implemented entirely by `doctorHandler` in
  `packages/cli/src/commands/meta.ts:109-165`. It reads
  `process.env.SA_MEDIA_ROOT` directly (`meta.ts:132-135`) — no `.env`
  loading of any kind, in-process, purely inspecting whatever the shell
  already exported.
- A SEPARATE, DIFFERENT command — `dt preflight`
  (`packages/cli/src/commands/gates.ts:159-171`) — spawns
  `packages/cli/src/ops/doctor/preflight.mjs` as a child process, and
  THAT script has its own real, working `.env` loader
  (`preflight.mjs:51-89`, reads `.env`/`.env.local`/two package-scoped
  `.env` files, parses KEY=VAL lines, respects already-exported vars as
  taking precedence). `gates.ts:164` tags this command `related:
  ["doctor"]` — very likely the source of the naming confusion that led
  this session (and possibly others) to assume `dt doctor` does what
  `dt preflight` actually does.
- Separately, `packages/cli/src/run.ts`'s `runNode` helper
  (`run.ts:104-127`) only passes `--env-file=.env` to a spawned Node
  subprocess when the CALLING command's own implementation opts in via
  `{envFile: true}`. Audited every call site this session: only 6 of
  ~26 `runNode`-backed commands opt in (all six in `media.ts`:
  `sfx-enum`, `sfx-enum-check`, `sfx-sidecar`, `sfx-sidecar-check`,
  `music-sidecar`, `music-sidecar-check` — lines 183/200/213/230/250/267).
  Every other `runNode`-backed command (content-lint-changed,
  music-extract/prep/tag/review, insurance, flatten, tool-tokens, all
  ~9 episode.ts render/lint variants, strip-c2pa, several media.ts
  variants) runs WITHOUT `.env` loaded if invoked directly. `runTsx`
  (`run.ts:129-141`) has no `envFile` parameter AT ALL — it can never
  load `.env`, under any invocation, by any caller.
- Ruled out (not the cause): `npx`/workspace-hoisting cwd confusion.
  `findRepoRoot()` (`packages/cli/src/repo.ts:9-29`) resolves the repo
  root by walking up from the installed CLI package's own `__dirname`
  (`import.meta.url`), not from `process.cwd()` — confirmed this is not
  a globally-hoisted `npx` package, it is a monorepo-local `dt`, and
  `bin/dt.mjs` spawns `tsx src/main.ts` directly with `env: process.env`
  inherited, no indirection.

**What the implementing stream needs to actually do:**

1. **First, read `.env` directly** (this session's own Master could not)
   and confirm whether `SA_MEDIA_ROOT` is genuinely present, absent,
   commented out, or misnamed. This single fact changes whether item 1's
   own fix is "wire the existing loader into `dt doctor`" or "the loader
   was never the problem, the value was never set."
2. If the value IS present in `.env` (the expected case, since other
   commands like `dt link-media`/`dt comic-slides-render` — when passed
   `SA_MEDIA_ROOT` explicitly on the command line — DO resolve correctly
   against the real vault, confirmed this session): wire `doctorHandler`
   (`meta.ts`) to call the SAME `.env`-loading logic `preflight.mjs`
   already has (`preflight.mjs:51-89`) — either by importing/sharing that
   function, or by having `dt doctor` itself spawn through
   `runNode({envFile: true})` the way the six already-correct `media.ts`
   commands do. Pick whichever is architecturally more consistent with
   this codebase's own existing pattern; state and justify the choice,
   same discipline every dispatch this session used.
3. **Separately, and this is the bigger fix**: audit whether the
   `envFile: true` opt-in should simply be the DEFAULT for `runNode`
   (and whether `runTsx` should gain the same capability at all), rather
   than an opt-in most call sites forgot. A helper whose whole job is
   "run a Node script in this repo" silently NOT loading this repo's own
   documented env-var source, unless the caller remembered to ask, is a
   footgun by construction — 20 of 26 call sites already forgot. Consider
   flipping the default and letting the 6 already-correct sites become
   redundant-but-harmless rather than the only 6 that are correct.
4. **Verify the actual fix, not the code read**: reproduce this session's
   own real failure first (run a render-shaped command directly via Bash,
   confirm it currently mis-routes or `dt doctor` currently misreports),
   THEN confirm the fix, with the same command, same conditions.

## Item 2 — Playwright browser binary not bootstrapped for the main checkout

**What happened, real, this session:** a direct comic-slides render in
the MAIN `ducktyper` checkout (not a fresh worktree) failed with
`browserType.launch: Executable doesn't exist at
/Users/rodbot/Library/Caches/ms-playwright/chromium_headless_shell-1223/...`
— even though other worktrees created via `dt worktree-provision` this
session rendered successfully. `npx playwright install
chromium-headless-shell` fixed it, one-time, ~92MB download.

**What needs investigating:** does `dt install`/`dt doctor`/
`dt worktree-provision` already run (or claim to run) a Playwright
bootstrap step, and if so why did the MAIN checkout (presumably the
oldest, most-established one) not have it already? Is this a real gap in
`dt install`'s own coverage, or was this checkout's own `node_modules`
stale/pruned by something else this session did? Investigate before
assuming which. If `dt install`/`dt doctor` should be checking for this
and isn't, that's the real fix — a proactive check, not a reactive error
message a human has to interpret and manually resolve.

## Item 3 — `git branch -d` false "not fully merged" warnings on every cleanup

**What happened, real, this session, repeatedly (6+ times):** after
independently confirming via `git merge-base` that a local branch's own
HEAD was genuinely an ancestor of `main` (i.e., truly, safely merged),
`git branch -d <branch>` still refused with "not fully merged... even
though it is merged to HEAD," because git was comparing against a STALE
`refs/remotes/origin/<branch>` tracking ref rather than local `main`.
`git branch -D` (force) was used each time, always after independent
`merge-base` verification, never blind.

**This may not be `dt`'s own bug** — it's arguably git's own standard
behavior when a tracking ref goes stale. But it created real, repeated
friction this session, and a repo whose own doctrine (`WORK-REPO.md`)
prescribes a specific worktree-per-stream, merge-then-cleanup ritual
should probably have a `dt`-level helper for this exact, well-defined,
repeatedly-needed act: "delete a local branch/worktree pair, but ONLY
after confirming via `merge-base` (not `-d`'s own stale-ref heuristic)
that it's genuinely merged into main, and tag it `archived/<name>`
first" — the exact 4-step manual sequence this session performed by hand
9 separate times. A `dt archive-branch <name>` (or similar) that
automates confirm→tag→push-tag→delete-local would remove a real,
recurring manual sequence, IF the operator agrees this is worth building
rather than living with.

## Item 4 — `dt` as the actual default navigation surface, not just the ship surface

**Observation, not yet a concrete fix:** this session's own friction
points (items 1-2 above) both happened because Master fell back to RAW
commands (`npx tsx <script>`, direct `npx playwright install`) rather
than a `dt`-mediated equivalent, in situations where either no `dt`
command existed for the exact task, or where it wasn't obvious one did.
`dt commands --json` (`AGENTS.md`'s own prescribed first move) should be
audited for real coverage gaps: are there common agent operations this
session had to hand-roll (e.g., "render this cover batch with an
explicit episode list and no manifest write," "re-render a single
comic-slides fixture") that don't have a first-class `dt` command, and
had to be reached via a raw script path instead? If gaps exist, closing
them is real, valuable, in-scope work for this charter — it directly
serves the operator's own framing ("the CLI should be what Claude use to
navigate... it can't be the bottleneck"). Investigate `dt commands --json`
against this session's own real command history before assuming where
the gaps are.

## Item 5 — the `.husky/pre-push` hook re-runs the full gate on EVERY push, including tag-only pushes

**What happened, real, this session:** pushing a lightweight `archived/*`
tag (no code, no branch, nothing to lint/typecheck/test) via `git push
origin <tag>` took long enough to hit a 2-minute tool timeout on the
first attempt, because `.husky/pre-push` (confirmed real, read directly:
`.husky/pre-push:1-27`) runs `dt content-lint-changed`, `dt
hygiene-check`, `dt lint-ci`, `npm run typecheck`, and `npm test`
UNCONDITIONALLY on every `git push` invocation — with no check for
whether the push is a branch (code) or a tag (a pointer to an already-
gated commit). This happened NINE separate times this session (once per
archived branch tag), each one paying the full gate's wall-clock cost for
zero real verification value — the tagged commit was already gated when
it landed.

**The real fix:** `.husky/pre-push` receives the ref being pushed on
stdin per git's own pre-push hook contract (`<local ref> <local sha1>
<remote ref> <remote sha1>`, one line per ref). Add a check: if EVERY ref
in this push is under `refs/tags/`, skip the gate entirely (a tag by
itself introduces no new code — if it points at an ungated commit, THAT
commit's own branch push already ran the gate, or never existed on a
gated branch, which is a separate, real problem the tag push didn't
create and can't fix by re-running the same gate a second time).
Otherwise, run the existing gate unchanged. This is a small, mechanical,
low-risk fix to a single shell script.

## What this charter does NOT ask for

Does not ask the implementing stream to weaken any real gate's own
substance (hygiene-check/lint-ci/typecheck/test all stay exactly as
strict). Does not ask for a redesign of `dt`'s own command surface beyond
item 4's own investigation scope. Does not charter fixing the
`sfx-enum-check` drift or any other pre-existing, unrelated gate finding
from earlier this session (those are separately tracked).

## Channel audit

This charter is filed directly from a real session's own experienced
friction, each item backed by direct code investigation with file:line
citations (item 1 via a dedicated Explore-agent dispatch this session;
items 2-3-5 from Master's own direct, real encounters and follow-up
verification reads). No item is speculative or theoretical.

— DUCKTYPER Master, 2026-08-20
