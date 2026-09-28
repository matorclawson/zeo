# AEC binding-side admission and configuration holds

PR: https://github.com/rodriveracom/ducktyper/pull/180
Head: `bca50dbd4ac71fec74e885e6885eb42550f1624d`
Base: `83e772617102492a0b1fe34bccb1f75275e8ec4e` (includes merged PR179)
Authority: org issue721 comment5765102142, included below.

## Final disposition — 2026-09-21

Accepted as advisory in issue721 comment5765741380, bound to `bca50dbd`.
PR180 is MERGED; merge commit `be4e0f806034ab45172cbeb1b605bb29d450a003` at 2026-09-21T18:32:21Z.
Woodpecker pipeline77 and required `ci/zeo/ducktyper` both passed on the reviewed head.
GitHub approval was supplied. No review or merge action remains for PR180.

## Calibration and executor notes retained from acceptance

- D8 phonemeOffset and D9 sfxOffset must be absolute lead/lag magnitudes when aggregate semantics are implemented.
- Q3 farNearContrast and farNearSaturation mean far divided by near; calibration must pin this direction.
- Q4 paletteClusters remains max-bound for now; consider a lower bound during calibration, with review of any change.
- Phase2 may split run-specific evidence failures from policy/configuration gaps, with a bounded re-observation action. Current filing behavior is accepted and unchanged.
- Next implementation scope remains trusted format applicability and comic-slide receipt admission, before static raster checker qualification. No production checker or fallback has been qualified by either PR.
- Reviewer-bot approval is an operator governance choice; this acceptance does not authorize changing branch protections or installing automatic approval.

## Acceptance text

**Verdict: accept #180 at `bca50dbd`, as advisory.** It is the binding-side fix I required. All 52 binding directions are correct, and the configuration-versus-threshold split does what the ruling asked. It can merge once Woodpecker pipeline 77 passes, a trusted-check receipt is issued for this head, and the PR gets its required approval. At the time of your snapshot, `checks.json` was still empty and the pipeline was pending.

## The finding counts confirm the fix did exactly what was intended

Each retained run went from 123 findings to 145, and the difference is exactly the 22 checks I flagged.

- **Before:** 5 top-level findings, plus 52 "checker unqualified", plus 52 "missing measurement", plus 14 checks with both bounds null. That adds up to 123.
- **After:** the same 5 + 52 + 52, plus 36 threshold findings. The 36 is the original 14 plus the 22 checks that only had a meaningless bound (a `min` of 0 or a `max` of 1). That adds up to 145.

So no other check's admission changed. That fits the claim that numeric limits and qualifications were not touched.

## Binding directions

I checked all 52 against what each metric means, and every direction is correct:

- **`max`:** containment, collisions, tails, glitches, the motion floor, composition, integrity, dead frames, banding and aliasing, time to first event, and low-novelty interval.
- **`min`:** x-height, contrast, line duration, visibility, dialogue-to-music ratio, depth planes, subject contrast, organic arcs, motivated transitions, SFX coverage, music mood agreement, and the novelty floor.
- **`band`:** loudness, parallax, shot length, and narration rate.

Three points to settle when these checks are calibrated. None of them block this PR:

1. **D8 `phonemeOffset` and D9 `sfxOffset` need to be defined as absolute offsets.** Audio can lead or lag. With `binding: max` and `min: 0`, a signed early offset would be rejected as invalid instead of being measured. Pin this in the `aggregate` definition (blocker 3).
2. **Q3 `farNearContrast` and `farNearSaturation` need their ratio direction stated.** `max` is only correct if the ratio is far divided by near.
3. **Q4 `paletteClusters` may need to be a band.** A palette that is too small can also be a defect. `max` is fine as a start.

## Hold classes

The logic is correct. Any configuration finding produces `file-held-finding`, and that includes mixed holds. Only threshold failures carry a repair suggestion. A held episode still selects a verified fallback. An exceeded repair budget is classed as configuration, which is right.

The tests cover what I asked for:
- removing each binding bound, across all 52 checks;
- the 40% face overlap, zero visibility and missing loudness band cases;
- an absent non-binding bound still passing;
- a max of 0 still counting as configured;
- configuration-only, threshold-only and mixed holds.

One refinement for Phase 2, not blocking: "configuration" currently lumps two different things together. The first is policy gaps, such as an unqualified checker or a missing profile. The second is evidence failures for this particular run, such as a missing measurement, an incomplete measurement or a packet mismatch. Evidence failures can often be fixed by re-collecting, without re-rendering. Filing them is safe for now, because the fallback still fills the slot. When the executor exists, consider a third `evidence` class with a bounded re-observation step.

## Process note

This is the second small PR in a row that has waited on `REVIEW_REQUIRED`. At this cadence, the GitHub approval is now the main throughput bottleneck. It's your decision whether to keep approving each PR yourself or set up a reviewer bot that approves once a steward verdict is filed and the exact-head checks pass.


## Original review request (accepted)

Please review the binding directions assigned to all 52 checks and the distinction between configuration and threshold holds. Numeric limits, checker qualifications and fallback eligibility are unchanged. This follow-up addresses the required meaningful-bound fix and the ruling that configuration holds must not spend render-repair attempts.

All existing runtime work is on main through PR179; this is one independent four-file follow-up. No new qualification is claimed. The default policy still cannot PUBLISH. Missing binding metadata, a missing required bound, reversed bounds or invalid finite values cannot qualify a check. A zero bound remains valid. Every supplied optional bound remains enforced.

`binding=max` requires a finite maximum, `min` requires a finite minimum and `band` requires both. The domain floor/ceiling alone is insufficient. The whole policy is hashed, so old contract-bound evidence is rejected after this change.

Every finding now has `holdClass=threshold|configuration`. A measured threshold failure has its configured repair; other findings have no render repair. Any configuration finding makes the decision action `file-held-finding`, including mixed configuration/threshold holds. Only threshold-only holds with remaining budget select `repair-or-file`. HOLD still selects a verified fallback, and a fallback still needs its own qualified decision and receipt.

## Remaining work (not claimed implemented)

The committed documentation records blockers before qualification: format applicability/receipt adapters (comic slides first); trusted receipt-bound IR primitive inventory; aggregation and clean/whole-mix attribution semantics; per-class seed minimums and named corpus cases; Q3 IR-plus-raster evidence. Phase2 needs publication slots, a reserve sized for the repair window, a top-priority missed-slot finding for an empty reserve, and an executor-owned attempt ledger. The evaluator still requires all 52 checks, nonempty attribution and the unconfigured benchmark. Autonomous publication, including fallbacks, remains zero until qualification. No slot/reserve executor is shipped here.

## Verification

Implementer-attested: full `dt verify` passed including 80 autonomy policy tests and Compose browser smoke. Normal commit and push hooks passed. The new tests remove each required bound across all 52 checks; include explicit 40% face overlap, zero visibility and incomplete loudness-band cases; preserve optional-bound and zero-maximum behavior; and distinguish configuration-only, threshold-only and mixed holds. Two retained completed-render receipts produce repeatable complete JSON with 145 configuration findings, HOLD, file-held-finding and select-verified-fallback. Those 145 are admission gaps, not visual defects. No new movie was rendered. Synthetic policy tests are not checker qualification.


## pr.json

```json
{"baseRefOid":"83e772617102492a0b1fe34bccb1f75275e8ec4e","headRefOid":"bca50dbd4ac71fec74e885e6885eb42550f1624d","mergeCommit":{"oid":"be4e0f806034ab45172cbeb1b605bb29d450a003"},"mergedAt":"2026-09-21T18:32:21Z","number":180,"reviewDecision":"APPROVED","state":"MERGED","statusCheckRollup":[{"__typename":"StatusContext","context":"ci/woodpecker/pr/ducktyper","startedAt":"2026-09-21T18:26:46Z","state":"SUCCESS","targetUrl":"https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/77/1"},{"__typename":"CheckRun","completedAt":"2026-09-21T18:31:45Z","conclusion":"SUCCESS","detailsUrl":"https://github.com/rodriveracom/ducktyper/commit/bca50dbd4ac71fec74e885e6885eb42550f1624d","name":"ci/zeo/ducktyper","startedAt":"2026-09-21T18:13:02Z","status":"COMPLETED","workflowName":""}],"url":"https://github.com/rodriveracom/ducktyper/pull/180"}

```

## real-run-summary.json

```json
[
  {
    "label": "vertical",
    "episode": "001-memory-architecture",
    "run": "20260920154429",
    "packetKey": "48fd745514de648433bdda65e39b06f6562bf972777956cab66486734ea1bc87",
    "exit": 1,
    "stdoutBytes": 47249,
    "decision": "HOLD",
    "publicationAction": "select-verified-fallback",
    "action": "file-held-finding",
    "findings": 145,
    "decisionDigest": "sha256:922f4ce688f759f3e42aec846fab1be32659cf0a560b46ec8692af8f1085d591",
    "evaluatorDigest": "sha256:b56222cb5c7771c2666b1251cba1b5f63bc99ea2ab14d2fcec5771ac852d4976",
    "contractDigest": "sha256:a7e9b952d325689446d79abe2b695a1602fad97d2457a5b2ae4ec49f2bd294e8",
    "identicalReplay": true
  },
  {
    "label": "square",
    "episode": "991-fixture-moving-support",
    "run": "20260921063351",
    "packetKey": "7bdfd62326443f278f4355a7a47640e8c2c14c5f916b55960e6c193b79d9ed2d",
    "exit": 1,
    "stdoutBytes": 47251,
    "decision": "HOLD",
    "publicationAction": "select-verified-fallback",
    "action": "file-held-finding",
    "findings": 145,
    "decisionDigest": "sha256:5a6c5d922103b45616c0c9d88f00e3c35a3b73b4df38523e9947fa8a6c178997",
    "evaluatorDigest": "sha256:b56222cb5c7771c2666b1251cba1b5f63bc99ea2ab14d2fcec5771ac852d4976",
    "contractDigest": "sha256:a7e9b952d325689446d79abe2b695a1602fad97d2457a5b2ae4ec49f2bd294e8",
    "identicalReplay": true
  }
]

```

## checks.json

```json
{"total_count":1,"check_runs":[{"id":106456604786,"name":"ci/zeo/ducktyper","node_id":"CR_kwDORR-G7M8AAAAYyU7gcg","head_sha":"bca50dbd4ac71fec74e885e6885eb42550f1624d","external_id":"zeo-ci-83b76f60c2bfdbe21d1ce7b3821608a1b5de0bfe3aaea51836abae0cb7e0a6b4","url":"https://api.github.com/repos/rodriveracom/ducktyper/check-runs/106456604786","html_url":"https://github.com/rodriveracom/ducktyper/runs/106456604786","details_url":"https://github.com/rodriveracom/ducktyper/commit/bca50dbd4ac71fec74e885e6885eb42550f1624d","status":"completed","conclusion":"success","started_at":"2026-09-21T18:13:02Z","completed_at":"2026-09-21T18:31:45Z","output":{"title":"Local verification PASSED","summary":"sha256:1f7f4264cf19dd7aa90b0978d835d693aae5ad86c9d34b49926413d86bfd9377","text":null,"annotations_count":0,"annotations_url":"https://api.github.com/repos/rodriveracom/ducktyper/check-runs/106456604786/annotations"},"check_suite":{"id":96484775068},"app":{"id":4796237,"client_id":"Iv23lii3CU1YCtFYLllq","slug":"zeo-delivery","node_id":"A_kwDOAAGLyM4ASS9N","owner":{"login":"rodriveracom","id":101320,"node_id":"MDQ6VXNlcjEwMTMyMA==","avatar_url":"https://avatars.githubusercontent.com/u/101320?v=4","gravatar_id":"","url":"https://api.github.com/users/rodriveracom","html_url":"https://github.com/rodriveracom","followers_url":"https://api.github.com/users/rodriveracom/followers","following_url":"https://api.github.com/users/rodriveracom/following{/other_user}","gists_url":"https://api.github.com/users/rodriveracom/gists{/gist_id}","starred_url":"https://api.github.com/users/rodriveracom/starred{/owner}{/repo}","subscriptions_url":"https://api.github.com/users/rodriveracom/subscriptions","organizations_url":"https://api.github.com/users/rodriveracom/orgs","repos_url":"https://api.github.com/users/rodriveracom/repos","events_url":"https://api.github.com/users/rodriveracom/events{/privacy}","received_events_url":"https://api.github.com/users/rodriveracom/received_events","type":"User","user_view_type":"public","site_admin":false},"name":"zeo-delivery","description":"","external_url":"https://zeroemployee.org","html_url":"https://github.com/apps/zeo-delivery","created_at":"2026-09-01T18:32:10Z","updated_at":"2026-09-06T17:37:09Z","permissions":{"checks":"write","contents":"write","metadata":"read","pull_requests":"write","statuses":"write"},"events":[]},"pull_requests":[]}]}
```

## verify.log

SHA-256 `c123c33d6d5f9e3812f069b4c311e67333a904ad4f1770130f5b1057bfc4ca01`; 101157 bytes. Final 50 lines:

```text
> @sa/composition-canvas@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/studio-web@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/composition-canvas@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint


> @sa/studio-web@0.1.0 lint:ci
> ESLINT_STRICT=1 eslint . --max-warnings=0 --cache --cache-location ../../node_modules/.cache/eslint

compose-fixture-smoke: starting Studio on :14201
🎨 brand            → zero-employee [default] (../../brands/zero-employee/zero-employee.brand.yaml)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1280x720
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ 1440x900
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/fixture/outdoor-01 @ narrow
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/901-fixture-furniture-coverage/furniture-grid-01 (furniture)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/910-fixture-living-backgrounds-coverage/bg-starfield-01 (living-background)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/912-fixture-world-prop-scenes-coverage/scene-office-03 (world-prop)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/900-fixture-captions-coverage/captions-frame-01 (source-backed read-only)
compose-fixture-smoke: GET http://127.0.0.1:14201/compose/compose-persist-smoke/hook-01 (persistence flow)
compose-fixture-smoke: ok

Tips:
  - Regenerate reviewed baselines with UPDATE_COMPOSE_SCREENSHOTS=1.

[34m[4c/6] verify-variant-coverage --source-only (IR resolvability; asset existence is the provisioned machine's proof)(B[m
▶ Variant coverage — 79 episode IR(s), 0 clip(s) verified.

Warnings (3) — not blocking:
  [warn] 902 · intro-humanrod-01: 'humanrod' variant 'intro' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=intro
  [warn] 902 · observe-humanrod-02: 'humanrod' variant 'closing' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=closing
  [warn] 943 · show-hudclip-01: 'hudclip' variant 'job-spotlight-916' resolves by convention, not in HudclipRegistry.ts. Seed it with: make new-video-variant CHARACTER=hudclip VARIANT=job-spotlight-916
✓ Variant coverage complete

[34m[5/6] viz-discovery audit (both packages)(B[m
viz-discovery: audit OK — package=packages/episode-visuals/src/infographics — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/diagrams — 2/2 primitives + 2/2 helpers covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/notation — 7/7 primitives covered.

[32m✓ verify complete: pre-push gates pass(B[m

Tips:
  - Agents: prefer dt agent-smoke for the fast loop.
  - Lighter compose: dt hygiene-check && npm run typecheck && dt lint-ci && npm test
```

## commit.log

SHA-256 `2aea23593b27cf858889948b6a7201b6d7ceced7961f923d19f3b78768253aa9`; 1536 bytes. Final 50 lines:

```text
[STARTED] Backing up original state...
[COMPLETED] Backed up original state in git stash (2a8ec014)
[STARTED] Running tasks for staged files...
[STARTED] package.json — 4 files
[STARTED] packages/**/*.{ts,tsx,js,jsx} — 2 files
[STARTED] packages/**/*.{md,mdx,json,yml,yaml,css} — 1 file
[STARTED] apps/**/*.{ts,tsx,js,jsx} — 0 files
[STARTED] apps/**/*.{md,mdx,json,yml,yaml,css} — 0 files
[STARTED] content/!(eval-gold)/**/*.md — 0 files
[STARTED] packages/assets/public/episodes/*.ir.json — 0 files
[SKIPPED] apps/**/*.{ts,tsx,js,jsx} — no files
[SKIPPED] apps/**/*.{md,mdx,json,yml,yaml,css} — no files
[SKIPPED] content/!(eval-gold)/**/*.md — no files
[SKIPPED] packages/assets/public/episodes/*.ir.json — no files
[STARTED] eslint --fix --cache --cache-location node_modules/.cache/eslint
[STARTED] prettier --write
[COMPLETED] prettier --write
[COMPLETED] packages/**/*.{md,mdx,json,yml,yaml,css} — 1 file
[COMPLETED] eslint --fix --cache --cache-location node_modules/.cache/eslint
[STARTED] prettier --write
[COMPLETED] prettier --write
[COMPLETED] packages/**/*.{ts,tsx,js,jsx} — 2 files
[COMPLETED] package.json — 4 files
[COMPLETED] Running tasks for staged files...
[STARTED] Applying modifications from tasks...
[COMPLETED] Applying modifications from tasks...
[STARTED] Cleaning up temporary files...
[COMPLETED] Cleaning up temporary files...
[codex/autonomy-binding-bounds bca50dbd] Require binding thresholds and file configuration holds
 4 files changed, 256 insertions(+), 12 deletions(-)
```

## push.log

SHA-256 `9122a8a41fdd28ad3d5f7d94803ef31754e68f4388fa72a6374c65f574d9c515`; 89497 bytes. Final 50 lines:

```text
 ✓ tests/unit/character-loader.test.ts (10 tests) 10ms
 ✓ tests/unit/cache-key-and-cache.test.ts (20 tests) 7ms
 ✓ tests/unit/postiz-idempotency.test.ts (7 tests) 8ms
 ✓ tests/unit/postiz-scheduler.test.ts (7 tests) 4ms
 ✓ tests/unit/distribution-media.test.ts (1 test) 3ms
 ✓ tests/unit/postiz-manifest.test.ts (16 tests) 2ms
 ✓ tests/unit/distribution-buffer.test.ts (2 tests) 2ms
 ✓ tests/unit/prosody-markup.test.ts (11 tests) 0ms

 Test Files  12 passed (12)
      Tests  100 passed (100)
   Start at  19:09:44
   Duration  2.47s (transform 124ms, setup 0ms, collect 325ms, tests 2.03s, environment 0ms, prepare 26ms)


> @sa/voice@0.0.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/voice

 ✓ src/adapters/tts-rime.resolve.test.ts (4 tests) 2ms
 ✓ src/catalog/rime-catalog.test.ts (3 tests) 7ms

 Test Files  2 passed (2)
      Tests  7 passed (7)
   Start at  19:09:47
   Duration  173ms (transform 37ms, setup 0ms, collect 44ms, tests 9ms, environment 0ms, prepare 54ms)


> @ducktyper/zeo-creator-adapter@0.1.0 test
> vitest run


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/zeo-creator-adapter

 ✓ test/adapter.test.ts (11 tests) 60ms

 Test Files  1 passed (1)
      Tests  11 passed (11)
   Start at  19:09:47
   Duration  299ms (transform 41ms, setup 0ms, collect 75ms, tests 60ms, environment 0ms, prepare 38ms)

remote: 
remote: Create a pull request for 'codex/autonomy-binding-bounds' on GitHub by visiting:        
remote:      https://github.com/rodriveracom/ducktyper/pull/new/codex/autonomy-binding-bounds        
remote: 
To github.com:rodriveracom/ducktyper.git
 * [new branch]        codex/autonomy-binding-bounds -> codex/autonomy-binding-bounds
branch 'codex/autonomy-binding-bounds' set up to track 'origin/codex/autonomy-binding-bounds'.
```

## Complete patch

```diff
diff --git a/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md b/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md
index 678ed2b0..94a0e466 100644
--- a/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md
+++ b/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md
@@ -40,7 +40,7 @@ coverage must span the complete run. Audio evidence is bound to that same movie.
 Every decision binds the canonical policy, full packet and independently supplied
 run identity, plus the evaluator/canonicalizer source digest and Node version.
 Its digest is deterministic for those exact inputs and implementation. It lists failures with values,
-thresholds, frames, primitive IDs and repair actions. Missing evidence leaves
+thresholds, frames, primitive IDs, hold classes and repair actions. Missing evidence leaves
 frames/primitive IDs empty rather than inventing a location. Phase2 must resolve
 that into an attributable finding before any repair is attempted.
 
@@ -68,13 +68,31 @@ and device profile are deliberately unset. No unsupported audio target is guesse
 D7/D8 must eventually be supported by final pixels/audio; generator anchors and
 mouth keyframes may locate regions, but cannot supply the verdict alone.
 
+Each check declares a `binding`: `max` for metrics where larger values are bad,
+`min` where smaller values are bad, or `band` where both extremes are bad. Every
+binding bound must be finite before the check is configured. A domain floor of
+zero cannot configure an overlap maximum; a ratio ceiling of one cannot configure
+a visibility minimum. Optional bounds are still enforced when present, and
+reversed bounds are invalid. Zero is a valid configured limit. Binding metadata
+is part of the contract digest; older evidence must be collected again.
+
+Each finding has a `holdClass`: `threshold` for an admitted measurement outside
+a configured bound, or `configuration` for policy, admission or budget problems.
+Any configuration finding makes the decision action `file-held-finding` and has
+no suggested render repair. Only threshold-only holds with budget remaining use
+`repair-or-file`. Both classes still select a verified fallback for the held
+primary; this evaluator neither spends attempts nor executes that selection.
+
 A repair budget of 2 is a provisional bounded policy choice for review. The pure
 function records attempts spent and remaining budget. It does not execute repairs,
 maintain an attempt ledger, choose fallback content or guarantee scheduling.
 On a held primary, `publicationAction` is `select-verified-fallback`, independently
-of remaining primary repairs. The required ready-fallback reserve is at least 1.
-A missing verified reserve is a launch-readiness defect to fix, not permission
-to publish unverified media or a claim that cadence has been met. Those
+of remaining primary repairs. The original `minimumReadyFallbacks: 1` is an unqualified placeholder, not a
+production reserve target. The executor must size the reserve for the repair
+window before launch.
+An empty verified reserve means a missed publication slot and a top-priority
+finding, never permission to publish unverified media or a claim that cadence
+has been met. Those
 are Phase2 work. Exhaustion selects `file-held-finding`; no action asks a human.
 A held episode never silently authorizes a fallback: that fallback must receive its
 own complete decision and receipt when such a policy is implemented.
@@ -82,8 +100,8 @@ own complete decision and receipt when such a policy is implemented.
 ## Phase0 status and next gate
 
 The [defect inventory](DEFECT_INVENTORY.md) ranks documented incidents with an
-explicitly unknown population denominator. The accepted PR batch is still subject
-to GitHub review/merge policy and exact-head trusted checks. No protected-branch
+explicitly unknown population denominator. The accepted PR batch and AEC foundation merged together as PR179. Further
+changes remain subject to GitHub review/merge policy and exact-head trusted checks. No protected-branch
 bypass is authorized by an advisory verdict.
 
 Phase1 remains open: build independent seeded raster/audio checks in frequency /
@@ -94,3 +112,40 @@ therefore research work, not a pending request for the operator to provide one.
 The initial comic-slide scope is recorded in policy data, but its per-slide
 receipt adapter and static-check applicability remain implementation work; the
 current decision CLI consumes episode observation packets only.
+
+
+## Required follow-ups before qualification
+
+Authority: [steward review of PR179, 2026-09-21](https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5765102142).
+No checker is qualified by the binding-side fix. The following admission gaps
+remain explicit blockers to qualifying a production checker:
+
+1. Add a format-aware applicability table and receipt adapters. Start with comic
+   slides' static D1–D5, D10 and D11 checks, with explicit handling of absent tails,
+   dialogue and transitions. Then carry checks to 9:16 shorts and add D6–D9 motion
+   and audio. Define applicable craft checks too; skipping a group must be a
+   trusted format rule, never a packet's self-declared exemption. The current
+   evaluator still requires all 52 checks and an unconfigured benchmark.
+2. Derive the complete primitive inventory from receipt-bound IR in the trusted
+   collector/evaluator and compare it with packet claims. Packet-declared
+   inventory alone is insufficient; omitted unregistered primitives must fail.
+3. Specify per-check `aggregate` semantics before collecting numbers (worst case,
+   minimum, percentile, or whole-mix statistic with its exact algorithm). Define
+   `frames` as frames where the reported value occurred; clean values may have
+   an empty list. Define whole-mix scope so audio need not invent primitive IDs.
+   Current evidence validation still requires nonempty attribution lists.
+4. Set minimum seeded cases per defect class, with verified corpus membership
+   and results, including 14-pixel bleed, bubble on a face, 8-pixel text, audio
+   dip and a three-frame flash. A registry record claiming one detected case is
+   not qualification. Measure false alarms on at least 20 clean episodes.
+5. Define Q3 depth evidence as IR-declared and raster-confirmed when calibrating
+   it; its current raster-only source label is not sufficient qualification.
+
+Publication/executor obligations for Phase2: bind every decision and fallback to
+its publication slot; once a fallback fills the slot, schedule a repaired primary
+in a later slot. Maintain attempts in an executor-owned ledger rather than trusting
+`--attempts`. Size the verified reserve against the repair window and file a
+highest-priority missed-slot finding when it is empty. Each fallback needs its own
+PUBLISH decision and receipt. Until checkers qualify, autonomous publishing,
+including fallback publication, remains at zero. The no-delay production policy
+is a launch requirement, not a guarantee fulfilled by this foundation.
diff --git a/packages/run-contract/src/autonomous-episode-contract.v0.json b/packages/run-contract/src/autonomous-episode-contract.v0.json
index 6e07955d..caa5c0d4 100644
--- a/packages/run-contract/src/autonomous-episode-contract.v0.json
+++ b/packages/run-contract/src/autonomous-episode-contract.v0.json
@@ -22,6 +22,7 @@
       "title": "Painted containment",
       "source": "final-raster",
       "unit": "pixels",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -35,6 +36,7 @@
       "title": "Painted containment",
       "source": "final-raster",
       "unit": "pixels",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -48,6 +50,7 @@
       "title": "Painted-mask collisions",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -61,6 +64,7 @@
       "title": "Painted-mask collisions",
       "source": "final-raster",
       "unit": "seconds",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -74,6 +78,7 @@
       "title": "Tail routing",
       "source": "final-raster",
       "unit": "pixels",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -87,6 +92,7 @@
       "title": "Tail routing",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -100,6 +106,7 @@
       "title": "Tail routing",
       "source": "final-raster",
       "unit": "pixels",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -113,6 +120,7 @@
       "title": "Text readability",
       "source": "final-raster",
       "unit": "device-pixels",
+      "binding": "min",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -126,6 +134,7 @@
       "title": "Text readability",
       "source": "final-raster",
       "unit": "WCAG2-ratio",
+      "binding": "min",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -139,6 +148,7 @@
       "title": "Text readability",
       "source": "final-raster",
       "unit": "characters/second",
+      "binding": "max",
       "min": 0,
       "max": 17,
       "calibration": "pending",
@@ -152,6 +162,7 @@
       "title": "Text readability",
       "source": "final-raster",
       "unit": "seconds",
+      "binding": "min",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -165,6 +176,7 @@
       "title": "Important content visibility",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "min",
       "min": null,
       "max": 1,
       "calibration": "pending",
@@ -178,6 +190,7 @@
       "title": "Temporal glitches",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -191,6 +204,7 @@
       "title": "Temporal glitches",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -204,6 +218,7 @@
       "title": "Temporal glitches",
       "source": "final-raster",
       "unit": "pixels/second",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -217,6 +232,7 @@
       "title": "Temporal glitches",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -230,6 +246,7 @@
       "title": "Motion floor",
       "source": "final-raster",
       "unit": "pixels/second^3",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -243,6 +260,7 @@
       "title": "Motion floor",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -256,6 +274,7 @@
       "title": "Motion floor",
       "source": "final-raster",
       "unit": "seconds",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -269,6 +288,7 @@
       "title": "Speech alignment",
       "source": "final-raster-and-audio",
       "unit": "milliseconds",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -282,6 +302,7 @@
       "title": "Final audio mix",
       "source": "final-audio",
       "unit": "LUFS",
+      "binding": "band",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -295,6 +316,7 @@
       "title": "Final audio mix",
       "source": "final-audio",
       "unit": "dBTP",
+      "binding": "max",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -308,6 +330,7 @@
       "title": "Final audio mix",
       "source": "final-audio",
       "unit": "dB",
+      "binding": "min",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -321,6 +344,7 @@
       "title": "Final audio mix",
       "source": "final-audio",
       "unit": "seconds",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -334,6 +358,7 @@
       "title": "Final audio mix",
       "source": "final-audio",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -347,6 +372,7 @@
       "title": "Final audio mix",
       "source": "final-raster-and-audio",
       "unit": "milliseconds",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -360,6 +386,7 @@
       "title": "Composition",
       "source": "final-raster",
       "unit": "pixels",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -373,6 +400,7 @@
       "title": "Composition",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -386,6 +414,7 @@
       "title": "Composition",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -399,6 +428,7 @@
       "title": "Delivery label integrity",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -412,6 +442,7 @@
       "title": "Asset integrity",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -425,6 +456,7 @@
       "title": "Asset integrity",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": 0,
       "max": 0,
       "calibration": "pending",
@@ -438,6 +470,7 @@
       "title": "Asset integrity",
       "source": "final-raster",
       "unit": "deltaE",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -451,6 +484,7 @@
       "title": "Alive regions",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -464,6 +498,7 @@
       "title": "Lighting",
       "source": "final-raster",
       "unit": "degrees",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -477,6 +512,7 @@
       "title": "Depth",
       "source": "final-raster",
       "unit": "count",
+      "binding": "min",
       "min": 3,
       "max": null,
       "calibration": "pending",
@@ -490,6 +526,7 @@
       "title": "Depth",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "band",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -503,6 +540,7 @@
       "title": "Depth",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "max",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -516,6 +554,7 @@
       "title": "Depth",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "max",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -529,6 +568,7 @@
       "title": "Colour discipline",
       "source": "final-raster",
       "unit": "count",
+      "binding": "max",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -542,6 +582,7 @@
       "title": "Colour discipline",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "min",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -555,6 +596,7 @@
       "title": "Motion design",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "min",
       "min": null,
       "max": 1,
       "calibration": "pending",
@@ -568,6 +610,7 @@
       "title": "Transitions",
       "source": "final-raster",
       "unit": "seconds",
+      "binding": "band",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -581,6 +624,7 @@
       "title": "Transitions",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "min",
       "min": null,
       "max": 1,
       "calibration": "pending",
@@ -594,6 +638,7 @@
       "title": "Texture and finish",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -607,6 +652,7 @@
       "title": "Texture and finish",
       "source": "final-raster",
       "unit": "ratio",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -620,6 +666,7 @@
       "title": "Sound craft",
       "source": "final-raster-and-audio",
       "unit": "ratio",
+      "binding": "min",
       "min": null,
       "max": 1,
       "calibration": "pending",
@@ -633,6 +680,7 @@
       "title": "Sound craft",
       "source": "final-audio",
       "unit": "ratio",
+      "binding": "min",
       "min": null,
       "max": 1,
       "calibration": "pending",
@@ -646,6 +694,7 @@
       "title": "Hook and pacing",
       "source": "final-raster-and-audio",
       "unit": "seconds",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
@@ -659,6 +708,7 @@
       "title": "Hook and pacing",
       "source": "final-audio",
       "unit": "words/minute",
+      "binding": "band",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -672,6 +722,7 @@
       "title": "Hook and pacing",
       "source": "final-raster-and-audio",
       "unit": "events/second",
+      "binding": "min",
       "min": null,
       "max": null,
       "calibration": "pending",
@@ -685,6 +736,7 @@
       "title": "Hook and pacing",
       "source": "final-raster-and-audio",
       "unit": "seconds",
+      "binding": "max",
       "min": 0,
       "max": null,
       "calibration": "pending",
diff --git a/packages/run-contract/src/autonomous.ts b/packages/run-contract/src/autonomous.ts
index d0d90663..033b47cd 100644
--- a/packages/run-contract/src/autonomous.ts
+++ b/packages/run-contract/src/autonomous.ts
@@ -8,6 +8,7 @@ export interface AutonomousCheck {
   title: string;
   source: "final-raster" | "final-audio" | "final-raster-and-audio";
   unit: string;
+  binding: "min" | "max" | "band";
   min: number | null;
   max: number | null;
   calibration: "pending" | "qualified";
@@ -61,12 +62,14 @@ export interface AutonomousRunBinding {
 export interface AutonomousFinding {
   checkId: string;
   reason: string;
+  holdClass: "configuration" | "threshold";
   frames: number[];
   primitiveIds: string[];
   measured: number | null;
   threshold: { min: number | null; max: number | null } | null;
   repair: string | null;
 }
+const THRESHOLD_FAILED = "threshold-failed";
 const SHA = /^sha256:[a-f0-9]{64}$/;
 const sha = (v: unknown): v is string => typeof v === "string" && SHA.test(v);
 const row = (v: unknown): Record<string, unknown> =>
@@ -113,8 +116,15 @@ function publicationAction(decision: string, policy: AutonomousContract) {
     ? "select-verified-fallback"
     : "withhold";
 }
-function repairAction(decision: string, attempts: number, budget: number) {
+function repairAction(
+  decision: string,
+  attempts: number,
+  budget: number,
+  findings: AutonomousFinding[],
+) {
   if (decision === "PUBLISH") return "eligible";
+  if (findings.some((finding) => finding.holdClass === "configuration"))
+    return "file-held-finding";
   return attempts < budget ? "repair-or-file" : "file-held-finding";
 }
 
@@ -141,6 +151,7 @@ export function decideAutonomousEpisode(
     findings.push({
       checkId: id,
       reason,
+      holdClass: reason === THRESHOLD_FAILED ? "threshold" : "configuration",
       frames: list(sample?.frames).filter(
         (f): f is number => integer(f) && f < expected.frameCount,
       ),
@@ -149,7 +160,7 @@ export function decideAutonomousEpisode(
       ),
       measured: finite(sample?.value) ? sample.value : null,
       threshold: check ? { min: check.min, max: check.max } : null,
-      repair: check?.repair ?? null,
+      repair: reason === THRESHOLD_FAILED ? (check?.repair ?? null) : null,
     });
   };
   if (!integer(attemptsUsed) || !integer(policy.repairBudget))
@@ -213,7 +224,7 @@ export function decideAutonomousEpisode(
     publicationAction: publicationAction(decision, policy),
     repairBudget: policy.repairBudget,
     repairsRemaining: Math.max(0, policy.repairBudget - attemptsUsed),
-    action: repairAction(decision, attemptsUsed, policy.repairBudget),
+    action: repairAction(decision, attemptsUsed, policy.repairBudget, findings),
     findings,
   };
   return { ...body, decisionDigest: contentHash(body) };
@@ -265,6 +276,19 @@ function checkConfiguration(
   )
     add("receipt", "invalid-run-binding");
 }
+/** The domain floor/ceiling alone cannot configure a defect threshold. */
+function bindingConfigured(check: AutonomousCheck): boolean {
+  switch (check.binding) {
+    case "min":
+      return finite(check.min);
+    case "max":
+      return finite(check.max);
+    case "band":
+      return finite(check.min) && finite(check.max);
+    default:
+      return false;
+  }
+}
 function checkMeasurement(
   check: AutonomousCheck,
   policy: AutonomousContract,
@@ -296,7 +320,7 @@ function checkMeasurement(
     q.falsePositives / q.cleanEpisodes <= q.maxFalseAlarmRate;
   if (!qualified) add(check.id, "checker-unqualified", check, sample);
   if (
-    (check.min === null && check.max === null) ||
+    !bindingConfigured(check) ||
     (check.min !== null && !finite(check.min)) ||
     (check.max !== null && !finite(check.max)) ||
     (check.min !== null && check.max !== null && check.min > check.max)
@@ -329,5 +353,5 @@ function checkMeasurement(
     (check.min !== null && sample.value < check.min) ||
     (check.max !== null && sample.value > check.max)
   )
-    add(check.id, "threshold-failed", check, sample);
+    add(check.id, THRESHOLD_FAILED, check, sample);
 }
diff --git a/packages/run-contract/test/autonomous.test.ts b/packages/run-contract/test/autonomous.test.ts
index 072c5c61..0fe4d931 100644
--- a/packages/run-contract/test/autonomous.test.ts
+++ b/packages/run-contract/test/autonomous.test.ts
@@ -6,6 +6,8 @@ import {
   type AutonomousRunBinding,
 } from "../src/autonomous.js";
 import { contentHash } from "../src/canonical.js";
+const FILE_HELD_FINDING = "file-held-finding";
+const INVALID_THRESHOLD = "threshold-unconfigured-or-invalid";
 const PRIMITIVE = "test-primitive";
 const hash = `sha256:${"a".repeat(64)}`;
 const binding: AutonomousRunBinding = {
@@ -172,10 +174,11 @@ describe("Autonomous Episode Contract v0", () => {
     const d = verdict(f, 2);
     expect(d.decision).toBe("HOLD");
     expect(d.repairsRemaining).toBe(0);
-    expect(d.action).toBe("file-held-finding");
+    expect(d.action).toBe(FILE_HELD_FINDING);
     expect(d.findings).toContainEqual({
       checkId: f.policy.checks[0].id,
       reason: "threshold-failed",
+      holdClass: "threshold",
       measured: 14,
       threshold: { min: 0, max: 1 },
       frames: [4],
@@ -201,3 +204,113 @@ describe("Autonomous Episode Contract v0", () => {
     expect(() => verdict(h)).toThrow(/D1/);
   });
 });
+
+describe("binding-side admission and repair eligibility", () => {
+  it.each([
+    ["D2.overlapRatio", "max", 0.4],
+    ["D5.visibleFraction", "min", 0],
+    ["D9.loudness", "band", 0.5],
+  ] as const)("requires the meaningful bound for %s", (id, required, value) => {
+    const f = fixture();
+    const c = f.policy.checks.find((c) => c.id === id)!;
+    expect(c.binding).toBe(required);
+    if (required === "min") c.min = null;
+    else c.max = null;
+    f.packet.autonomy.checks.find((c) => c.id === id)!.value = value;
+    f.packet.autonomy.contractDigest = contentHash(f.policy);
+    expect(verdict(f).findings).toContainEqual(
+      expect.objectContaining({
+        checkId: id,
+        reason: INVALID_THRESHOLD,
+      }),
+    );
+  });
+  it.each(autonomousEpisodeContract.checks.map((check) => check.id))(
+    "%s cannot qualify without every binding bound",
+    (id) => {
+      const check = autonomousEpisodeContract.checks.find((c) => c.id === id)!;
+      const bounds =
+        check.binding === "band" ? (["min", "max"] as const) : [check.binding];
+      for (const bound of bounds) {
+        const f = fixture();
+        f.policy.checks.find((c) => c.id === id)![bound] = null;
+        f.packet.autonomy.contractDigest = contentHash(f.policy);
+        const result = verdict(f);
+        expect(result.decision).toBe("HOLD");
+        expect(result.action).toBe(FILE_HELD_FINDING);
+        expect(result.findings).toEqual([
+          expect.objectContaining({
+            checkId: id,
+            reason: INVALID_THRESHOLD,
+            holdClass: "configuration",
+            repair: null,
+          }),
+        ]);
+      }
+    },
+  );
+  it.each(["min", "max"] as const)(
+    "allows an absent nonbinding %s bound",
+    (bound) => {
+      const f = fixture();
+      const c = f.policy.checks.find(
+        (c) => c.binding === (bound === "min" ? "max" : "min"),
+      )!;
+      c[bound] = null;
+      f.packet.autonomy.contractDigest = contentHash(f.policy);
+      expect(verdict(f).decision).toBe("PUBLISH");
+    },
+  );
+  it.each([undefined, "unknown"])(
+    "holds missing or invalid binding %s",
+    (binding) => {
+      const f = fixture();
+      Object.assign(
+        f.policy.checks[0],
+        binding === undefined ? {} : { binding },
+      );
+      if (binding === undefined)
+        Reflect.deleteProperty(f.policy.checks[0], "binding");
+      f.packet.autonomy.contractDigest = contentHash(f.policy);
+      expect(verdict(f).findings).toContainEqual(
+        expect.objectContaining({
+          reason: INVALID_THRESHOLD,
+        }),
+      );
+    },
+  );
+  it("keeps a zero maximum configured and detects one painted pixel", () => {
+    const f = fixture();
+    f.policy.checks[0].max = 0;
+    f.packet.autonomy.checks[0].value = 0;
+    f.packet.autonomy.contractDigest = contentHash(f.policy);
+    expect(verdict(f).decision).toBe("PUBLISH");
+    f.packet.autonomy.checks[0].value = 1;
+    expect(verdict(f).action).toBe("repair-or-file");
+    expect(verdict(f).findings[0].holdClass).toBe("threshold");
+  });
+  it("files configuration holds even when a threshold fails and repairs remain", () => {
+    const f = fixture();
+    f.policy.holdPolicy = "verified-fallback";
+    f.policy.checks[1].calibration = "pending";
+    f.packet.autonomy.checks[0].value = 14;
+    f.packet.autonomy.contractDigest = contentHash(f.policy);
+    const result = verdict(f);
+    expect(result.findings.map((finding) => finding.holdClass)).toContain(
+      "threshold",
+    );
+    expect(result.findings.map((finding) => finding.holdClass)).toContain(
+      "configuration",
+    );
+    expect(result.repairsRemaining).toBe(2);
+    expect(result.action).toBe(FILE_HELD_FINDING);
+    expect(result.publicationAction).toBe("select-verified-fallback");
+  });
+  it("files an unqualified default policy without attempting repairs", () => {
+    const result = decideAutonomousEpisode({}, binding);
+    expect(result.action).toBe(FILE_HELD_FINDING);
+    expect(
+      result.findings.every((finding) => finding.holdClass === "configuration"),
+    ).toBe(true);
+  });
+});

```

## Steward verdict being addressed

**Verdict: accept #179 at `6b306b2f` for merge, as advisory.** The runtime work from the seven superseded PRs is carried over unchanged, and the AEC v0 foundation is sound for what it claims to be. The shipped policy can only ever return HOLD, and missing or malformed evidence can never become a PUBLISH. I reviewed the patch as written; I did not re-run anything.

There are two things this verdict doesn't cover:
- **I did not re-check the byte-for-byte preservation claims** from the source audit. I also did not check the unions.
- **PR179 is still blocked on a required GitHub approval.** Both checks passed on this head, but it shows `REVIEW_REQUIRED`. Branch protection needs someone to approve. That means you, once, or a reviewer bot you set up to approve on the steward's verdict. This is the last manual gate, and it needs a decision of its own.

## The AEC contract has one real flaw

**22 of the 52 checks would pass no matter what they measured.** The evaluator only treats a threshold as unconfigured when *both* `min` and `max` are null. Many checks set only a meaningless bound: `min: 0` on a value that can never be negative, or `max: 1` on a ratio that can never exceed 1. The bound that actually matters is null in all of them:

- **Only `min: 0` set:** D2 `overlapRatio` and `overlapDuration`, D3 `mouthDistance`, D6 `velocity` and `unauthoredFlicker`, D7 `jerk` and `deadInterval`, D8 `phonemeOffset`, D9 `silentInterval` and `sfxOffset`, D11 `paletteDistance`, Q1, Q2, Q7 (both), and Q9 `firstEvent` and `lowNoveltyInterval`.
- **Only `max: 1` set:** D5 `visibleFraction` (a hard gate), Q5, Q6 `motivatedTransitionShare`, and Q8 (both).

Today this is harmless, because every check's calibration is still pending. But suppose a future policy update marks D2 as qualified without setting its `max`. The evaluator would then accept a bubble covering 40% of a face, and nothing would flag it. The seeded test set won't catch it either, because `detectedCases` is a trusted record the evaluator never recomputes.

**Required fix:** give every check a `binding` field (`max`, `min` or `band`). The evaluator then requires that the bound in the "bad" direction is set before the check counts as configured. Add a test where a check marked qualified has no meaningful bound set, and assert that it holds. This must be in place before any check is qualified. It's small enough that I'd do it in the next PR.

## Evidence admission

The binding works: the run, receipt, output, contract, checker digest and full-run coverage are all tied together, and a supplied `pass` flag is never trusted. Four gaps must be closed before any check is qualified:

1. **The episode declares its own list of primitives.** `evidence.primitives` comes from the packet being judged. An unregistered primitive can just be left off the list, and nothing notices. The list has to come from the IR that is tied to the receipt, built by the evaluator or a trusted collector, and then compared against what the packet claims.
2. **A passing check is forced to name a frame that doesn't exist.** A measurement is rejected when its `frames` list is empty. But a clean D1 result (zero pixels outside the frame) has no violating frame. As written, the collector would have to make one up. Define `frames` as "the frames where the reported value occurred", and allow an empty list when the value is within bounds. The same applies to requiring a non-empty `primitiveIds` for measurements over the whole mix, such as loudness.
3. **Each check reports one number, but the rule for producing it is undefined.** The contract doesn't say whether the per-frame values are combined by worst case, minimum, or percentile. Add an `aggregate` field per check, or two collectors will produce different numbers for the same movie.
4. **One seeded defect is enough to qualify.** `seededCases > 0` accepts a single case. Set a minimum per defect class in the policy, and cover the directive's named seeds: 14 px bleed, bubble on a face, 8 px text, audio dip, 3-frame flash.

Minor: `Q3.depthPlanes` can't really be measured from the final frames alone. It needs a source type of "declared in the IR, confirmed on the raster". This can be fixed when Q3 is calibrated.

## HOLD and verified-fallback policy

The core is correct. A held primary always selects a verified fallback, whatever repairs it has left. A fallback is never approved automatically; it needs its own decision and receipt. No action ever asks a human. I'm adding these rulings:

- **Hold reasons need two classes.** A failed threshold can be repaired by re-rendering. An unqualified checker, a missing profile or an admission gap can't be. Today all of them produce `repair-or-file`, which spends repair attempts on problems a re-render can't fix. Configuration holds should go straight to `file-held-finding`.
- **Holds need slot semantics.** A decision needs a publication slot. The fallback fills *this* slot, and a repaired primary moves to a later one. Without that, a repair that succeeds after the fallback has already gone out has nowhere to go.
- **An empty fallback reserve never means publishing something unverified.** It means a missed slot, filed as a top-priority finding. Size the reserve target to cover the repair window, not a fixed 1.
- **The attempt counter comes from the caller**, via `--attempts`, so anything that calls it can reset it. The repair executor must keep its own attempt ledger. That belongs in Phase 2, as your doc already says.

## What this means for publishing (please read)

Under this policy, no episode can be published until checkers are qualified, and that includes fallbacks. A fallback also needs a PUBLISH decision, and v0 can't produce one. So your "a held episode must never delay publication" decision and the Phase 1 timeline conflict. **Autonomous publishing stays at zero until checkers qualify.**

The fastest way out is a format-aware applicability table. Today the evaluator requires all 52 checks for every format, so a comic slide with no audio can never pass D9. Once each format lists which checks apply to it, **comic slides only need the static checks**: containment (D1), collisions (D2), tails (D3), readability (D4), visibility (D5), composition (D10) and asset integrity (D11). That makes comic slides the shortest path to the first qualified PUBLISH, and they would also give you the verified fallback bank you need.

**My recommended Phase 1 order:** the applicability table and binding-side fixes first. Then independent raster checkers for D1–D5, D10 and D11 on comic slides. Then the same checks carried over to 9:16 shorts, where D6–D9 add motion and audio.

Earlier follow-ups still open, none blocking:
- The rejection path still detects JSON mode by scanning the raw argv for `--json`.
- The `-vsync` ffmpeg flag is still deprecated.
- The unused pipe mode in `spawnExit` is still latent.
- The PR172 sentence has been confirmed against the actual code, which closes my earlier condition.
