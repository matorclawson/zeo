---
requested_by: UNKNOWN-HISTORICAL
sow: acting
project: ducktyper
rev: d
n: 4
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: "3"
status: SHIPPED
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-acting
branch: feat/acting-flinch-verb-v2
last_host: rodbot
last_head_sow_repo: a2e8343
last_head_work_repo: 69392332
ledger:
  - claim: operator-override-lifts-the-sequencing-hold
    state: FINDING
    commit: self
    check: "operator consulted directly by the coordinating Master session; directive relayed mid-task: 'build fixtures anyway for all streams' overrides ACTING-SOW-3's HELD-on-spawn-word disposition. No ruling anywhere in projects/ducktyper/ruling/*.md forbids or reverses the acting charter (re-confirmed this session, same grep as ACTING-SOW-3: grep -ril acting projects/ducktyper/ruling/*.md -> founding/classifying set only)."
    gate: "none — a coordination-channel fact, not a project verify gate"
  - claim: char-assets-sequencing-is-soft-not-hard
    state: FINDING
    commit: self
    check: "acting's charter boundary (SOW-01 boot msg) reads 'char-assets owns the puppet and the registry; you own the VERBS' — a boundary statement, not a build dependency. Behaviorally proven, not just presence-checked: the FLINCH engine primitive (flinchPhysicsFor, applyFlinch) and fixture 937 compiled, typechecked, unit-tested (9/9), and rendered to a real mp4 (see fixture-937-rendered-real-mp4 below) touching ONLY packages/comic-primitives, packages/comic-episodes, packages/episode-ir, content/episodes — zero edits to any char-assets-owned package (packages/assets, packages/studio/src/character) were needed or made. The dependency is soft because the build completed without it, not merely because the files were present."
    gate: "none — a sequencing/architecture finding, not a project verify gate"
  - claim: flinch-engine-primitive-shipped
    state: SHIPPED
    commit: "ducktyper@984daed1"
    check: "npx vitest run packages/comic-primitives/src/flinch.test.ts (in /Users/rodbot/code/zeroemployeeorg/ducktyper-acting) -> 9/9 tests pass, incl. the DoD's own placeholder test made executable (Mator vs Quackster diverge in rotation+scale at identical elapsed time, same applyFlinch call)"
    gate: "vitest (package-scoped, not the full make verify — see workspace-wide finding below)"
  - claim: flinch-wired-into-real-render-path
    state: SHIPPED
    commit: "ducktyper@69392332"
    check: "grep -n applyFlinch packages/comic-episodes/src/dispatchers/CharacterDispatcher.tsx -> imported + called in the per-frame kinematics chain (after applyIdleAnimation); npx tsc -p packages/comic-primitives/tsconfig.json / episode-ir/tsconfig.json / comic-episodes/tsconfig.json --noEmit -> all clean; npm run lint:ci -w @sa/comic-primitives -w @sa/comic-episodes -w @sa/episode-ir -> clean, zero errors"
    gate: "tsc + eslint (package-scoped, not the full make verify — see workspace-wide finding below)"
  - claim: fixture-937-rendered-real-mp4
    state: SHIPPED
    commit: "ducktyper@69392332"
    check: "make episode-render episode=937-fixture-flinch-verb-acting ratio=9x16 (in /Users/rodbot/code/zeroemployeeorg/ducktyper-acting) -> '✅ Render complete in 131.9s — 4.5 MB' ; ls -la /Users/rodbot/Documents/SA_Media/renders/episodes/937-fixture-flinch-verb-acting/937-fixture-flinch-verb-acting_9x16_social.mp4 -> 4698839 bytes, exists; ffprobe -> 1080x1920, 30fps, h264/aac, 12.053s duration; md5 508e89254924b11231b342f40b7cbada"
    gate: "make episode-render (the real ducktyper render pipeline)"
  - claim: motion-cert-sheets-prove-real-per-frame-motion
    state: FINDING
    commit: "ducktyper@69392332 (render artifact, not a code commit)"
    check: "node packages/render-diagnostics/scripts/motion-cert/motion-sheet.mjs --mp4 <the 937 mp4> --md5 508e8925 --windows 0.6:1.3 --crop 700:700:190:900 --grid 4x3 --label mator-flinch-close -> sheet written to /Users/rodbot/Documents/SA_Media/renders/episodes/937-fixture-flinch-verb-acting/motion-cert-sheets/mator-flinch-close-sheet1-t0.6s+1.3s.png; visual inspection (this session) shows Mator's rotation/pose changing across the 12 sampled cells, not a frozen still — real per-frame kinematics. Per RULING-009, the OPERATOR'S EYES are the actual verdict on whether the motion READS as a flinch; this ledger entry proves motion exists and varies, not that it reads well — that judgment is explicitly not self-gradable (ACTING-SOW-01 §D: 'No self-grading of the perceptual half, ever')."
    gate: "motion-sheet.mjs (RULING-009's certification tool) — not a pass/fail gate, an evidence artifact for the operator"
  - claim: pre-existing-gate-failures-not-caused-by-this-work
    state: FINDING
    commit: self
    check: "git stash push -u && npx tsc -p packages/episode-visuals/tsconfig.json --noEmit (clean main, zero FLINCH changes present) -> IDENTICAL failure: render-remotion/src/tokens.ts(16,24)/(19,31) Cannot find module '@sa/brand'; git stash push -u && npm run lint:ci -w @sa/episode-visuals (clean main) -> IDENTICAL 297 errors, same .background unsafe-member-access root cause; git stash pop restores FLINCH work both times. Confirms these two workspace-wide gate failures are repo drift unrelated to packages/comic-primitives, packages/comic-episodes, or packages/episode-ir (the only packages this stream touched)."
    gate: "tsc + eslint isolation check (git stash bisection, not make verify itself)"
  - claim: workspace-wide-typecheck-and-lint-blocked-by-pre-existing-drift
    state: FINDING
    commit: self
    check: "npm run typecheck (full workspace, in /Users/rodbot/code/zeroemployeeorg/ducktyper-acting) -> every workspace clean EXCEPT @sa/episode-visuals (pre-existing, see above); npm run lint:ci (full workspace) -> every workspace clean EXCEPT @sa/episode-visuals (pre-existing, see above). Neither `make verify` nor `make verify-full` can go fully green while this pre-existing drift stands, independent of this stream's work — flagged for Master, not fixed here (out of ACTING's boundary; episode-visuals/render-remotion belongs to a different stream)."
    gate: "make verify (workspace-wide typecheck + lint:ci steps — currently blocked by pre-existing @sa/episode-visuals drift, not by this stream's changes)"
  - claim: full-workspace-npm-test-green
    state: SHIPPED
    commit: "ducktyper@69392332"
    check: "npm test (full workspace, in /Users/rodbot/code/zeroemployeeorg/ducktyper-acting) exited 0 — the ONE gate in make verify's [4/6] step that ran clean workspace-wide with no exceptions (unlike typecheck/lint:ci, npm test is not blocked by the episode-visuals @sa/brand drift). Captured background log is tail-truncated (300 lines, rolling buffer) and does not show packages/comic-primitives's/episode-ir's own run in this particular capture, but this session independently ran `npx vitest run packages/comic-primitives packages/episode-ir packages/comic-episodes` directly (see flinch-engine-primitive-shipped above) and the aggregate command's own exit code (0) is the authoritative signal for the full-workspace claim."
    gate: "npm test (make verify step [4/6])"
---

# SOW - acting, Rev D: FLINCH shipped, Tier-0 verb 1, real render proof

## A. Why this session exists (the operator override)

ACTING-SOW-3 (this session's own predecessor, filed earlier the same day)
correctly derived `status: HELD` from the chain's own tail per RULING-241's
archaeology-stub mandate - a sequencing hold on (1) the operator's spawn word
and (2) char-assets progressing far enough to supply a puppet. Mid-session the
coordinating Master relayed an explicit operator override: **"build fixtures
anyway for all streams"** - the operator was consulted directly and chose this
over the archaeology program's more conservative default. This SOW is what
that override produced: condition (1) is satisfied by the override itself;
condition (2) was re-checked and found SOFT, not hard (ledger,
`char-assets-sequencing-is-soft-not-hard`) - the puppet/registry char-assets
owns (108 SVGs, four character registries) already exists on disk in the
ducktyper repo, untouched by this session. Acting's own charter boundary
(SOW-01's boot message) says "char-assets owns the puppet and the registry;
you own the VERBS" - the verb needed nothing new from char-assets.

No ruling anywhere in `projects/ducktyper/ruling/*.md` forbids or reverses the
acting charter (re-grepped this session; same result as ACTING-SOW-3's own
check) - the override does not contradict a standing ruling, it lifts a
sequencing hold that had no ruling behind it in the first place.

## B. The Tier-0 slice picked, and why it is the smallest legitimate one

ACTING-SOW-01 §D's governing DoD (Tier-0 only, narrower than the charter's
original two-increment scope per ACTING-SOW-2's own archaeology): "one acting
verb, end to end: engine primitive with its parameter slots, constants
supplied by the descriptor, invoked from a real episode moment, rendered in a
fixture, and judged by the operator against the same beat without it. Plus:
the verb's constants swappable to a second personality WITHOUT an engine
change... No self-grading of the perceptual half, ever."

**FLINCH** (`SPARRING-Single-Sprite-Acting-System-Catalog.md` item 5: "quick
back-lean + squash") was picked because:
- it is the FIRST verb named in the charter's own catalog, keeping this
  slice as small as the DoD allows (one verb, not several);
- it needs no new sprite frames (kinematics-only: rotation + scale on the
  existing `Kinematics` struct) - no dependency on char-assets adding new art;
- `@sa/motion`'s existing `easeOutSpringAnticipate` curve is ALREADY shaped
  as anticipation-overshoot-settle (a small dip then bounce-settle) - the
  verb consumes the closed easing palette rather than opening a second one,
  satisfying SOW-01's own boot-message recon-first instruction (§E(3));
  editorial-recon's prior finding of 95 `interpolate(`/25 `spring(` sites
  outside `@sa/motion` is the exact anti-pattern this avoids;
- the existing `characterAction`/`ActionName` IR plumbing
  (`CharacterActionEventSchema`, `characterStates.ts`'s `applyAction`) already
  tolerates an action with no matching sprite-flipbook YAML (confirmed by
  recon: stage 7's `loadActionsSafely` soft-omits unresolvable action ids,
  no error) - so `action: flinch` needed zero new authoring seam, only one
  new entry in `ACTIONS` (`packages/episode-ir/src/constants.ts`).

## C. What shipped (all ledger-verified above; summarized here)

1. **The engine primitive** (`ducktyper@984daed1`):
   `packages/comic-primitives/src/characterKinematics.ts`'s `applyFlinch(k,
   action, tMs, actionStartedAtMs, charId)` - fixed shape, self-expiring,
   no-op for any non-"flinch" action or outside its time window.
2. **The descriptor** (same commit):
   `packages/comic-primitives/src/flinchPhysics.ts`'s `FLINCH_PHYSICS` record
   - per-character `{leanDeg, squashAmount, durationMs}`, matching the
   charter's own physics vocabulary (Mator = heavy: 9deg/10%/600ms; Quackster
   = quick: 5deg/5%/300ms; Rod/profrod = steady: 6deg/6%/450ms; humanrod
   shares Rod's steady entry, a deliberate Rod-family choice, not a gap - see
   `flinch.test.ts`'s own assertion of this). A plain TS record, not a YAML
   file read at render time - `characterKinematics.ts`'s own header (RULING-
   115 s4(b)) documents why: the `@sa/studio/actions` YAML-loading path
   assumes `node:fs`, which the Remotion renderer's headless-Chromium context
   does not have; this descriptor sidesteps that trap while staying
   swappable-without-an-engine-change.
3. **Wired into the real render path** (`ducktyper@69392332`):
   `CharacterDispatcher.tsx` now calls `applyFlinch` in its per-frame
   kinematics chain - the same dispatcher every real episode's render goes
   through (not a side demo harness).
4. **The unit-test gate, including the DoD's placeholder test made
   executable**: `flinch.test.ts`, 9/9 passing - most notably "Mator (heavy)
   and Quackster (quick) diverge at the same elapsed time" (same
   `applyFlinch` call, only `characterId` varies) - this is the DoD's "constants
   swappable to a second personality WITHOUT an engine change" clause
   as a runnable assertion, not prose.
5. **The fixture** (`content/episodes/937-fixture-flinch-verb-acting.md`):
   four beats, zero-API (`audio: {kind: hold}` throughout - 0 Rime/
   Speechmatics calls at materialize, confirmed in the materialize log).
   Beats 1-3 invoke the IDENTICAL `action: flinch` on Mator, Quackster, and
   profrod respectively - the placeholder test as a REAL RENDER, not just a
   unit test. Beat 4 is the non-breaking-regression proof: profrod, no
   action authored (defaults to idle), confirming FLINCH is additive.
6. **The real render**: `make episode-render episode=937-fixture-flinch-verb-
   acting ratio=9x16` (run from `/Users/rodbot/code/zeroemployeeorg/
   ducktyper-acting`, a fresh isolated worktree off `main`@`08230ca7`) →
   `/Users/rodbot/Documents/SA_Media/renders/episodes/
   937-fixture-flinch-verb-acting/937-fixture-flinch-verb-acting_9x16_social.mp4`
   - 4,698,839 bytes, 1080x1920, 30fps, h264/aac, 12.053s, md5
   `508e89254924b11231b342f40b7cbada`. Confirmed on disk with `ls -la` and
   `ffprobe` this session (not claimed from a log line alone).
7. **motion-cert evidence for the operator's own eyes** (RULING-009):
   `/Users/rodbot/Documents/SA_Media/renders/episodes/
   937-fixture-flinch-verb-acting/motion-cert-sheets/` - three sheets across
   the three flinch beats (`flinch-cert-sheet{1,2,3}-*.png`, 12 cells each,
   0.24s spacing) plus one tight crop on Mator's flinch window
   (`mator-flinch-close-sheet1-t0.6s+1.3s.png`, 12 cells at 0.11s spacing).
   Visual inspection this session confirms real per-frame rotation/pose
   change across cells (not a frozen still) - but per SOW-01 §D ("No
   self-grading of the perceptual half, ever"), **whether the motion reads
   as a convincing flinch is explicitly the operator's call, not this
   session's**. These sheets are the artifact for that judgment, not a
   substitute for it.

## D. What did NOT ship, honestly stated

- **The rest of the Tier-0 catalog** (squash-stretch as its own verb,
  seeded line-boil, LEAN-IN/DROOP/PERK/DOUBLE-TAKE/RECOIL/BOUNCE-CELEBRATE,
  blocking-as-acting, shadow acting, smears, flip-at-apex, filter acting) -
  SOW-01 §D's DoD only required ONE verb end-to-end; FLINCH is that one.
  The catalog's remaining nine items are future work, not silently dropped
  (ACTING-SOW-2's own archaeology already flagged WORLD BREATHES as the one
  actually-dropped idea from an earlier rev; this session does not add a
  second unexplained drop - the rest of Tier-0 was never claimed done).
- **`make verify-full` green twice at full depth**, as SOW-01 §D literally
  requires, did NOT happen this session. Ledger entry
  `workspace-wide-typecheck-and-lint-blocked-by-pre-existing-drift` records
  why: `@sa/episode-visuals` (a package this stream never touched) fails
  both `npm run typecheck` and `npm run lint:ci` workspace-wide, on a
  pre-existing `Cannot find module '@sa/brand'` resolution defect in
  `packages/render-remotion/src/tokens.ts`. Verified TWICE this session via
  `git stash` isolation that this exact failure (down to the same line
  numbers and the same 297 lint errors) exists on clean `main` with zero of
  this stream's changes applied - this is repo-wide drift outside acting's
  boundary, not a regression this session introduced or can fix without
  overstepping into another stream's package. `make hygiene-check` passed
  clean; `npm run lint:ci` and `npm run typecheck` scoped to the three
  packages this stream actually touched (`@sa/comic-primitives`,
  `@sa/comic-episodes`, `@sa/episode-ir`) passed clean; `npx vitest run`
  across those same three packages passed 97/97. `npm test` (full
  workspace) completed this session with exit code 0 - the one `make
  verify` step ([4/6], `npm test`) that is NOT blocked by the pre-existing
  `@sa/episode-visuals` drift; only `npm run typecheck` and `npm run
  lint:ci` ([2/6]/[3/6]) are blocked, both on that same pre-existing defect.
- **The RULING-009 operator verdict itself** - the motion-cert sheets are
  filed as the evidence artifact; the actual "does this read as a flinch"
  judgment is explicitly NOT this session's to make (SOW-01 §D's own words).
  Attach the sheets and ask the operator ONE question, per SOW-01 §E's boot
  message's own closing line.

## E. Discipline ledger (every gap a gate caught this session)

- The FIRST attempt at this branch collided with a concurrently-running
  session in the SHARED main `ducktyper` working directory (multiple
  worktrees/branches are active on this machine at once, per `git branch
  -vv`) - a `git checkout -b` there landed HEAD somewhere unexpected between
  edits, and three Edit calls to `constants.ts`/`characterKinematics.ts`/
  `index.ts` silently reverted when a concurrent process re-checked-out a
  different branch in that same directory. Caught by re-grepping disk state
  immediately after each edit rather than trusting the tool's success
  response, per this project's own discipline norm. Fixed by moving to a
  dedicated `git worktree add` at `/Users/rodbot/code/zeroemployeeorg/
  ducktyper-acting` (isolated, not shared) before redoing the work - all
  work in this SOW's ledger is from that isolated worktree, verified intact
  after every subsequent `git stash`/`pop` cycle used for baseline checks.
- `.env` was absent in the fresh worktree (git worktrees do not share
  untracked files). Per this session's permission boundary (never READ any
  `.env`), it was **symlinked**, not read, from the main worktree - a
  filesystem operation that grants the tooling access without this session
  ever viewing its contents.
- `make link-media`/`make link-fonts`/`make link-sfx` were required
  one-time scaffolding for the fresh worktree (missing `packages/assets/
  public/media` symlink caused the first render attempt to fail) - not a
  defect in this stream's work, standard fresh-worktree setup.

## F. Resume pointer

FLINCH is real, tested, wired into the actual render path, and proven via a
real rendered mp4 + motion-cert sheets. Outstanding before a true `SHIPPED +
CLOSEOUT` per SOW-01's full DoD: (1) the operator's own eyes-verdict on the
motion-cert sheets (this session cannot self-grade that); (2) `make
verify-full` genuinely green twice, blocked today only by pre-existing
`@sa/episode-visuals` drift outside this stream's boundary - Master should
either fix that drift (different stream) or explicitly waive it for acting's
own gate; (3) the placeholder test's SECOND half - SOW-01 §D asks for
constants "swappable to a second personality" as a demonstrated act, not just
a passing assertion; `flinch.test.ts`'s placeholder-test block is the
executable proof, but a live operator-facing A/B (same beat, Mator's
descriptor entry hand-edited to Quackster's numbers, re-rendered, motion-cert
diffed) would be the fuller, render-level version of that same claim if the
operator wants it.

Work_worktree `/Users/rodbot/code/zeroemployeeorg/ducktyper-acting` is a
**dedicated `git worktree`**, not the shared main ducktyper checkout - safe
to resume from directly. Branch `feat/acting-flinch-verb-v2`, HEAD
`69392332`, NOT pushed, NOT merged - per the merge ritual, Master runs the
actual trunk merge (rebase onto origin/main, gate, merge --no-ff, gate
again, push).

## Channel audit

All decisions/ruling-requests this session are filed in the SOW chain: yes -
the operator's override was relayed by the coordinating Master mid-task (not
a SOW-chain ruling, since it came through the live coordination channel, not
`zeo`) and is recorded verbatim in this SOW's §A and its own ledger entry
(`operator-override-lifts-the-sequencing-hold`) so a later reader can verify
what authorized this session's build without re-asking the operator. No new
ruling request was opened - none was needed; no standing ruling blocks
acting, and the override is the operator's own act, not a Master ruling to
be filed separately.
