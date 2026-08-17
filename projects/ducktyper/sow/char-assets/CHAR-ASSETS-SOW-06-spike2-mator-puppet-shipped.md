---
sow: char-assets
project: ducktyper
rev: f
n: 6
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: "5"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper-char-assets-spike2
branch: char-assets/spike2-mator-puppet
last_host: rodbot
last_head_sow_repo: TBD-this-commit
last_head_work_repo: 4e9fe3dccca156c592d0422a76249a483fdb18c9
issue_first: true
done_when: "the operator/Master lands char-assets/spike2-mator-puppet (pushed to origin, gates green in its own isolated worktree per RULING-270 A2's landing-prep discipline) onto ducktyper main"
restaufwand: 4
next_three_acts: ["Master (or the operator) reviews commit 4e9fe3dc on branch char-assets/spike2-mator-puppet (isolated worktree /Users/rodbot/code/zeroemployeeorg/ducktyper-char-assets-spike2, pushed to origin) and lands it per RULING-270 A2 (seats/Masters now merge their own trunk work; this seat was explicitly told NOT to merge to main itself by its own spawn instruction, so landing is deferred up)", "if char-assets continues past this fixture: a THIRD real cast member (profrod) remains unwired onto PuppetSpec - ProfRodRegistry.ts's PROFROD_STATIC_ASSETS is the natural wrap target (PROFROD_ASSETS itself is fine too but includes the AnimatedVariant union member 'rope-jump', which is not a plain string and would need PuppetSpec<V> to grow an animated-variant branch or a documented decision to wrap only the static projection - flag for whoever picks this up, not decided here)", "the RIG SPIKE (R-A2, Paper.js boolean head-split, neck plug, two operator-eyes gates) remains the charter's next big-ticket item and remains explicitly out of a stream seat's reach without operator visual judgment mid-build, unchanged from SOW-05's own next_three_acts"]
ledger:
  - claim: matorpuppet-second-real-cast-member-wired-onto-identical-puppetspec-shape
    state: SHIPPED
    commit: ducktyper@4e9fe3dccca156c592d0422a76249a483fdb18c9
    check: "npx tsc --noEmit -p packages/assets/tsconfig.json (isolated worktree /Users/rodbot/code/zeroemployeeorg/ducktyper-char-assets-spike2) -> exit 0, zero errors, including MatorPuppet.ts's assertPuppetSpecComplete(MATOR_PUPPET, ALL_MATOR_VARIANTS) call which throws at import time if the 27-variant union and the wrapped MATOR_ASSETS/MATOR_ALT_TEXTS registry ever disagree"
    gate: "npx tsc --noEmit -p packages/assets/tsconfig.json"
  - claim: mator-puppet-swap-behaviorally-proven-in-a-real-render-real-cast-voice
    state: SHIPPED
    commit: ducktyper@4e9fe3dccca156c592d0422a76249a483fdb18c9
    check: "make episode-render episode=980-fixture-char-assets-mator-puppet ratio=9x16 quality=social (isolated worktree, .env symlinked + make link-media/compiled/music/fonts/sfx per RULING-261) -> real mp4 at /Users/rodbot/Documents/SA_Media/renders/episodes/980-fixture-char-assets-mator-puppet/980-fixture-char-assets-mator-puppet_9x16_social.mp4, ffprobe-confirmed: h264+aac, 1080x1920, 30fps, 16.021333s, 5896090 bytes. make episode-midpoints -> 3/3 stills; beat 01 (mator, default variant, real cast voice speaker:mator, lip-synced) and beat 02 (mator, celebrating variant) visually confirmed as Mator's own robot art -- not Quackster's duck-mage art, not spike1placeholder's gray circle -- through the identical resolveAsset/CharacterDispatcher path spike-1 already proved generic"
    gate: "make episode-render && make episode-midpoints"
  - claim: all-four-required-gates-green-in-the-isolated-worktree-after-tracing-two-pre-existing-trunk-defects-to-non-defects
    state: SHIPPED
    commit: ducktyper@4e9fe3dccca156c592d0422a76249a483fdb18c9
    check: "run from /Users/rodbot/code/zeroemployeeorg/ducktyper-char-assets-spike2: make hygiene-check -> '✓ hygiene OK'; make lint-ci -> exit 0 (after make build-brand + one `rm node_modules/.cache/eslint` -- see prose s D); npm run typecheck -> exit 0, zero tsc errors (after make build-brand); make test -> exit 0, no FAIL markers, npm test -w @sa/assets directly re-verified 13/13 passed, unchanged from spike-1's baseline"
    gate: "make hygiene-check && make lint-ci && npm run typecheck && make test"
---
# SOW - CHAR-ASSETS - Rev f (SOW-06): spike-2 Mator PuppetSpec shipped, fixture 980 rendered, gated

## A. Where this picks up

SOW-05 (rev e) shipped char-assets spike-1: `PuppetSpec<V>` (the engine schema) plus two
tenants proving the swap once — Quackster (real cast) and `spike1placeholder` (a brand-neutral,
not-canon placeholder). Its own `next_three_acts` named the RIG SPIKE (R-A2, Paper.js) as the
charter's next big-ticket item, but flagged it explicitly as **not buildable by a stream seat
alone** — it needs real operator visual judgment mid-build (head-polygon blessing, rotation-sweep
verdict), which this seat's spawn instruction confirmed and repeated. Rather than attempt that,
this rev finds and builds the next real, unblocked, engine-side increment: **item (a)** from the
spawn brief — wiring a SECOND real cast character onto the identical `PuppetSpec` pattern, to
prove the schema generalizes across the cast rather than having merely fit the one example it was
built against.

## B. What was built — the smallest real slice answering the open generalization question

**`MatorPuppet.ts`** (`packages/assets/src/characters/`, ducktyper repo): wraps the existing
`MATOR_ASSETS`/`MATOR_ALT_TEXTS` (`MatorRegistry.ts`) in the identical `PuppetSpec<V>` shape
`QuacksterPuppet.ts` already satisfies. Zero changes to `PuppetSpec.ts` (the engine file) — the
claim this rev exists to test. Mator's registry is a genuinely different SHAPE than Quackster's:
27 variants with distinct art for every one (no aliasing to a shared `default.svg`), versus
Quackster's 14-variant union where 11 of 14 alias to `default.svg` (RULING-022 s2(c)'s "4 vs 11"
finding). `assertPuppetSpecComplete` passing against this differently-sized, non-aliased tenant is
the generalization proof, not an assumption resting on a single prior example.

**Even smaller wiring surface than spike-1's own slice.** Spike-1's placeholder needed two new
wiring edits (a `CHARACTER_IDS` entry in `packages/episode-ir/src/constants.ts`, an `ASSETS` map
entry in `packages/comic-primitives/src/assetRegistry.ts`) because `spike1placeholder` was a
brand-new tenant id. Mator was already a fully wired character id before this commit — recon this
session (`grep -n mator packages/episode-ir/src/constants.ts packages/comic-primitives/src/
assetRegistry.ts`) confirmed both entries already exist. So `MatorPuppet.ts` touches **zero**
pre-existing files, not even the two minimal ones spike-1 touched — a stronger, cleaner proof that
the render pipeline's read path is untouched by adding a `PuppetSpec` wrapper around a tenant that
already renders through it.

**Real cast voice, not a narrator fallback.** Unlike spike-1's placeholder (which had to use
`speaker: narrator` because it was never voice-cast), Mator is already voice-cast
(`packages/voice/src/registries/rime-voices.ts`: `mator: { speaker: "orion", ... }`). Fixture 980
beat 01 uses `speaker: mator` with `register: default`, exercising the mouth-cycle lip-sync path on
the SECOND tenant too — a strictly stronger proof surface than spike-1's placeholder half could
offer.

**No new test file.** `packages/assets/tests/PuppetSpec.test.ts`'s own header comment explains why:
registries import `.svg` files, and `packages/assets/vitest.config.ts` runs no SVG-loading plugin
("the tests deliberately avoid the SVG-importing registries"). I confirmed this constraint is real,
not assumed — a probe test directly importing `MatorPuppet.ts` (which transitively imports
`MatorRegistry.ts`'s SVG imports) hung the vitest node lane for 2+ minutes before I killed and
removed it. `MatorPuppet.ts`'s correctness is proven the same way `QuacksterPuppet.ts`'s already
is: `assertPuppetSpecComplete` throwing loudly at module-import time if the variant union and the
registry ever disagree, plus the real fixture render (RULING-205 A2 — an experiment, not an
assertion). `npm test -w @sa/assets` stays at 13/13, unchanged from spike-1's own baseline.

**Fixture** (`content/episodes/980-fixture-char-assets-mator-puppet.md`, id 980). Numbering note:
the 900-970 range is heavily used and, per this session's own recon, actively being RENUMBERED by
a concurrent stream (`fix/fixture-numbering-collisions`, commit `71da7cf6` in the shared
`ducktyper` checkout, confirmed NOT YET pushed to `origin/main` at branch time) to resolve seven
prior collision groups. 980 was chosen clear of every number touched by either the current state
OR that pending renumbering's targets (which top out at 958), specifically to avoid colliding with
work already in flight. 3 beats: 01 (mator, default variant, real cast voice, lip-synced), 02
(mator, celebrating variant, narrated), 03 (hold).

## C. Behavioral proof (RULING-205 A2: a diff proves text, only an experiment proves behavior)

Compiled clean (`dt episode-compile` via `make episode-compile`, zero diagnostics, no authoring
fixes needed this time). Rendered end-to-end (`make episode-render
episode=980-fixture-char-assets-mator-puppet ratio=9x16 quality=social`) to a REAL mp4, confirmed
via `ffprobe`: h264 video + aac audio, 1080x1920, 30fps, 16.021333s, 5,896,090 bytes, at
`/Users/rodbot/Documents/SA_Media/renders/episodes/980-fixture-char-assets-mator-puppet/980-fixture-char-assets-mator-puppet_9x16_social.mp4`.
Midpoint stills (`make episode-midpoints`, 3/3) visually confirmed: beat 01 shows Mator's real
robot art (default pose, mouth mid-cycle, lip-synced speech bubble reading "Same PuppetSpec shape,
second real character — no eng[ine change]"); beat 02 shows Mator's `celebrating` variant (arms
raised) with a narrator caption. Both are unambiguously Mator's own art — not Quackster's duck-mage
character, not `spike1placeholder`'s gray circle-face — through the identical, unmodified resolver
path.

## D. A gate-ordering finding: two "trunk defects" were a missing local build artifact and a stale cache, not real breakage

`npm run typecheck` and `make lint-ci` both initially FAILED in the fresh isolated worktree —
`typecheck` with `error TS2307: Cannot find module '@sa/brand'` in
`packages/render-remotion/src/tokens.ts`; `lint-ci` with ~297-305 `@typescript-eslint/no-unsafe-*`
errors across `packages/episode-visuals/src/diagrams/*` and its harness fixtures. Before treating
either as this rev's problem, I confirmed BOTH were zero-diff against `origin/main` in every
failing file (`git diff origin/main --stat -- packages/episode-visuals/` and
`packages/render-remotion/` both empty) — i.e., genuinely pre-existing, not caused by anything in
this rev's 9-file change surface. Rather than file a fresh escalation, I dispatched a research
agent to check whether this was already known; it found **`RULING-283` + `DEP-LINT-SOW-04`**
(dep-lint stream, same day) had already traced both failures to the exact same root cause: a fresh
worktree has no built `packages/brand/dist/` (a real local workspace package, built via `make
build-brand`, not checked in), and its absence makes `@sa/brand`'s types unresolvable to both `tsc`
and eslint's type-aware rules. Running `make build-brand` in this worktree cleared `typecheck`
completely (0 errors) and cleared all but a residual `lint-ci` failure traced to one further cause:
a stale `node_modules/.cache/eslint` file (489KB, timestamped from before `build-brand` ran) —
confirmed by running `npx eslint packages/episode-visuals` with no `--cache` flag from that same
directory, which passed clean. One `rm node_modules/.cache/eslint` (a single gitignored,
fully-regenerable build-cache file — not `-rf`, not a source path, not history) and a re-run of
`make lint-ci` went fully green, exit 0, across the whole workspace. **Carry-forward for any future
session provisioning a fresh ducktyper worktree:** run `make build-brand` as part of worktree setup
(alongside `npm install` and the `make link-*` targets), before trusting a `lint-ci`/`typecheck`
red as a real defect — this is now the second stream (after dep-lint) to independently rediscover
this, so it may be worth adding to the standard worktree-provisioning ritual rather than
rediscovering it a third time.

## E. Gates (all four required, all run in the isolated worktree, all green after s D's fix)

- `make hygiene-check` -> `✓ hygiene OK — no stray cache or test-corpus directories`
- `make lint-ci` -> exit 0, zero errors/warnings, full workspace (after `make build-brand` + the
  one stale-cache-file removal documented in s D)
- `npm run typecheck` -> exit 0, zero `tsc` errors across every workspace (after `make
  build-brand`); `@sa/assets` alone independently re-verified clean via `npx tsc --noEmit -p
  packages/assets/tsconfig.json`
- `make test` -> exit 0, no FAIL markers in the full-workspace run; `@sa/assets`'s own suite
  directly re-verified: `npm test -w @sa/assets` -> 2 files, 13 tests passed, unchanged from
  spike-1's own baseline (no new tests added this rev — see s B for why)

## F. What this rev does NOT claim

This proves the schema generalizes to a SECOND real cast member; it does not touch the THIRD
(ProfRod — see `next_three_acts` for the `PROFROD_STATIC_ASSETS`-vs-`PROFROD_ASSETS`/
`AnimatedVariant` fork a future rev would need to resolve, not decided here). It is not the RIG
SPIKE (R-A2) and does not attempt Paper.js geometry or anything needing operator-eyes mid-build,
per this seat's explicit spawn instruction. It does not touch the "package HOME" question
(charter's addendum: "its package HOME is a fork you POSE on recon bytes, RULING-022 s2d, not
decide") — recon this session found no live fork to pose: `PuppetSpec.ts` and its two (now three)
tenant files already live in one clear, uncontested location
(`packages/assets/src/characters/`), the same package every existing per-character registry
already lives in, and nothing in this rev's work surfaced a competing candidate location worth
posing as a fork. If a real fork on that question exists, it is not visible from this rev's recon
and remains for a future session to find, not invent.

## G. Merge ritual (per this rev's spawn instruction — NOT done by this seat)

Work is on branch `char-assets/spike2-mator-puppet` in the isolated worktree at
`/Users/rodbot/code/zeroemployeeorg/ducktyper-char-assets-spike2`, one commit (`4e9fe3dc`),
gated fully green in that worktree, pushed to `origin/char-assets/spike2-mator-puppet` this
session (RULING-270 A2's landing-prep discipline: a stream rebases/gates on its own branch and
pushes it; RULING-270 A2 also notes seats/Masters CAN now merge their own trunk work under the new
rules — but this seat's own spawn instruction explicitly says "Do NOT push or merge to main
yourself — Master will do that," which is the instruction this seat followed literally). NOT
merged to main, NOT rebased onto main, by this seat.

## H. Channel audit

All decisions this session are filed in this SOW; the gate-ordering finding in section D (which
could easily have been mistaken for a hard blocker warranting a fresh RULING-REQUESTED escalation)
is recorded in full there, including the citation to the existing RULING-283/DEP-LINT-SOW-04
finding that resolved it, rather than filing a duplicate escalation.
