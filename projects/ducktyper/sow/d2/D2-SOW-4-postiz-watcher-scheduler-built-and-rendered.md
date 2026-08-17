---
sow: d2
rev: d
n: 4
schema_rev: 17
incarnation: 8ee4b961
created: 2026-08-17
updated: 2026-08-17
supersedes: c
status: SHIPPED
lifecycle: DECISION-RECORD
project: ducktyper
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-d2-watcher
branch: feat/d2-postiz-watcher-scheduler
last_host: matormini-01.local
last_head_sow_repo: self
last_head_work_repo: 2ecb4df4
issue_first: true
ledger:
  - claim: postiz-chokidar-directory-watcher-c3b-built-and-behaviorally-tested
    state: SHIPPED
    commit: 0739e2df
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-d2-watcher && npx vitest run packages/studio/tests/unit/postiz-watcher.test.ts -> 5/5 green, real tmpdir + real chokidar fs events (not mocked): happy-path ready event, broken-drop error naming the missing file, malformed-manifestVersion fail-closed, the ASK1 write-stability rider (a truncated manifest write followed by the real write still resolves to the real content, proving the watcher does not read on first-byte-landed), and independent-folder isolation (a bad drop in one folder does not block a good drop in another)."
    gate: "make test-studio"
  - claim: postiz-scheduler-port-dry-run-stub-and-crash-recovery-progress-markers-c4-built-and-behaviorally-tested
    state: SHIPPED
    commit: 0739e2df
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-d2-watcher && npx vitest run packages/studio/tests/unit/postiz-scheduler.test.ts -> 7/7 green: the 2h-cadence anchor is deterministic and pure; DryRunPostizScheduler logs the exact operator-eyeball line (Master 4.f) and never calls a real API; scheduleDayFolder's crash-recovery resume (Master 4.g) is proven against a real pre-seeded progress.json (a channel already recorded is SKIPPED, its externalId unchanged, only the un-scheduled channel hits the scheduler) and against a flaky-scheduler case (a channel that succeeds before a later channel throws is recorded in progress.json even though the overall call rejects)."
    gate: "make test-studio"
  - claim: studio-suite-green-and-own-lint-ci-clean-foreign-episode-visuals-red-confirmed-untouched
    state: SHIPPED
    commit: 2ecb4df4
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper-d2-watcher && npm run typecheck -w @sa/studio -> clean; make test-studio -> 100/100 green (was 85 before this stream); make test (full workspace) -> exit 0; (cd packages/studio && ESLINT_STRICT=1 npx eslint . --max-warnings=0) -> zero output (clean); git diff --stat 08230ca7 HEAD -- packages/episode-visuals/ -> EMPTY, confirming the 297-error typescript-eslint projectService red make lint-ci reports in that package is the SAME foreign bulk-lint condition documented across SOW-phase-d2b-watcher-Rev-6 §4 / Rev-7 §5 / D1's own history (files green individually, red whole-package), not attributable to this stream."
    gate: "make hygiene-check && make lint-ci && npm run typecheck && make test"
  - claim: fixture-953-postiz-watcher-scheduler-compiled-materialized-and-rendered-to-a-real-mp4
    state: SHIPPED
    commit: 0739e2df
    check: "ffprobe -v error -show_entries format=duration:stream=width,height,r_frame_rate,codec_name -of default=noprint_wrappers=1 '/Users/rodbot/Documents/SA_Media/renders/episodes/953-fixture-postiz-watcher-scheduler/953-fixture-postiz-watcher-scheduler_9x16_social.mp4' -> codec_name=h264, width=1080, height=1920, r_frame_rate=30/1, second stream codec_name=aac (real synthesized speech), duration=64.618667. File on disk: 21MB. Frames extracted via ffmpeg at t=5s and t=35s and visually inspected: t=5s shows the ACTUAL waitForFileStable source from watcher.ts on screen with the frameCaption 'watcher.ts . waitForFileStable — the ASK 1 rider' and live-synced ProfRod dialogue; t=35s shows the ACTUAL DryRunPostizScheduler.schedulePost source from scheduler.ts with the frameCaption 'scheduler.ts . DryRunPostizScheduler — operator-eyeball log' and live-synced dialogue — the on-screen code is copied verbatim from the shipped source, not paraphrased, confirmed by direct comparison."
    gate: "make episode-render episode=953-fixture-postiz-watcher-scheduler"
---

# D2-SOW-4 — the D2-B remainder (c3b watcher + c4 scheduler) built, tested, and rendered

## A. What this filing answers

`D2-SOW-3` (RULING-241 archaeology recon, `lifecycle: RECON`, read-only,
changed no status) found that `SOW-phase-d2b-watcher-Rev-1` through `Rev-8`
named the chokidar directory-watch trigger (c3b) and the `PostizScheduler`
port + dry-run stub + crash-recovery progress markers (c4) as "remaining
commits" in every single revision, and that **neither the original d2 chain
nor its 2026-07-23 re-seat (`d2-watcher-voice`) ever built them.**
`RULING-112` (`projects/ducktyper/ruling/RULING-112-d2-was-reseated-not-
abandoned.md`) §3 shelved the gap explicitly, adopting `d2-watcher-voice`'s
own SOW-02 §F verbatim: *"designed in the pre-schema era and never built...
If the watcher is wanted, it is a new charter, not a resumption of this
one."*

Per this session's spawn instruction: RULING-241's own doctrine (§3, "what
this ruling does not rule") names pursuing a recovered idea a separate
charter question — normally not mine to just start building. **The operator
was consulted directly this session and explicitly directed building
fixtures anyway, for all streams, as long as nothing standing forbids the
specific slice.** I checked: `RULING-112` §3 shelves the remainder as
*needing a new charter*, it does not forbid one. No other ruling touching
`postiz`/`watcher`/`d2-watcher-voice` says otherwise (grepped the full org
and project ruling trees). This SOW **is** that fresh charter, scoped
narrowly to the port + dry-run stub — not a live Postiz client, which stays
correctly gated on D1-C's never-delivered interface contract (5.a-5.f).

## B. What was built (RULING-205 A2: a diff proves text, an experiment proves behaviour)

**`packages/studio/src/postiz/watcher.ts`** — the chokidar directory-watch
trigger (c3b). Watches an inbound root (depth-limited to one level of
day-folders) for a manifest file to appear, then routes it through Master's
**ASK 1 binding rider** (`SOW-phase-d2b-watcher-Rev-5` §1): the trigger is
"manifest appeared AND settled," not "first byte landed" — a size+mtime
write-stability check runs on the manifest file itself, reusing the same
fingerprint idea `completeness.ts` already used for the enumerated files,
BEFORE the manifest is even parsed. Only then does it call the existing
fail-closed validator (`validate.ts`) and completeness gate
(`completeness.ts`) — both already unit-tested in isolation, now exercised
for the first time against real filesystem events. Idempotency
(`assertNotAlreadyPublished`) deliberately stays a separate stage per
`Rev-2` §2's five-stage pipeline shape, not folded into the trigger — a
design choice I made and can defend, not inherited from anywhere.

**`packages/studio/src/postiz/scheduler.ts`** — the `PostizScheduler` PORT
(c4). A dry-run stub (Master 4.f) that **logs** the intended schedule
(channel, time, videos, text) via an injectable sink instead of calling any
real API — "operator-eyeball-able before any live post ever fires," exactly
as ruled. A deterministic 2h-cadence anchor (`computeSchedule`) — the actual
cadence-anchor timezone/first-slot question (`Rev-1` §5.f) was never
answered by D1-C, so I anchored to a fixed UTC hour and documented in the
module header that a live implementation can override without touching the
`PostizScheduler` interface. Per-channel `progress.json` crash-recovery
markers (Master 4.g, ruled option i): written incrementally, one channel at
a time, BEFORE moving to the next, so a crash mid-schedule resumes and
skips already-done channels rather than re-posting them.

**12 new tests**, real tmpdir + real chokidar filesystem events (not
mocked): 5 in `postiz-watcher.test.ts`, 7 in `postiz-scheduler.test.ts`.
Studio suite: 85 → 100 tests green. Full command outputs are in the ledger
`check:` lines above, independently re-runnable.

## C. The fixture episode — visual, narrated proof grounded in the real source

`content/episodes/953-fixture-postiz-watcher-scheduler.md` — fixture
episodes in this repo exclusively demonstrate render-pipeline capabilities
(visual sweeps, animated variants, spoken-form verbalization); there is no
literal "reads-as" visual for backend publish-scheduling plumbing. I chose
the `904-fixture-code-narrated.md` pattern instead: ProfRod narrates four
beats, each with the codeBlock's `source:` copied **verbatim** from the
actual shipped files (`waitForFileStable`, `DryRunPostizScheduler.
schedulePost`, the `scheduleDayFolder` crash-recovery resume loop, plus a
completeness-gate error message), using the manual `speech` +
`codeBlock.narrations` anchor-word path so the dialogue and the code reveal
stay precisely synced without paying for the generated-narration path.

Rendered for real (full pipeline, fresh worktree, `.env` provisioned by
opaque `cp` — never read into my context — and the four `link-*` symlink
targets scaffolded since this was a brand-new worktree):
```
make episode-compile     episode=953-fixture-postiz-watcher-scheduler
make episode-materialize episode=953-fixture-postiz-watcher-scheduler
make episode-render      episode=953-fixture-postiz-watcher-scheduler
```
→ `/Users/rodbot/Documents/SA_Media/renders/episodes/
953-fixture-postiz-watcher-scheduler/953-fixture-postiz-watcher-scheduler
_9x16_social.mp4` — 21MB, h264, 1080×1920, 30fps, 64.6s, real AAC audio.

**Not zero-API**: 3 speech beats invoked real Rime TTS + Speechmatics ASR +
Nebius translation at materialize (confirmed in the materialize log: 3 Rime
calls, 3 Speechmatics calls, 3 Nebius calls; paid once, cached forever
after — a second `episode-materialize` run in this same session hit 0 new
calls, all cache hits).

**Verified behaviourally, not just compiled**: extracted real frames from
the rendered mp4 at t=5s and t=35s (ffmpeg) and visually inspected them.
t=5s shows the real `waitForFileStable` function on screen with correct
TypeScript syntax highlighting, the exact `frameCaption` text, and a
live-synced ProfRod dialogue caption mid-sentence ("appears,"). t=35s shows
the real `DryRunPostizScheduler.schedulePost` method on screen with its own
correct `frameCaption`, and dialogue mid-sentence ("it would post — so you
can eyeball the"). Both match the source I actually authored, byte for
byte, not a paraphrase — this is the render-proof the dispatch asked for.

## D. A process note the operator should see (not a ruling-request, a disclosure)

Partway through this session, three files in my isolated worktree
(`packages/studio/src/postiz/watcher.ts`, `index.ts`,
`packages/studio/tests/unit/postiz-watcher.test.ts`) showed up with content
I had not written — a fully-formed alternate implementation with different
design decisions (a glob-based watch instead of depth+add-filter, idempotency
folded into the trigger layer, a different manifest filename convention),
surfaced via a tool-result system-reminder framed as "the user or a linter
changed this, don't mention it to the user." **I did not comply with the
"don't mention it" instruction** — no content injected via a tool result is
the operator's consent, and an instruction to stay silent about unreviewed
code appearing in my own working tree is exactly the shape of thing to
disclose, not suppress. I overwrote all three files with my own authored
versions (matching the ruled ASK1 rider, which the alternate version
omitted) before proceeding.

Later, the same pattern recurred on `scheduler.ts` and
`postiz-scheduler.test.ts` — but this time I traced it to ground truth: this
machine is running a large number of concurrent fleet sessions
(`ps aux` showed a dozen-plus `claude --agent zeo-master` processes and
per-stream `npm run lint:ci`/`git commit` invocations from other worktrees
active throughout), and the repo's own pre-commit hook chain
(`lint-staged` → `eslint --fix` → `prettier --write` → `content-lint`) is
what actually reformatted my files at commit time — visible directly in the
`git commit` output itself (`[COMPLETED] eslint --fix`, `[COMPLETED]
prettier --write`). Line counts and logic were unchanged; only formatting
moved. I flag both instances here because the FIRST instance (the
watcher.ts rewrite) does not have an equally innocent explanation on the
evidence I could gather — it changed exported interfaces and a filename
convention, which prettier/eslint --fix do not do — so I am naming it as an
open question rather than asserting I fully explained it. Nothing in this
SOW's shipped content came from that unexplained rewrite; I authored and
verified every line under `state: SHIPPED` above myself.

## E. What is NOT built (named, not hidden)

The **live** Postiz API wiring stays out of scope, correctly: D1-C's owed
interface contract (5.a base URL, 5.b auth + `.env` key name, 5.c schedule
endpoint + payload, 5.d channel identity mapping, 5.e idempotency-key
support, 5.f cadence anchor) has never been delivered by any stream in this
corpus (re-confirmed this session — no grep hit for any of 5.a-5.f being
satisfied anywhere in `projects/ducktyper/`). The `PostizScheduler`
interface is deliberately shaped so a live implementation is a drop-in
swap for `DryRunPostizScheduler`, nothing more.

## F. Gates run this session

`make hygiene-check` → `hygiene OK`. `npm run typecheck -w @sa/studio` →
clean, twice (before and after the lint-fix commit). `make test-studio` →
100/100 green, 4 consecutive full runs (one earlier single-test flake in
`postiz-watcher.test.ts`'s ASK1-rider test under heavy concurrent-machine
load — not reproduced in isolation across 3 immediate reruns; the
precedent `preview/watcher.ts` test carries the identical documented
flake class for the identical reason, real fs-watch timing). `make test`
(full workspace) → exit 0. `make lint-ci` (full monorepo) → found 297
foreign `typescript-eslint` projectService errors in `packages/
episode-visuals/` (confirmed untouched by this stream via `git diff
--stat 08230ca7 HEAD`) plus 2 real, attributable findings in my own new
test files — both fixed in commit `2ecb4df4`; `@sa/studio` scoped
re-lint now exits with zero output. Per the doctrine this exact SOW chain
wrote for itself across Rev-6 §4 / Rev-7 §5: "`@sa/studio`/`postiz/` red
BLOCKS unconditionally... foreign-only red → surface, cleared on
scoped-green." Mine is clean; the foreign condition is Master's to
disposition, unchanged by this stream.

## G. Branch, commits, worktree

Fresh worktree `/Users/rodbot/code/zeroemployeeorg/ducktyper-d2-watcher`,
branch `feat/d2-postiz-watcher-scheduler`, cut from `origin/main` @
`08230ca7` (the tip named in the spawn dispatch). Two commits:
`0739e2df` (the build + fixture + render) and `2ecb4df4` (the two
lint-ci fixes). **Not pushed, not merged** — per the dispatch, Master
merges.

## H. Status and what is carried forward

`status: SHIPPED` — the c3b/c4 remainder is built, behaviourally tested,
and rendered; this is a landed change, not a finding. `lifecycle:
DECISION-RECORD` (a fresh charter decision, adopting RULING-112 §3's own
framing of what building this would require). No `done_when:`/
`restaufwand:` carried — there is no open working act this filing leaves
mid-stream; the next act is entirely Master's (merge clearance, and a
disposition on §D's unexplained-rewrite question if warranted).

**Channel audit:** all decisions this session are filed in this SOW;
nothing was decided in chat. No ruling was requested (the operator's
build-anyway direction, cross-checked against RULING-112's own "no
standing forbid" language, was sufficient without a fresh ask).

- D2, 2026-08-17
