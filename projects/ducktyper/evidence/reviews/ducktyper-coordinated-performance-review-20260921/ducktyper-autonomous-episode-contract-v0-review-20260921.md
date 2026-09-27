# Autonomous Episode Contract v0 — Phase0 review

Review `370c0586b4275e365035547b42454ec272081558` in https://github.com/rodriveracom/ducktyper/pull/178, based on `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`.
Generated 2026-09-21T16:40:46.950355+00:00.

## Exactly what needs elder review

Review the candidate AEC policy, evidence admission rules and HOLD/fallback semantics. This is a check/threshold policy change under directive§8.9, not another request to review the already accepted CLI test. The complete13-file patch follows; it includes the machine-readable52-metric contract, source, tests, documentation and defect inventory.

The operator clarified: production starts with9:16 shorts AND comic slides;16:9 long-form comes later; a held primary must use a verified fallback rather than delay publication; no benchmark episode exists. The policy records these decisions. Comic slides retain the existing linkedin-carousel default until their adapter is implemented. The command presently accepts episode receipts only.

The shipped policy is deliberately unqualified: no registered proven primitive, no qualified detector, no calibrated benchmark or safe-zone mask. It cannot return PUBLISH. The evaluator's future positive path is tested only with synthetic trusted policies. Digests bind evidence; this does not authenticate arbitrary claimed checker execution, run a seeded corpus, or constitute a publisher.

A held primary produces `publicationAction: select-verified-fallback`, independently of the primary's remaining repair budget. It does not select a real fallback or guarantee cadence. A reserve of at least1 qualified fallback is a launch requirement, still unimplemented. No unverified fallback is silently promoted.

## Work completed and evidence

- AEC v0:52 metrics across all11 hard-defect classes and9 craft groups. Existing trace-only performance passes cannot satisfy final-raster/final-audio admission. Candidate structural zeros,17cps and3 depth planes are NOT calibrated claims; remaining bounds remain null. Repair budget2 is provisional and included for review.
- `episode-autonomy-contract` exposes the exact committed policy/digest. `episode-autonomy-decide` reuses the existing completed-receipt byte verifier and existing observation packet. It never renders or publishes; it writes a new immutable decision file if requested and refuses overwrite.
- Decisions bind the expected run/output/receipt, canonical observation packet and contract, evaluator/canonicalizer source digest and Node version. Invalid/missing/duplicate/partial/unqualified evidence cannot produce eligibility. Malformed input is a nonzero command error, not a publishing pass; Phase2 must file orchestration failures as held findings.
-18 policy tests and1 actual-handler byte-binding/persistence test pass. Full dt verify and ordinary pre-push pass. Synthetic qualification tests are NOT100% defect recall on real pixels.
- Two retained real movies (9:16 episode001 and square991) were evaluated using their exact existing packet and receipt. Both returned complete JSON, exit1, HOLD and select-verified-fallback; a second evaluation returned the identical decision. The123 findings per packet are missing admission/qualification requirements, NOT123 detected visual defects.
- The committed defect inventory deduplicates source-supported incidents and separates render refusals, visual observations, authored seeds and infrastructure failures. Counts are documentary lower bounds with an unknown denominator; they are not publication rates.

Initial verification failures are retained locally: capabilities census needed regeneration after adding2commands, then a new-function lint complexity warning required helper extraction. These were corrected before the final full gate. No gate was suppressed.

## Accepted batch and remaining boundaries

The latest steward accepts PR1773bfc7079 and carries R2 acceptance forward. PR169/171/172/173/175/176 had green provider+trusted checks at this turn's inspection. PR177's provider pipeline67 passed; trusted qualification was blocked by source capacity. Normal merge of169 at its exact accepted head was attempted and GitHub rejected it because branch review policy prohibits the merge. No admin bypass, self-approval, trust change or pipeline restart was used. Other accepted heads were preserved.

Phase0's merge-batch step is therefore incomplete. Phase1's seeded-raster corpus/100% D1–D6 recall/20-clean false-alarm gate, Phase2's solvers/repair executor/fallback reserve/publishing and later craft calibration/analytics remain open. This filing does not declare autonomous production ready. The directive's governance revision to the corpus CLAUDE doctrine is Master-owned; this work-repo root CLAUDE.md contains no§6/§8 doctrine to replace.

PR172 wording cross-check: de01b92d passes composition ratio to EpisodeBrandFrame; InstrumentFrame prints `aspectRatio.replace("x", "×")`. The queued merge-time sentence follows that actual code. That patch remains unapplied until the accepted batch is integrated.

## Complete current-head patch

````diff
diff --git a/CAPABILITIES.md b/CAPABILITIES.md
index d309cf17..78738860 100644
--- a/CAPABILITIES.md
+++ b/CAPABILITIES.md
@@ -1,11 +1,11 @@
 # CAPABILITIES
 
 > GENERATED — do not edit. Regenerate with `dt capabilities` (or `make capabilities`). Check with `dt capabilities-check`.
-> Derived at: 2026-09-19T23:38:01.568Z
+> Derived at: 2026-09-21T16:30:04.749Z
 > Navigation, not evidence. Prefer `dt commands --json` for the live agent catalog.
 
 ## Summary
-- 114 dt commands
+- 116 dt commands
 - 225 make targets
 - 9 hud formats
 - 2 source cards
@@ -45,6 +45,8 @@
 | dt:dev | Start Ducktyper Studio web authoring app | dev |  |
 | dt:df-art-intake | Intake a ProfRod directional sprite | df-art-intake |  |
 | dt:doctor | Check toolchain, vault, and workspace prerequisites | doctor | ops |
+| dt:episode-autonomy-contract | Read the versioned autonomous episode policy and qualification gaps | episode-autonomy-contract |  |
+| dt:episode-autonomy-decide | Evaluate an exact observation and receipt; write a publish/hold policy receipt without publishing | episode-autonomy-decide |  |
 | dt:episode-compile | Compile episode markdown → IR (estimated timings) | episode-compile | ops |
 | dt:episode-inspect | Dump compiled IR for an episode (paste-ready) | episode-inspect |  |
 | dt:episode-lint | Warn-only pacing lint for compiled episode IR | episode-lint |  |
diff --git a/capabilities.generated.json b/capabilities.generated.json
index 7bd722f4..df4bfeef 100644
--- a/capabilities.generated.json
+++ b/capabilities.generated.json
@@ -1,10 +1,10 @@
 {
   "meta": {
-    "generatedAt": "2026-09-19T23:38:01.568Z",
+    "generatedAt": "2026-09-21T16:30:04.749Z",
     "repoRoot": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes",
     "countsByKind": {
       "composition": 38,
-      "dt-command": 114,
+      "dt-command": 116,
       "hud-format": 9,
       "image-format": 12,
       "make-target": 225,
@@ -590,6 +590,24 @@
       "studioSurface": "ops",
       "notes": "group=meta"
     },
+    {
+      "id": "dt:episode-autonomy-contract",
+      "kind": "dt-command",
+      "label": "Read the versioned autonomous episode policy and qualification gaps",
+      "path": "packages/cli",
+      "makeTarget": "episode-autonomy-contract",
+      "studioSurface": null,
+      "notes": "group=episode"
+    },
+    {
+      "id": "dt:episode-autonomy-decide",
+      "kind": "dt-command",
+      "label": "Evaluate an exact observation and receipt; write a publish/hold policy receipt without publishing",
+      "path": "packages/cli",
+      "makeTarget": "episode-autonomy-decide",
+      "studioSurface": null,
+      "notes": "group=episode"
+    },
     {
       "id": "dt:episode-compile",
       "kind": "dt-command",
diff --git a/docs/CLI.md b/docs/CLI.md
index 9f0af350..7caab0d7 100644
--- a/docs/CLI.md
+++ b/docs/CLI.md
@@ -164,3 +164,11 @@ successful render; `--baseline=<render>` remains the visual-reference route.
 `rigging-lab-status` preserve exploratory inputs, failures, review packets and
 lineage under `$SA_MEDIA_ROOT/store/rigging-lab`. Grandfathered attempts must be forked;
 no disposition changes production acceptance. See [the lab contract](rigging/lab-v1.md).
+
+## Autonomous episode policy
+
+`dt episode-autonomy-contract --json` reads AEC v0. `dt episode-autonomy-decide
+--packet=<packet.json> --receipt=<receipt.json> --output=<new-decision.json>
+--json` verifies the existing run and records a deterministic policy decision.
+HOLD exits1; the command never publishes. All v0 checker qualifications are
+pending. See [Autonomous Episode Contract](autonomy/AUTONOMOUS_EPISODE_CONTRACT.md).
diff --git a/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md b/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md
new file mode 100644
index 00000000..678ed2b0
--- /dev/null
+++ b/docs/autonomy/AUTONOMOUS_EPISODE_CONTRACT.md
@@ -0,0 +1,96 @@
+# Autonomous Episode Contract v0
+
+Authority: [operator-directed steward directive, issue721](https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5763745878).
+This implements the Phase0 contract and decision foundation. It does not implement
+the final-raster detectors, solvers, repair executor or publisher.
+
+`packages/run-contract/src/autonomous-episode-contract.v0.json` is the versioned,
+machine-readable policy. It covers D1–D11 and all nine craft groups. All checker
+qualifications start pending. The approved primitive registry is empty. The operator selected 9:16 shorts and comic slides first, with 16:9 long-form later,
+and a mandatory verified fallback instead of delaying publication. The 9:16
+profile is 1080×1920; comic slides retain the existing `linkedin-carousel` default.
+The safe-zone mask and craft benchmark remain unconfigured.
+Consequently **the shipped policy cannot return PUBLISH**. Existing successful
+renders and trace-based performance passes produce HOLD.
+
+```sh
+dt episode-autonomy-contract --json
+dt episode-observe --episode=<slug> --receipt=<exact-run>/receipt.json --json
+dt episode-autonomy-decide --packet=<observation-directory>/packet.json \
+  --receipt=<exact-run>/receipt.json --attempts=0 \
+  --output=<new-path>/decision.json --json
+```
+
+The decision command consumes the existing observation packet, not a second
+render pipeline. It reuses `readRenderReceipt` to verify the completed run and
+output bytes. `--packet` is the packet file, not the CLI's `{ok,data,...}` wrapper.
+HOLD exits 1; malformed files/bindings are errors and never become eligibility.
+`--output` creates a new file exclusively and refuses overwriting an earlier
+receipt. The command does not call a platform API or promote/publish anything.
+
+The optional future `packet.autonomy` extension has schema
+`ducktyper-autonomy-evidence/0`, exact `contractDigest`, `receiptDigest`, and
+`outputDigest`, a complete primitive inventory and a `checks` array. Each check
+contains `id`, `checkerDigest`, `evidenceDigest`, numeric `value`, `unit`,
+`source`, full-run `coverage: {firstFrame,lastFrame}`, implicated `frames`, and
+`primitiveIds`. The policy evaluates numbers against its own thresholds; it does
+not trust a supplied `pass` flag. Frames identify the measurement/violation, while
+coverage must span the complete run. Audio evidence is bound to that same movie.
+
+Every decision binds the canonical policy, full packet and independently supplied
+run identity, plus the evaluator/canonicalizer source digest and Node version.
+Its digest is deterministic for those exact inputs and implementation. It lists failures with values,
+thresholds, frames, primitive IDs and repair actions. Missing evidence leaves
+frames/primitive IDs empty rather than inventing a location. Phase2 must resolve
+that into an attributable finding before any repair is attempted.
+
+## Qualification and calibration
+
+A checker becomes eligible only through a reviewed policy update identifying its
+implementation digest, seeded corpus digest and independence-evidence digest.
+The policy requires nonempty seeds with 100% recall and at least 20 clean episodes,
+with false-positive counts and an explicit allowed false-alarm rate. These are
+trusted registry records, not fields an episode may use to qualify its own check.
+Digests establish binding, not authenticity: this Phase0 evaluator does not run
+a checker or verify a corpus archive. The future evidence collector must execute
+the allowlisted checker and verify those archives before producing evidence.
+
+The evaluator accepts a policy parameter for versioned policy loading and tests;
+the CLI always uses the committed v0 policy and has no qualification override.
+Synthetic unit-test policies exercise the future positive path; they are not
+production qualifications or seeded-defect recall demonstrations.
+
+Zero-tolerance structural limits, 17 characters/second and three depth planes are
+**candidate policy values**, not calibrated production thresholds. Other numeric
+bounds stay null. All calibrations remain pending, including those explicit
+candidate values. WCAG2 is the chosen contrast vocabulary; its numeric threshold
+and device profile are deliberately unset. No unsupported audio target is guessed.
+D7/D8 must eventually be supported by final pixels/audio; generator anchors and
+mouth keyframes may locate regions, but cannot supply the verdict alone.
+
+A repair budget of 2 is a provisional bounded policy choice for review. The pure
+function records attempts spent and remaining budget. It does not execute repairs,
+maintain an attempt ledger, choose fallback content or guarantee scheduling.
+On a held primary, `publicationAction` is `select-verified-fallback`, independently
+of remaining primary repairs. The required ready-fallback reserve is at least 1.
+A missing verified reserve is a launch-readiness defect to fix, not permission
+to publish unverified media or a claim that cadence has been met. Those
+are Phase2 work. Exhaustion selects `file-held-finding`; no action asks a human.
+A held episode never silently authorizes a fallback: that fallback must receive its
+own complete decision and receipt when such a policy is implemented.
+
+## Phase0 status and next gate
+
+The [defect inventory](DEFECT_INVENTORY.md) ranks documented incidents with an
+explicitly unknown population denominator. The accepted PR batch is still subject
+to GitHub review/merge policy and exact-head trusted checks. No protected-branch
+bypass is authorized by an advisory verdict.
+
+Phase1 remains open: build independent seeded raster/audio checks in frequency /
+pipeline-impact order, with 100% D1–D6 corpus recall and false-alarm measurement on
+at least 20 clean episodes. Trace consistency and deterministic policy tests do not
+count toward that gate. The operator has no benchmark episode. Establishing a calibrated benchmark is
+therefore research work, not a pending request for the operator to provide one.
+The initial comic-slide scope is recorded in policy data, but its per-slide
+receipt adapter and static-check applicability remain implementation work; the
+current decision CLI consumes episode observation packets only.
diff --git a/docs/autonomy/DEFECT_INVENTORY.md b/docs/autonomy/DEFECT_INVENTORY.md
new file mode 100644
index 00000000..a2185178
--- /dev/null
+++ b/docs/autonomy/DEFECT_INVENTORY.md
@@ -0,0 +1,34 @@
+# Defect inventory v0 — 2026-09-21
+
+This is a deduplicated inventory of the incidents supported by the cited sources,
+not an estimate of the frequency of defects across production. The number of
+rendered/published episodes is unknown. Counts below are documentary lower bounds;
+`unknown` does not mean zero. Multiple mentions of the same incident count once.
+Machine-readable source: [defect-inventory.v0.json](defect-inventory.v0.json).
+
+| Priority | Class           | Documented render refusals | Documented visual incidents | Evidence / interpretation                                           |
+| -------- | --------------- | -------------------------: | --------------------------: | ------------------------------------------------------------------- |
+| 1        | D1 containment  |                          1 |            0 in this sample | 001 hook frame18; render refusal, not a final-frame pixel verdict   |
+| 2        | D2 collision    |                          0 |                           1 | EP01 Quackster inside matrix; historical report lacks exact receipt |
+| 2        | D3 tail routing |                          0 |                           1 | 001 decoded frame867, whisper tail crosses hat                      |
+| 3        | D11 integrity   |                          0 |                           1 | Square movie with 9×16 furniture; PR172 accepted repair             |
+| 4        | D4 readability  |                    unknown |                     unknown | Directive priority; source sample has no measured defect rate       |
+| 4        | D6 glitches     |                    unknown |                     unknown | Observer candidates remain UNKNOWN                                  |
+| 5        | D5, D7–D10      |                    unknown |                     unknown | No independently established population counts                      |
+
+The D2/D3/D11 counts tie; order uses pipeline impact and the directive's explicit
+priority, not invented frequency. D1 comes first because it already blocks
+render completion and the operator reports recurring bleed. The D1 column does
+not claim an observed final-frame bleed: that still needs padded raster evidence.
+
+The frozen-rider and accumulated-slip studies are authored counterexamples and
+are kept separately from natural incidents. Captured-anchor measurements do not
+qualify a final-raster motion detector. The CLI E2BIG failure is infrastructure,
+not a visual/audio episode defect. Unused vertical space is recorded as a craft
+concern, not relabelled as a verified D10 violation.
+
+Phase1 must turn these entries into exact-receipt corpus cases, add the directive's
+14px bleed, face collision, 8px text, audio dip and three-frame flash seeds, and
+measure false alarms on at least 20 clean episodes. No current entry is a claim
+that this exit gate has passed. No publication analytics were available in this
+inventory, so audience incidence remains unknown.
diff --git a/docs/autonomy/defect-inventory.v0.json b/docs/autonomy/defect-inventory.v0.json
new file mode 100644
index 00000000..fe4bcf2d
--- /dev/null
+++ b/docs/autonomy/defect-inventory.v0.json
@@ -0,0 +1,147 @@
+{
+  "schemaVersion": "ducktyper-defect-inventory/0",
+  "scope": "Deduplicated incidents in the cited repository documents and issue721 review; not a census of rendered or published episodes",
+  "denominator": null,
+  "publishedEpisodeCount": null,
+  "incidents": [
+    {
+      "id": "001-hook-containment-frame18",
+      "classes": ["D1"],
+      "stage": "render-refusal",
+      "episode": "001-memory-architecture",
+      "frame": 18,
+      "evidence": "docs/EPISODE_OBSERVATION.md#failed-runs",
+      "basis": "Recorded renderer refusal; no final raster at failing frame",
+      "status": "Opening repaired; other aspect-ratio refusals remain; not a seeded raster check"
+    },
+    {
+      "id": "ep01-quackster-matrix",
+      "classes": ["D2"],
+      "stage": "reported-visual-defect",
+      "episode": "EP01 (as named by source)",
+      "frame": null,
+      "evidence": "docs/TEMPLATE-question-lane-episode.md",
+      "basis": "Documented Quackster-inside-matrix collision; historical source lacks an exact receipt",
+      "status": "Authoring restriction documented; automated painted-mask proof missing"
+    },
+    {
+      "id": "001-whisper-hat-frame867",
+      "classes": ["D3"],
+      "stage": "decoded-render-observation",
+      "episode": "001-memory-architecture",
+      "frame": 867,
+      "evidence": "docs/EPISODE_OBSERVATION.md#failed-runs",
+      "basis": "Decoded still inspection of completed 1117-frame run 20260920154429",
+      "status": "Tail crossing hat reported; independent raster detector unqualified"
+    },
+    {
+      "id": "991-square-frame-label",
+      "classes": ["D11"],
+      "stage": "reported-visual-defect",
+      "episode": "991-fixture-moving-support",
+      "frame": null,
+      "evidence": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5760785449",
+      "basis": "Review records square output carrying 9x16 frame furniture; PR172 changes the label source",
+      "status": "Accepted PR172 not merged; label integrity is an additional inventory subtype beyond missing assets/font/palette"
+    },
+    {
+      "id": "991-frozen-rider",
+      "classes": ["D7"],
+      "stage": "authored-seed",
+      "episode": "991-fixture-moving-support",
+      "frame": null,
+      "evidence": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5760785449",
+      "basis": "Injected moving-support defect measured using captured anchors",
+      "status": "Useful seed candidate, not final-raster recall proof; excluded from natural incidence counts"
+    },
+    {
+      "id": "cli-94578-linux-e2big",
+      "classes": [],
+      "stage": "infrastructure",
+      "episode": null,
+      "frame": null,
+      "evidence": "https://github.com/rodriveracom/org-zeroemployeeorg/issues/721#issuecomment-5763533001",
+      "basis": "Linux test-launch failure, fixed in 3bfc7079",
+      "status": "Not an episode defect; excluded from visual/audio frequency counts"
+    }
+  ],
+  "ranking": [
+    {
+      "class": "D1",
+      "documentedRenderRefusals": 1,
+      "documentedVisualIncidents": 0,
+      "priority": 1,
+      "reason": "Blocks completion; operator names bleed as recurring, but no numeric frequency supplied"
+    },
+    {
+      "class": "D2",
+      "documentedRenderRefusals": 0,
+      "documentedVisualIncidents": 1,
+      "priority": 2,
+      "reason": "Reported collision plus operator's stated high priority"
+    },
+    {
+      "class": "D3",
+      "documentedRenderRefusals": 0,
+      "documentedVisualIncidents": 1,
+      "priority": 2,
+      "reason": "Receipt-associated decoded-frame defect; shares painted masks with D2"
+    },
+    {
+      "class": "D11",
+      "documentedRenderRefusals": 0,
+      "documentedVisualIncidents": 1,
+      "priority": 3,
+      "reason": "Known label defect has accepted repair; other integrity subtypes remain unqualified"
+    },
+    {
+      "class": "D4",
+      "documentedRenderRefusals": null,
+      "documentedVisualIncidents": null,
+      "priority": 4,
+      "reason": "No deduplicated observation in this source sample; directive prioritizes readability"
+    },
+    {
+      "class": "D6",
+      "documentedRenderRefusals": null,
+      "documentedVisualIncidents": null,
+      "priority": 4,
+      "reason": "Temporal candidates exist, but are not defect verdicts; directive prioritizes glitches"
+    },
+    {
+      "class": "D5",
+      "documentedRenderRefusals": null,
+      "documentedVisualIncidents": null,
+      "priority": 5,
+      "reason": "No independent incidence count in this source sample"
+    },
+    {
+      "class": "D7",
+      "documentedRenderRefusals": null,
+      "documentedVisualIncidents": null,
+      "priority": 5,
+      "reason": "Seeded anchor failures do not establish natural incidence or painted motion quality"
+    },
+    {
+      "class": "D8",
+      "documentedRenderRefusals": null,
+      "documentedVisualIncidents": null,
+      "priority": 5,
+      "reason": "No independent incidence count in this source sample"
+    },
+    {
+      "class": "D9",
+      "documentedRenderRefusals": null,
+      "documentedVisualIncidents": null,
+      "priority": 5,
+      "reason": "Measured audio levels exist; intelligibility and target qualification remain unknown"
+    },
+    {
+      "class": "D10",
+      "documentedRenderRefusals": null,
+      "documentedVisualIncidents": null,
+      "priority": 5,
+      "reason": "Unused-space observation is a craft concern, not a proven safe-zone/tangent violation"
+    }
+  ]
+}
diff --git a/packages/cli/src/commands/autonomy.ts b/packages/cli/src/commands/autonomy.ts
new file mode 100644
index 00000000..c9e8fd16
--- /dev/null
+++ b/packages/cli/src/commands/autonomy.ts
@@ -0,0 +1,105 @@
+import { readFileSync, writeFileSync } from "node:fs";
+import {
+  autonomousEpisodeContract,
+  contentHash,
+  decideAutonomousEpisode,
+} from "@sa/run-contract";
+import { readRenderReceipt, fileDigest } from "@sa/render-cli/observation";
+import type { CommandDefinition } from "../types.js";
+import { flagString, requireFlag } from "../run.js";
+import { checkFailure, environmentError, ok } from "../outcome.js";
+
+export const autonomyCommands: CommandDefinition[] = [
+  {
+    name: "episode-autonomy-contract",
+    summary:
+      "Read the versioned autonomous episode policy and qualification gaps",
+    group: "episode",
+    flags: [],
+    examples: ["dt episode-autonomy-contract --json"],
+    related: ["episode-autonomy-decide", "episode-observe"],
+    tips: ["Pending qualification always holds production."],
+    handler: async () =>
+      ok("AEC v0 is unqualified; production remains held", {
+        contract: autonomousEpisodeContract,
+        contractDigest: contentHash(autonomousEpisodeContract),
+      }),
+  },
+  {
+    name: "episode-autonomy-decide",
+    summary:
+      "Evaluate an exact observation and receipt; write a publish/hold policy receipt without publishing",
+    group: "episode",
+    flags: [
+      {
+        name: "packet",
+        type: "path",
+        required: true,
+        description:
+          "Existing episode-observe packet.json (not a CLI outcome wrapper)",
+      },
+      {
+        name: "receipt",
+        type: "path",
+        required: true,
+        description:
+          "Exact completed render receipt.json; output bytes are rechecked",
+      },
+      {
+        name: "attempts",
+        type: "int",
+        default: 0,
+        description: "Repairs already spent",
+      },
+      {
+        name: "output",
+        type: "path",
+        description: "New decision JSON file; refuses overwrite",
+      },
+    ],
+    examples: [
+      "dt episode-autonomy-decide --packet=packet.json --receipt=receipt.json --json",
+    ],
+    related: ["episode-autonomy-contract", "episode-observe"],
+    tips: ["This policy command never publishes media."],
+    handler: async (ctx) => {
+      const packet = requireFlag(ctx, "packet"),
+        receipt = requireFlag(ctx, "receipt");
+      if (!packet.ok) return packet.outcome;
+      if (!receipt.ok) return receipt.outcome;
+      if (ctx.global.dryRun)
+        return ok(
+          "Would verify the receipt and evaluate AEC v0; no publication",
+        );
+      try {
+        const verified = readRenderReceipt(receipt.value);
+        const data: unknown = JSON.parse(readFileSync(packet.value, "utf8"));
+        const decision = decideAutonomousEpisode(
+          data,
+          {
+            runId: verified.runId,
+            episode: verified.episode,
+            receiptDigest: fileDigest(receipt.value),
+            outputDigest: verified.output.digest,
+            frameCount: verified.trace?.frameCount ?? 0,
+            width: verified.trace?.width ?? 0,
+            height: verified.trace?.height ?? 0,
+          },
+          Number(ctx.args.attempts ?? 0),
+        );
+        const output = flagString(ctx, "output");
+        if (output)
+          writeFileSync(output, JSON.stringify(decision, null, 2) + "\n", {
+            flag: "wx",
+          });
+        return decision.decision === "HOLD"
+          ? checkFailure("Episode held by autonomous policy", decision)
+          : ok("Policy eligibility only; nothing was published", decision);
+      } catch (error) {
+        return environmentError(
+          error instanceof Error ? error.message : String(error),
+        );
+      }
+    },
+  },
+];
diff --git a/packages/cli/src/registry.ts b/packages/cli/src/registry.ts
index de16a6cb..4ac21bc9 100644
--- a/packages/cli/src/registry.ts
+++ b/packages/cli/src/registry.ts
@@ -1,3 +1,4 @@
+import { autonomyCommands } from "./commands/autonomy.js";
 // packages/cli/src/registry.ts — assemble flat command catalog
 
 import { contentCommands } from "./commands/content.js";
@@ -28,6 +29,7 @@ export function buildRegistry(): CommandDefinition[] {
     ...metaCommands,
     ...contentCommands,
     ...episodeCommands,
+    ...autonomyCommands,
     ...gatesCommands,
     ...hudCommands,
     ...renderCommands,
diff --git a/packages/cli/tests/autonomy.test.ts b/packages/cli/tests/autonomy.test.ts
new file mode 100644
index 00000000..11f5d14e
--- /dev/null
+++ b/packages/cli/tests/autonomy.test.ts
@@ -0,0 +1,78 @@
+import { mkdtempSync, writeFileSync, readFileSync, rmSync } from "node:fs";
+import { tmpdir } from "node:os";
+import path from "node:path";
+import { createHash, randomUUID } from "node:crypto";
+import { expect, it } from "vitest";
+import { autonomyCommands } from "../src/commands/autonomy.js";
+import type { CommandContext } from "../src/types.js";
+const digest = (data: string) =>
+  `sha256:${createHash("sha256").update(data).digest("hex")}`;
+it("holds an existing packet, persists deterministically, refuses overwrite and detects changed output bytes", async () => {
+  const root = mkdtempSync(path.join(tmpdir(), "aec-cli-"));
+  try {
+    // Byte-binding fixture, not encoded media or a qualified observation.
+    const runId = randomUUID(),
+      output = "unqualified fixture bytes";
+    writeFileSync(path.join(root, "movie.mp4"), output);
+    const receipt = {
+      schemaVersion: "ducktyper-render-receipt/1",
+      status: "complete",
+      attestation: "local-integrity",
+      exitStatus: 0,
+      runId,
+      episode: "fixture",
+      output: { file: "movie.mp4", digest: digest(output) },
+    };
+    writeFileSync(path.join(root, "receipt.json"), JSON.stringify(receipt));
+    writeFileSync(
+      path.join(root, "packet.json"),
+      JSON.stringify({
+        schemaVersion: "ducktyper-episode-observation/1",
+        runId,
+        episode: "fixture",
+        output: receipt.output,
+        frameCount: 1,
+      }),
+    );
+    const ctx: CommandContext = {
+      repoRoot: root,
+      positionals: [],
+      raw: [],
+      global: {
+        json: true,
+        tips: false,
+        dryRun: false,
+        noColor: true,
+        help: false,
+        version: false,
+      },
+      args: {
+        packet: path.join(root, "packet.json"),
+        receipt: path.join(root, "receipt.json"),
+        output: path.join(root, "decision.json"),
+        attempts: 2,
+      },
+    };
+    const command = autonomyCommands[1];
+    const first = await command.handler(ctx);
+    expect(first.kind).toBe("check-failure");
+    expect(first.data).toMatchObject({
+      decision: "HOLD",
+      publicationAction: "select-verified-fallback",
+      action: "file-held-finding",
+    });
+    const saved = readFileSync(String(ctx.args.output), "utf8");
+    expect(JSON.parse(saved)).toEqual(first.data);
+    const duplicate = await command.handler(ctx);
+    expect(duplicate.kind).toBe("environment-error");
+    expect(readFileSync(String(ctx.args.output), "utf8")).toBe(saved);
+    delete ctx.args.output;
+    expect((await command.handler(ctx)).data).toEqual(first.data);
+    writeFileSync(path.join(root, "movie.mp4"), "changed bytes");
+    const tampered = await command.handler(ctx);
+    expect(tampered.kind).toBe("environment-error");
+    expect(tampered.message).toContain("Receipt bytes changed");
+  } finally {
+    rmSync(root, { recursive: true, force: true });
+  }
+});
diff --git a/packages/run-contract/src/autonomous-episode-contract.v0.json b/packages/run-contract/src/autonomous-episode-contract.v0.json
new file mode 100644
index 00000000..6e07955d
--- /dev/null
+++ b/packages/run-contract/src/autonomous-episode-contract.v0.json
@@ -0,0 +1,703 @@
+{
+  "schemaVersion": "ducktyper-autonomous-episode-contract/0",
+  "status": "draft-unqualified",
+  "directive": "org-zeroemployeeorg#721:5763745878",
+  "profile": {
+    "id": "episode-shorts-9x16-v0",
+    "width": 1080,
+    "height": 1920,
+    "safeZoneDigest": null
+  },
+  "benchmarkDigest": null,
+  "holdPolicy": "verified-fallback",
+  "repairBudget": 2,
+  "requiredCorpusRecall": 1,
+  "minimumCleanEpisodes": 20,
+  "primitives": [],
+  "checks": [
+    {
+      "id": "D1.outsidePixels",
+      "group": "D1",
+      "kind": "hard",
+      "title": "Painted containment",
+      "source": "final-raster",
+      "unit": "pixels",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "minimum-translation containment; re-render and re-observe"
+    },
+    {
+      "id": "D1.unsafePixels",
+      "group": "D1",
+      "kind": "hard",
+      "title": "Painted containment",
+      "source": "final-raster",
+      "unit": "pixels",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "minimum-translation containment; re-render and re-observe"
+    },
+    {
+      "id": "D2.overlapRatio",
+      "group": "D2",
+      "kind": "hard",
+      "title": "Painted-mask collisions",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "replace occupied regions and solve placements again"
+    },
+    {
+      "id": "D2.overlapDuration",
+      "group": "D2",
+      "kind": "hard",
+      "title": "Painted-mask collisions",
+      "source": "final-raster",
+      "unit": "seconds",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "replace occupied regions and solve placements again"
+    },
+    {
+      "id": "D3.mouthDistance",
+      "group": "D3",
+      "kind": "hard",
+      "title": "Tail routing",
+      "source": "final-raster",
+      "unit": "pixels",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "shortest free-space tail route"
+    },
+    {
+      "id": "D3.crossings",
+      "group": "D3",
+      "kind": "hard",
+      "title": "Tail routing",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "shortest free-space tail route"
+    },
+    {
+      "id": "D3.outsidePixels",
+      "group": "D3",
+      "kind": "hard",
+      "title": "Tail routing",
+      "source": "final-raster",
+      "unit": "pixels",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "shortest free-space tail route"
+    },
+    {
+      "id": "D4.xHeight",
+      "group": "D4",
+      "kind": "hard",
+      "title": "Text readability",
+      "source": "final-raster",
+      "unit": "device-pixels",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "reflow, split, extend or add backing plate"
+    },
+    {
+      "id": "D4.contrast",
+      "group": "D4",
+      "kind": "hard",
+      "title": "Text readability",
+      "source": "final-raster",
+      "unit": "WCAG2-ratio",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "reflow, split, extend or add backing plate"
+    },
+    {
+      "id": "D4.readingRate",
+      "group": "D4",
+      "kind": "hard",
+      "title": "Text readability",
+      "source": "final-raster",
+      "unit": "characters/second",
+      "min": 0,
+      "max": 17,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "reflow, split, extend or add backing plate"
+    },
+    {
+      "id": "D4.lineDuration",
+      "group": "D4",
+      "kind": "hard",
+      "title": "Text readability",
+      "source": "final-raster",
+      "unit": "seconds",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "reflow, split, extend or add backing plate"
+    },
+    {
+      "id": "D5.visibleFraction",
+      "group": "D5",
+      "kind": "hard",
+      "title": "Important content visibility",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": null,
+      "max": 1,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "adjust camera, draw order or placement"
+    },
+    {
+      "id": "D6.flashFrames",
+      "group": "D6",
+      "kind": "hard",
+      "title": "Temporal glitches",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "repair transitions and interpolate discontinuities"
+    },
+    {
+      "id": "D6.unauthoredPops",
+      "group": "D6",
+      "kind": "hard",
+      "title": "Temporal glitches",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "repair transitions and interpolate discontinuities"
+    },
+    {
+      "id": "D6.velocity",
+      "group": "D6",
+      "kind": "hard",
+      "title": "Temporal glitches",
+      "source": "final-raster",
+      "unit": "pixels/second",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "repair transitions and interpolate discontinuities"
+    },
+    {
+      "id": "D6.unauthoredFlicker",
+      "group": "D6",
+      "kind": "hard",
+      "title": "Temporal glitches",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "repair transitions and interpolate discontinuities"
+    },
+    {
+      "id": "D7.jerk",
+      "group": "D7",
+      "kind": "hard",
+      "title": "Motion floor",
+      "source": "final-raster",
+      "unit": "pixels/second^3",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "retime with qualified motion primitives"
+    },
+    {
+      "id": "D7.linearHeroFrames",
+      "group": "D7",
+      "kind": "hard",
+      "title": "Motion floor",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "retime with qualified motion primitives"
+    },
+    {
+      "id": "D7.deadInterval",
+      "group": "D7",
+      "kind": "hard",
+      "title": "Motion floor",
+      "source": "final-raster",
+      "unit": "seconds",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "retime with qualified motion primitives"
+    },
+    {
+      "id": "D8.phonemeOffset",
+      "group": "D8",
+      "kind": "hard",
+      "title": "Speech alignment",
+      "source": "final-raster-and-audio",
+      "unit": "milliseconds",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "derive mouth motion from alignment and re-observe"
+    },
+    {
+      "id": "D9.loudness",
+      "group": "D9",
+      "kind": "hard",
+      "title": "Final audio mix",
+      "source": "final-audio",
+      "unit": "LUFS",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "deterministic gain automation and remix"
+    },
+    {
+      "id": "D9.truePeak",
+      "group": "D9",
+      "kind": "hard",
+      "title": "Final audio mix",
+      "source": "final-audio",
+      "unit": "dBTP",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "deterministic gain automation and remix"
+    },
+    {
+      "id": "D9.dialogueMusicRatio",
+      "group": "D9",
+      "kind": "hard",
+      "title": "Final audio mix",
+      "source": "final-audio",
+      "unit": "dB",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "deterministic gain automation and remix"
+    },
+    {
+      "id": "D9.silentInterval",
+      "group": "D9",
+      "kind": "hard",
+      "title": "Final audio mix",
+      "source": "final-audio",
+      "unit": "seconds",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "deterministic gain automation and remix"
+    },
+    {
+      "id": "D9.clippedSamples",
+      "group": "D9",
+      "kind": "hard",
+      "title": "Final audio mix",
+      "source": "final-audio",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "deterministic gain automation and remix"
+    },
+    {
+      "id": "D9.sfxOffset",
+      "group": "D9",
+      "kind": "hard",
+      "title": "Final audio mix",
+      "source": "final-raster-and-audio",
+      "unit": "milliseconds",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "deterministic gain automation and remix"
+    },
+    {
+      "id": "D10.unsafeSubjectPixels",
+      "group": "D10",
+      "kind": "hard",
+      "title": "Composition",
+      "source": "final-raster",
+      "unit": "pixels",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "camera and framing solver"
+    },
+    {
+      "id": "D10.cutContinuityErrors",
+      "group": "D10",
+      "kind": "hard",
+      "title": "Composition",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "camera and framing solver"
+    },
+    {
+      "id": "D10.tangents",
+      "group": "D10",
+      "kind": "hard",
+      "title": "Composition",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "camera and framing solver"
+    },
+    {
+      "id": "D11.deliveryLabelErrors",
+      "group": "D11",
+      "kind": "hard",
+      "title": "Delivery label integrity",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "hold and repair asset pipeline"
+    },
+    {
+      "id": "D11.fallbackGlyphs",
+      "group": "D11",
+      "kind": "hard",
+      "title": "Asset integrity",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "hold and repair asset pipeline"
+    },
+    {
+      "id": "D11.missingAssets",
+      "group": "D11",
+      "kind": "hard",
+      "title": "Asset integrity",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 0,
+      "max": 0,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "hold and repair asset pipeline"
+    },
+    {
+      "id": "D11.paletteDistance",
+      "group": "D11",
+      "kind": "hard",
+      "title": "Asset integrity",
+      "source": "final-raster",
+      "unit": "deltaE",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "hold and repair asset pipeline"
+    },
+    {
+      "id": "Q1.deadFrameFraction",
+      "group": "Q1",
+      "kind": "quality",
+      "title": "Alive regions",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "qualified idle library"
+    },
+    {
+      "id": "Q2.gradientAngleSpread",
+      "group": "Q2",
+      "kind": "quality",
+      "title": "Lighting",
+      "source": "final-raster",
+      "unit": "degrees",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "algorithmic depth/normal lighting"
+    },
+    {
+      "id": "Q3.depthPlanes",
+      "group": "Q3",
+      "kind": "quality",
+      "title": "Depth",
+      "source": "final-raster",
+      "unit": "count",
+      "min": 3,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "layer and camera solver"
+    },
+    {
+      "id": "Q3.parallaxRatio",
+      "group": "Q3",
+      "kind": "quality",
+      "title": "Depth",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "layer and camera solver"
+    },
+    {
+      "id": "Q3.farNearContrast",
+      "group": "Q3",
+      "kind": "quality",
+      "title": "Depth",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "layer and camera solver"
+    },
+    {
+      "id": "Q3.farNearSaturation",
+      "group": "Q3",
+      "kind": "quality",
+      "title": "Depth",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "layer and camera solver"
+    },
+    {
+      "id": "Q4.paletteClusters",
+      "group": "Q4",
+      "kind": "quality",
+      "title": "Colour discipline",
+      "source": "final-raster",
+      "unit": "count",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "colour script and palette solver"
+    },
+    {
+      "id": "Q4.subjectValueContrast",
+      "group": "Q4",
+      "kind": "quality",
+      "title": "Colour discipline",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "colour script and palette solver"
+    },
+    {
+      "id": "Q5.organicArcFraction",
+      "group": "Q5",
+      "kind": "quality",
+      "title": "Motion design",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": null,
+      "max": 1,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "qualified motion library"
+    },
+    {
+      "id": "Q6.shotLength",
+      "group": "Q6",
+      "kind": "quality",
+      "title": "Transitions",
+      "source": "final-raster",
+      "unit": "seconds",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "transition and pacing solver"
+    },
+    {
+      "id": "Q6.motivatedTransitionShare",
+      "group": "Q6",
+      "kind": "quality",
+      "title": "Transitions",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": null,
+      "max": 1,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "transition and pacing solver"
+    },
+    {
+      "id": "Q7.banding",
+      "group": "Q7",
+      "kind": "quality",
+      "title": "Texture and finish",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "gradient and edge repair"
+    },
+    {
+      "id": "Q7.aliasing",
+      "group": "Q7",
+      "kind": "quality",
+      "title": "Texture and finish",
+      "source": "final-raster",
+      "unit": "ratio",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "gradient and edge repair"
+    },
+    {
+      "id": "Q8.sfxCoverage",
+      "group": "Q8",
+      "kind": "quality",
+      "title": "Sound craft",
+      "source": "final-raster-and-audio",
+      "unit": "ratio",
+      "min": null,
+      "max": 1,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "align events and score"
+    },
+    {
+      "id": "Q8.musicMoodAgreement",
+      "group": "Q8",
+      "kind": "quality",
+      "title": "Sound craft",
+      "source": "final-audio",
+      "unit": "ratio",
+      "min": null,
+      "max": 1,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "align events and score"
+    },
+    {
+      "id": "Q9.firstEvent",
+      "group": "Q9",
+      "kind": "quality",
+      "title": "Hook and pacing",
+      "source": "final-raster-and-audio",
+      "unit": "seconds",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "timing solver"
+    },
+    {
+      "id": "Q9.narrationRate",
+      "group": "Q9",
+      "kind": "quality",
+      "title": "Hook and pacing",
+      "source": "final-audio",
+      "unit": "words/minute",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "timing solver"
+    },
+    {
+      "id": "Q9.noveltyFloor",
+      "group": "Q9",
+      "kind": "quality",
+      "title": "Hook and pacing",
+      "source": "final-raster-and-audio",
+      "unit": "events/second",
+      "min": null,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "timing solver"
+    },
+    {
+      "id": "Q9.lowNoveltyInterval",
+      "group": "Q9",
+      "kind": "quality",
+      "title": "Hook and pacing",
+      "source": "final-raster-and-audio",
+      "unit": "seconds",
+      "min": 0,
+      "max": null,
+      "calibration": "pending",
+      "qualification": null,
+      "repair": "timing solver"
+    }
+  ],
+  "productionScope": {
+    "first": ["episode-shorts-9x16", "comic-slides"],
+    "later": ["episode-long-form-16x9"],
+    "comicSlidesDefaultFormat": "linkedin-carousel",
+    "benchmarkAvailability": "none-supplied",
+    "cadence": "held-primary-must-use-qualified-fallback",
+    "minimumReadyFallbacks": 1
+  }
+}
diff --git a/packages/run-contract/src/autonomous.ts b/packages/run-contract/src/autonomous.ts
new file mode 100644
index 00000000..d0d90663
--- /dev/null
+++ b/packages/run-contract/src/autonomous.ts
@@ -0,0 +1,333 @@
+import { readFileSync } from "node:fs";
+import { contentHash } from "./canonical.js";
+
+export interface AutonomousCheck {
+  id: string;
+  group: string;
+  kind: "hard" | "quality";
+  title: string;
+  source: "final-raster" | "final-audio" | "final-raster-and-audio";
+  unit: string;
+  min: number | null;
+  max: number | null;
+  calibration: "pending" | "qualified";
+  qualification: null | {
+    checkerDigest: string;
+    corpusDigest: string;
+    independenceEvidenceDigest: string;
+    seededCases: number;
+    detectedCases: number;
+    cleanEpisodes: number;
+    falsePositives: number;
+    maxFalseAlarmRate: number;
+  };
+  repair: string;
+}
+export interface AutonomousContract {
+  schemaVersion: "ducktyper-autonomous-episode-contract/0";
+  status: "draft-unqualified" | "qualified";
+  directive: string;
+  profile: null | {
+    id: string;
+    width: number;
+    height: number;
+    safeZoneDigest: string | null;
+  };
+  productionScope: {
+    first: string[];
+    later: string[];
+    comicSlidesDefaultFormat: string;
+    benchmarkAvailability: string;
+    cadence: string;
+    minimumReadyFallbacks: number;
+  };
+  benchmarkDigest: string | null;
+  holdPolicy: "delay" | "verified-fallback" | null;
+  repairBudget: number;
+  requiredCorpusRecall: number;
+  minimumCleanEpisodes: number;
+  primitives: { id: string; qualificationDigest: string }[];
+  checks: AutonomousCheck[];
+}
+export interface AutonomousRunBinding {
+  runId: string;
+  episode: string;
+  receiptDigest: string;
+  outputDigest: string;
+  frameCount: number;
+  width: number;
+  height: number;
+}
+export interface AutonomousFinding {
+  checkId: string;
+  reason: string;
+  frames: number[];
+  primitiveIds: string[];
+  measured: number | null;
+  threshold: { min: number | null; max: number | null } | null;
+  repair: string | null;
+}
+const SHA = /^sha256:[a-f0-9]{64}$/;
+const sha = (v: unknown): v is string => typeof v === "string" && SHA.test(v);
+const row = (v: unknown): Record<string, unknown> =>
+  v !== null && typeof v === "object" && !Array.isArray(v)
+    ? (v as Record<string, unknown>)
+    : {};
+const list = (v: unknown): unknown[] =>
+  Array.isArray(v) ? (v as unknown[]) : [];
+const integer = (v: unknown): v is number =>
+  typeof v === "number" && Number.isSafeInteger(v) && v >= 0;
+const finite = (v: unknown): v is number =>
+  typeof v === "number" && Number.isFinite(v);
+
+function freeze<T>(v: T): T {
+  if (v && typeof v === "object") {
+    Object.values(v).forEach(freeze);
+    Object.freeze(v);
+  }
+  return v;
+}
+/** Versioned policy data, not a grant of qualification to an existing observer. */
+export const autonomousEpisodeContract = freeze(
+  JSON.parse(
+    readFileSync(
+      new URL("./autonomous-episode-contract.v0.json", import.meta.url),
+      "utf8",
+    ),
+  ) as AutonomousContract,
+);
+
+// This package is source-first and Node-only, like its canonicalizer/persistence API.
+const evaluatorDigest = contentHash({
+  evaluator: readFileSync(new URL(import.meta.url), "utf8"),
+  canonicalizer: readFileSync(
+    new URL("./canonical.ts", import.meta.url),
+    "utf8",
+  ),
+  node: process.versions.node,
+});
+
+function publicationAction(decision: string, policy: AutonomousContract) {
+  if (decision === "PUBLISH") return "publish-candidate";
+  return policy.holdPolicy === "verified-fallback"
+    ? "select-verified-fallback"
+    : "withhold";
+}
+function repairAction(decision: string, attempts: number, budget: number) {
+  if (decision === "PUBLISH") return "eligible";
+  return attempts < budget ? "repair-or-file" : "file-held-finding";
+}
+
+/**
+ * Pure policy evaluator. The policy and expected binding come from trusted local
+ * configuration/receipt verification, never from the observation being judged.
+ * Digests bind evidence; they do not authenticate arbitrary checker claims.
+ */
+export function decideAutonomousEpisode(
+  observation: unknown,
+  expected: AutonomousRunBinding,
+  attemptsUsed = 0,
+  policy: AutonomousContract = autonomousEpisodeContract,
+) {
+  const contractDigest = contentHash(policy);
+  const packetDigest = contentHash(observation);
+  const findings: AutonomousFinding[] = [];
+  const add = (
+    id: string,
+    reason: string,
+    check?: AutonomousCheck,
+    sample?: Record<string, unknown>,
+  ) => {
+    findings.push({
+      checkId: id,
+      reason,
+      frames: list(sample?.frames).filter(
+        (f): f is number => integer(f) && f < expected.frameCount,
+      ),
+      primitiveIds: list(sample?.primitiveIds).filter(
+        (p): p is string => typeof p === "string",
+      ),
+      measured: finite(sample?.value) ? sample.value : null,
+      threshold: check ? { min: check.min, max: check.max } : null,
+      repair: check?.repair ?? null,
+    });
+  };
+  if (!integer(attemptsUsed) || !integer(policy.repairBudget))
+    throw new TypeError("Repair counters must be nonnegative safe integers");
+  validatePolicy(policy);
+  checkConfiguration(policy, expected, add);
+  if (attemptsUsed > policy.repairBudget)
+    add("repair-budget", "repair-budget-exceeded");
+  const packet = row(observation),
+    output = row(packet.output),
+    evidence = row(packet.autonomy);
+  if (
+    packet.schemaVersion !== "ducktyper-episode-observation/1" ||
+    packet.runId !== expected.runId ||
+    packet.episode !== expected.episode ||
+    output.digest !== expected.outputDigest ||
+    packet.frameCount !== expected.frameCount
+  )
+    add("packet", "observation-run-mismatch");
+  if (
+    evidence.schemaVersion !== "ducktyper-autonomy-evidence/0" ||
+    evidence.contractDigest !== contractDigest ||
+    evidence.receiptDigest !== expected.receiptDigest ||
+    evidence.outputDigest !== expected.outputDigest
+  )
+    add("packet", "missing-or-mismatched-autonomy-evidence");
+  const primitives = list(evidence.primitives).map(row);
+  if (
+    primitives.length === 0 ||
+    new Set(primitives.map((p) => p.id)).size !== primitives.length
+  )
+    add("primitives", "missing-or-duplicate-primitive-inventory");
+  for (const p of primitives) {
+    if (
+      !policy.primitives.some(
+        (allowed) =>
+          allowed.id === p.id &&
+          sha(allowed.qualificationDigest) &&
+          allowed.qualificationDigest === p.qualificationDigest,
+      )
+    )
+      add("primitives", "unqualified-primitive");
+  }
+  const ids = policy.checks.map((c) => c.id);
+  const samples = list(evidence.checks).map(row);
+  if (samples.some((s) => typeof s.id !== "string" || !ids.includes(s.id)))
+    add("packet", "unknown-check-evidence");
+  for (const check of policy.checks)
+    checkMeasurement(check, policy, expected, samples, primitives, add);
+  const decision = findings.length ? "HOLD" : "PUBLISH";
+  const body = {
+    schemaVersion: "ducktyper-autonomous-decision/0",
+    scope: "policy-only",
+    evaluatorDigest,
+    nodeVersion: process.versions.node,
+    decision,
+    run: expected,
+    contractDigest,
+    packetDigest,
+    attemptsUsed,
+    publicationAction: publicationAction(decision, policy),
+    repairBudget: policy.repairBudget,
+    repairsRemaining: Math.max(0, policy.repairBudget - attemptsUsed),
+    action: repairAction(decision, attemptsUsed, policy.repairBudget),
+    findings,
+  };
+  return { ...body, decisionDigest: contentHash(body) };
+}
+
+type Report = (
+  id: string,
+  reason: string,
+  check?: AutonomousCheck,
+  sample?: Record<string, unknown>,
+) => void;
+function validatePolicy(policy: AutonomousContract) {
+  if (policy.schemaVersion !== "ducktyper-autonomous-episode-contract/0")
+    throw new TypeError("Unsupported AEC schema");
+  const ids = policy.checks.map((c) => c.id);
+  if (ids.length !== new Set(ids).size || policy.checks.length === 0)
+    throw new TypeError("AEC check IDs must be unique and nonempty");
+  for (const group of [
+    ...Array.from({ length: 11 }, (_, i) => `D${i + 1}`),
+    ...Array.from({ length: 9 }, (_, i) => `Q${i + 1}`),
+  ]) {
+    if (!policy.checks.some((c) => c.group === group))
+      throw new TypeError(`Missing AEC group ${group}`);
+  }
+}
+function checkConfiguration(
+  policy: AutonomousContract,
+  expected: AutonomousRunBinding,
+  add: Report,
+) {
+  if (policy.status !== "qualified") add("policy", "contract-unqualified");
+  if (
+    !policy.profile ||
+    !sha(policy.profile.safeZoneDigest) ||
+    policy.profile.width !== expected.width ||
+    policy.profile.height !== expected.height
+  )
+    add("profile", "delivery-profile-unconfigured-or-mismatched");
+  if (!sha(policy.benchmarkDigest))
+    add("benchmark", "reference-benchmark-unconfigured");
+  if (!policy.holdPolicy) add("hold-policy", "hold-policy-unconfigured");
+  if (
+    !sha(expected.receiptDigest) ||
+    !sha(expected.outputDigest) ||
+    !integer(expected.frameCount) ||
+    expected.frameCount < 1 ||
+    !expected.runId ||
+    !expected.episode
+  )
+    add("receipt", "invalid-run-binding");
+}
+function checkMeasurement(
+  check: AutonomousCheck,
+  policy: AutonomousContract,
+  expected: AutonomousRunBinding,
+  samples: Record<string, unknown>[],
+  primitives: Record<string, unknown>[],
+  add: Report,
+) {
+  const matches = samples.filter((s) => s.id === check.id),
+    sample = matches[0];
+  const q = check.qualification;
+  const qualified =
+    check.calibration === "qualified" &&
+    q &&
+    sha(q.checkerDigest) &&
+    sha(q.corpusDigest) &&
+    sha(q.independenceEvidenceDigest) &&
+    integer(q.seededCases) &&
+    q.seededCases > 0 &&
+    q.detectedCases === q.seededCases &&
+    policy.requiredCorpusRecall === 1 &&
+    integer(q.cleanEpisodes) &&
+    q.cleanEpisodes >= Math.max(20, policy.minimumCleanEpisodes) &&
+    integer(q.falsePositives) &&
+    q.falsePositives <= q.cleanEpisodes &&
+    finite(q.maxFalseAlarmRate) &&
+    q.maxFalseAlarmRate >= 0 &&
+    q.maxFalseAlarmRate <= 1 &&
+    q.falsePositives / q.cleanEpisodes <= q.maxFalseAlarmRate;
+  if (!qualified) add(check.id, "checker-unqualified", check, sample);
+  if (
+    (check.min === null && check.max === null) ||
+    (check.min !== null && !finite(check.min)) ||
+    (check.max !== null && !finite(check.max)) ||
+    (check.min !== null && check.max !== null && check.min > check.max)
+  )
+    add(check.id, "threshold-unconfigured-or-invalid", check, sample);
+  if (matches.length !== 1) {
+    add(check.id, "missing-or-duplicate-measurement", check);
+    return;
+  }
+  const coverage = row(sample.coverage);
+  const frameList = list(sample.frames),
+    primitiveIds = list(sample.primitiveIds);
+  if (
+    !finite(sample.value) ||
+    sample.unit !== check.unit ||
+    sample.source !== check.source ||
+    sample.checkerDigest !== q?.checkerDigest ||
+    !sha(sample.evidenceDigest) ||
+    coverage.firstFrame !== 0 ||
+    coverage.lastFrame !== expected.frameCount - 1 ||
+    frameList.length === 0 ||
+    frameList.some((f) => !integer(f) || f >= expected.frameCount) ||
+    primitiveIds.length === 0 ||
+    primitiveIds.some((id) => !primitives.some((p) => p.id === id))
+  ) {
+    add(check.id, "invalid-or-incomplete-measurement", check, sample);
+    return;
+  }
+  if (
+    (check.min !== null && sample.value < check.min) ||
+    (check.max !== null && sample.value > check.max)
+  )
+    add(check.id, "threshold-failed", check, sample);
+}
diff --git a/packages/run-contract/src/index.ts b/packages/run-contract/src/index.ts
index 8777191e..660b764a 100644
--- a/packages/run-contract/src/index.ts
+++ b/packages/run-contract/src/index.ts
@@ -10,3 +10,5 @@ export * from "./hudVisualModeCatalog.js";
 export * from "./promotion.js";
 export * from "./release.js";
 export * from "./memory.js";
+
+export * from "./autonomous.js";
diff --git a/packages/run-contract/test/autonomous.test.ts b/packages/run-contract/test/autonomous.test.ts
new file mode 100644
index 00000000..072c5c61
--- /dev/null
+++ b/packages/run-contract/test/autonomous.test.ts
@@ -0,0 +1,203 @@
+import { describe, expect, it } from "vitest";
+import {
+  autonomousEpisodeContract,
+  decideAutonomousEpisode,
+  type AutonomousContract,
+  type AutonomousRunBinding,
+} from "../src/autonomous.js";
+import { contentHash } from "../src/canonical.js";
+const PRIMITIVE = "test-primitive";
+const hash = `sha256:${"a".repeat(64)}`;
+const binding: AutonomousRunBinding = {
+  runId: "run-1",
+  episode: "episode-1",
+  receiptDigest: hash,
+  outputDigest: hash,
+  frameCount: 60,
+  width: 1080,
+  height: 1920,
+};
+function fixture() {
+  // Synthetic policy-unit fixture only. This does not qualify a real checker.
+  const policy: AutonomousContract = structuredClone(autonomousEpisodeContract);
+  policy.status = "qualified";
+  policy.profile = {
+    id: "test",
+    width: 1080,
+    height: 1920,
+    safeZoneDigest: hash,
+  };
+  policy.benchmarkDigest = hash;
+  policy.holdPolicy = "delay";
+  policy.primitives = [{ id: PRIMITIVE, qualificationDigest: hash }];
+  for (const c of policy.checks) {
+    c.min = 0;
+    c.max = 1;
+    c.calibration = "qualified";
+    c.qualification = {
+      checkerDigest: hash,
+      corpusDigest: hash,
+      independenceEvidenceDigest: hash,
+      seededCases: 3,
+      detectedCases: 3,
+      cleanEpisodes: 20,
+      falsePositives: 0,
+      maxFalseAlarmRate: 0,
+    };
+  }
+  const packet = {
+    schemaVersion: "ducktyper-episode-observation/1",
+    runId: binding.runId,
+    episode: binding.episode,
+    output: { digest: hash },
+    frameCount: 60,
+    autonomy: {
+      schemaVersion: "ducktyper-autonomy-evidence/0",
+      contractDigest: contentHash(policy),
+      receiptDigest: hash,
+      outputDigest: hash,
+      primitives: structuredClone(policy.primitives),
+      checks: policy.checks.map((c) => ({
+        id: c.id,
+        value: 0.5,
+        unit: c.unit,
+        source: c.source,
+        checkerDigest: hash,
+        evidenceDigest: hash,
+        coverage: { firstFrame: 0, lastFrame: 59 },
+        frames: [4],
+        primitiveIds: [PRIMITIVE],
+      })),
+    },
+  };
+  return { policy, packet };
+}
+function verdict(f: ReturnType<typeof fixture>, attempts = 0) {
+  return decideAutonomousEpisode(f.packet, binding, attempts, f.policy);
+}
+describe("Autonomous Episode Contract v0", () => {
+  it("holds existing observation packets and names all missing gates", () => {
+    const result = decideAutonomousEpisode(
+      {
+        schemaVersion: "ducktyper-episode-observation/1",
+        runId: binding.runId,
+        episode: binding.episode,
+        output: { digest: hash },
+        frameCount: 60,
+        performance: [{ status: "pass" }],
+      },
+      binding,
+    );
+    expect(result.decision).toBe("HOLD");
+    expect(result.publicationAction).toBe("select-verified-fallback");
+    expect(
+      new Set(
+        result.findings
+          .filter((f) => f.reason === "checker-unqualified")
+          .map((f) => f.checkId),
+      ),
+    ).toEqual(new Set(autonomousEpisodeContract.checks.map((c) => c.id)));
+    expect(
+      result.findings.some(
+        (f) => f.reason === "reference-benchmark-unconfigured",
+      ),
+    ).toBe(true);
+  });
+  it("is deterministic and allows only a completely qualified synthetic policy", () => {
+    const f = fixture();
+    const a = verdict(f);
+    expect(a.decision).toBe("PUBLISH");
+    expect(a.findings).toEqual([]);
+    expect(verdict(f)).toEqual(a);
+    expect(Object.isFrozen(autonomousEpisodeContract.checks[0])).toBe(true);
+  });
+  it.each([
+    "missing",
+    "duplicate",
+    "trace",
+    "partial",
+    "wrong-unit",
+    "unknown-primitive",
+    "stale-checker",
+  ])("holds %s evidence", (kind) => {
+    const f = fixture(),
+      check = f.packet.autonomy.checks[0];
+    if (kind === "missing") f.packet.autonomy.checks.shift();
+    if (kind === "duplicate") f.packet.autonomy.checks.push(check);
+    if (kind === "trace") Object.assign(check, { source: "generator-trace" });
+    if (kind === "partial") check.coverage.lastFrame = 58;
+    if (kind === "wrong-unit") check.unit = "centimeters";
+    if (kind === "unknown-primitive") check.primitiveIds = ["unreviewed"];
+    if (kind === "stale-checker")
+      check.checkerDigest = `sha256:${"b".repeat(64)}`;
+    expect(verdict(f).decision).toBe("HOLD");
+  });
+  it("binds the exact receipt, output, contract and run", () => {
+    for (const key of [
+      "receiptDigest",
+      "outputDigest",
+      "contractDigest",
+    ] as const) {
+      const f = fixture();
+      f.packet.autonomy[key] = `sha256:${"b".repeat(64)}`;
+      expect(verdict(f).decision).toBe("HOLD");
+    }
+    const f = fixture();
+    f.packet.runId = "older-run";
+    expect(verdict(f).decision).toBe("HOLD");
+  });
+  it.each([
+    "missed-defect",
+    "no-seeds",
+    "too-few-clean",
+    "false-alarm",
+    "uncalibrated",
+  ])("refuses %s qualification", (kind) => {
+    const f = fixture(),
+      c = f.policy.checks[0],
+      q = c.qualification!;
+    if (kind === "missed-defect") q.detectedCases = 2;
+    if (kind === "no-seeds") q.seededCases = q.detectedCases = 0;
+    if (kind === "too-few-clean") q.cleanEpisodes = 19;
+    if (kind === "false-alarm") q.falsePositives = 1;
+    if (kind === "uncalibrated") c.calibration = "pending";
+    f.packet.autonomy.contractDigest = contentHash(f.policy);
+    expect(
+      verdict(f).findings.some((x) => x.reason === "checker-unqualified"),
+    ).toBe(true);
+  });
+  it("records measured threshold violations with frames and primitive, and exhausts repair budget", () => {
+    const f = fixture();
+    f.packet.autonomy.checks[0].value = 14;
+    const d = verdict(f, 2);
+    expect(d.decision).toBe("HOLD");
+    expect(d.repairsRemaining).toBe(0);
+    expect(d.action).toBe("file-held-finding");
+    expect(d.findings).toContainEqual({
+      checkId: f.policy.checks[0].id,
+      reason: "threshold-failed",
+      measured: 14,
+      threshold: { min: 0, max: 1 },
+      frames: [4],
+      primitiveIds: [PRIMITIVE],
+      repair: f.policy.checks[0].repair,
+    });
+  });
+  it("holds a run that exceeded its repair budget even if measurements pass", () => {
+    const f = fixture();
+    expect(
+      verdict(f, 3).findings.some((x) => x.reason === "repair-budget-exceeded"),
+    ).toBe(true);
+  });
+  it("refuses nonfinite input, duplicate policy checks and missing defect groups", () => {
+    const f = fixture();
+    f.packet.autonomy.checks[0].value = NaN;
+    expect(() => verdict(f)).toThrow(/non-finite/);
+    const g = fixture();
+    g.policy.checks.push(g.policy.checks[0]);
+    expect(() => verdict(g)).toThrow(/unique/);
+    const h = fixture();
+    h.policy.checks = h.policy.checks.filter((c) => c.group !== "D1");
+    expect(() => verdict(h)).toThrow(/D1/);
+  });
+});
````

## Real-run results

````json
[
  {
    "label": "vertical",
    "episode": "001-memory-architecture",
    "run": "20260920154429",
    "packetKey": "48fd745514de648433bdda65e39b06f6562bf972777956cab66486734ea1bc87",
    "exit": 1,
    "stdoutBytes": 39113,
    "decision": "HOLD",
    "publicationAction": "select-verified-fallback",
    "findings": 123,
    "decisionDigest": "sha256:7964bb17e7bb87902ed26386c42bc7f188ebba0cb1c800943dbe82824a7a893b",
    "evaluatorDigest": "sha256:e2af15f1701de47aa9b3b5ffb57562d08c627d0f05d4968136250732e9424540",
    "contractDigest": "sha256:120ae05f85174265698b3fa54cf567a697e680bdc6fe6f71799af1c890b61bf5",
    "identicalReplay": true
  },
  {
    "label": "square",
    "episode": "991-fixture-moving-support",
    "run": "20260921063351",
    "packetKey": "7bdfd62326443f278f4355a7a47640e8c2c14c5f916b55960e6c193b79d9ed2d",
    "exit": 1,
    "stdoutBytes": 39115,
    "decision": "HOLD",
    "publicationAction": "select-verified-fallback",
    "findings": 123,
    "decisionDigest": "sha256:1e98e8ac7a3a22df4304cbfef55f476fe86c838270382928ab8ac106b6943162",
    "evaluatorDigest": "sha256:e2af15f1701de47aa9b3b5ffb57562d08c627d0f05d4968136250732e9424540",
    "contractDigest": "sha256:120ae05f85174265698b3fa54cf567a697e680bdc6fe6f71799af1c890b61bf5",
    "identicalReplay": true
  }
]
````

## Real-run reproduction script

````python
import pathlib,subprocess,json,os
media=pathlib.Path('/Users/rodbot/Documents/SA_Media');e=media/'recon/autonomous-episode-phase0-20260921';repo='/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes';env=dict(os.environ,PATH='/Users/rodbot/.nvm/versions/node/v24.19.0/bin:'+os.environ['PATH']);out=[]
for label,episode,run,packet in [('vertical','001-memory-architecture','20260920154429','48fd745514de648433bdda65e39b06f6562bf972777956cab66486734ea1bc87'),('square','991-fixture-moving-support','20260921063351','7bdfd62326443f278f4355a7a47640e8c2c14c5f916b55960e6c193b79d9ed2d')]:
 root=media/'renders/zero-employee/episodes'/episode/run;args=['node','--import','tsx','packages/cli/src/main.ts','episode-autonomy-decide','--packet='+str(root/'observations'/packet/'packet.json'),'--receipt='+str(root/'receipt.json'),'--attempts=2','--json'];target=e/('final-'+label+'-decision.json')
 r=subprocess.run(args+['--output='+str(target)],cwd=repo,env=env,capture_output=True,timeout=45);(e/('final-'+label+'-stdout.json')).write_bytes(r.stdout);(e/('final-'+label+'-stderr.txt')).write_bytes(r.stderr);assert r.returncode==1,(r.returncode,r.stderr)
 d=json.loads(r.stdout)['data'];assert d['decision']=='HOLD';assert d['publicationAction']=='select-verified-fallback';assert json.loads(target.read_text())==d
 repeat=subprocess.run(args,cwd=repo,env=env,capture_output=True,timeout=45);assert repeat.returncode==1;assert json.loads(repeat.stdout)['data']==d
 out.append({'label':label,'episode':episode,'run':run,'packetKey':packet,'exit':r.returncode,'stdoutBytes':len(r.stdout),'decision':d['decision'],'publicationAction':d['publicationAction'],'findings':len(d['findings']),'decisionDigest':d['decisionDigest'],'evaluatorDigest':d['evaluatorDigest'],'contractDigest':d['contractDigest'],'identicalReplay':True})
p=e/'real-run-summary.json';p.write_text(json.dumps(out,indent=2)+'\n');print(p.read_text())
````

## Complete real9:16 decision receipt

````json
{
  "schemaVersion": "ducktyper-autonomous-decision/0",
  "scope": "policy-only",
  "evaluatorDigest": "sha256:e2af15f1701de47aa9b3b5ffb57562d08c627d0f05d4968136250732e9424540",
  "nodeVersion": "24.19.0",
  "decision": "HOLD",
  "run": {
    "runId": "3194edf2-7e95-4c69-994b-2fa48d0a173a",
    "episode": "001-memory-architecture",
    "receiptDigest": "sha256:339472e9bcf1bc121b0830e4d56eb8c652134051d07f7274ebf85f0290dafae2",
    "outputDigest": "sha256:b5f3da9332f1d76a0da6dc8de05f0f41b2b2d6fafbbcb1706faa903feeaf4d4f",
    "frameCount": 1117,
    "width": 1080,
    "height": 1920
  },
  "contractDigest": "sha256:120ae05f85174265698b3fa54cf567a697e680bdc6fe6f71799af1c890b61bf5",
  "packetDigest": "sha256:5abbcbf031ed4242ed9452fe63e797e425b792b1bdb5b03431bc437e9555010b",
  "attemptsUsed": 2,
  "publicationAction": "select-verified-fallback",
  "repairBudget": 2,
  "repairsRemaining": 0,
  "action": "file-held-finding",
  "findings": [
    {
      "checkId": "policy",
      "reason": "contract-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "profile",
      "reason": "delivery-profile-unconfigured-or-mismatched",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "benchmark",
      "reason": "reference-benchmark-unconfigured",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "packet",
      "reason": "missing-or-mismatched-autonomy-evidence",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "primitives",
      "reason": "missing-or-duplicate-primitive-inventory",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": null,
      "repair": null
    },
    {
      "checkId": "D1.outsidePixels",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "minimum-translation containment; re-render and re-observe"
    },
    {
      "checkId": "D1.outsidePixels",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "minimum-translation containment; re-render and re-observe"
    },
    {
      "checkId": "D1.unsafePixels",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "minimum-translation containment; re-render and re-observe"
    },
    {
      "checkId": "D1.unsafePixels",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "minimum-translation containment; re-render and re-observe"
    },
    {
      "checkId": "D2.overlapRatio",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "replace occupied regions and solve placements again"
    },
    {
      "checkId": "D2.overlapRatio",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "replace occupied regions and solve placements again"
    },
    {
      "checkId": "D2.overlapDuration",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "replace occupied regions and solve placements again"
    },
    {
      "checkId": "D2.overlapDuration",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "replace occupied regions and solve placements again"
    },
    {
      "checkId": "D3.mouthDistance",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "shortest free-space tail route"
    },
    {
      "checkId": "D3.mouthDistance",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "shortest free-space tail route"
    },
    {
      "checkId": "D3.crossings",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "shortest free-space tail route"
    },
    {
      "checkId": "D3.crossings",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "shortest free-space tail route"
    },
    {
      "checkId": "D3.outsidePixels",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "shortest free-space tail route"
    },
    {
      "checkId": "D3.outsidePixels",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "shortest free-space tail route"
    },
    {
      "checkId": "D4.xHeight",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.xHeight",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.xHeight",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.contrast",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.contrast",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.contrast",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.readingRate",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 17
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.readingRate",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 17
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.lineDuration",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.lineDuration",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D4.lineDuration",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "reflow, split, extend or add backing plate"
    },
    {
      "checkId": "D5.visibleFraction",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "adjust camera, draw order or placement"
    },
    {
      "checkId": "D5.visibleFraction",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "adjust camera, draw order or placement"
    },
    {
      "checkId": "D6.flashFrames",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "repair transitions and interpolate discontinuities"
    },
    {
      "checkId": "D6.flashFrames",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "repair transitions and interpolate discontinuities"
    },
    {
      "checkId": "D6.unauthoredPops",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "repair transitions and interpolate discontinuities"
    },
    {
      "checkId": "D6.unauthoredPops",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "repair transitions and interpolate discontinuities"
    },
    {
      "checkId": "D6.velocity",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "repair transitions and interpolate discontinuities"
    },
    {
      "checkId": "D6.velocity",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "repair transitions and interpolate discontinuities"
    },
    {
      "checkId": "D6.unauthoredFlicker",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "repair transitions and interpolate discontinuities"
    },
    {
      "checkId": "D6.unauthoredFlicker",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "repair transitions and interpolate discontinuities"
    },
    {
      "checkId": "D7.jerk",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "retime with qualified motion primitives"
    },
    {
      "checkId": "D7.jerk",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "retime with qualified motion primitives"
    },
    {
      "checkId": "D7.linearHeroFrames",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "retime with qualified motion primitives"
    },
    {
      "checkId": "D7.linearHeroFrames",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "retime with qualified motion primitives"
    },
    {
      "checkId": "D7.deadInterval",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "retime with qualified motion primitives"
    },
    {
      "checkId": "D7.deadInterval",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "retime with qualified motion primitives"
    },
    {
      "checkId": "D8.phonemeOffset",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "derive mouth motion from alignment and re-observe"
    },
    {
      "checkId": "D8.phonemeOffset",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "derive mouth motion from alignment and re-observe"
    },
    {
      "checkId": "D9.loudness",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.loudness",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.loudness",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.truePeak",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.truePeak",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.truePeak",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.dialogueMusicRatio",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.dialogueMusicRatio",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.dialogueMusicRatio",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.silentInterval",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.silentInterval",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.clippedSamples",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.clippedSamples",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.sfxOffset",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D9.sfxOffset",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "deterministic gain automation and remix"
    },
    {
      "checkId": "D10.unsafeSubjectPixels",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "camera and framing solver"
    },
    {
      "checkId": "D10.unsafeSubjectPixels",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "camera and framing solver"
    },
    {
      "checkId": "D10.cutContinuityErrors",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "camera and framing solver"
    },
    {
      "checkId": "D10.cutContinuityErrors",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "camera and framing solver"
    },
    {
      "checkId": "D10.tangents",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "camera and framing solver"
    },
    {
      "checkId": "D10.tangents",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "camera and framing solver"
    },
    {
      "checkId": "D11.deliveryLabelErrors",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "hold and repair asset pipeline"
    },
    {
      "checkId": "D11.deliveryLabelErrors",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "hold and repair asset pipeline"
    },
    {
      "checkId": "D11.fallbackGlyphs",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "hold and repair asset pipeline"
    },
    {
      "checkId": "D11.fallbackGlyphs",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "hold and repair asset pipeline"
    },
    {
      "checkId": "D11.missingAssets",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "hold and repair asset pipeline"
    },
    {
      "checkId": "D11.missingAssets",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": 0
      },
      "repair": "hold and repair asset pipeline"
    },
    {
      "checkId": "D11.paletteDistance",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "hold and repair asset pipeline"
    },
    {
      "checkId": "D11.paletteDistance",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "hold and repair asset pipeline"
    },
    {
      "checkId": "Q1.deadFrameFraction",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "qualified idle library"
    },
    {
      "checkId": "Q1.deadFrameFraction",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "qualified idle library"
    },
    {
      "checkId": "Q2.gradientAngleSpread",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "algorithmic depth/normal lighting"
    },
    {
      "checkId": "Q2.gradientAngleSpread",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "algorithmic depth/normal lighting"
    },
    {
      "checkId": "Q3.depthPlanes",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 3,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.depthPlanes",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 3,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.parallaxRatio",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.parallaxRatio",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.parallaxRatio",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.farNearContrast",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.farNearContrast",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.farNearContrast",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.farNearSaturation",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.farNearSaturation",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q3.farNearSaturation",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "layer and camera solver"
    },
    {
      "checkId": "Q4.paletteClusters",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "colour script and palette solver"
    },
    {
      "checkId": "Q4.paletteClusters",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "colour script and palette solver"
    },
    {
      "checkId": "Q4.paletteClusters",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "colour script and palette solver"
    },
    {
      "checkId": "Q4.subjectValueContrast",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "colour script and palette solver"
    },
    {
      "checkId": "Q4.subjectValueContrast",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "colour script and palette solver"
    },
    {
      "checkId": "Q4.subjectValueContrast",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "colour script and palette solver"
    },
    {
      "checkId": "Q5.organicArcFraction",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "qualified motion library"
    },
    {
      "checkId": "Q5.organicArcFraction",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "qualified motion library"
    },
    {
      "checkId": "Q6.shotLength",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "transition and pacing solver"
    },
    {
      "checkId": "Q6.shotLength",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "transition and pacing solver"
    },
    {
      "checkId": "Q6.shotLength",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "transition and pacing solver"
    },
    {
      "checkId": "Q6.motivatedTransitionShare",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "transition and pacing solver"
    },
    {
      "checkId": "Q6.motivatedTransitionShare",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "transition and pacing solver"
    },
    {
      "checkId": "Q7.banding",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "gradient and edge repair"
    },
    {
      "checkId": "Q7.banding",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "gradient and edge repair"
    },
    {
      "checkId": "Q7.aliasing",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "gradient and edge repair"
    },
    {
      "checkId": "Q7.aliasing",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "gradient and edge repair"
    },
    {
      "checkId": "Q8.sfxCoverage",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "align events and score"
    },
    {
      "checkId": "Q8.sfxCoverage",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "align events and score"
    },
    {
      "checkId": "Q8.musicMoodAgreement",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "align events and score"
    },
    {
      "checkId": "Q8.musicMoodAgreement",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": 1
      },
      "repair": "align events and score"
    },
    {
      "checkId": "Q9.firstEvent",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "timing solver"
    },
    {
      "checkId": "Q9.firstEvent",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "timing solver"
    },
    {
      "checkId": "Q9.narrationRate",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "timing solver"
    },
    {
      "checkId": "Q9.narrationRate",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "timing solver"
    },
    {
      "checkId": "Q9.narrationRate",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "timing solver"
    },
    {
      "checkId": "Q9.noveltyFloor",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "timing solver"
    },
    {
      "checkId": "Q9.noveltyFloor",
      "reason": "threshold-unconfigured-or-invalid",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "timing solver"
    },
    {
      "checkId": "Q9.noveltyFloor",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": null,
        "max": null
      },
      "repair": "timing solver"
    },
    {
      "checkId": "Q9.lowNoveltyInterval",
      "reason": "checker-unqualified",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "timing solver"
    },
    {
      "checkId": "Q9.lowNoveltyInterval",
      "reason": "missing-or-duplicate-measurement",
      "frames": [],
      "primitiveIds": [],
      "measured": null,
      "threshold": {
        "min": 0,
        "max": null
      },
      "repair": "timing solver"
    }
  ],
  "decisionDigest": "sha256:7964bb17e7bb87902ed26386c42bc7f188ebba0cb1c800943dbe82824a7a893b"
}
````

`verify-final.log` completed exit0. 97111 bytes; SHA256 `aa50da88e461c9fd6a1f7de12c272b77b848df920a887e258fa3b4b977fe549e`. Final100 lines below (implementer attestation).

## verify-final.log

````text


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/composition-canvas

 ✓ tests/pins-constraints.test.ts (5 tests) 4ms
 ✓ tests/commands.test.ts (11 tests) 5ms
 ✓ tests/interaction-parity.test.ts (5 tests) 6ms
 ✓ tests/roundtrip.test.ts (9 tests) 7ms

 Test Files  4 passed (4)
      Tests  30 passed (30)
   Start at  17:35:21
   Duration  385ms (transform 218ms, setup 0ms, collect 998ms, tests 21ms, environment 0ms, prepare 98ms)


> @sa/studio-web@0.1.0 test
> vitest run --passWithNoTests


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/apps/studio-web

 ✓ tests/compose-screenshot-diff-v2.test.ts (2 tests) 257ms
 ✓ tests/compose-source.test.ts (10 tests) 61ms
 ✓ tests/compose-fixture-matrix.test.ts (5 tests) 34ms
 ✓ tests/catalog.test.ts (3 tests) 19ms
 ✓ tests/composition-source-compile.test.ts (2 tests) 17ms
 ✓ tests/music-review-ops.test.ts (14 tests) 15ms
 ✓ tests/library-shutdown.test.ts (1 test) 5ms
 ✓ tests/moments.test.ts (31 tests) 9ms
 ✓ tests/observations.test.ts (1 test) 7ms
 ✓ tests/brand-fonts.test.ts (6 tests) 6ms
 ✓ tests/distribution-render-path.test.ts (6 tests) 6ms
 ✓ tests/dailies.test.ts (6 tests) 5ms
 ✓ tests/ops.test.ts (9 tests) 3ms
 ✓ tests/voice-assign.test.ts (1 test) 3ms
 ✓ tests/review-journey.test.ts (12 tests) 1ms
 ✓ tests/diff.test.ts (12 tests) 1ms
 ✓ tests/library-daily.test.ts (3 tests) 1ms
 ✓ tests/briefs.test.ts (12 tests) 1ms
 ✓ tests/compose-tldraw.test.ts (4 tests) 1ms
 ✓ tests/evidence-selection.test.ts (9 tests) 0ms
 ✓ tests/composition-save-state.test.ts (3 tests) 0ms
 ✓ tests/fuzzy.test.ts (2 tests) 0ms

 Test Files  22 passed (22)
      Tests  154 passed (154)
   Start at  17:35:22
   Duration  1.63s (transform 456ms, setup 0ms, collect 1.05s, tests 451ms, environment 0ms, prepare 24ms)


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

[4c/6] verify-variant-coverage --source-only (IR resolvability; asset existence is the provisioned machine's proof)(B
▶ Variant coverage — 79 episode IR(s), 0 clip(s) verified.

Warnings (3) — not blocking:
  [warn] 902 · intro-humanrod-01: 'humanrod' variant 'intro' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=intro
  [warn] 902 · observe-humanrod-02: 'humanrod' variant 'closing' resolves by convention, not in HumanrodRegistry.ts. Seed it with: make new-video-variant CHARACTER=humanrod VARIANT=closing
  [warn] 943 · show-hudclip-01: 'hudclip' variant 'job-spotlight-916' resolves by convention, not in HudclipRegistry.ts. Seed it with: make new-video-variant CHARACTER=hudclip VARIANT=job-spotlight-916
✓ Variant coverage complete

[5/6] viz-discovery audit (both packages)(B
viz-discovery: audit OK — package=packages/episode-visuals/src/infographics — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src — 10/10 primitives covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/diagrams — 2/2 primitives + 2/2 helpers covered.
viz-discovery: audit OK — package=packages/episode-visuals/src/notation — 7/7 primitives covered.

✓ verify complete: pre-push gates pass(B

Tips:
  - Agents: prefer dt agent-smoke for the fast loop.
  - Lighter compose: dt hygiene-check && npm run typecheck && dt lint-ci && npm test
````

`push.log` completed exit0. 86336 bytes; SHA256 `988e50891540ec269d5c52ba70557f09439a3ccfba1bec5d9b54cf7276889c23`. Final100 lines below (implementer attestation).

## push.log

````text


> @sa/screenwriter@0.1.0 typecheck
> tsc -p tsconfig.json --noEmit


> @sa/screenwriter@0.1.0 test
> vitest run


 RUN  v3.2.7 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/screenwriter

 ✓ tests/checks.test.ts (11 tests) 3ms
 ✓ tests/citation-gate.test.ts (7 tests) 2ms
 ✓ tests/contracts.test.ts (2 tests) 7ms
 ✓ tests/catalog.test.ts (17 tests) 43ms
 ✓ tests/compile.test.ts (5 tests) 28ms
 ✓ tests/fixture-showcase.test.ts (6 tests) 32ms

 Test Files  6 passed (6)
      Tests  48 passed (48)
   Start at  17:39:47
   Duration  391ms (transform 249ms, setup 0ms, collect 586ms, tests 115ms, environment 0ms, prepare 194ms)


> @sa/sfx@0.1.0 test
> vitest run


 RUN  v1.6.1 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/sfx

 ✓ src/index.test.ts  (20 tests) 5ms

 Test Files  1 passed (1)
      Tests  20 passed (20)
   Start at  17:39:48
   Duration  145ms (transform 29ms, setup 0ms, collect 35ms, tests 5ms, environment 0ms, prepare 25ms)


> @sa/studio@0.4.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/studio

 ✓ tests/unit/postiz-watcher.test.ts (5 tests) 881ms
   ✓ PostizWatcher — ASK1 rider: manifest write-stability > waits for the manifest to stop changing before treating it as ready (does not read a half-written manifest)  374ms
 ✓ tests/unit/watcher.test.ts (3 tests) 852ms
 ✓ tests/unit/postiz-completeness.test.ts (10 tests) 237ms
 ✓ tests/unit/voice-loader.test.ts (8 tests) 19ms
 ✓ tests/unit/character-loader.test.ts (10 tests) 11ms
 ✓ tests/unit/postiz-idempotency.test.ts (7 tests) 7ms
 ✓ tests/unit/cache-key-and-cache.test.ts (20 tests) 6ms
 ✓ tests/unit/postiz-scheduler.test.ts (7 tests) 4ms
 ✓ tests/unit/distribution-media.test.ts (1 test) 3ms
 ✓ tests/unit/postiz-manifest.test.ts (16 tests) 2ms
 ✓ tests/unit/distribution-buffer.test.ts (2 tests) 2ms
 ✓ tests/unit/prosody-markup.test.ts (11 tests) 0ms

 Test Files  12 passed (12)
      Tests  100 passed (100)
   Start at  17:39:48
   Duration  2.45s (transform 117ms, setup 0ms, collect 307ms, tests 2.02s, environment 0ms, prepare 25ms)


> @sa/voice@0.0.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/voice

 ✓ src/adapters/tts-rime.resolve.test.ts (4 tests) 2ms
 ✓ src/catalog/rime-catalog.test.ts (3 tests) 8ms

 Test Files  2 passed (2)
      Tests  7 passed (7)
   Start at  17:39:51
   Duration  166ms (transform 28ms, setup 0ms, collect 39ms, tests 9ms, environment 0ms, prepare 54ms)


> @ducktyper/zeo-creator-adapter@0.1.0 test
> vitest run


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/zeo-creator-adapter

 ✓ test/adapter.test.ts (11 tests) 50ms

 Test Files  1 passed (1)
      Tests  11 passed (11)
   Start at  17:39:51
   Duration  261ms (transform 40ms, setup 0ms, collect 70ms, tests 50ms, environment 0ms, prepare 26ms)

remote: 
remote: Create a pull request for 'codex/autonomous-episode-contract' on GitHub by visiting:        
remote:      https://github.com/rodriveracom/ducktyper/pull/new/codex/autonomous-episode-contract        
remote: 
To github.com:rodriveracom/ducktyper.git
 * [new branch]        codex/autonomous-episode-contract -> codex/autonomous-episode-contract
branch 'codex/autonomous-episode-contract' set up to track 'origin/codex/autonomous-episode-contract'.
````

## Current PR metadata / CI snapshot

````json
{
  "baseRefOid": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
  "headRefOid": "370c0586b4275e365035547b42454ec272081558",
  "number": 178,
  "reviewDecision": "REVIEW_REQUIRED",
  "statusCheckRollup": [
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/pr/ducktyper",
      "startedAt": "2026-09-21T16:40:24Z",
      "state": "PENDING",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/68/1"
    }
  ],
  "url": "https://github.com/rodriveracom/ducktyper/pull/178"
}
````
