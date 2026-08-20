---
sow: local-dev-resilience
project: profrod-site
rev: f
n: 6
schema_rev: 17
incarnation: 8629cc0a
resume_cost: 1
created: 2026-08-20
updated: 2026-08-20
supersedes: 5
requested_by: "profrodai/RULING-207 (Master, 2026-08-20), citing the operator in-session: pasted a make dev log showing two profrodVariant fallback warnings (act-ready-to-work, act-building-midcentury-tools), asked to find those poses in zeroemployeeorg/ducktyper and copy them in without touching or removing anything there"
status: SHIPPED
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: profrodai/org
sow_worktree: /Users/rodbot/code/profrodai/org
work_repo: profrod-site
work_worktree: /Users/rodbot/code/profrodai/profrod-site
branch: main
last_host: matormini-01.local
last_head_sow_repo: self
last_head_work_repo: 6930935
done_when: "src/assets-local/characters/ProfRodTypes.ts's PROFROD_POSES array gains \"act-ready-to-work\" and \"act-building-midcentury-tools\" as additional entries (existing \"working\"/\"building\" entries untouched); ProfRodRegistry.ts's PROFROD_ASSETS mapped-type object maps both new keys to the SAME already-imported profrodWorking/profrodBuilding variables (no new import, no new asset file); npx tsc --noEmit is clean; make render-check passes on both /courses/agentic-coding-with-cursor and /courses/langgraph-agent-orchestration; a fresh, owned make dev run loading both course pages produces zero \"is not a known Prof Rod pose\" lines in the full server log (grepped, not sampled) for either variant name. Met this rev: all of the above, plus a mapped-type contract this stream's spawn message did not name (PROFROD_ALT_TEXTS, same { [K in ProfRodVariant]: string } shape, same file) found by direct read and updated in step, since tsc's own mapped-type check would have failed without it; make lint/typecheck/test all re-run green (0 errors, 297/297 tests); grep confirmed the two live short-key call sites named in the ruling (Lab.tsx:90, OpenSource.tsx:143) plus two more found this rev (ComingSoonSection.tsx:21, Notes.tsx:95) all reference only the untouched \"working\"/\"building\" keys, zero collision with the new act-* keys."
restaufwand: "0 items in this stream's own charter — RULING-068, RULING-070, RULING-071, RULING-206, and RULING-207 are all now shipped. Nothing new opened this rev. Unrelated, pre-existing, not this rev's scope: the check-social-cards finding SOW-2/SOW-5 already logged against a different stream's zeo-itam-autumn-2026 content (not re-run this rev since RULING-207's verification list does not ask for make gates/make verify, only tsc/render-check/make-dev-log/lint+typecheck+test — all of which were run and are green). Carried forward unchanged: OAuth provider wiring against local Supabase (RULING-201/202), IslandErrorBoundary's own componentDidCatch behavioral test, the @astrojs/node version pin, the pre-existing Astro.request.headers build warning."
abweichung: none
ledger:
  - claim: two-act-prefixed-pose-keys-added-additively-to-both-registry-files
    state: SHIPPED
    commit: profrod-site@6930935
    check: "git diff (captured before commit): ProfRodTypes.ts PROFROD_POSES gains exactly 2 lines (\"act-ready-to-work\", \"act-building-midcentury-tools\") appended after the existing act-desk-bell entry; ProfRodRegistry.ts PROFROD_ASSETS gains exactly 2 lines mapping both new keys to profrodWorking/profrodBuilding (the same variables imported on lines 17/20, already used by the untouched \"working\"/\"building\" keys) — zero new import statements, zero new asset files, confirmed by re-reading the full diff before staging. Total diff: 2 files changed, 6 insertions(+), 0 deletions(-)."
    gate: "git diff --stat and full git diff read directly this rev before commit"
  - claim: third-mapped-type-object-found-and-updated-not-named-in-spawn-message
    state: SHIPPED
    commit: profrod-site@6930935
    check: "ProfRodRegistry.ts:68 declares PROFROD_ALT_TEXTS: { [K in ProfRodVariant]: string } — a second mapped type over the identical ProfRodVariant key set, sitting directly below PROFROD_ASSETS in the same file, not mentioned in this rev's spawn message (which named only PROFROD_ASSETS). Read in full before editing; without an entry for both new keys here, tsc would fail the same mapped-type check the spawn message itself cited as the correctness mechanism. Added \"act-ready-to-work\": \"Prof Rod ready to work\" and \"act-building-midcentury-tools\": \"Prof Rod building with tools\" — byte-identical text to the existing \"working\"/\"building\" alt strings, consistent with the ruling's own framing (same pixels, two names)."
    gate: "direct file read of ProfRodRegistry.ts in full this rev, tsc run after the addition confirms the contract holds"
  - claim: mapped-type-contract-holds-tsc-clean
    state: SHIPPED
    commit: profrod-site@6930935
    check: "npx tsc --noEmit -> zero output, zero errors. make typecheck (content-gen + tsc) -> 433 files, 0 errors, 0 warnings, 137 pre-existing hints (byte-identical hint count to SOW-5's own baseline, none touching ProfRod files) — confirms all three mapped types (PROFROD_ASSETS, PROFROD_ALT_TEXTS, and the ProfRodVariant union itself) stayed in sync after the edit."
    gate: "npx tsc --noEmit + make typecheck, both run directly this rev"
  - claim: existing-short-key-call-sites-confirmed-untouched-and-unaffected
    state: SHIPPED
    commit: profrod-site@6930935
    check: "Grepped the full src/ tree for profrodVariant=\"working\"/\"building\" (both JSX-attribute and object-literal forms) before editing, per the ruling's own instruction to verify rather than assume: 4 live call sites found — src/views/Lab.tsx:90 and src/views/OpenSource.tsx:143 (both named in the ruling and confirmed), plus two the ruling did not name: src/components/ComingSoonSection.tsx:21 (default prop value) and src/views/Notes.tsx:95. All four reference only the untouched short keys \"working\"/\"building\"; none reference the new act-* keys; the change is purely additive (new object entries, zero renames/removals) so all four are structurally unaffected. Re-grepped after the edit landed to confirm zero new matches introduced."
    gate: "grep -rn across src/ for both pose-key forms, run before and after the edit this rev"
  - claim: both-affected-courses-render-check-clean
    state: SHIPPED
    commit: profrod-site@6930935
    check: "make render-check ROUTE=/courses/agentic-coding-with-cursor -> HTTP 200, real render confirmed (<title>Agentic Coding with Cursor | Prof Rod</title>, chrome markers present). make render-check ROUTE=/courses/langgraph-agent-orchestration -> HTTP 200, real render confirmed (<title>LangGraph Agent Orchestration | Prof Rod</title>, chrome markers present). Each check started and stopped its own dev server on :8080, confirmed torn down after."
    gate: "make render-check, run directly against both named routes this rev"
  - claim: fresh-make-dev-run-confirms-both-fallback-warning-lines-gone
    state: SHIPPED
    commit: profrod-site@6930935
    check: "Confirmed no dev server already running (lsof -i :8080/:5173 empty) before starting — no conflict with the sibling stream, which had already landed and was not running a server at the time. Started an owned `make dev` in the background, logged to a file. Server came up clean (astro v5.7.14 ready in 398ms, listening on :8080). Loaded both course pages via curl: agentic-coding HTTP 200, langgraph HTTP 200. Full server log shows '17:41:54 [200] /courses/agentic-coding-with-cursor 1177ms' and '17:41:54 [200] /courses/langgraph-agent-orchestration 716ms' with ZERO 'is not a known Prof Rod pose' lines anywhere in the log — grepped the complete log file for that exact string, exit code 1 (no match), not sampled from memory. Server killed (PID confirmed via ps), port 8080 confirmed free via lsof afterward."
    gate: "owned fresh make dev run, full log captured to file and grepped for the exact warning substring, this rev"
  - claim: full-regression-lint-typecheck-test-green
    state: SHIPPED
    commit: profrod-site@6930935
    check: "make lint -> exit 0, zero output (zero-warning gate). make typecheck -> 433 files, 0 errors, 0 warnings, 137 pre-existing hints (matches SOW-5 baseline). make test -> 36 files passed, 297 tests passed (byte-identical count to SOW-5's own post-fix baseline, confirming this rev's 2-file additive diff touched zero test-covered behavior). git diff --stat HEAD~1 confirms total surface is exactly 2 files (ProfRodTypes.ts, ProfRodRegistry.ts), matching the ruling's own s1 scope exactly."
    gate: "make lint + make typecheck + make test, all run directly this rev"
  - claim: origin-main-checked-no-rebase-needed-before-commit
    state: SHIPPED
    commit: profrod-site@6930935
    check: "git fetch run before committing. git merge-base --is-ancestor origin/main HEAD confirmed true — origin/main (85f80fe) is a strict ancestor of local HEAD, which already included the sibling stream's landed RULING-206 commit (7752a95) plus this rev's own work; no divergence, no rebase required. Committed by explicit pathspec (git add src/assets-local/characters/ProfRodTypes.ts src/assets-local/characters/ProfRodRegistry.ts, never -A), pre-commit hooks (to-webp, fit-card, content-lint) ran clean. Not pushed — no push instruction was given in this rev's charter; local branch is 2 commits ahead of origin/main (the sibling's 7752a95 plus this rev's 6930935)."
    gate: "git fetch + git merge-base --is-ancestor + git log, all run directly this rev before commit"
---

# SOW — local-dev-resilience — Rev f (SOW-6: ProfRod pose registry gains act-* aliases, RULING-207 shipped)

## 0 — scope and relation to the parallel RULING-206 rev

This rev shares the `local-dev-resilience` stream with a parallel instance working RULING-206 (the
`/api/capture` fail-soft fix). Per spawn instruction, checked the live SOW directory before
starting: SOW-5 (`local-dev-resilience-SOW-5-capture-fails-soft-shipped.md`, RULING-206, SHIPPED)
had already landed at `profrod-site@7752a95` by the time this rev began. This rev's own two-file
diff (`ProfRodTypes.ts`, `ProfRodRegistry.ts`) has zero file overlap with RULING-206's diff
(`src/pages/api/capture.ts`, `src/test/apiCapture.test.ts`) — confirmed via `git status`/`git diff`
before and after, no merge conflict encountered, none expected.

## 1 — the fix, exactly as chartered

`src/assets-local/characters/ProfRodTypes.ts`: `PROFROD_POSES` array gains `"act-ready-to-work"`
and `"act-building-midcentury-tools"`. `src/assets-local/characters/ProfRodRegistry.ts`:
`PROFROD_ASSETS` gains both keys mapped to the same already-imported `profrodWorking`/
`profrodBuilding` variables. No new import, no new asset file — confirmed by reading the full diff
before staging (6 insertions, 0 deletions, 2 files).

## 2 — one thing the spawn message didn't name: a third mapped type

`ProfRodRegistry.ts` also declares `PROFROD_ALT_TEXTS: { [K in ProfRodVariant]: string }` directly
below `PROFROD_ASSETS`, in the same file, same key type. The spawn message and the ruling's own s1
named only `PROFROD_ASSETS`. Read the file in full before editing (as instructed) and found this
second mapped type would have broken `tsc`'s own mapped-type contract — the exact mechanism both
documents cite as the correctness proof — if left unmodified. Added both alt-text entries,
byte-identical in wording to the existing `"working"`/`"building"` strings, consistent with the
ruling's own framing that this is the same asset under two names.

## 3 — verification, all four items from ruling s4 / spawn message, run directly this rev

1. `npx tsc --noEmit` clean, `make typecheck` 433 files / 0 errors / 0 warnings / 137 pre-existing
   hints (unchanged baseline).
2. `make render-check` on both affected routes: both HTTP 200, real render confirmed by title tag
   and chrome markers.
3. Fresh, owned `make dev` (confirmed no conflicting server already running first): both course
   pages loaded via curl, both `[200]` in the server log, full log grepped for the exact fallback
   warning substring — zero matches, exit code 1.
4. `make lint` exit 0, `make typecheck` green, `make test` 297/297 passing across 36 files
   (matches SOW-5's own post-fix baseline exactly, confirming zero regression).

Additionally grepped for live references to the bare `"working"`/`"building"` keys before touching
either file, per the ruling's explicit instruction to verify rather than assume: found the two call
sites the ruling named (`Lab.tsx:90`, `OpenSource.tsx:143`) plus two more (`ComingSoonSection.tsx:21`
default prop, `Notes.tsx:95`) — all four reference only the untouched short keys, none collide with
the new `act-*` keys, confirmed unaffected both by inspection and by the additive nature of the diff
itself.

## 4 — git discipline

Committed by explicit pathspec, never `-A`, never bare `git commit`, never `--no-verify`.
`git fetch` + `git merge-base --is-ancestor origin/main HEAD` run before commit: origin/main
(`85f80fe`) confirmed a strict ancestor of local HEAD, which already carried the sibling stream's
landed `7752a95`. No divergence, no rebase needed. Landed at `profrod-site@6930935`. Not pushed —
no push instruction in this rev's charter.

## 5 — restaufwand

Zero items in this stream's own charter (RULING-068, -070, -071, -206, -207 all shipped). Nothing
new opened this rev. The `check-social-cards` finding SOW-2/SOW-5 already logged against a
different stream's content is not re-run here since this rev's verification list (ruling s4) does
not call for `make gates`/`make verify` — only the four checks above, all green.
