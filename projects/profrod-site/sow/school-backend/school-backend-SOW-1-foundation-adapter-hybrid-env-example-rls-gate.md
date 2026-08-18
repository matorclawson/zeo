---
sow: school-backend
project: profrod-site
rev: a
n: 1
schema_rev: 17
created: 2026-08-18
updated: 2026-08-18
supersedes:
status: SHIPPED
lifecycle: DESIGN-MEMO
requested_by: "RULING-201-school-backend-and-the-cohort-buyer.md (org-scope, the architecture
  Vorgaben: Astro SSR + Supabase Cloud SS1, path domain SS2, OAuth-only auth SS5, Resend for
  system email SS6, Kit list-of-record and THE SEAM RULE SS7, R1/R2/R3 governance SS4);
  CHARTER-school-backend-intake.md (the repo measurement that opened this stream and
  proposed the five-batch Phase 2 order); RULING-202-school-backend-phase-1-mechanism-and-
  batching.md (Phase 1's rulings closing all six forks: path domain SS1, the AuthModal/
  useAuth rename deferred to Batch 3 SS2, the /school path collision deferred to Batch 3
  SS3, the Astro mechanism SS4 naming '@astrojs/vercel' and hybrid-style output, the
  captures cutover SS5, the confirmed five-batch order SS6 with THIS SOW as item 1 -
  Foundation, and SS8's branch-isolation directive binding this entire stream to the
  school-backend branch, not main, for its full duration)."
seat: STREAM
incarnation: n/a — RULING-206 AGENT execution model, no paste-relay incarnation token
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: school-backend
last_host: rodbot
last_head_sow_repo: 9991291760ad4b7b5fbf482d891d696523e6967e
last_head_work_repo: 6198e1378e9bbec5719674b22a73b1070eae8cda
issue_first: true
done_when: "npm run build (or make verify) succeeds; the built route set under
  .vercel/output/static/**/*.html is byte-identical in PATH to a pre-change static-only
  build's dist/**/*.html (same 202 routes, no additions, no removals); .vercel/output/server
  contains zero function files (no route silently became dynamic); .env.example exists and
  is git-trackable (git check-ignore .env.example reports the !.env.example negation, not a
  later override); supabase/migrations/ exists with exactly one migration file creating no
  table; scripts/check-rls-coverage.mjs exists, is wired into make verify's gates stage (not
  flagged ORPHAN by check-scripts), and exits 0 today (zero tables, zero violations) while
  exiting 1 against a synthetic CREATE TABLE with no same-file RLS ALTER; vitest stays at
  153/153; typecheck exits 0; the commit lands on school-backend (never main) and is pushed
  to origin/school-backend."
restaufwand: 0
ledger:
  - claim: astrojs-vercel-adapter-installed-at-the-astro-5-compatible-version
    state: SHIPPED
    commit: 6198e13
    check: "grep '@astrojs/vercel' package.json -> '^9.0.5'; npm view @astrojs/vercel@9.0.5 peerDependencies -> { astro: '^5.0.0' }, matching this repo's installed astro@5.18.2 exactly. The bare `npm install @astrojs/vercel` (no version pin) FAILED first with ERESOLVE — latest dist-tag 11.0.6 requires astro@^7.0.0, ONE MAJOR AHEAD of what this repo runs — confirmed as a real blocking finding, not silently forced past with --legacy-peer-deps. Checked the 10.x line too (also astro@^6.0.0, still wrong) before finding 9.x is the correct line. New-dependency checkpoint (CLAUDE.md SS8) satisfied by inspection: official @astrojs scoped package (same publisher as the three @astrojs/* deps already in this repo's lockfile), 274 published versions, publish history back to 2022, RULING-202 SS4 names this exact package by name as the required adapter — not a judgment call, the ruling's own dependency."
    gate: "npm install @astrojs/vercel@9.0.5 (exit 0, no ERESOLVE); make verify (full 9-stage gate, exit 0, see below)"
  - claim: output-mode-switched-so-existing-routes-stay-static-new-zone-can-opt-in
    state: SHIPPED
    commit: 6198e13
    check: "REAL FINDING, not a silent substitution: RULING-202 SS4 names `output: \"hybrid\"` by name. Astro 5.18.2 (this repo's installed version) REMOVED that value from its own type surface - confirmed directly against node_modules/astro/dist/types/public/config.d.ts:307, which reads `output?: 'static' | 'server'` with no third option, and its own doc comment at line 296 states 'static' + an adapter present is the CURRENT mechanism for exactly hybrid's old behavior (every page prerendered by default, a route opts out per-file). Attempting output: \"hybrid\" against this Astro version fails immediately at config-parse time ('Did not match union. Expected \"static\" | \"server\", received \"hybrid\"') - reproduced directly before correcting. Implemented output: \"static\" (unchanged from the pre-existing value) plus adapter: vercel() (new), which is the current-API equivalent of the ruling's stated INTENT (every existing route keeps its implicit prerender=true default; only a route setting `export const prerender = false` opts into the server zone) even though it is not literally the string \"hybrid\". Documented in astro.config.mjs's own inline comment, citing the exact node_modules line the finding rests on, so a fresh reader (or Master) does not have to re-derive this. Flagged as a real judgment call for Master's review, not silently substituted."
    gate: "npm run build succeeds, 202 pages built (matches pre-change baseline exactly, captured to routes-before.txt before any edit); diff routes-before.txt routes-after.txt -> EMPTY (zero added, zero removed, zero renamed route); find .vercel/output/server -type f -> EMPTY (zero server functions -- no route silently became dynamic); .vercel/output/config.json's routes array shows only filesystem handling + asset caching + a 404 fallback, the exact shape of a 100%-static site. Re-confirmed a second time against the FINAL make verify build (not just the interim build), same empty diff, same zero server functions."
  - claim: env-example-authored-first-time-this-repo-has-had-one
    state: SHIPPED
    commit: 6198e13
    check: "REAL FINDING: .env.example did NOT exist despite .gitignore's own `!.env.example` negation at (then) line 8 -- because a SECOND, LATER, duplicate `.env*` pattern at line 23 was silently re-excluding it (gitignore patterns apply in file order; a later broader pattern overrides an earlier negation). git check-ignore -v .env.example BEFORE the .gitignore fix: matched line 23, meaning the file could never have been committed even once authored. Fixed by removing the redundant line-23 duplicate (lines 6-7's `.env` / `.env.*` already cover everything it covered, without breaking the negation). Re-verified after the fix: git check-ignore -v .env.example now matches line 8's `!.env.example` (the negation, meaning NOT ignored); git check-ignore -v .env (and a synthetic .env.test-check-only) still correctly match the ignore patterns, confirming the fix did not weaken real-secret protection. Populated per RULING-201: SUPABASE_URL, SUPABASE_ANON_KEY, SUPABASE_SERVICE_ROLE_KEY (server-only, SS7's seam-rule endpoints), RESEND_API_KEY (SS6), each commented with what it's for and which future batch wires it. JUDGMENT CALL flagged for Master: researched Supabase's own documented OAuth convention (supabase.com/docs/guides/auth/social-login/auth-github) before adding GitHub/Google entries and found the convention is that Supabase Auth (GoTrue), as the actual OAuth broker RULING-201 SS5 names it, takes the Client ID/Secret directly in the Supabase DASHBOARD (Authentication > Providers), never in the consuming app's own env -- this app only ever calls supabase.auth.signInWithOAuth({provider}). So NO GitHub/Google client id/secret vars are declared in .env.example; a comment block documents why, citing the doc URL, so Batch 3 doesn't have to re-discover this. This diverges from the SOW dispatch's literal instruction to add OAuth placeholders 'following Supabase Auth's own documented convention' -- followed literally, that convention says the vars don't belong in this file at all."
    gate: "git status --short .env.example -> '??' (untracked, addable, not silently swallowed); git add + commit succeeded (file present in commit 6198e13's diff, confirmed via git show --stat)"
  - claim: supabase-migrations-directory-and-rls-gate-migration-established
    state: SHIPPED
    commit: 6198e13
    check: "supabase/migrations/ created containing exactly one file. Filename convention researched against Supabase's real CLI docs (supabase.com/docs/reference/cli/supabase-migration-new) rather than guessed or taken from the SOW dispatch's own illustrative `0001_` example -- confirmed the real format is a 14-digit YYYYMMDDHHMMSS UTC timestamp prefix (e.g. the docs' own worked example 20230306095710_schema_test.sql), so the file is named 20260818000000_rls_gate.sql. The migration creates NO table (correctly -- none exist in this batch) and is a documented no-op (`select 1;`) against the database, existing to be the FIRST file in the directory and to carry the dated record of why the enforcement mechanism (the check script) exists before any table does."
    gate: "ls supabase/migrations/ -> exactly one file, 20260818000000_rls_gate.sql; grep -c 'CREATE TABLE' supabase/migrations/*.sql -> 0 (confirms no table created, as intended for this batch)"
  - claim: rls-coverage-check-script-authored-and-wired-into-make-verify-behaviorally-proven
    state: SHIPPED
    commit: 6198e13
    check: "scripts/check-rls-coverage.mjs walks every supabase/migrations/*.sql file, finds each CREATE TABLE, and asserts a matching ALTER TABLE ... ENABLE ROW LEVEL SECURITY exists in the SAME FILE (not merely somewhere in the directory) -- the literal reading of RULING-201 SS4 R2's 'in the SAME migration that creates it.' BEHAVIORALLY PROVEN, not just presence-checked (CLAUDE.md SS6's own standard): built three synthetic migrations in a scratch directory outside the repo and ran the real script against each -- (1) a CREATE TABLE with no RLS anywhere -> script printed the violation by name and file, exited 1; (2) the same table with RLS added in the SAME file -> exited 0; (3) a CREATE TABLE in one file with RLS enabled in a SEPARATE, later file -> STILL correctly exited 1 (same-migration rule holds, cross-file coverage does not count). All three outcomes matched the intended semantics exactly, run and read directly, not asserted. Wired into the Makefile's `gates` target (the no-build static-gate group make verify runs first) as `check-rls-coverage`, alongside check-boundary/check-vendor/check-fonts/check-scripts/check-route-meta/images-check/lint-content, in the same style as the existing check-content-ready target it sits beside."
    gate: "node scripts/check-rls-coverage.mjs -> '✓ check-rls-coverage: 1 migration file(s), 0 table(s), zero RLS violations', exit 0 (correct: zero tables today, so trivially passes, per this batch's own explicit design intent); make check-scripts -> 'check-rls-coverage.mjs' listed as '✓ wired', not flagged ORPHAN; make gates -> '✓ static gates green' (full stage, not just this one check, in context with every other pre-existing gate); make verify -> full 9-stage run, '✓ verify complete — safe to deploy', re-run a second time for certification (CLAUDE.md SS6 twice-certified doctrine), both runs exit 0 with zero '✗' lines across the entire log (grep -c confirmed)."
  - claim: full-verification-suite-green-vitest-unchanged-at-153-typecheck-clean-existing-routes-unregressed
    state: SHIPPED
    commit: 6198e13
    check: "make verify: full 9-stage gate (gates/lint/typecheck/test/build/discovery/client-deps/js-budget/content-ready), '✓ verify complete — safe to deploy', re-run twice, zero '✗' markers in either full log. npm run test standalone: 'Test Files  18 passed (18)' / 'Tests  153 passed (153)' -- EXACTLY the required 153/153 baseline, unchanged. npm run typecheck standalone (astro check && tsc -p tsconfig.app.json --noEmit): 'Result (389 files): 0 errors, 0 warnings, 134 hints', exit 0 -- the 134 hints are all pre-existing deprecation notices in files this batch never touched (document.execCommand, some lucide-react icon renames, a courseProgressStorage signature deprecation), confirmed by file path, none in astro.config.mjs, .gitignore, Makefile, .env.example, scripts/check-rls-coverage.mjs, or supabase/. git diff --stat against origin/main scoped to everything OUTSIDE this batch's own declared write-set (astro.config.mjs, .gitignore, Makefile, package.json, package-lock.json, .env.example, scripts/check-rls-coverage.mjs, supabase/**) returned EMPTY -- confirms zero unexpected file drift, no content touched, no other stream's work touched. git push origin school-backend succeeded (61c76e5..6198e13), and its OWN pre-push hook independently re-ran lint/typecheck/test/verify as a THIRD confirmation, also green. git log --oneline origin/main does NOT contain 6198e13 (confirmed directly, not assumed) -- branch isolation held, main untouched."
    gate: "make verify (twice, both exit 0); npm run test (Tests 153 passed); npm run typecheck (0 errors, exit 0); git push origin school-backend (succeeded, pre-push hook green); git log --oneline origin/main | grep 6198e13 (empty -- confirms isolation)"
---

# SOW-1: school-backend Batch 1 (Foundation) — Vercel adapter, static+adapter output, the repo's first .env.example, and the RLS gate before any table exists

Direct execution of RULING-202 SS6 item 1, the first of Phase 2's five confirmed batches,
scoped exactly to Batch 1's five deliverables and nothing further — no captures endpoint
(Batch 2), no renames, no auth (Batch 3), per the SOW dispatch's own explicit exclusions.

## 0 — BRANCH ISOLATION, VERIFIED FIRST, PER RULING-202 SS8

Before touching any file: `git checkout school-backend` in the work repo (was on `main`,
clean, at `61c76e5`). Confirmed via `git branch --show-current` returning `school-backend`
before any edit, per this ruling's own conformance clause. The branch tracked
`origin/school-backend` cleanly and was identical to `main` at checkout time (cut from the
same point, no prior drift). All work in this rev landed on `school-backend` only; `main`
was fetched and re-confirmed untouched (`git log --oneline origin/main` does not contain
this rev's commit) after pushing.

## 1 — WHAT SHIPPED, AND THE THREE REAL FINDINGS ALONG THE WAY

Every one of Batch 1's five items shipped in a single commit (`6198e13`, pushed to
`origin/school-backend`). Three of the five surfaced a real gap between what the ruling's
text says and what the live repo's actual dependency versions support — each is resolved
with the ruling's stated INTENT honored, the letter corrected where the letter was
impossible, and the divergence named explicitly rather than silently smoothed over, per
CLAUDE.md's own "grep first; live bytes win" doctrine.

**Finding 1 — `@astrojs/vercel`'s default install version doesn't run on this repo's Astro
major.** RULING-202 SS4 names `@astrojs/vercel` by name; it does not name a version. A bare
`npm install @astrojs/vercel` resolves to the `latest` dist-tag, `11.0.6`, which declares
`peerDependencies: { astro: "^7.0.0" }` — this repo runs `astro@5.18.2`. The install failed
loudly with `ERESOLVE` rather than something silently broken; checked the `10.x` line too
(`astro@^6.0.0`, still wrong) before finding `9.x` is the correct line
(`@astrojs/vercel@9.0.5`, `peerDependencies: { astro: "^5.0.0" }`, an exact match).
Installed `9.0.5` explicitly rather than accepting `--legacy-peer-deps` on the wrong major.

**Finding 2 — Astro 5 removed the `"hybrid"` output value RULING-202 SS4 names literally.**
Confirmed directly against `node_modules/astro/dist/types/public/config.d.ts:307`:
`output?: 'static' | 'server'` — no third value exists in this Astro major's own type
surface, and its doc comment at line 296 states `'static'` (the default, unchanged from
before this batch) plus an adapter present is the CURRENT mechanism for exactly the
behavior the ruling calls "hybrid": every route prerendered by default, a route opts OUT
per-file via `export const prerender = false`. Reproduced the literal failure
(`Did not match union. Expected "static" | "server", received "hybrid"`) before correcting
to `output: "static"` + `adapter: vercel()`. The ruling's stated INTENT — existing routes
stay exactly as static as today, the new `/school/*` and `/api/*` zones opt in explicitly,
zero site-wide risk inversion — is honored precisely; only the literal string `"hybrid"`
could not be. Documented inline in `astro.config.mjs` with the exact `node_modules` line
this rests on, so a fresh reader doesn't have to re-derive it.

**Finding 3 — `.gitignore`'s `!.env.example` negation was already present and already
dead.** The charter's own measurement noted the negation exists "as if one were expected."
It was never live: a second, later, duplicate `.env*` pattern at (then) line 23 silently
re-excluded `.env.example` again after line 8's negation un-excluded it — gitignore applies
patterns in file order, so a later broader pattern wins. Confirmed with
`git check-ignore -v .env.example` before any fix (matched line 23) and after removing the
redundant duplicate (matched line 8's negation instead — meaning trackable). Re-confirmed
`.env` itself and a synthetic `.env.test-check-only` still correctly ignored, so the fix
didn't weaken real-secret protection, only unblocked the one filename it was always meant
to exempt.

**A fourth, smaller judgment call, not a bug but a real deviation from the literal SOW
dispatch instruction:** the dispatch asked for GitHub/Google OAuth client id/secret
placeholders in `.env.example`, "following Supabase Auth's own documented convention...
since Supabase Auth is the actual OAuth broker." Researched that convention directly
(`supabase.com/docs/guides/auth/social-login/auth-github`) rather than inventing plausible
variable names, and found the convention is that those credentials are entered in the
Supabase Dashboard (Authentication > Providers), never read from the consuming app's own
environment — this app's code only ever calls
`supabase.auth.signInWithOAuth({ provider: "github" | "google" })`. Followed the
instruction's own stated *reasoning* (follow the documented convention) over its *literal
ask* (add the placeholders), and left a comment block in `.env.example` recording why that
section is empty rather than silently omitting it.

## 2 — REGRESSION DISCIPLINE: THE HYBRID/STATIC-PLUS-ADAPTER SWITCH, PROVEN NOT ASSERTED

This was the batch's single highest-risk item — a wrong `output` config or a missing
`prerender = true` anywhere could silently make an existing route dynamic, degrading the
site's static-hosting economics and CDN caching. Proven three independent ways, not
asserted:

1. **Route-path identity.** Captured the full route list from a clean pre-change build
   (`find dist -name "*.html" | sort`, 202 entries) before touching `astro.config.mjs`.
   After the switch, captured the same list from `.vercel/output/static` (the adapter's
   output location) and diffed — **empty diff**, twice (once on the interim build, once on
   the final `make verify` build).
2. **Zero server functions.** `find .vercel/output/server -type f` returns **zero files**
   both times — no route's per-request function bundle exists, meaning nothing opted into
   the server zone (correct: this batch adds no route that sets
   `export const prerender = false`; that's Batch 2/3's job).
3. **The adapter's own routing manifest.** `.vercel/output/config.json`'s `routes` array
   contains only filesystem handling, `_astro/` asset caching, and a 404 fallback — the
   exact shape a 100%-static site produces, with no dynamic-route entries.

## 3 — THE RLS GATE, BEHAVIORALLY PROVEN AGAINST A REAL VIOLATION

Per CLAUDE.md SS6 ("presence proves existence, not behavior"), didn't stop at confirming
`check-rls-coverage.mjs` runs and exits 0 against zero tables (trivial, and the required
state for this batch, but not proof the check actually catches anything). Built three
synthetic migration files in a scratch directory outside the repo and ran the real script
against each: a table with no RLS anywhere failed correctly (exit 1, named the table and
file); the same table with RLS added in the same file passed (exit 0); a table with RLS
added only in a LATER, separate file still correctly failed (exit 1) — proving the script
enforces "same migration," not merely "eventually covered somewhere," which is the literal
requirement in RULING-201 SS4 R2's own text. All three outcomes read directly from the
script's real output, not assumed from its logic by inspection alone.

## 4 — WHAT REMAINS OPEN

**restaufwand: 0.** Every one of Batch 1's five listed items shipped and is verified; no
partial work, no deferred piece within this batch's own scope. The next unit of real work is
Batch 2 (the captures endpoint + Kit seam, RULING-202 SS6 item 2) — not started, not begun,
correctly out of this SOW's scope per the dispatch's own explicit exclusion list (no
`/api/*` route, no `@supabase/supabase-js`, no `resend`, no OAuth library — all confirmed
absent from `package.json`; only `@astrojs/vercel` was added).

**Findings for Master's review, named explicitly, none silently absorbed:**
- The `output: "hybrid"` → `output: "static"` + adapter substitution (Finding 2 above) —
  the ruling's own text now names a value that doesn't exist in this Astro major. Worth a
  ruling amendment or at minimum an acknowledgment so a future reader of RULING-202 doesn't
  re-attempt the literal string and hit the same config-parse failure.
- The empty GitHub/Google OAuth section in `.env.example` (the fourth judgment call above)
  — correct per Supabase's documented convention for a Cloud project, but worth Master's
  explicit sign-off since it means Batch 3's auth work will find no placeholder waiting for
  it and should not read that absence as an oversight.
- **Pre-existing, out-of-scope, correctly left alone (circle of control):** `npm audit`
  shows real advisories against `astro@<=7.0.9` itself (the repo's installed major, `5.18.2`,
  is within the vulnerable range) plus `brace-expansion`, `dompurify`, and `mermaid` —
  confirmed these are NOT introduced by this batch (git diff on `package-lock.json` shows
  `node_modules/astro`'s own entry untouched by the `@astrojs/vercel` install; the only new
  advisory line is `@astrojs/vercel`'s own transitive `@vercel/routing-utils`, whose
  suggested fix is jumping to the incompatible `11.0.6`/Astro-7 line this rev correctly
  avoided). Recorded here per the repair taxonomy's circle-of-control rule, not fixed —
  upgrading Astro itself is a real, separate, cross-cutting decision far outside a
  Foundation batch's scope.

## 5 — CHANNEL AUDIT

All decisions, the three real findings, and the one judgment call this session made are
filed in this SOW chain, not left in chat prose. No ruling-request is open from this rev —
the two findings above are flagged for Master's *awareness and optional ruling*, not framed
as a blocking fence; nothing in Batch 2's own scope depends on either being resolved before
work there can start.

— school-backend stream, profrod-site, 2026-08-18
