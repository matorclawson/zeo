---
sow: local-dev-resilience
project: profrod-site
rev: c
n: 3
schema_rev: 17
incarnation: 8629cc0a
resume_cost: 1
created: 2026-08-20
updated: 2026-08-20
supersedes: 2
status: SHIPPED
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: rodbot-desktop
last_head_sow_repo: e3498d7fa68ec70906b2d15f8674eafd7638f0c8
last_head_work_repo: 113d37cfed495ee03d55c1a5e3329eabe5f0ff67
done_when: "a single documented make target (render-check) starts or reuses the dev server, polls for real readiness (not a fixed sleep), hits a route (default / or ROUTE=<path>), asserts real structural content (not just HTTP 200), reports pass/fail with a named reason and correct exit code, and tears down only what it started. Met this rev: tested against current good state (PASS, exit 0), tested with BaseLayout's <title> tag deliberately removed (FAIL, exit nonzero, reason=missing-structural-marker, correctly names 'missing <title>'), tested against a 404 route (FAIL, reason=non-200), tested reuse-vs-own-server lifecycle both ways (reused server left running; self-started server torn down; confirmed via lsof after each run). BaseLayout.astro restored byte-identical (git diff empty) before filing."
restaufwand: "0 items in this stream's own charter (RULING-070's one deliverable is shipped and verified both directions). Carried forward from SOW-2, unchanged, not this rev's scope: wiring GitHub/Google OAuth against the local Supabase stack (auth batch's own scope, RULING-201/202) — flagged again only for continuity, not re-investigated this rev. IslandErrorBoundary's own componentDidCatch behavioral test (SOW-2 restaufwand) also carried forward untouched. Trend: FALLING to near-zero for this stream's own charter — RULING-068 (root cause + fix) and RULING-070 (fast check loop) are both now shipped and verified; what's left belongs to other streams' scope."
abweichung: none
ledger:
  - claim: render-check-target-exists-and-documented
    state: SHIPPED
    commit: profrod-site@113d37c
    check: "Makefile: new .PHONY render-check target (grep -n 'render-check' Makefile). Documented in make help's own ▶ Development section with the ROUTE= override named directly in the help text (not a hidden target) — confirmed by running 'make help' directly and grepping its output. check-scripts (the Makefile's own orphan-script gate) reports 'wired render-check.mjs', confirmed by running 'make check-scripts' directly."
    gate: "make gates"
  - claim: starts-or-reuses-dev-server-correctly
    state: SHIPPED
    commit: profrod-site@113d37c
    check: "Two real runs, not simulated. (1) Port 8080 confirmed empty via lsof; 'make render-check' printed 'nothing listening on :8080 — starting'; after completion, lsof confirmed port free again (self-started server torn down). (2) A dev server started manually and independently (nohup npm run dev &); 'make render-check ROUTE=/about' printed 'something is already listening on :8080 — reusing it, will not manage its lifecycle'; after completion, lsof confirmed the manually-started server was STILL running (correctly left alone) — then killed manually as cleanup, unrelated to the target's own behavior."
    gate: "manual test, both directions, this rev"
  - claim: polls-for-real-readiness-not-fixed-sleep
    state: SHIPPED
    commit: profrod-site@113d37c
    check: "scripts/render-check.mjs pollReady(): a while-loop fetching http://localhost:$DEV_PORT/ every 200ms up to a 15s bounded deadline, not a single fixed sleep. Timeout margin grounded in fact, not guessed: this stream's own general-purpose research agent measured Astro dev ready in 922ms this session (independent of the Master's own 500ms measurement cited in RULING-070's text) — 15s/200ms gives roughly 16-30x margin over both observed figures. Real runs this rev completed in ~7.6s wall time total (measured via 'time make render-check'), most of which is npm/astro startup, not polling overhead."
    gate: "manual test, this rev"
  - claim: route-argument-works-any-path-not-just-root
    state: SHIPPED
    commit: profrod-site@113d37c
    check: "'make render-check ROUTE=/about' correctly fetched http://localhost:8080/about (not /) and asserted its own distinct <title>About Rod Rivera</title> — confirmed by direct stdout inspection this rev, not assumed from reading the script. Interface: positional argv[2] to the underlying script OR RENDER_CHECK_ROUTE env var OR the Makefile's ROUTE= variable, defaulting to '/' when unset."
    gate: "manual test, this rev"
  - claim: asserts-real-structural-content-not-just-http-status
    state: SHIPPED
    commit: profrod-site@113d37c
    check: "Assertion grounded in a direct read of src/layouts/BaseLayout.astro this rev (via a research subagent, findings independently spot-checked): <title>{title}</title> is a REQUIRED Astro prop (always real, non-empty on every route); <main id=\"main-content\"> is emitted unconditionally by BaseLayout itself; data-chrome-nav is present unless a page opts out via <body data-site-nav=\"page\"> (lesson pages draw their own top bar) — this exact conditional rule is not invented, it is copied from scripts/check-discovery.mjs's own pre-existing assertChrome() function, read directly, same needle/exception logic. <article> was found NOT to be a BaseLayout guarantee at all (absent from the file) and deliberately dropped from the requirement rather than assumed per RULING-070's own text, which named it only as an example to verify, not a mandate. IslandErrorBoundary's own fallback DOM was traced and confirmed to render INSIDE <main id=\"main-content\">, below server-emitted Astro chrome that no client-side island crash can blank — the reason title/main/nav are the right backstop rather than a weaker check."
    gate: "manual test (deliberate breakage), this rev — see next claim"
  - claim: falsification-test-deliberately-broke-then-restored
    state: SHIPPED
    commit: profrod-site@113d37c
    check: "src/layouts/BaseLayout.astro line 58's <title>{title}</title> was temporarily replaced with a comment; 'make render-check' against the broken tree correctly printed 'render-check FAIL (missing-structural-marker): http://localhost:8080/: missing <title>' with exit code 2 (nonzero) — a genuine falsification, not a tautological test, and the exact failure SHAPE (HTTP 200, content missing) this stream's own RULING-068 root-cause work identified as the original bug's own signature. teardown() was confirmed to run even on this failure path (lsof showed port free immediately after). The edit was reverted immediately after confirming FAIL; 'git diff src/layouts/BaseLayout.astro' was run directly and showed EMPTY (byte-identical restore, not eyeballed); 'make render-check' was then run a final time against the restored tree and passed cleanly (exit 0) before this SOW was filed. A second real failure mode (a 404 route via ROUTE=/this-route-does-not-exist...) was also tested and correctly reported 'FAIL (non-200)', exit nonzero, with teardown confirmed clean afterward too."
    gate: "manual test, this rev, both breakage and restore independently verified"
  - claim: pass-fail-reporting-unambiguous
    state: SHIPPED
    commit: profrod-site@113d37c
    check: "Every run this rev printed exactly one summary line naming the URL, HTTP status (implicitly, via the failure reason when non-200), and either the <title> content confirmed plus whether the server was self-started-and-stopped or reused, OR a FAIL line naming one of exactly three reasons (timeout, non-200, missing-structural-marker) plus a specific detail string. Exit codes verified directly via $? / 'echo EXIT CODE: $?' after each run this rev: 0 on the two PASS runs, nonzero (2, via make's own error-1 wrapping) on all three FAIL runs (404 route, missing title, and the same missing-title case re-confirmed)."
    gate: "manual test, this rev"
  - claim: no-new-dependency-matches-repo-convention
    state: SHIPPED
    commit: profrod-site@113d37c
    check: "package.json confirmed via a research subagent to carry no Playwright/cheerio; scripts/render-check.mjs uses only node:child_process, node:timers/promises, and the built-in global fetch/AbortSignal (Node 24, confirmed via 'node -v' this rev) — zero new devDependencies added, zero package.json diff. Mirrors scripts/check-discovery.mjs's own zero-dependency regex-over-HTML-string convention (read directly this rev) rather than introducing a second, heavier pattern like scripts/check-hydration.mjs's CDP-over-WebSocket approach, which exists for a different job (real browser hydration/visibility checks) and is deliberately excluded from make verify for needing a local Chrome binary — a render-check needs to run everywhere Node runs, with no optional-skip escape hatch, so the lighter convention was the correct fit, not a default."
    gate: "make gates (lint via npx eslint scripts/render-check.mjs --max-warnings=0, exit 0, this rev)"
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW — local-dev-resilience — Rev c (SOW-3: `make render-check`, RULING-070 shipped)

Cites `profrodai/RULING-068` (the prior fix this stream shipped in SOW-2, unchanged and unrepeated
here) and `profrodai/RULING-070` (this rev's own charter — landed, ACKNOWLEDGED by this citation,
closing the NOT-YET-CITED status the inbox showed at boot). Supersedes SOW-2
(`local-dev-resilience-SOW-2-fix-shipped-local-supabase-standing.md`, `n:2`), whose own
`restaufwand` did not name this work — this rev exists because the Master separately opened
RULING-070 after independently hand-verifying SOW-2's fix and finding the verification method
itself was the gap, not the fix.

## 0 — What RULING-070 asked for, restated precisely (so the gap doesn't drift)

RULING-068's fix (SOW-2, already shipped) means `make dev` with zero `.env`/Supabase renders the
full site correctly today. **That part was never in question this rev.** What RULING-070 named as
missing is a ONE-COMMAND way to prove that fact repeatably, replacing the improvised
background-process/sleep/curl/kill sequence the Master had to hand-build to verify SOW-2's own fix
in the first place. This rev's entire scope is that loop — not re-touching the render fix itself.

## 1 — Design decisions, each grounded in a direct read of this repo, not a guess

**Structural assertion.** RULING-070's text named `<title>`, `<nav>`/`<main>`/`<article>` counts as
*examples* to investigate, explicitly deferring to "whatever the site's own chrome guarantees on
every route." A research subagent read `src/layouts/BaseLayout.astro` in full this rev and found:
`<title>{title}</title>` is a **required** Astro prop (page authoring cannot omit it — Astro would
fail to build/render); `<main id="main-content">` is emitted **unconditionally**; `<nav>`
(`data-chrome-nav`) is emitted on every route **except** ones that pass `siteNav={false}` (lesson
pages draw their own top bar, marked via `<body data-site-nav="page">`); `<article>` is **not**
emitted by `BaseLayout` at all — dropped as a requirement rather than assumed from the ruling's own
example text. This exact conditional-nav rule was not invented fresh — `scripts/check-discovery.mjs`
already encodes the identical rule in its own `assertChrome()` function (read directly), so
`render-check.mjs` mirrors that precedent rather than adding a second, divergent one.

**Why title+main+nav specifically catch the original bug's failure shape.** The same subagent
traced the actual DOM mount path (`BaseLayout.astro` → `<main id="main-content"><slot /></main>` →
`ViewIsland.tsx` → `IslandProviders` → `IslandErrorBoundary`) and confirmed `IslandErrorBoundary`'s
own fallback markup renders **inside** `<main id="main-content">`, which is server-emitted Astro
markup existing before any client JS runs. An island crash — the exact class of bug RULING-068
fixed one instance of — cannot blank `<title>`/`<nav>`/outer `<main>` because none of the three are
React-rendered. That is the concrete reason this is the right backstop, not merely a plausible one.

**No new dependency.** `package.json` was confirmed (research subagent, this rev) to have neither
Playwright nor cheerio installed; `jsdom` exists only as a Vitest environment, not a
standalone-script pattern. Two existing conventions were found: `check-discovery.mjs` (zero-dep
regex over a raw HTML string, works on `dist/`) and `check-hydration.mjs` (real headless Chrome via
raw CDP-over-WebSocket, deliberately skip-if-no-Chrome and excluded from `make verify` for that
reason). `render-check.mjs` follows the first convention — a live `fetch()` against the dev server
instead of a static file, same regex assertions — because a render-check needs to work identically
everywhere Node runs, with no optional-skip escape hatch, unlike the hydration check's own scope.

**Readiness polling, not a fixed sleep.** `pollReady()` fetches the server root every 200ms up to a
15-second bounded deadline. The 15s figure is not a guess: this session's own research subagent
measured Astro dev ready in 922ms starting from a cold background spawn; the Master's own session
(cited directly in RULING-070's text) measured ~500ms. 15s gives roughly 16-30x margin over both
real, independently-measured figures — enough that a genuinely hung server fails loud within
seconds on any healthy machine, without ever reading a normal, if slightly slow, startup as a
false timeout.

**Interface.** `make render-check` (default route `/`) or `make render-check ROUTE=/about` (any
route) — `ROUTE` flows through the Makefile variable into the script's `argv[2]` /
`RENDER_CHECK_ROUTE` env var, in that priority order, so it is usable identically from `make`,
from a bare `node scripts/render-check.mjs /path` invocation, or from an env-var-driven CI/agent
context without touching the Makefile at all.

**Lifecycle / teardown.** `isPortListening()` (via `lsof -i tcp:$DEV_PORT -sTCP:LISTEN -t`, the
same tool the Makefile's own `dev-preflight`/`supabase-status` targets already assume present, no
new tool dependency) decides reuse-vs-start before anything else runs. Teardown kills the process
**group** (`process.kill(-child.pid, "SIGTERM")`), not just the immediate `npm` PID, because `npm
run dev` spawns `astro dev` as a child — killing only the parent would leak the actual dev server
process. Verified directly this rev, not assumed: both the self-started and manually-started paths
were run for real, with `lsof` checked after each to confirm the correct one was (or was not)
killed.

## 2 — What was built

Two files, `git diff --stat` confirmed as the total surface: `Makefile` (+6 lines: one new
`.PHONY: render-check` target plus its `## ` help comment, plus a `make help` line in the existing
`▶ Development` section naming the `ROUTE=` override directly — discoverable, not a hidden target,
per the charter's own documentation requirement) and `scripts/render-check.mjs` (new, ~175 lines,
zero new dependencies, `npx eslint --max-warnings=0` clean).

`make render-check`:
1. Checks `DEV_PORT` (default 8080, reads the Makefile's own existing `DEV_PORT` variable) via
   `lsof`; reuses an already-listening server without touching its lifecycle, or backgrounds
   `npm run dev` itself if nothing is listening.
2. Polls the root URL every 200ms up to a 15s bounded timeout for real readiness.
3. Fetches the target route (`/` by default, or `ROUTE=<path>`).
4. Asserts HTTP 200, a real non-empty `<title>`, `<main id="main-content">`, and `data-chrome-nav`
   (unless the page opts out via `data-site-nav="page"`, mirroring `check-discovery.mjs`'s own
   rule).
5. Prints exactly one summary line and exits 0 on genuine render confirmation, or exits nonzero
   with one of exactly three named reasons (`timeout`, `non-200`, `missing-structural-marker`) and
   a specific detail string.
6. Tears down only the server it started.

## 3 — Testing performed this rev, both directions, all real runs (not simulated)

**Pass path (current good state):** `make render-check` from a cold port → started its own server,
passed in ~7.6s wall time (`time make render-check`), exit 0, printed
`<title>Prof Rod | The School for Zero-Employee Organizations</title>`, confirmed via `lsof` that
its own server was torn down afterward.

**Reuse path:** a dev server started manually and independently (`nohup npm run dev &`, outside
`make`'s own process tree) → `make render-check ROUTE=/about` correctly detected it, printed
"reusing it, will not manage its lifecycle," fetched `/about` specifically (confirmed distinct
`<title>About Rod Rivera</title>`), and — confirmed via `lsof` after — left the manually-started
server running untouched. Killed manually afterward as unrelated cleanup.

**Failure path 1 (non-200):** `make render-check ROUTE=/this-route-does-not-exist...` → correctly
printed `FAIL (non-200): ... returned HTTP 404`, exit nonzero, teardown confirmed clean via `lsof`
immediately after.

**Failure path 2 (the charter's own mandated falsification test):** `src/layouts/BaseLayout.astro`
line 58's `<title>{title}</title>` was temporarily replaced with a comment. `make render-check`
against the broken tree correctly printed
`FAIL (missing-structural-marker): http://localhost:8080/: missing <title>`, exit nonzero — the
exact failure shape (HTTP 200, structurally broken render) RULING-068's own root-cause work
identified as the original bug's signature, now provably caught rather than assumed to be caught.
Teardown confirmed clean via `lsof` on this failure path too. **Restored immediately**: the edit
was reverted, `git diff src/layouts/BaseLayout.astro` was run directly and showed **empty** (a
byte-identical restore, not eyeballed), and `make render-check` was run one final time against the
restored tree, passing cleanly (exit 0) before this SOW was written.

**Regression check on the rest of the repo:** `make gates` (the full static-gate umbrella —
boundary, vendor, fonts, scripts, route-meta, RLS coverage, images, content-lint) run directly this
rev, green. `make check-scripts` specifically confirms `render-check.mjs` is wired, not an orphan.
`npx eslint scripts/render-check.mjs --max-warnings=0` exits 0. The commit's own pre-push hook ran
the full `lint:ci` + `vitest run` suite (433 files, 0 errors, 0 warnings, pre-existing TS
deprecation hints only, unrelated to this change) before the push completed.

## 4 — What this rev does not claim

Does not re-verify or re-touch RULING-068's own fix (SOW-2's scope, unchanged). Does not replace
`make verify`'s own full gate — `render-check` is deliberately narrower and faster, per RULING-070
s3's own explicit scope limit, and is not wired into `verify`/`gates`/`deploy*` chains. Does not
assert anything about Supabase-backed features specifically working (that is what `.env` +
`make supabase-dev` are for, per SOW-2) — `render-check` proves the page renders WITHOUT them,
which is the entire point RULING-070 names.

## 5 — Carry-forward / resume pointer

`restaufwand` is effectively empty for this stream's own two charters (`RULING-068`, `RULING-070`)
— both are shipped and independently re-verified this rev, in both the pass and fail direction.
What remains open belongs to OTHER streams' scope, carried forward unchanged from SOW-2: OAuth
provider wiring against the local Supabase stack (auth batch, RULING-201/202) and
`IslandErrorBoundary`'s own `componentDidCatch` behavioral test. Neither is re-investigated this
rev; both are named here only for continuity so a future resumption doesn't have to re-derive them
from SOW-2 alone.

If a fresh Claude resumes this stream: read this SOW, then SOW-2, then SOW-1, in that order. Run
`make render-check` directly to confirm `113d37c` (or later) is still green before assuming
anything about current state — other streams commit to this same tree.

LOCAL-DEV-RESILIENCE-RENDER-CHECK-SHIPPED-3
