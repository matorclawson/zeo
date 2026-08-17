---
sow: sfx-vault
project: ducktyper
rev: 25
n: 25
schema_rev: 17
seat: AGENT
incarnation: 383b4556
created: 2026-08-17
updated: 2026-08-17
supersedes: 24
status: SHIPPED
lifecycle: DECISION-RECORD
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-sfx-vault
branch: feat/sfx-vault-package
last_host: matormini-01.local
last_head_sow_repo: self
last_head_work_repo: 707a9d42
issue_first: true
cites: [RULING-008, RULING-096, RULING-107, RULING-261]
ledger:
  - claim: sa-sfx-package-built-closing-dod-2-named-open-by-sow-24s-archaeology-recon
    state: SHIPPED
    commit: ducktyper@707a9d42
    check: "packages/sfx/{types,manifest,resolve,sidecar,index}.ts on disk, pushed to origin/feat/sfx-vault-package (git merge-base --is-ancestor 707a9d42 origin/feat/sfx-vault-package -> rc=0). SFX-VAULT-SOW-01 SD.4 designed 'a barrel over types.ts + manifest.ts + resolve-by-id, no picker.ts'; SOW-10 SE confirmed it still 'interim shape'; SOW-24's own grep found zero '@sa/sfx' mentions across SOW-11 through SOW-23. This closes that gap, not a new one."
    gate: "make verify (npm run typecheck --workspace @sa/sfx + npm run test --workspace @sa/sfx, both part of the full gate below)"
  - claim: live-proof-against-the-real-590-entry-vault-not-a-mock
    state: SHIPPED
    commit: ducktyper@707a9d42
    check: "node --env-file=.env node_modules/.bin/tsx <script importing packages/sfx/src/index.ts> against the real $SA_MEDIA_ROOT/sfx/manifest.json and the real packages/episode-ir/src/sfx-sidecar.generated.json: loadManifest returns 590 sounds; curatedEntries returns 34; resolveByIdOrThrow('data_blip') -> sfx/library/digital-audio/pepSound1.ogg; resolveByIdOrThrow('no-such-sound') throws UnknownSfxIdError; queryTracks({curatedOnly:true, requireLoudEnough:true, requirePerceptible:true}) narrows 34 -> 30, excluding EXACTLY interface-sounds/click_002, interface-sounds/click_003, rpg-audio/bookopen and typewriter — the same four sounds independent SOWs already flagged by ear/measurement (932's fixture table, RULING-096's own typewriter defect). Full output transcribed in the fixture episode's beat 03 codeBlock verbatim."
    gate: "none — an ad hoc tsx script against live vault bytes, not a project gate; the numbers are reproduced verbatim in the rendered fixture (SD) as the durable check"
  - claim: unit-suite-20-tests-including-one-that-encodes-the-ruling-096-defect-by-construction
    state: SHIPPED
    commit: ducktyper@707a9d42
    check: "npm run test --workspace @sa/sfx -> 'src/index.test.ts (20 tests)', all passed. The load-bearing case: 'filters by requirePerceptible, catching the typewriter defect by construction' asserts queryTracks excludes a fixture entry that is loud_enough:true but too_short_to_perceive:true — the exact two-flags-not-one shape RULING-096 SS3c names as the reason v1's single 'audible' flag missed typewriter in production."
    gate: "npm run test --workspace @sa/sfx (subset of the full test gate)"
  - claim: full-gate-green-hygiene-lint-typecheck-test-both-locally-and-via-the-pre-push-hook-independently
    state: SHIPPED
    commit: ducktyper@707a9d42
    check: "make hygiene-check -> OK. make lint-ci -> exit 0, 0 errors (297 unrelated errors in packages/episode-visuals/src/notation+diagrams FIRST measured, then diagnosed and fixed — see the ledger entry below, not this stream's code). npm run typecheck -> exit 0, 0 TS errors including @sa/sfx. npm test -> exit 0, all workspaces 'passed' or 'skipped', zero 'failed'. THEN git push triggered the pre-push hook, which independently re-ran content-lint + hygiene + lint:ci (all workspaces, fresh) + typecheck (all workspaces, fresh) + test (all workspaces, fresh) end to end and the push succeeded — two independent gate runs, not one asserted and trusted."
    gate: "make hygiene-check && make lint-ci && npm run typecheck && npm test, then the repo's pre-push hook (same contract, run again from cold by git itself)"
  - claim: worktree-provisioning-gap-found-and-fixed-not-committed-recorded-for-the-next-stream
    state: FINDING
    commit: ducktyper@707a9d42
    check: "make lint-ci in the freshly-provisioned worktree (RULING-261 .env symlink, npm ci, make link-media/link-fonts/link-compiled/link-sfx/link-music) initially failed with 297 errors, ALL in packages/episode-visuals/src/notation/* and src/diagrams/* — files this branch never touched (git diff origin/main -- packages/episode-visuals/src/notation/ -> empty). A/A on the untouched main checkout: npm run lint:ci -> exit 0, 0 errors — so this was NOT a pre-existing trunk red (unlike facing.test.ts/compile-002 in this chain's history), it was worktree-specific. Root cause, found by reading the failing import chain (NotationGlossary.tsx -> @sa/render-remotion/tokens -> @sa/brand): packages/brand/package.json exports resolve to ./dist/*.d.ts (a REAL build step, tsup, unlike @sa/sfx/@sa/music's source-first pattern) and packages/brand/dist did not exist in the fresh worktree — main's checkout had it built from a prior session. Fix: npm run build --workspace @sa/brand (997ms, dist/*.d.ts written), plus clearing a stale node_modules/.cache/eslint file that had cached the pre-fix failure. Not committed — dist/ and the eslint cache are both gitignored (git check-ignore confirms both). Recorded here so the next stream provisioning a fresh worktree does not re-diagnose this: the CLAUDE.md SS10 ritual's 'producers run' step (SOW-01 SG names 'Prisma client + brand DTS on disk') needs @sa/brand's build, and it is not implied by npm ci alone."
    gate: "none — a recon finding during gate triage, not itself a project-gate claim; the FIX is proven by the subsequent green make lint-ci above"
next_three_acts:
  - "MASTER: merge feat/sfx-vault-package (707a9d42, on origin) whenever convenient — no shared-contract touch (SFX_FILES/04-resolve.ts untouched), no other stream depends on @sa/sfx yet, so this is a low-risk merge."
  - "A FUTURE STREAM, if it wants @sa/sfx consumed rather than just built: the three hand-rolled manifest readers (generate-sfx-enum.mjs, generate-sfx-sidecar.mjs, media.ts's existsSync check) were deliberately NOT rewired to import @sa/sfx this session — they are plain .mjs run via `node --env-file=.env script.mjs` (packages/cli/src/run.ts:104-118's runNode, no TS loader), and @sa/sfx's barrel needs a TS-aware loader (proven: plain node fails on the .js-suffixed relative imports; node_modules/.bin/tsx succeeds). Wiring the generators to the package needs either a build step for @sa/sfx (breaking its source-first parity with @sa/music) or switching runNode to a tsx-based invocation — a real design fork, not mine to resolve unilaterally this session."
  - "THE CLAUDE.md SS10 RITUAL WORDING (routed, not owed by this stream): RULING-261 already fixed the .env-copy step; this SOW's ledger 5 names a second gap in the same ritual (producer builds like @sa/brand are not implied by npm ci and are not named as a step). Same doc-fold lane RULING-261 SS'Routed, not ruled here' pointed at."
---

# SOW-25 — `@sa/sfx` is built: the package three SOWs named and none shipped

> **Created:** 2026-08-17 · **Status: SHIPPED** · supersedes 24 (the archaeology recon).
> Filed by an AGENT-seat stream Claude (RULING-206), operator directive: build fixtures for
> all streams regardless of RULING-241 caution, so long as no standing ruling forbids the
> specific thing built. Nothing here is forbidden — it completes a design RULING-008 already
> ratified and SOW-01 already spec'd. ASCII-only.

## A. What this session did, and why this was the real gap

Per the spawn brief, I read the chain's earliest filings (Charter, SOW-01) and its most recent
ten (SOW-14 through SOW-24, newest last), plus `SFX-VAULT-SOW-24-archaeology-recon.md` in full
(the RULING-241 chain-archaeology pass filed the day before this session). SOW-24's own §3(ii)
named the gap precisely: **`@sa/sfx` — designed at SOW-01 §D.4 ("a barrel over types.ts +
manifest.ts + resolve-by-id, no picker.ts"), confirmed still "interim shape" at SOW-10 §E, and
absent from every SOW from 11 through 23** (`grep -c '@sa/sfx'` on that span → zero in every
file, re-verified this session). The seam it was meant to sit behind (the enum generator, the
sidecar) went green at SOW-22/23. The package itself never got built.

**I checked the obvious alternative first and ruled it out on evidence, not assumption.** The
spawn brief suggested sfx might want a music-sidecar-style mechanism (a measured selection
sidecar over ffprobe/ffmpeg facts). It already has one: `packages/episode-ir/src/
sfx-sidecar.generated.json`, `make sfx-sidecar` / `sfx-sidecar-check`, built at SOW-16/17 under
`RULING-096` — and `RULING-107` (the music-sidecar's own governing ruling) cites *this stream's*
sidecar as its precedent, not the other way round. Building a second sidecar would have been
duplicate, not gap-closing. `@sa/sfx` — the package that was designed to wrap both the manifest
and the sidecar and never was — is the real unbuilt slice.

**I also checked Sonniss indexing (DoD-1's second clause), SOW-24's other named drop, and ruled
it out for a harder reason: the raw bytes are not on this machine.** `find /Users/rodbot/
Documents/SA_Media -maxdepth 1 -iname '*sonniss*'` → empty. The prior sessions' SOWs reference
`/Users/riverar/...` paths and a 22GB Sonniss archive that simply is not present under this
operator's `SA_Media` today. Indexing zips that do not exist is not buildable here; recorded so
a future seat on a machine that does have the archive does not read this session's silence on
Sonniss as a decision.

## B. The build

`packages/sfx/src/` — five files, mirroring `@sa/music`'s shape exactly where the shapes match
and diverging exactly where `RULING-008 F3` requires it:

- `types.ts` — `SfxManifestEntrySchema`/`SfxManifestSchema` (the 590-entry manifest's real
  shape, including `placeholder` — present on `explosion`, which maps to a glass-impact
  stand-in per SOW-01's ledger) and `SfxSidecarEntrySchema`/`SfxSidecarSchema` (RULING-096's
  measured fields).
- `manifest.ts` — `loadManifest`/`saveManifest`/`emptyManifest`, fail-closed Zod validation,
  atomic write (temp + rename), copied from `@sa/music/src/manifest.ts`'s contract verbatim.
- `resolve.ts` — the DoD-2 ask itself: `resolveById` (null on miss) and `resolveByIdOrThrow`
  (throws `UnknownSfxIdError`, matching `validateSfx()`'s own fail-closed posture at
  `packages/episode-compiler/src/stages/validate/sfx.ts`) plus `curatedEntries`.
- `sidecar.ts` — `parseSidecar` + `queryTracks`, the same shape as `@sa/music/src/sidecar.ts`'s
  `queryTracks` (itself built this session by the sibling `music-sidecar` stream under
  `RULING-107`). **Deliberately no `pickTrack` equivalent** — `RULING-008 F3`: "a runtime
  pickSfx over the open library is explicitly NOT built now." `queryTracks` returns candidates;
  it never rolls dice and it writes nothing back. `SFX_FILES`/`04-resolve.ts`'s compiled enum,
  which authored episodes actually resolve through, is untouched — this package sits beside
  that seam, not inside it.
- `index.ts` — the barrel.

## C. The proof, against real bytes not a fixture mock

Every claim above is checked in the ledger against the **real** vault: the actual 590-entry
`$SA_MEDIA_ROOT/sfx/manifest.json` and the actual `sfx-sidecar.generated.json` on disk, run via
`node --env-file=.env node_modules/.bin/tsx` (plain `node` cannot load the package's `.js`-
suffixed relative imports against raw `.ts` siblings — confirmed by trying it first and reading
the `ERR_MODULE_NOT_FOUND`, not assumed). The decisive number: `queryTracks` asked for
`curatedOnly + loud_enough + perceptible` narrows the 34 curated sounds to exactly 30,
**excluding by construction** the two 0.01s clicks, `bookopen` (-11.5dB), and `typewriter` — the
identical four sounds `932-fixture-sfx-library.md`'s own listening table already flagged as
suspect and `RULING-096` was built specifically to catch. The query surface reproduces, from
measured facts alone, a defect list this chain paid a full session to discover by ear.

## D. The fixture, rendered

`content/episodes/970-fixture-sfx-package-resolve.md` — new fixture, not a reuse of `932` or
`954`. Four beats: the gap on the record, `resolveByIdOrThrow` against the real manifest
(success + fail-closed throw), the real `queryTracks` call and its real output (verbatim
numbers from §C), and a closer beat stating the boundary held (no picker, `SFX_FILES` untouched)
— including one `sfx: [{name: data_blip}]` dispatch so the render itself proves the compiled
enum path still plays a real curated sound, unrelated to and unbroken by this package's
addition.

Rendered via `make episode-render episode=970-fixture-sfx-package-resolve ratio=9x16`:
**`/Users/rodbot/Documents/SA_Media/renders/episodes/970-fixture-sfx-package-resolve/
970-fixture-sfx-package-resolve_9x16_social.mp4`** — 22,498,206 bytes, 66.26s (`ffprobe`
confirmed), rendered in 349.9s wall. Compile-only gate (`make episode-compile`) was run first
and was clean before spending the render's TTS/alignment cost.

## E. The gate, twice

Local: `make hygiene-check` (OK), `make lint-ci` (exit 0 after the fix in §F below),
`npm run typecheck` (exit 0, 0 TS errors, `@sa/sfx` included), `npm test` (exit 0, every
workspace `passed` or `skipped`, zero `failed` — the `stderr` lines visible in the raw log are
deliberate negative-path assertions in other packages' test suites, not failures; verified by
reading every `Test Files`/`Tests` summary line, not the grep-for-"error" shortcut this chain's
own SOW-23 named as the class of mistake to avoid).

Then `git push` triggered this repo's pre-push hook, which **independently re-ran the entire
gate from a cold state** — `content-lint`, hygiene, `lint:ci` across all ~50 workspaces fresh,
`typecheck` across all workspaces fresh, `test` across all workspaces fresh — and the push
succeeded. Two independent runs of the same contract, not one run asserted and trusted.

## F. The gap this build surfaced, fixed, and left unshipped (deliberately)

`make lint-ci` first failed with 297 errors, entirely inside `packages/episode-visuals/src/
notation/*` and `src/diagrams/*` — files `git diff origin/main -- packages/episode-visuals/
src/notation/` proves this branch never touched. **A/A on the clean main checkout: `npm run
lint:ci` there is exit 0, 0 errors** — so unlike this chain's known pre-existing reds
(`facing.test.ts`, `compile-002`, both A/A-proven red-on-trunk-too at SOW-23), this one was
**worktree-specific, not trunk-pre-existing**. I did not stop at "not mine" — a worktree gap a
future stream will re-hit is cheaper to name now.

Traced the import chain: `NotationGlossary.tsx` → `@sa/render-remotion/tokens` → `@sa/brand`.
Unlike `@sa/sfx`/`@sa/music` (source-first, no build step), `@sa/brand`'s `package.json` exports
resolve to `./dist/*.d.ts` — a real `tsup` build. My fresh worktree (provisioned per
`RULING-261`'s `.env` symlink + `npm ci` + the `link-*` targets) never ran it; the main checkout
had `dist/` from a prior session. `npm run build --workspace @sa/brand` (997ms) fixed it; a
stale `node_modules/.cache/eslint` file (cached the pre-fix failure) needed clearing too, found
by testing `npx eslint .` directly without `--cache` and getting 0 errors, which isolated cache
from cause before touching anything.

**Neither fix is committed** — `dist/` and the eslint cache are both `git check-ignore`d, so
there is nothing to land. Recorded in the ledger and `next_three_acts` so the next stream to
provision a fresh `ducktyper` worktree does not re-spend a triage session on the same 297 errors.

## G. Channel audit

All decisions, the Sonniss-scope ruling-out, the worktree-provisioning finding, and this SOW's
own filing are recorded in this chain. Exceptions: none. No ruling was requested — nothing here
forked against a standing ruling; `RULING-008 F3`'s picker ban was read and respected, not
routed around.

*You can't walk a list.*
