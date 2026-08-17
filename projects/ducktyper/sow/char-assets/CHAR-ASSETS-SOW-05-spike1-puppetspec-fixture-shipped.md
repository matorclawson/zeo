---
sow: char-assets
project: ducktyper
rev: e
n: 5
schema_rev: 17
created: 2026-08-17
updated: 2026-08-17
supersedes: "4"
status: PROGRESS
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/char-assets-spike1
branch: char-assets/spike1-fixture-v2
last_host: rodbot
last_head_sow_repo: 03c797113893035855839dcbee7bd2d9e2f0c8f6
last_head_work_repo: cb378cdf8c08757c95217759ba0d7823adf762be
issue_first: true
done_when: "Master rebases char-assets/spike1-fixture-v2 onto origin/main, gates green (make hygiene-check && make lint-ci && npm run typecheck && make test), merges --no-ff, gates green again, pushes -> char-assets spike-1 (PuppetSpec engine schema + placeholder tenant + fixture 922) lands on main"
restaufwand: 3
next_three_acts: ["Master reviews commit cb378cdf on branch char-assets/spike1-fixture-v2 (isolated worktree at ducktyper/.claude/worktrees/char-assets-spike1) and runs the trunk-merge ritual (rebase onto origin/main, gate, merge --no-ff, gate again, push)", "operator picks the real spike-1 unit + canon name (RULING-084 s3(c), reserved to the operator, NOT decided this rev) whenever the program is ready to move past the placeholder", "if/when spike-1 continues past this fixture: RIG SPIKE (R-A2, ONE NODDING ROD, Paper.js boolean split, two operator-eyes gates) is the next charter item per the original three-spike ladder, unstarted"]
ledger:
  - claim: puppetspec-engine-schema-shipped
    state: SHIPPED
    commit: ducktyper@cb378cdf8c08757c95217759ba0d7823adf762be
    check: "npm test -w @sa/assets (isolated worktree /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/char-assets-spike1) -> 2 test files, 13 tests passed (packages/assets/tests/PuppetSpec.test.ts: 6 new tests incl. the generic-over-any-spec claim; packages/assets/tests/facing.test.ts: 7 pre-existing, unaffected)"
    gate: "npm test -w @sa/assets"
  - claim: engine-tenant-swap-behaviorally-proven-in-a-real-render
    state: SHIPPED
    commit: ducktyper@cb378cdf8c08757c95217759ba0d7823adf762be
    check: "make episode-render episode=922-fixture-char-assets-puppet-spec ratio=9x16 quality=social (run from the isolated worktree, .env/media symlinked per RULING-261) -> real mp4 at /Users/rodbot/Documents/SA_Media/renders/episodes/922-fixture-char-assets-puppet-spec/922-fixture-char-assets-puppet-spec_9x16_social.mp4, confirmed via ffprobe: h264+aac, 1080x1920, 30fps, 24.75s, 9061155 bytes. make episode-midpoints episode=922-fixture-char-assets-puppet-spec -> 5/5 stills; beat 01 (quackster, real cast) and beat 03 (spike1placeholder, new tenant) visually confirmed as different, correct art through the identical resolveAsset/CharacterDispatcher code path — the swap claim is a render, not an assertion"
    gate: "make episode-render && make episode-midpoints"
  - claim: all-four-required-gates-green-in-the-isolated-worktree
    state: SHIPPED
    commit: ducktyper@cb378cdf8c08757c95217759ba0d7823adf762be
    check: "run from /Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/char-assets-spike1: make hygiene-check -> '✓ hygiene OK'; make lint-ci -> exit 0, zero eslint errors/warnings across all workspaces; npm run typecheck -> zero tsc errors across all workspaces; make test -> exit 0, no FAIL markers, @sa/assets sub-suite directly re-verified 13/13 passed"
    gate: "make hygiene-check && make lint-ci && npm run typecheck && make test"
---
# SOW - CHAR-ASSETS - Rev e (SOW-05): spike-1 PuppetSpec shipped, fixture 922 rendered, gated

## A. Where this picks up, and why status changed from HELD

SOW-04 (rev d) filed char-assets HELD per RULING-241's archaeology-only default: the
chain's own tail (SOW-02) was DESIGN, paused pending the charter's FIRST RECON BLOCK, and
RULING-241 s3 reserves "whether any recovered idea is PURSUED" to a separate charter/intake
question a recon session does not self-authorize. Mid-session, the coordinating Master
relayed an explicit operator override: "build fixtures anyway for all streams," overriding
RULING-241's conservative default for this stream this session. That override is the reason
this rev exists and the reason status moves from HELD to PROGRESS (real code shipped, but
the charter's full three-spike ladder is far from complete - see restaufwand below).

## B. What was built - the smallest real slice of the charter's spike-1 DoD

Charter DoD (`CHAR-ASSETS-SOW-01-charter-cast-production-system.md` s C, narrowed from the
original ladder's R-A2 rig spike): "a puppet spec + anchor sheet for ONE character expressed
entirely as engine schema plus tenant data, rendering in a fixture, with the tenant half
swappable for a placeholder WITHOUT an engine change." This rev builds exactly that, choosing
the schema-formalization slice over the heavier R-A2 geometry-rig slice (Paper.js boolean
head-split, neck plug, two operator-eyes gates) because it is the smallest thing that proves
the actual MECHANISM/TENANT boundary (RULING-053 s2, RULING-062 s2(a)) behaviorally, not
because R-A2 is no longer charter scope - R-A2 remains unstarted and is named in
`next_three_acts`.

**Engine** (`packages/assets/src/characters/PuppetSpec.ts`, ducktyper repo): a generic
`PuppetSpec<V extends string>` type (`variants: Record<V, string>`, `altTexts: Record<V,
string>`, `defaultVariant: V`) plus one pure resolver, `resolvePuppetVariant(spec, variant)`,
that never reads a character id or a variant's literal name - only the `PuppetSpec` object
handed to it. This formalizes a shape every existing per-character registry
(`MatorRegistry.ts`, `QuacksterRegistry.ts`, `ProfRodRegistry.ts`) already had informally
(a `{CHARACTER}_ASSETS` / `{CHARACTER}_ALT_TEXTS` pair) without migrating any of them - the
real render pipeline's read path (`packages/comic-primitives/src/assetRegistry.ts`) still
reads those existing registries directly, unchanged.

**Tenant, real cast** (`QuacksterPuppet.ts`): an additive wrapper satisfying `PuppetSpec` by
importing the existing `QUACKSTER_ASSETS`/`QUACKSTER_ALT_TEXTS`. Zero new art, zero registry
rewrite.

**Tenant, placeholder** (`Spike1PlaceholderPuppet.ts` + `Registry.ts` + `Types.ts` + two
hand-authored SVGs, `packages/assets/src/assets/spike1placeholder/{default,speaking}.svg`): a
second tenant satisfying the IDENTICAL `PuppetSpec` shape. Per RULING-084 s3(c) ("RESERVED TO
THE OPERATOR, not ruled here: the FIRST SPIKE unit... and every unit's canon name"), this
uses the literal id `"spike1placeholder"` and a deliberately generic gray-circle-face design
- not a proposal for any real character's name or art, explicitly labelled as such in every
file's header comment. This is the ONE naming/design decision this rev had to make to render
anything at all, and it is flagged here as still open: **the operator has not chosen or
blessed any of this - if the program continues past this fixture, the real first-spike unit
and its canon name are the operator's call, not this seat's, and this placeholder should not
be mistaken for a proposal.**

**Wiring** (the only two pre-existing files touched, both minimal, both additive):
`packages/episode-ir/src/constants.ts`'s `CHARACTER_IDS` gained one entry
(`"spike1placeholder"`, comment-flagged not-canon) - this is the closed enum gating which
character ids compile in an episode; `packages/comic-primitives/src/assetRegistry.ts`'s
`ASSETS` map gained one entry (`spike1placeholder: SPIKE1PLACEHOLDER_ASSETS`). Recon this
session (via an Explore-agent trace of `CharacterDispatcher`/`CharacterAdapter`/
`resolveAsset`) confirmed these two lines were the ENTIRE wiring surface needed - the render
pipeline itself is already fully generic over character id and needed zero changes, which is
itself a finding worth recording: the mechanism/tenant boundary this charter cares about was
already mostly built by prior streams (directional-facing, animated-variants) for a different
reason: this rev's job was proving it holds for a genuinely new tenant, not building it.

**Fixture** (`content/episodes/922-fixture-char-assets-puppet-spec.md`, id 922, the first
free gap in the 9xx fixture numbering as of this session): 5 beats. Beats 01-02 render
Quackster (real cast, real cast voice via `speech`/`speaker: quackster`, existing art,
unchanged resolver path - also exercising the mouth-cycle lip-sync path as a bonus proof).
Beats 03-04 render `spike1placeholder` (new tenant, narrated via `speaker: narrator` since
the placeholder was never voice-cast) at its `default` and `speaking` variants. Beat 05 is a
settle hold. The fixture's own description names the art itself as the oracle: if beat 03/04
ever rendered Quackster's art instead of the placeholder's, the swap claim would have failed
- it did not.

## C. Behavioral proof (RULING-205 A2: a diff proves text, only an experiment proves behavior)

Compiled clean (`dt episode-compile`, zero diagnostics after one authoring fix: an initial
draft hit W005 narrator-overuse, fixed by giving Quackster's two beats real cast-voice speech
instead of narration). Rendered end-to-end (`make episode-render
episode=922-fixture-char-assets-puppet-spec ratio=9x16 quality=social`) to a REAL mp4,
confirmed via `ffprobe`: h264 video + aac audio, 1080x1920, 30fps, 24.75s, 9061155 bytes, at
`/Users/rodbot/Documents/SA_Media/renders/episodes/922-fixture-char-assets-puppet-spec/922-fixture-char-assets-puppet-spec_9x16_social.mp4`.
Midpoint stills (`make episode-midpoints`, 5/5) visually confirmed: beat 01 shows the real
Quackster duck-mage art with a lip-synced speech bubble; beat 03 shows the placeholder's
plain gray circle-face at a visibly different position with narrator caption text - two
different tenants, one unmodified render path, exactly the charter's claim, seen not just
typed.

## D. The mid-session incident: a shared working tree, and the isolated-worktree recovery

The first render (in the plain `ducktyper` checkout, branch `char-assets/spike1-fixture`)
DID complete successfully and DID produce a real mp4 - but partway through gating,
`packages/episode-ir/src/constants.ts` was found in an unmerged (`UU`) git state and my
`CHARACTER_IDS`/`assetRegistry.ts` edits had been silently reverted in the working tree.
`git reflog` showed HEAD had been checked out across several unrelated feature branches
(`feat/ep01-camera-pan-left-coverage`, `feat/acting-flinch-verb`, others) mid-session -
concrete evidence that `/Users/rodbot/code/zeroemployeeorg/ducktyper` is a SHARED checkout
other concurrent agent sessions were actively driving, and a plain `git checkout -b` in it
offers no real isolation. Recovery: created a genuine `git worktree add` at
`ducktyper/.claude/worktrees/char-assets-spike1` on a fresh branch
(`char-assets/spike1-fixture-v2`) off the last confirmed-good commit (`08230ca7`, matching
the coordinator's stated current main tip), copied every new untracked file across (their
content was never at risk - only the git-tracked edits and HEAD position were), reapplied the
two wiring edits fresh, symlinked `.env` and ran `make link-media/compiled/music/fonts/sfx`
per RULING-261's prescribed worktree-provisioning ritual, and re-ran the ENTIRE build
(install, compile, render, midpoints, all four gates) from scratch in that isolated worktree.
Every claim and commit in this SOW is from that second, isolated build - the first
(shared-tree) render's output was overwritten by the isolated rebuild's own render to the
same path, so the file on disk right now is the isolated build's, not the compromised one's.
**Carry-forward for any future session sharing this repo:** do not trust a plain
`git checkout -b` in `/Users/rodbot/code/zeroemployeeorg/ducktyper` for isolation - use
`git worktree add` (or the `EnterWorktree` tool, unavailable to a cwd-pinned subagent seat
like this one) from the first commit onward, not as a recovery step.

## E. Gates (all four required by this rev's spawn instruction, all run in the isolated worktree)

- `make hygiene-check` -> `✓ hygiene OK — no stray cache or test-corpus directories`
- `make lint-ci` -> exit 0, zero errors/warnings (one real warning was found and fixed
  mid-session: `sonarjs/no-duplicate-string` on a repeated literal in the new test file,
  fixed by extracting a shared constant, matching the existing `facing.test.ts` convention)
- `npm run typecheck` -> zero `tsc` errors across every workspace (one real type error was
  found and fixed mid-session: `resolvePuppetVariant`'s generic signature let TS infer `V`
  jointly from both parameters, rejecting a concretely-typed `spec` argument whenever an
  unknown variant string was passed - exactly the case the function exists to handle
  gracefully; fixed by pinning `V` to the `spec` parameter only and typing `variant` as plain
  `string`, checked at runtime via `known`, not by the type system)
- `make test` -> exit 0, no FAIL markers in the full-workspace run; `@sa/assets`'s own suite
  directly re-verified: `npm test -w @sa/assets` -> 2 files, 13 tests passed (6 new
  PuppetSpec tests + 7 pre-existing facing tests, unaffected)

## F. What this rev does NOT claim

This is spike-1's schema/swap slice only, not the charter's R-A2 rig spike (ONE NODDING ROD,
Paper.js boolean head-split, neck plug, pixel-identity + rotation-sweep operator-eyes gates)
and not R-A6 (generation loop, Recraft). No anchor-sheet schema was built (the charter's DoD
names "puppet spec + anchor sheet"; only the puppet-spec half is shipped this rev - an
anchor-sheet schema, if pursued, is unstarted work, not implied by anything here). No canon
name or real first-spike unit was chosen - RULING-084 s3(c) reserves that to the operator and
this rev's placeholder is explicitly not a proposal. The three-spike ladder (RULING-022) is
far from complete; this rev is one small, real, behaviorally-proven slice of it, taken under
an explicit one-session operator override of RULING-241's more conservative default, not a
signal that the charter's full recon/design sequencing no longer applies going forward.

## G. Merge ritual (per this rev's spawn instruction - NOT done by this seat)

Work is on branch `char-assets/spike1-fixture-v2` in the isolated worktree at
`/Users/rodbot/code/zeroemployeeorg/ducktyper/.claude/worktrees/char-assets-spike1`, one
commit (`cb378cdf8c08757c95217759ba0d7823adf762be`), committed locally, NOT pushed, NOT
merged to main, NOT rebased onto main by this seat. `done_when` above names the trunk-merge
ritual explicitly as Master's next act.

## H. Channel audit

All decisions this session are filed in this SOW (SOW-04's HELD filing, then this rev's
PROGRESS filing recording the operator-override build); the mid-session shared-tree incident
and its isolated-worktree recovery are recorded in full in section D rather than left as an
undocumented detour.
