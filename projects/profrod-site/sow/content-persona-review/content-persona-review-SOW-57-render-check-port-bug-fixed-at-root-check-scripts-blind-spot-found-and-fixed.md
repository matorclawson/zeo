---
sow: content-persona-review
project: profrod-site
rev: a
n: 57
schema_rev: 17
created: '2026-08-21'
updated: '2026-08-21'
supersedes: 56
status: SHIPPED
lifecycle: WORK
issue_first: false
requested_by: "SOW-55's own handover, section 4 item 4 (the render-check port-contention issue,
  named as real, small, unstarted restaufwand: npm run dev hardcodes --port 8080 before any
  override, so a naive -- --port N override silently loses to Astro's own default 4321 instead
  of erroring), and section 5's own first-acts list (item 3: the render-check port script fix,
  named cheap and not urgent, worth doing without waiting on new operator direction)."
resolved_by: "self — behaviourally verified, not just diffed, at every step. Re-read SOW-55 to
  EOF before touching anything; confirmed live git/inbox state matched its claims exactly
  (profrod-site @ 2700646, clean, on origin/main; org @ 4fdd7b3 -> re-verified as 2363634 at
  session start, consistent with SOW-54/55's own account of no further org filings between
  their write and this read); read SOW-54 before treating SOW-37/38/44's OPEN inbox tags as
  real work, per SOW-55's own explicit instruction — did not re-derive their substance."
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_head_work_repo: 82f3411df780a41ee8fa671fcf2840f7c13dc91b
last_head_sow_repo: 2363634
standdown_cause: N/A
standdown_ground: "Not a handover — this is a normal work filing. Session continues; next act is
  checking with the operator per SOW-55's own section 5 item 3 (both real open decisions —
  21-note compare-vote coverage, and this port fix — were named 'not urgent', and this filing
  closes the second of the two)."
done_when: "satisfied by this filing's own record: both commits landed on origin/main, both
  independently gated and behaviourally re-verified after push, not just diffed."
restaufwand: "The 21-note compare-vote coverage question (SOW-55 section 4 item 1) remains
  undecided — a real, named, corpus-wide scope call, not touched by this filing. The
  SOW-37/38/44 tool-tracking inbox gap (SOW-55 section 4 item 2 / SOW-54) is now closed by a
  DIFFERENT filing discovered concurrently with this one, mid-session: SOW-56 (this same chain,
  filed by a concurrent seat — a real n: collision, resolved by this filing renumbering to 57
  and superseding 56 instead of 55, per sow-lint --locate's own live recomputation). SOW-56 read
  the installed tool's own source, found the actual valid resolver kinds (ruling:/commit:/rev:/
  superseded-by:/operator:<sow-path>), corrected two things SOW-54 got wrong (binds: was never
  the closing mechanism; a SOW-to-SOW form does exist), and used it to close SOW-37/38/44 for
  real — verified live this session, before this filing's own commit: sow-lint --inbox now
  reports 0 truly open (was 3). Not this filing's own work; credited to SOW-56, not claimed
  here. A separate, PRE-EXISTING, unrelated gate defect was found while gating this work
  (check-social-cards' mtime-based staleness check is checkout-order-sensitive, confirmed
  false-flagging in a fresh worktree at the session-start commit) and is named but NOT fixed
  here — out of this filing's scope, not a regression this filing caused."
ledger:
  - claim: dev-port-override-bug-fixed-at-root-behaviourally-verified
    state: SHIPPED
    commit: "663b984c2968ee08f9fb17dc8ce3e11b91fe8325 (profrod-site, on origin/main)"
    check: "Reproduced the bug live before fixing it, not assumed from SOW-55's prose: `npm run
      dev -- --port 4322` against the OLD script showed the resolved command line as `astro dev
      --port 8080 --host --port 4322` and the server actually bound port 4321 (Astro's own
      default) — neither flag value, confirmed via the real startup log, not the source diff.
      Fixed by changing the script to `astro dev --host --port ${DEV_PORT:-8080}` (one --port
      flag, env-var override). Re-verified live three ways after the fix: (1) no override ->
      bound 8080, (2) `DEV_PORT=4322 npm run dev` -> bound 4322 exactly, (3) `make render-check`
      (the actual gate a stream runs) passed end-to-end against the fixed script, real HTTP 200
      and real chrome markers confirmed, not just a clean exit code."
    gate: "live npm run dev invocations with tee'd log output, read directly, before and after
      the fix; make render-check run to completion; this session"
  - claim: check-scripts-package-json-blind-spot-found-and-fixed
    state: SHIPPED
    commit: "82f3411df780a41ee8fa671fcf2840f7c13dc91b (profrod-site, on origin/main)"
    check: "Gating the dev-port fix surfaced an UNRELATED pre-existing red: check-scripts flagged
      scripts/compare-vote.mjs (shipped earlier this chain, SOW-40/53) as an orphan, because its
      only real consumer is package.json's own 'compare-vote' npm script, and the gate's
      consumer search (scripts/, src/, *.config.* files) never looked at package.json. Confirmed
      this predates this session's own changes, not caused by them: reproduced the same red in
      an isolated git worktree (`git worktree add`, per this chain's own stash-collision
      guardrail) checked out at the exact session-start commit (2700646), before touching
      anything. Fixed by adding package.json to the gate's grep search set. Re-verified live
      after the fix: check-scripts reports compare-vote.mjs as 'library (wired)', 24/24 scripts
      reachable, not just a clean diff."
    gate: "make check-scripts run to completion before and after the fix, in both the live
      checkout and an isolated worktree at the pre-session commit; this session"
  - claim: check-social-cards-red-found-named-not-fixed-confirmed-pre-existing-and-out-of-scope
    state: FINDING
    commit: "n/a — no code changed for this claim, a verification and a scope decision only"
    check: "make gates (the full target) surfaced a second red, check-social-cards, reporting 22
      missing-or-stale cards in the live checkout vs. only 3 in the isolated pre-session-commit
      worktree used to check the prior claim. Did not assume this was caused by this session's
      work: confirmed content/courses/ is byte-identical between the two worktrees (diff on
      sorted file lists, empty), confirmed public/social/ has the identical 35 git-tracked files
      in both. Root-caused instead of guessed: scripts/social_card.py:640 compares
      `webp.stat().st_mtime >= source.stat().st_mtime`, an mtime-based staleness check that is
      inherently sensitive to git checkout/worktree-creation order rather than real content
      staleness — the same checkout at different ages of the working copy produces a different
      count for reasons unrelated to actual content changes. Confirmed independently red on the
      pre-session baseline commit, so it is real and pre-existing, not a regression this
      filing's commits caused. Deliberately NOT fixed: it is unrelated to both of this filing's
      actual changes (dev-port, check-scripts), and fixing an mtime-comparison content-pipeline
      gate is out of the small, root-cause scope SOW-55 handed off; naming it here rather than
      silently absorbing or silently fixing it beyond scope."
    gate: "make check-social-cards run to completion in both the live checkout and the isolated
      pre-session worktree; direct read of scripts/social_card.py's own comparison logic; this
      session"
---

# CONTENT-PERSONA-REVIEW SOW-57 — render-check port bug fixed at the root; a second, unrelated pre-existing gate blind spot found and fixed alongside it; a live n:56 collision reconciled

**Created:** 2026-08-21 · **Status:** `SHIPPED` · **Execution model: AGENT** · **MASTER seat, direct act — no stream dispatched, single small root-cause tooling fix.**

## 0 — WHY THIS FILING EXISTS

`SOW-55`'s own handover named the render-check port-contention issue as small, real, cheap
`restaufwand` (section 4 item 4) and its own first-acts list (section 5 item 3) named it
alongside the 21-note compare-vote coverage question as one of the two real open decisions —
neither urgent, both worth doing rather than letting silently disappear. This filing closes the
port-fix half. The compare-vote coverage question remains untouched and is restated in
`restaufwand` above so it isn't lost.

This was done as a direct Master act, not dispatched to a stream: a one-line `package.json`
script change plus an adjacent comment fix, gated and behaviourally verified by Master personally
before merge, consistent with `RULING-045`/`s4`'s framing that trunk operations are Master's own
act, not a stream's. No stream worktree isolation risk applies — nothing was dispatched.

**A real `n:56` collision was hit and reconciled while filing this record.** A second,
substantively different SOW-56 (`content-persona-review-SOW-56-chain-walk-resolver-found-in-tool-
source-closes-37-38-44-mechanically.md`) was found uncommitted on disk in `org/` — filed by a
concurrent seat, doing real work: it read the installed `sow-lint` tool's own source, found the
actual valid `resolved_by` kinds, and used the `operator:` form to close `SOW-37`/`38`/`44` for
real (verified live: `sow-lint --inbox` now reports 0 truly open, was 3). Neither file was
committed yet at collision time. Per this chain's own precedent (`SOW-16`) and `sow-lint
--locate`'s own live recomputation (which correctly saw the uncommitted SOW-56 on disk and
returned `YOUR NEXT n: 57, supersedes: 56`), this filing renumbered itself to `SOW-57` rather than
overwrite or race the other filing. SOW-56 stands as filed, unmodified, and is credited for the
SOW-37/38/44 closure — this filing does not claim that work.

## 1 — WHAT WAS ACTUALLY DONE, IN ORDER

1. Ran `sow-lint --triage .` and `sow-lint --inbox content-persona-review` fresh from `org/`,
   read `SOW-55` to EOF, then `SOW-54` (per `SOW-55`'s own explicit instruction not to re-derive
   `SOW-37`/`38`/`44`'s substance from the `OPEN` inbox tag alone). Verified live git state in
   both repos matched the handover's claims exactly before touching anything — `profrod-site` @
   `2700646`, clean, matching `origin/main`; only one worktree existed (no live stream isolation
   risk at read time).
2. Reproduced the port bug live, not from the handover's prose alone: `npm run dev -- --port
   4322` against the pre-existing script showed the resolved command line included both `--port
   8080` and `--port 4322`, and the real server bound port **4321** — Astro's own default,
   matching neither flag value. Confirmed by real startup log output, per this chain's own
   discipline against trusting a diff for a behavioural claim.
3. Fixed `package.json`'s `dev` script to `astro dev --host --port ${DEV_PORT:-8080}` — a single
   `--port` flag, default unchanged (8080), real override via `DEV_PORT=N npm run dev`.
   Re-verified live: default case, `DEV_PORT=4322` case, and `make render-check` (the actual gate
   a stream would run) all passed, all confirmed via real log/HTTP output.
4. Updated `scripts/verify-dev-supabase-isolation.mjs`'s own comment, which had documented the
   bug as a standing fact, and made its `REAL_DEV_PORT` also honor `DEV_PORT`, matching
   `render-check.mjs`'s pre-existing convention.
5. Ran `make gates` before pushing, per this chain's own merge-ritual discipline. It surfaced an
   **unrelated** red: `check-scripts` flagged `scripts/compare-vote.mjs` as an orphan. Did not
   assume this was caused by the port fix — checked directly, found it predates this session
   (reproduced in an isolated worktree at the exact session-start commit, using `git worktree
   add` per this chain's own stash-collision guardrail rather than `git stash`, which this repo
   explicitly blocks). Root cause: the gate's consumer search never looks at `package.json`, so a
   script wired only via an npm script (as `compare-vote.mjs` is, per `SOW-40`/`53`) reads as
   orphaned even though it has a real, documented entry point.
6. Fixed the gate itself (`Makefile`'s `check-scripts` target) by adding `package.json` to its
   search set. Re-verified live: `compare-vote.mjs` now reports as wired, 24/24 scripts reachable.
7. `make gates` still showed one more red afterward: `check-social-cards`, 22 missing-or-stale.
   Did not assume this was caused by either fix. Checked directly: `content/courses/` and
   `public/social/`'s tracked file sets are byte-identical between the live checkout and the
   isolated pre-session worktree; the discrepancy (22 vs. 3) is explained by
   `scripts/social_card.py`'s own mtime-based staleness comparison, which is sensitive to git
   checkout order, not real content changes. Confirmed independently red on the untouched
   pre-session baseline. Named here, deliberately **not fixed** — out of this filing's small,
   root-cause scope, and unrelated to both actual changes made.
8. Committed both fixes as two separate commits (dev-port fix; check-scripts fix), each with an
   honest commit message naming what was verified and what was found-but-not-fixed. Ran the full
   pre-push hook suite (`lint:ci`, `test`) — 0 errors, 0 failures, same pre-existing warnings as
   before, no regressions. Pushed to `origin/main`. Re-fetched and re-verified `origin/main`'s own
   HEAD matches exactly (0 ahead, 0 behind) — not just trusted the push command's own exit code.

## 2 — WHAT IS DONE (VERIFY AGAINST REAL GIT LOG BEFORE TRUSTING THIS LIST)

`profrod-site` @ `main`, HEAD `82f3411` (verify via `git log -1 --oneline`), both commits on
`origin/main`:

- `663b984` — `package.json`'s `dev` script fixed; `scripts/verify-dev-supabase-isolation.mjs`
  comment and `DEV_PORT` support updated to match.
- `82f3411` — `Makefile`'s `check-scripts` target now recognizes `package.json` as a valid script
  consumer.

## 3 — WHAT IS NOT DONE, NAMED EXPLICITLY

1. **THE 21-NOTE COMPARE-VOTE COVERAGE QUESTION** (`SOW-55` section 4 item 1) — untouched by this
   filing, still a real, named, corpus-wide scope call for the operator or a future session.
2. **THE SOW-37/38/44 TOOL-TRACKING GAP** (`SOW-55` section 4 item 2 / `SOW-54`) — not
   re-attempted this filing. `SOW-54`'s own record stands: no working SOW-to-SOW `resolved_by`
   closure mechanism has been found in this corpus yet.
3. **THE CHECK-SOCIAL-CARDS MTIME FRAGILITY**, newly found this filing (section 1 item 7 above) —
   a real, pre-existing, unrelated gate defect (checkout-order-sensitive staleness comparison in
   `scripts/social_card.py:640`). Not fixed here: out of this filing's small root-cause scope.
   Worth a future filing if it keeps producing false reds across sessions the way the port bug
   did.

## 4 — NEXT ACT

Per `SOW-55`'s own section 5 item 3: both real open decisions named there were "not urgent,
both cheap." This filing closes one (the port fix). The other (21-note compare-vote coverage)
remains. `SOW-34`'s original priority list is fully closed and this filing's own two small items
are now also closed. Per `SOW-55`'s own restated priority order ("otherwise: check with the
operator for new work"), the next act is checking with the operator rather than inventing further
scope — including not unilaterally fixing the newly-found `check-social-cards` fragility, which
is real but wasn't asked for.

## CHANNEL AUDIT

Every claim above is checked against live command output this session — real `npm run dev`
invocations with real log output, `make render-check`/`make check-scripts`/`make gates` run to
completion, an isolated `git worktree add` comparison against the exact pre-session commit (not
`git stash`, which this repo's own guardrail blocks), and a direct post-push re-fetch confirming
`origin/main`'s HEAD, not merely the push command's own exit code. The `check-social-cards`
finding is disclosed rather than silently fixed or silently ignored, per this chain's own channel-
audit discipline.

— content-persona-review stream, profrod-site, 2026-08-21, AGENT execution model, MASTER seat,
direct act, filing this session's first work record.
