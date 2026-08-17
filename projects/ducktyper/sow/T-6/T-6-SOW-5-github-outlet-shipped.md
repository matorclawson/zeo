---
sow: T-6
project: ducktyper
rev: e
n: 5
schema_rev: 17
genre: sow
created: 2026-08-17
updated: 2026-08-17
supersedes: T-6-SOW-4-ruling-271-confirmed-held.md
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
requested_by: T-6-parent-agent
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-t6-github-card
branch: feat/t6-source-card-github-outlet
last_host: rodbot
last_head_sow_repo: 30a7f634
last_head_work_repo: 03a03989
done_when: "content/episodes/937-fixture-source-card-github-outlet.md compiles clean (zero diagnostics), materializes, and renders through the real pipeline to a valid, playable mp4 at /Users/rodbot/Documents/SA_Media/renders/episodes/937-fixture-source-card-github-outlet/937-fixture-source-card-github-outlet_9x16_social.mp4 whose frames visibly show the new github outlet's card compositing correctly; full workspace gates (hygiene-check, npm run typecheck, make lint-ci, make test) pass clean on the branch."
restaufwand: "0 for this specific scope (github outlet, additive). Unrelated to this SOW but named for completeness per RULING-271 §5: paper-anchor retirement (§3) remains an undecided, unchartered future act; no new source-card preset beyond github was asked for or built. Master still owns the actual merge to main (rebase, gate, merge --no-ff, gate again, push) per the merge ritual — this branch is staged, not merged."
abweichung: "operator-override-after-master-stop — SOW-4 (this chain's prior rev) recorded a HELD status with an explicit refusal to build, reasoning that RULING-271 forecloses inventing new source-card work absent an operator ask. Master relayed that the operator was consulted directly and chose 'build fixtures anyway for all streams,' overriding the build-vs-hold question specifically while explicitly NOT overriding RULING-271's actual content (still no SC-1 re-cut, still no conflict with shipped SC-* work). Master then named the two RULING-271 §5-legitimate paths (operator names a new preset, or a future session scopes paper-anchor retirement) and chose the smaller/lower-risk of the two: a new, additive outlet (github), not the paper-anchor removal (which touches a live Playwright capture path, an error code, and an IR enum member — a real removal decision, not mechanical). This SOW records that build."
carry_forward:
  - "T-6-SOW-2's four legacy carry-forward items remain as SOW-4 left them: T14 IR-consolidation and the projectService lint migration and normalize-stickers convention are already resolved on main (off-ledger, unchanged by this round); the authenticity/impersonation item remains a standing operator-accepted risk (T6-source-card-SOW.md 'decision 5: authored authenticity, no provenance'), untouched by this round — the github outlet does not add or remove any provenance/watermark mechanism, it follows the exact same authored-recreation posture as arxiv/x."
  - "paper-anchor retirement (RULING-271 §3/§5(b)) remains undecided and unchartered. Not touched this round. A future session scoping it should treat it as its own decision, per the ruling's own instruction not to bundle it reflexively."
  - "the poisoned node_modules/.cache/eslint file this round found and fixed (see ledger) is local to the /Users/rodbot/code/zeroemployeeorg/ducktyper-t6-github-card worktree only — it is gitignored, not part of this commit, and does not need any action from Master or a future session; noted here only so the symptom (297 spurious lint-ci errors, all @typescript-eslint/no-unsafe-assignment against @sa/episode-visuals, vanishing when the cache file is reset to '{}') is not mistaken for a real regression if anyone else hits it in a similarly fresh worktree that ran lint-ci before building @sa/brand."
ledger:
  - claim: github-outlet-built-and-wired-end-to-end
    state: PROVEN
    commit: 03a03989cf819ec867d44b068052be0d6b27f0b6
    check: "git show --stat 03a03989 in /Users/rodbot/code/zeroemployeeorg/ducktyper-t6-github-card shows 15 files changed: new packages/image/src/sourceCards/githubCard.ts (buildGithubCardSvg, hand-built SVG following arxivCard.ts's exact pattern), renderSourceCard.ts (+renderGithubCard, reuses INTER_FILES — no new font assets), index.ts (+3 exports), content-collections.ts (SourceCardAuthoringSchema.outlet: arxiv|x -> arxiv|x|github, +6 optional github fields: owner/repo/description/language/stars/license), and five episode-compiler files (validate/overlays.ts's E253/E254 now cover the github arm via sourceCardOutlets()/sourceCardMissingFields()/sourceCardSource() helpers; validate/types.ts's OverlayRef widened; 04-resolve.ts's SourceCardContent widened + CARD_STYLE_VERSION 2->3 + cacheKey hashes all 6 new fields + assignSourceCardContent split into assignArxivXFields/assignGithubFields to stay under the sonarjs cognitive-complexity budget; resolve-overlays.ts's SourceCardOverlayContent widened; orchestrator.ts's renderSourceCard dispatch is now a 3-way if/else on content.outlet, not a 2-way ternary)."
    gate: "npm run typecheck -w @sa/image && npm run typecheck -w @sa/episode-compiler (both clean, confirmed twice — once before and once after the cognitive-complexity refactor); npm run lint -w @sa/image (clean); npm run lint -w @sa/episode-compiler (one sonarjs warning on assignSourceCardContent found and fixed by the split, re-ran clean after)"
  - claim: fixture-937-compiles-materializes-renders-to-real-mp4
    state: PROVEN
    commit: 03a03989cf819ec867d44b068052be0d6b27f0b6
    check: "content/episodes/937-fixture-source-card-github-outlet.md — 4 beats, github outlet exclusively (no arxiv/x beats; 903-fixture-e2-paper-anchor.md remains the arxiv/x fixture, untouched). `make episode-compile episode=937-fixture-source-card-github-outlet` -> 'Compiled successfully — no diagnostics', log shows exactly 2 unique 'rendered source-card' lines (zeroemployeeorg/ducktyper, resvg/resvg-js) for 3 source-card beats, proving beat 3's byte-identical recall of beat 1's content correctly de-duped via the widened sourceCardCacheKey rather than triggering a 3rd render. `npx tsx packages/episode-materializer/src/cli/materialize.ts --ir=.episode-cache/937-fixture-source-card-github-outlet.ir.json --skip-synth --skip-align` -> clean, 0 API calls (all 4 beats are audio kind:hold, no TTS/ASR needed — matches 903's own documented discipline). `npx tsx packages/comic-episodes/src/render/render.mjs --episode=937-fixture-source-card-github-outlet --ratio=9x16 --quality=social` (RIME_API_KEY set to a placeholder string only to satisfy an unconditional-but-otherwise-unused constructor check in packages/studio/src/cli/generate-from-ir.ts — never actually calls Rime since there are zero speech events) -> 'Rendered 309/309' / 'Encoded 309/309' / '✅ Render complete in 138.3s — 3.4 MB' -> /Users/rodbot/Documents/SA_Media/renders/episodes/937-fixture-source-card-github-outlet/937-fixture-source-card-github-outlet_9x16_social.mp4. ffprobe on that exact path: codec_name=h264/aac, width=1080, height=1920, avg_frame_rate=30/1, duration=10.346667s, size=3560759 bytes — a valid, complete, playable file (moov atom present; an earlier interrupted attempt under heavy concurrent machine load, ~42 other agents' chrome-headless-shell processes live at the time, left a truncated pre-encode.mp4 with no moov atom in a temp dir — that attempt's output was discarded, not used as evidence, and the re-run that actually succeeded is the one cited here). Extracted frames at 1s intervals via ffmpeg fps=1; frame_002.png and frame_004.png visually confirm the two distinct github cards (zeroemployeeorg/ducktyper with TypeScript/2.4k/MIT, and resvg/resvg-js with Rust/740/no-license-shown) actually composite into the real rendered video, not just into the standalone PNG smoke test."
    gate: "ffprobe (see above); visual frame inspection (see above); a background Monitor task independently confirmed the same file's existence/size/timestamp via 'ls -la', landing a task-notification that matches the direct check byte-for-byte"
  - claim: full-workspace-gates-clean-on-branch
    state: PROVEN
    commit: 03a03989cf819ec867d44b068052be0d6b27f0b6
    check: "In /Users/rodbot/code/zeroemployeeorg/ducktyper-t6-github-card on branch feat/t6-source-card-github-outlet at 03a03989: `make hygiene-check` -> '✓ hygiene OK'. `npm run typecheck` (all workspaces) -> exit 0, every package's tsc -p tsconfig.json --noEmit clean (episode-visuals initially failed with TS2307 Cannot find module '@sa/brand' — a fresh-worktree gap, not a code defect: @sa/brand ships compiled dist/ output per its package.json 'types': './dist/index.d.ts', and this worktree's node_modules had never had it built; `npm run build -w @sa/brand` fixed it, re-run was clean). `make lint-ci` (all workspaces) -> exit 0 after one more fresh-worktree artifact was found and fixed: the shared node_modules/.cache/eslint file had been poisoned by a lint-ci run that happened BEFORE @sa/brand was built, so ESLint's type-aware cache had 297 stale 'Unsafe assignment of an error typed value' / 'cannot be resolved' entries against packages/episode-visuals/src/notation/*, all downstream of the same missing-@sa/brand-dist symptom; confirmed by (a) running `ESLINT_STRICT=1 npx eslint .` directly inside packages/episode-visuals with no --cache flag -> zero errors, (b) stashing every one of this SOW's source edits and re-running the same single-file lint on stock main -> zero errors, proving episode-visuals itself was never broken, only the stale cache entry was; overwriting node_modules/.cache/eslint with a valid empty flat-cache object ('{}') and re-running `make lint-ci` -> exit 0, clean across every package including episode-visuals. `make test` (all workspaces) -> exit 0; @sa/episode-compiler's own suite specifically re-checked (117 tests / 12 files, including tests/integration/compile-926.test.ts and compile-920.test.ts, i.e. other fixtures' compile tests) -> all passing, confirming this round's edits did not regress any existing compiler behaviour."
    gate: "exit codes captured directly from each command; the eslint-cache diagnosis is independently reproducible (documented in the check above) rather than asserted"
  - claim: worktree-collision-detected-and-recovered-from
    state: FINDING
    commit: self
    check: "Early in this round, edits were made directly in the shared primary worktree /Users/rodbot/code/zeroemployeeorg/ducktyper (per the spawn message's original work_worktree). A concurrent, unrelated seat was found to be actively checking out different branches and editing overlapping files in that exact same directory in real time (git branch --show-current returned feat/animated-variants-episode-wire, then later feat/acting-flinch-verb, neither ever set by this seat; re-grepping 04-resolve.ts's ResolvedOverlay.outlet type after an Edit call that had reported success showed the OLD 'arxiv'|'x' union, not the edited one — the edit had been silently clobbered). No corruption of that other seat's work is believed to have occurred (this seat never committed, staged, or force-pushed anything there), but to stop contributing to the race, this seat opened its own isolated `git worktree add` at /Users/rodbot/code/zeroemployeeorg/ducktyper-t6-github-card off origin/main and redid all edits there from a verified-clean state, file by file, re-confirming each one's pre-edit content matched stock main before applying the same edit a second time."
    gate: "none — process/safety finding, not a project verify gate. Recorded so Master knows the shared work_worktree convention this stream's earlier SOWs assumed is not currently safe for concurrent multi-seat sessions, and so a future session doesn't assume the shared worktree's mid-session state (e.g. anything under content/episodes/ or packages/ observed there transiently during this window) belongs to T-6."
  - claim: sow-repo-commit-message-race-this-filing-hit
    state: FINDING
    commit: c4781d414e689405b9a183486d47a0c9620fa711
    check: "The commit that actually carries this SOW-5 file's content (confirmed byte-identical via `git show c4781d4:projects/ducktyper/sow/T-6/T-6-SOW-5-github-outlet-shipped.md` diffed against the working-tree file, zero diff) is titled 'sow(audience-eval): file SOW-4, synthetic panel shipped + fixture rendered' — a different stream's commit message, not the one this seat passed to `git commit -m`. `git log --all --oneline -- projects/ducktyper/sow/audience-eval/AUDIENCE-EVAL-SOW-4-synthetic-panel-shipped.md` finds that file uncommitted anywhere (still `??` in `git status` at the time this was caught) — meaning the audience-eval seat's own `git commit` either never completed or its staged content was lost, while ITS message landed on THIS seat's tree. `org` is a shared repo under heavy concurrent multi-seat write load this session (the same root cause `CONCURRENT-SEATS-SOW-1` already named); `HEAD` moved twice more (to unrelated `d1`/other streams' commits) in the few seconds between discovering this and attempting any fix, so `git commit --amend` was judged unsafe (amending a commit that is no longer even the tip risks orphaning or corrupting whichever seat's commit landed on top) — this ledger entry plus the note below the frontmatter is the non-destructive correction: content is correct and intact at `c4781d4`, only that one commit's *message* misattributes authorship."
    gate: "none — integrity finding, not a project verify gate. Flagged so Master (or a `git log`-reading future session) does not misread `c4781d4`'s authored narrative as authoritative for either T-6 or audience-eval — T-6's own record is this SOW-5 file's actual content, correctly present in that commit's tree regardless of its mislabeled title."
---

**Commit-message correction, read this first:** the commit that carries this file's
content in the `org` repo (content-hash-verified identical to what's below) is
mistitled `sow(audience-eval): file SOW-4, synthetic panel shipped + fixture rendered`
— a different concurrent stream's message, not this filing's. This SOW-5's actual
subject is the T-6 github source-card outlet described below; the mislabeling is a
commit-message race across two concurrent seats writing to the same shared `org` repo
in the same few seconds (see the `sow-repo-commit-message-race-this-filing-hit` ledger
entry for the full account and why `--amend` was judged unsafe once caught). File
content, not the enclosing commit's title, is this filing's actual record.


# BUILD — T-6 github source-card outlet: built, fixture-proven, real mp4 rendered

Per Master's mid-session correction: the operator was consulted directly and chose
"build fixtures anyway for all streams," overriding this chain's prior HELD/no-build
disposition (`T-6-SOW-4-ruling-271-confirmed-held.md`) on the build-vs-hold question
specifically, while explicitly *not* overriding `RULING-271`'s actual content (still no
`SC-1` re-cut, still no conflict with shipped `SC-*` work). Master then named the two
paths `RULING-271` §5 leaves open — (a) operator names a concrete new preset, (b) a
future session scopes `paper-anchor` retirement — and, since (a) needs an operator ask
this round didn't have, directed taking up the smaller/lower-risk shape of (a) itself: a
genuinely new, additive outlet. This round built it, proved it, and gates clean.

## What shipped

A third source-card outlet, `github` — a self-authored, deterministic recreation of a
GitHub repo header (owner/repo, description, language dot, star count, license),
alongside the existing `arxiv`/`x`. Every touch point in the source-card spine was
extended in the same additive shape the existing code already uses for its two
outlets — nothing about `arxiv`, `x`, `paper-anchor`, or `sticker-image` was changed,
retired, or reinterpreted:

- `packages/image/src/sourceCards/githubCard.ts` (new) — `buildGithubCardSvg`, a
  hand-built SVG string, same pattern as `arxivCard.ts`/`xCard.ts`: literal foreign-brand
  colors, no `@sa/brand` tokens, content-tracked card height, truncation/wrap budgets.
- `renderSourceCard.ts` — `renderGithubCard`, reuses the already-pinned `Inter` font
  files `xCard` uses (no new font assets committed).
- `content-collections.ts` — `SourceCardAuthoringSchema.outlet` widened to
  `arxiv | x | github`; six new optional fields (`owner`, `repo`, `description`,
  `language`, `stars`, `license`).
- `packages/episode-compiler` (5 files) — `validate/overlays.ts`'s `E253`/`E254`
  checks now branch three ways instead of two; `04-resolve.ts`'s `SourceCardContent` /
  `sourceCardCacheKey` / `assignSourceCardContent` widened (the assign function was
  split into `assignArxivXFields`/`assignGithubFields` to stay under the repo's
  `sonarjs/cognitive-complexity` budget — caught by `make lint-ci`, fixed, re-verified);
  `CARD_STYLE_VERSION` bumped 2->3; `resolve-overlays.ts`'s injected-renderer content
  type widened; `orchestrator.ts`'s render dispatch is now a 3-way branch on
  `content.outlet`.

Full commit: `03a03989` on branch `feat/t6-source-card-github-outlet`, work_worktree
`/Users/rodbot/code/zeroemployeeorg/ducktyper-t6-github-card` (an isolated worktree —
see the `worktree-collision-detected-and-recovered-from` ledger entry for why this
round moved off the shared `/Users/rodbot/code/zeroemployeeorg/ducktyper` worktree
partway through).

## Behavioural proof, not just a diff

`content/episodes/937-fixture-source-card-github-outlet.md` — a new fixture, id 937
(next free slot after the existing 900-936/940-942/950-952 range), exclusively
exercising the github outlet (does not touch or reuse 903's arxiv/x beats). Four beats:
two distinct repo cards (one with every optional field populated, one deliberately
omitting `license` to prove the optional-field path), a byte-identical recall of the
first card to prove cache de-dup carries the widened field set, and an empty closer.

Ran the real pipeline stage by stage:

1. **Compile** — `make episode-compile episode=937-fixture-source-card-github-outlet`
   -> "Compiled successfully — no diagnostics." The compile log shows **exactly two**
   `rendered source-card` lines for three source-card beats — the de-dup proof.
2. **Materialize** — `packages/episode-materializer/src/cli/materialize.ts
   --skip-synth --skip-align` (all beats are `audio: kind: hold`, so zero TTS/ASR calls
   needed, matching 903's own "renders with zero TTS/ASR API keys" discipline) -> clean.
3. **Render** — `packages/comic-episodes/src/render/render.mjs
   --episode=937-fixture-source-card-github-outlet --ratio=9x16 --quality=social` ->
   `Rendered 309/309`, `Encoded 309/309`, `✅ Render complete in 138.3s — 3.4 MB`.

Real file on disk, independently confirmed three separate ways (direct `ls`/`ffprobe`,
a backgrounded `Monitor` task's own notification, and a visual frame extraction):

```
/Users/rodbot/Documents/SA_Media/renders/episodes/937-fixture-source-card-github-outlet/937-fixture-source-card-github-outlet_9x16_social.mp4
codec_name=h264 (+aac audio track, silent — no speech authored)
width=1080  height=1920  (9:16, as requested)
avg_frame_rate=30/1
duration=10.346667s
size=3560759 bytes
```

`ffmpeg -vf fps=1` frame extraction, then visual inspection: the frame at ~2s shows Prof
Rod, the "Episode 937 · Fixture" caption, and the `zeroemployeeorg/ducktyper` card
(bold blue owner/repo, wrapped description, TypeScript dot, "2.4k" stars, "MIT")
correctly composited top-right. The frame at ~4s shows the second, distinct
`resvg/resvg-js` card (Rust dot, "740" stars, no license line — confirming the
optional-field omission renders cleanly with nothing left dangling). This is the actual
rendered video, not the standalone SVG/PNG smoke test used earlier in the session to
debug font loading — both were checked, but this is the one that matters for closeout.

## Full workspace gates (not just the touched packages)

On `feat/t6-source-card-github-outlet` @ `03a03989`, in
`/Users/rodbot/code/zeroemployeeorg/ducktyper-t6-github-card`:

- `make hygiene-check` — clean.
- `npm run typecheck` (every workspace) — clean. (One fresh-worktree gap found and
  fixed along the way: `@sa/episode-visuals` failed on `Cannot find module '@sa/brand'`
  because that package ships compiled `dist/` output and this worktree's
  `node_modules` had never had it built; `npm run build -w @sa/brand` fixed it.)
- `make lint-ci` (every workspace) — clean. (A second fresh-worktree gap found and
  fixed: the shared `node_modules/.cache/eslint` file had been poisoned by an earlier
  `lint-ci` run in this same worktree that happened *before* `@sa/brand` was built,
  caching 297 stale type-resolution errors against `packages/episode-visuals/src/
  notation/*` that had nothing to do with this round's actual edits. Proven
  pre-existing-and-unrelated two ways: running the same strict lint directly inside
  `episode-visuals` with no `--cache` flag was clean, and stashing every edit this SOW
  made and re-running the identical single-file lint against stock `main` was also
  clean. Resetting the cache file to a valid empty object (`{}`) and re-running
  `make lint-ci` fixed it for the whole workspace, github-outlet packages included.)
- `make test` (every workspace) — clean, exit 0. `@sa/episode-compiler`'s own suite
  re-checked directly: 117 tests across 12 files, including two other fixtures'
  integration compile tests (`compile-926`, `compile-920`), all passing — this round's
  edits did not regress anything already shipped.

Neither fresh-worktree gap (missing `@sa/brand` build, poisoned eslint cache) is a
defect in this round's own code; both are one-time worktree-provisioning gaps,
documented in the ledger and `carry_forward` in case a future session hits the same
symptoms in a similarly fresh worktree.

## A genuine render failure, caught and not papered over

The first render attempt this round (before the one cited above) failed with
`Error: Timed out after 30000ms while setting up the headless browser` — the machine
had ~42 concurrent `chrome-headless-shell` processes running at the time (load average
~140, from many other agents' simultaneous renders across sibling worktrees). That
attempt's partial output (`pre-encode.mp4` in a temp dir) was checked with `ffprobe` and
found to have no `moov` atom — an incomplete, unusable file, not evidence of anything.
It was discarded, not cited, and not represented as a successful render anywhere in
this filing. The re-run that produced the actual 309/309-frame, valid mp4 cited above
happened after machine load had eased.

## Status: CLOSEOUT

The mp4 genuinely exists, is valid, and visibly shows the new capability working in the
real rendered output — not asserted from a diff alone (RULING-205 A2). Full workspace
gates pass. The branch is staged, not merged: per the merge ritual, Master pulls this
branch's state (`feat/t6-source-card-github-outlet` @ `03a03989`,
`/Users/rodbot/code/zeroemployeeorg/ducktyper-t6-github-card`) into the actual trunk
merge (rebase onto current `origin/main`, gate, `merge --no-ff`, gate again, push).
This SOW does not claim that merge happened — only that the branch is ready for it.

`paper-anchor` retirement (`RULING-271` §3/§5(b)) remains untouched, undecided, and
unchartered — not this round's scope, named here only so a future reader doesn't
assume it was quietly resolved alongside the outlet work.
