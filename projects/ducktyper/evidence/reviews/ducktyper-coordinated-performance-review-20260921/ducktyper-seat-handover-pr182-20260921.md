# Ducktyper seat handover — current delta and next actions

Snapshot: 2026-09-21T21:04:02.713701+00:00
Issue: org-zeroemployeeorg #721
Only open implementation target: https://github.com/rodriveracom/ducktyper/pull/182
Head: `e56340ec41a54b6a56feac7fb770729dd27754b9`
Base: `ec504b8c614e3c40268d6739ee83dbaa16be984f` (merged PR181)

## Elders: review only these points

This file supersedes the bulky PR182 review packet as the current entry point. The exact **PR182-only diff** is at the end; accepted PR179–181 implementations are not repeated.

1. **Inventory authority and omissions:** `checkPrimitiveInventory` uses the trusted run binding, compares the packet copy, and requires evidence membership to match. A packet cannot omit an unregistered occurrence while supplying otherwise passing measurements.
2. **Conservative coverage:** the comic adapter returns `render-requests-only`, never `complete`. Those opaque request records are NOT painted primitives. Is that explicit limit and mandatory HOLD the right boundary for this foundation?
3. **Cross-surface effect:** video adapters do not supply trusted inventory yet, so they now acquire an explicit configuration HOLD. Existing qualification, applicability and numeric thresholds are unchanged.

No verdict on PR182 has been received at this snapshot. No review of the accepted foundation is requested. On subsequent revisions, send only the diff since the last reviewed head, new evidence, and the specific points requiring attention.

## Successor: resume here

1. Read the newest comments in #721 before changing code; do not infer a verdict from the operator saying the elders spoke. The latest actual verdict currently accepts PR181 at `3d576b14` (comment5767072686).
2. Work in the existing checkout below. It is clean on `codex/comic-trusted-inventory`, head `e56340ec41a54b6a56feac7fb770729dd27754b9`. PR182 is open and mergeable, but needs independent review, GitHub approval and exact-head CI. Reuse this PR for fixes; avoid a stack of competing PRs.
3. Pipeline85 is **pending; no lane has started** at the snapshot. The last observer log showed main pipeline84 waiting. Recheck provider and trusted `ci/zeo/ducktyper` status; pending is not failure or success. Never manufacture an empty commit or retry a pipeline to obtain green.
4. Respond to the review with a focused delta in one flat Markdown file and one short issue message. Update/supersede the current entry point rather than reposting old evidence. Keep the accepted heads and evidence as historical records, not repeated review requests.
5. After PR182 is accepted and merged, start the next bounded implementation from fresh origin/main: renderer-owned painted-primitive enumeration and dependency provenance. Do not label this request-only inventory complete. Follow with aggregation/clean attribution, qualification corpora and independent raster checkers.

The operator explicitly requested this handover. No new implementation is being started during handover. No local render, test, push or other shell job remains running from this seat. Provider pipelines and the installed observer are external ongoing services.

## What has landed

- PR179 consolidated the formerly scattered production changes and AEC foundation. The superseded PRs were closed. Merged before PR180.
- PR180 added all 52 threshold binding directions (`min`, `max`, `band`) and separated configuration holds from repairable threshold holds. Merged as `be4e0f806034ab45172cbeb1b605bb29d450a003`.
- PR181 added completed comic PNG receipts, input capture, format applicability (24 static required / 28 exempt; all 52 video checks), observe/decide CLI adapters, Zod in the verifier digest, and rejection of stale/missing packet analyzer identities. Its final reviewed head was `3d576b140966dc573912d0faaceef7e736d6e0bf`; pipeline82 and trusted qualification passed and GitHub approved. Merged as `ec504b8c614e3c40268d6739ee83dbaa16be984f`.
- PR181 acceptance: issue721 comment5767072686. Its final archival status entry is comment5766533996. Do not reopen accepted applicability or receipt questions without a new defect.

## PR182 behavior and limitations

Five files changed, 217 insertions / 8 deletions. `TrustedPrimitiveInventory` is optional on the TypeScript run binding for compatibility, but absence causes a runtime configuration HOLD. It carries coverage, source digest, collector digest and entries (occurrence ID, kind, JSON pointer, definition digest, slide indices). Validation rejects missing/invalid/duplicate identities and invalid frame bounds. Packet inventory must equal the trusted inventory; evidence IDs must match its membership. Primitive qualification checks still run.

`readComicSlideReceipt` derives one entry per verified captured request, IDs `render-request:0`, etc. Source paths `/0`, `/1`, etc. address the raw input array. `sourceDigest` is the exact input-file hash; `definitionDigest` is the canonical request hash; `collectorDigest` is the verifier identity. Zod passthrough preserves future request options in definition hashes. These records bind content, not a visual-quality verdict. Definition hashes confer no qualification.

Production coverage is always `render-requests-only`. Only synthetic tests provide complete coverage. Authored content alone misses browser-added chrome, title/CTA overlays, background internals, outro defaults, fonts and assets. The complete painted inventory and its dependency closure are **not implemented**. No geometric bounds, independent quality measurements or visibility inference were added. This PR establishes the admission boundary, not the entire inventory collector.

On the retained real deck, 3 request entries yield HOLD with 68 configuration findings (previously 66): incomplete trusted coverage and absent evidence membership add two. The packet matches its trusted inventory, so there is no binding mismatch. Raw observe success is integrity success only. Publishing remains disabled for all real outputs.

## Operator decisions that persist

- Production starts with **9:16 shorts and comic slides**. 16:9 long-form is later.
- A held primary must use a verified fallback for its slot. An empty verified reserve must never cause unverified publication; the elders require a missed-slot/top-priority finding until the reserve exists.
- No benchmark episode was supplied. Do not invent one or claim one was approved.
- No checker, primitive or safe-zone profile is qualified. The fallback bank is not ready. The no-delay launch requirement is not yet operationally satisfied.
- One coherent PR at a time. Elders see only what is presented through the ticket. Use short summaries linking flat `.md` files; **diffs and attention points**, not repeated whole-source dossiers.
- No autonomous reviewer bot or branch-protection changes have been authorized. Advisory acceptance does not itself satisfy GitHub approval.

## Required next work retained from the elders

Before qualifying any check:
- Complete primitive inventory from a trusted receipt-bound collector, including renderer-owned/default elements and dependency versions; packet authors cannot choose omissions.
- Define per-check aggregation. Clean measurements may have empty offending-frame attribution; whole-output measurements may have empty primitive attribution, under explicit semantics.
- Per-defect seeded minima and archive validation, including 14px bleed, bubble on face, 8px text, audio dip, three-frame flash; independent raster tests and at least 20 clean examples for false-alarm qualification.
- LinkedIn safe-zone and display-scale profile; no source-pixel-only x-height qualification. Add a separate static text-overload measure; do not reinterpret video reading rate.
- Static D10 continuity is between consecutive slides, including facing/screen direction. Q3 depth needs declared-in-source plus raster confirmation; far/near ratios are far divided by near. Audio offsets are absolute magnitudes. Q4 palette clusters may later need a band.
- Independent raster checkers must not reuse receipt internals as their quality verdict. Target D1–D5, D10/D11 plus applicable static craft; applicability alone qualifies nothing.

Later executor/publisher:
- Copy verified bytes into a content-addressed store at decision time and publish exactly those bytes; do not re-read mutable render directories.
- Lock recovery needs host/PID/process-start identity and liveness proof, no timeout declaring completion. Until then abandon interrupted run directories and render fresh ones.
- Slot ownership, reserve sized to repair window, durable attempt ledger, and bounded evidence recollection distinct from render repair.
- Nonblocking test noted on PR181: explicitly exercise a missing trusted `receiptVerifierDigest`; the current guard already rejects it by inspection.

## Workspace and commands

Real checkout: `/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes`
User-facing cwd `/Users/rodbot/code/zeroemployeeorg/ducktyper` is a **bare repo**. Do not change its HEAD/config to make it a checkout.
Branch: `codex/comic-trusted-inventory`
Node: `/Users/rodbot/.nvm/versions/node/v24.19.0/bin`
Media: `/Users/rodbot/Documents/SA_Media`

Read AGENTS.md and `.claude/WORK-REPO.md` in the checkout. Use `dt`; run full `npx dt verify` before commits, and keep normal hooks. Fresh worktrees require `dt worktree-provision`. Never commit media, generated caches or package dist. Do not introduce writers-room imports into render packages or new legacy `@sa/brand` engine imports. No subagents were used or left active.

```sh
cd /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes
export PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH
git status --short
gh pr view 182 --repo rodriveracom/ducktyper --json state,headRefOid,reviewDecision,statusCheckRollup
npx vitest run packages/run-contract/test/autonomous.test.ts packages/run-contract/test/comicSlideReceipt.test.ts packages/cli/tests/comic-slide-autonomy.test.ts
# After actual implementation changes, before commit:
npx dt verify
```

Relevant code: `packages/run-contract/src/autonomous.ts`, `comicSlideReceipt.ts`; `packages/cli/src/commands/comicSlideAutonomy.ts`; `packages/covers/src/protocolCarousel/render.ts`.
Renderer enumeration starts at `packages/image/src/renderer/entry.tsx` (title/CTA/outro), `packages/comic-slides/src/compositions/ComicSlideCore.tsx` (chrome/layout), `PanelCore.tsx` (background/characters/dialogue/SFX/caption), and `packages/comic-primitives` (actual kernels/defaults). Docs: `docs/autonomy/COMIC_SLIDE_ADMISSION.md`, `AUTONOMOUS_EPISODE_CONTRACT.md`, plus CLI/render/brand specs required by AGENTS.md.

## Local evidence and reproducibility

Current evidence root: `/Users/rodbot/Documents/SA_Media/recon/comic-trusted-inventory-20260921`
- `focused.log`: 104 tests pass (88 AEC, 15 receipt, 1 CLI integration).
- `verify.log`, `commit.log`, `push.log`: all passed.
- `final-packet.json`, `final-decision.json`, `final-observe.stdout.json`, `final-decide.stdout.json`, `final-replay.stdout.json`: final real-deck proof; decide and replay JSON identical.
- Earlier `packet.json` / `decision.json` were preliminary before the source pointer changed to `/0`; use **final** files.
- `pr.json` / `checks.json`: snapshots, re-fetch for current state.
- `ducktyper-trusted-inventory-review-20260921.md`: historical 81KB whole-source dossier. Do not resend it; use this diff handover.

Prior evidence root: `/Users/rodbot/Documents/SA_Media/recon/comic-admission-20260921`
Real PNG deck: `rendered-deck-pngjs/carousel.receipt.json`, with `carousel.inputs.json`, manifest and 3 actual 1080x1080 PNGs (cover, body, outro). Text-only fixture used the production Playwright renderer; no visual checker is qualified. No new render was needed for PR182.
Original `001-memory-architecture` run failed its existing missing `mator/working` anchor; do not claim it passed. Failed rerender invalidation and PNG corruption/missing/swap/symlink/APNG refusal evidence is retained in the prior root.

To re-observe/replay, use the real receipt above and NEW output paths (`--output` refuses overwrite). `dt comic-slides-observe` exits0; `dt comic-slides-autonomy-decide` exits1 for HOLD. A stale verifier packet exits3 and must be recollected. Source/Node/dependency changes alter verifier identity. Do not copy old success claims to a new digest.

## CI operations and prior failure recovery

Provider: Woodpecker, repo21; current pipeline85. Trusted required check: `ci/zeo/ducktyper`.
Runtime root: `/Users/rodbot/.local/share/zeo/ducktyper-ci-migration-20260919/server-runtime`
Observer binary: sibling `qualified-ci-integration/zeo-darwin-arm64`
Service: `org.zeroemployee.zeo.ci.server.ducktyper.20260919`
Logs: sibling `server-launchd.stdout` / `.stderr`.
Read-only helper: `python3 /tmp/ducktyper-pr168-ci.py 85` (never use its retry flag). It saves provider JSON under `/Users/rodbot/Documents/SA_Media/recon/coordinated-performance-20260921/revision-2/`.

Pipeline80 failed on the second private git fetch, then downstream setup failures. Pipeline82 later passed normally; no fetch bypass or credential exposure was introduced. If this recurs, investigate runner credentials, not test/checkout weakening.

The trusted observer previously hit active source capacity. It resumed after four signed terminal superseded records were archived under exclusive locks with every file hash compared before/after. Archive: sibling `terminal-archive-pr181-20260921-2031/manifest.json`; 1,933,185,058 bytes retained through 2026-12-22. Prior evidence root includes `ci-capacity-archive-manifest.json`. Current main/unfinished records were not archived. Do not increase quotas or delete evidence. Existing `/tmp/archive-ducktyper-terminal.py` verifies terminal receipts and preserves records; audit it before reuse and select only completed superseded heads, never current active ones.

If the observer is healthy, let its normal poll collect finished evidence. A `ci.github_source_observation_changed` hold in earlier history was cleared only after fresh source verification with `zeo ci server retry --runtime-root … --policy ducktyper-production-20260919-v2` and launchctl kickstart; that clears an observer hold, not a provider pipeline retry. Do not run this speculatively. Never reset rerun counts, skip required leaves, bypass approvals or force-push.

No credentials are embedded in this handover. Use installed authenticated tooling; never print token files.

## Current GitHub snapshot

```json
{
  "baseRefOid": "ec504b8c614e3c40268d6739ee83dbaa16be984f",
  "headRefOid": "e56340ec41a54b6a56feac7fb770729dd27754b9",
  "mergeable": "MERGEABLE",
  "number": 182,
  "reviewDecision": "REVIEW_REQUIRED",
  "state": "OPEN",
  "statusCheckRollup": [
    {
      "__typename": "StatusContext",
      "context": "ci/woodpecker/pr/ducktyper",
      "startedAt": "2026-09-21T21:00:03Z",
      "state": "PENDING",
      "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/85/1"
    }
  ],
  "url": "https://github.com/rodriveracom/ducktyper/pull/182"
}
```

## Retained local validation hashes

- `focused.log`: 477 bytes, SHA256 `6ab1793c8935c991eb11967b586baddf20501f9fbb464e97c4a88f9c132f558c`.
- `verify.log`: 101037 bytes, SHA256 `1079471b1bd37ba8c1b91833183d98ed2a392090054f015d2d39d801703ab05a`.
- `commit.log`: 1493 bytes, SHA256 `6b792326ae749d642ff92482168520f32b2ec763cfe4aa4c306dc30b8e968426`.
- `push.log`: 90396 bytes, SHA256 `447ed6fcee831c40335667d3171227508dd1301edea0f5cb6bc63222cb972178`.
- `final-packet.json`: 2351 bytes, SHA256 `92be8643a020989226f8a09b3583e7c4b3fdb42c1780b665f3da9c907fa44ec5`.
- `final-decision.json`: 29143 bytes, SHA256 `624c304b6ed67334b655ad594129ecb89f5caf87bd24b790f55044376bf6c288`.

## Exact PR182 diff against merged PR181

```diff
diff --git a/docs/autonomy/COMIC_SLIDE_ADMISSION.md b/docs/autonomy/COMIC_SLIDE_ADMISSION.md
index a7565a3e..e06bf2c1 100644
--- a/docs/autonomy/COMIC_SLIDE_ADMISSION.md
+++ b/docs/autonomy/COMIC_SLIDE_ADMISSION.md
@@ -120,3 +120,32 @@ The following remain prerequisites for qualification or the later executor:
 The steward approved pngjs 7.0.0; its 6.x type package needs drift monitoring.
 The verifier digest also binds the installed Zod version. This changes observation
 identity, so existing packets must be recollected before admission.
+
+## Receipt-derived request inventory and admission
+
+Observation now includes `primitiveInventory`, copied from the verified receipt
+adapter into the trusted run binding. Each captured render request has a stable
+`render-request:<index>` ID, request kind, source path, canonical definition digest
+and its zero-based slide index. The inventory binds the raw input-file digest and
+collector/verifier digest. Request extension fields are retained in definition
+hashes; the collector does not drop unknown options and pretend they were absent.
+
+This is explicitly `render-requests-only` coverage, not a complete inventory of
+painted primitives. Browser-owned chrome, title and CTA overlays, backgrounds,
+outro defaults, fonts and asset internals still need independent enumeration.
+Request records are opaque roots for that future expansion, not qualified visual
+primitives and not a reason to exempt any check.
+
+The shared evaluator now requires a trusted inventory on every surface. Missing
+inventories (including the current video adapter), invalid inventories and
+incomplete coverage hold as configuration findings. The packet's inventory must
+match the trusted copy exactly, and its evidence primitive IDs must match the
+trusted membership. Omitting an unregistered primitive cannot hide it. Existing
+primitive qualification checks still apply. Only a trusted collector may eventually
+supply `complete`; a packet cannot promote its own coverage. Synthetic unit fixtures
+use explicitly complete test inventories, never production qualification.
+
+This closes the packet-owned inventory admission loophole while leaving production
+HOLD in place. Next work is renderer-owned painted-primitive enumeration with
+versioned source/asset dependencies, followed by aggregation/attribution contracts
+and independent raster measurement. No complete painted inventory is claimed here.
diff --git a/packages/run-contract/src/autonomous.ts b/packages/run-contract/src/autonomous.ts
index dc8e4df7..d1cf0bea 100644
--- a/packages/run-contract/src/autonomous.ts
+++ b/packages/run-contract/src/autonomous.ts
@@ -56,7 +56,21 @@ export interface AutonomousContract {
   primitives: { id: string; qualificationDigest: string }[];
   checks: AutonomousCheck[];
 }
+export interface TrustedPrimitiveInventory {
+  coverage: "complete" | "render-requests-only";
+  sourceDigest: string;
+  collectorDigest: string;
+  entries: {
+    id: string;
+    kind: string;
+    sourcePath: string;
+    definitionDigest: string;
+    frames: number[];
+  }[];
+}
 export interface AutonomousRunBinding {
+  primitiveInventory?: TrustedPrimitiveInventory;
+
   surface?: "episode-video" | "comic-slides";
   format?: string;
   runId: string;
@@ -217,6 +231,7 @@ export function decideAutonomousEpisode(
     (check) => !table || table[check.id] === "required",
   );
   const primitives = list(evidence.primitives).map(row);
+  checkPrimitiveInventory(packet, expected, primitives, add);
   if (
     primitives.length === 0 ||
     new Set(primitives.map((p) => p.id)).size !== primitives.length
@@ -266,6 +281,52 @@ type Report = (
   check?: AutonomousCheck,
   sample?: Record<string, unknown>,
 ) => void;
+function checkPrimitiveInventory(
+  packet: Record<string, unknown>,
+  expected: AutonomousRunBinding,
+  primitives: Record<string, unknown>[],
+  add: Report,
+) {
+  const inventory = expected.primitiveInventory;
+  if (!inventory) {
+    add("primitives", "trusted-primitive-inventory-missing");
+    return;
+  }
+  const entries = inventory.entries;
+  if (
+    !sha(inventory.sourceDigest) ||
+    !sha(inventory.collectorDigest) ||
+    !Array.isArray(entries) ||
+    entries.length === 0 ||
+    entries.some(
+      (e) =>
+        !e ||
+        typeof e.id !== "string" ||
+        !e.id ||
+        typeof e.kind !== "string" ||
+        !e.kind ||
+        typeof e.sourcePath !== "string" ||
+        !e.sourcePath ||
+        !sha(e.definitionDigest) ||
+        !Array.isArray(e.frames) ||
+        e.frames.length === 0 ||
+        e.frames.some(
+          (f) => !Number.isInteger(f) || f < 0 || f >= expected.frameCount,
+        ),
+    ) ||
+    new Set(entries.map((e) => e.id)).size !== entries.length
+  ) {
+    add("primitives", "trusted-primitive-inventory-invalid");
+    return;
+  }
+  if (inventory.coverage !== "complete")
+    add("primitives", "trusted-primitive-inventory-incomplete");
+  if (contentHash(packet.primitiveInventory ?? null) !== contentHash(inventory))
+    add("primitives", "primitive-inventory-binding-mismatch");
+  const ids = primitives.map((p) => p.id);
+  if (ids.length !== entries.length || entries.some((e) => !ids.includes(e.id)))
+    add("primitives", "primitive-inventory-membership-mismatch");
+}
 function validatePolicy(policy: AutonomousContract) {
   if (policy.schemaVersion !== "ducktyper-autonomous-episode-contract/0")
     throw new TypeError("Unsupported AEC schema");
diff --git a/packages/run-contract/src/comicSlideReceipt.ts b/packages/run-contract/src/comicSlideReceipt.ts
index 2767425f..5a976457 100644
--- a/packages/run-contract/src/comicSlideReceipt.ts
+++ b/packages/run-contract/src/comicSlideReceipt.ts
@@ -42,14 +42,16 @@ const manifestSchema = z.object({
 });
 const inputSchema = z
   .array(
-    z.object({
-      kind: z.enum(["comic-slide", "comic-outro"]),
-      props: z.unknown(),
-      width: positive,
-      height: positive,
-      frame: z.number().int().nonnegative().optional(),
-      outputFormat: z.literal("png").optional(),
-    }),
+    z
+      .object({
+        kind: z.enum(["comic-slide", "comic-outro"]),
+        props: z.unknown(),
+        width: positive,
+        height: positive,
+        frame: z.number().int().nonnegative().optional(),
+        outputFormat: z.literal("png").optional(),
+      })
+      .passthrough(),
   )
   .min(1)
   .max(100);
@@ -156,6 +158,7 @@ async function collect(root: string) {
   )
     throw new Error("Carousel dimensions must be uniform");
   return {
+    inputs,
     manifest,
     manifestDigest: hashBytes(manifestBytes),
     inputsDigest: hashBytes(inputsBytes),
@@ -236,7 +239,22 @@ export async function readComicSlideReceipt(receiptPath: string) {
   if (existsSync(join(root, LOCK)) || !readLocal(root, RECEIPT).equals(bytes))
     throw new Error("Carousel changed during verification");
   const receiptDigest = hashBytes(bytes);
+  // Request coverage is deterministic, but not a complete painted-primitive
+  // inventory: browser defaults/overlays and transitive assets remain unresolved.
+  const primitiveInventory = {
+    coverage: "render-requests-only" as const,
+    sourceDigest: collected.inputsDigest,
+    collectorDigest: verifierDigest,
+    entries: collected.inputs.map((input, index) => ({
+      id: `render-request:${index}`,
+      kind: input.kind,
+      sourcePath: `/${index}`,
+      definitionDigest: contentHash(input),
+      frames: [index],
+    })),
+  };
   const binding = {
+    primitiveInventory,
     surface: "comic-slides" as const,
     format: receipt.format,
     runId: receipt.runId,
@@ -257,6 +275,7 @@ export async function readComicSlideReceipt(receiptPath: string) {
     receiptDigest,
     analyzerDigest: verifierDigest,
     slides: receipt.slides,
+    primitiveInventory,
   };
   return { receipt, receiptDigest, binding, observation };
 }
diff --git a/packages/run-contract/test/autonomous.test.ts b/packages/run-contract/test/autonomous.test.ts
index 11920482..d17076e2 100644
--- a/packages/run-contract/test/autonomous.test.ts
+++ b/packages/run-contract/test/autonomous.test.ts
@@ -14,6 +14,20 @@ const INVALID_THRESHOLD = "threshold-unconfigured-or-invalid";
 const PRIMITIVE = "test-primitive";
 const hash = `sha256:${"a".repeat(64)}`;
 const binding: AutonomousRunBinding = {
+  primitiveInventory: {
+    coverage: "complete",
+    sourceDigest: hash,
+    collectorDigest: hash,
+    entries: [
+      {
+        id: PRIMITIVE,
+        kind: "synthetic-test-only",
+        sourcePath: "/test",
+        definitionDigest: hash,
+        frames: [4],
+      },
+    ],
+  },
   runId: "run-1",
   episode: "episode-1",
   receiptDigest: hash,
@@ -51,6 +65,7 @@ function fixture() {
     };
   }
   const packet = {
+    primitiveInventory: structuredClone(binding.primitiveInventory),
     schemaVersion: "ducktyper-episode-observation/1",
     runId: binding.runId,
     episode: binding.episode,
@@ -429,3 +444,59 @@ describe("trusted output applicability", () => {
     expect(() => verdict(h)).toThrow(/applicability/);
   });
 });
+
+describe("trusted primitive inventory admission", () => {
+  it("does not accept a packet's self-declared inventory without a trusted source", () => {
+    const f = fixture();
+    const unbound = { ...binding };
+    delete unbound.primitiveInventory;
+    const result = decideAutonomousEpisode(f.packet, unbound, 0, f.policy);
+    expect(
+      result.findings.some(
+        (x) => x.reason === "trusted-primitive-inventory-missing",
+      ),
+    ).toBe(true);
+  });
+  it("cannot promote request coverage to complete inside the packet", () => {
+    const f = fixture();
+    const result = decideAutonomousEpisode(
+      f.packet,
+      {
+        ...binding,
+        primitiveInventory: {
+          ...binding.primitiveInventory!,
+          coverage: "render-requests-only",
+        },
+      },
+      0,
+      f.policy,
+    );
+    expect(result.findings.map((x) => x.reason)).toContain(
+      "trusted-primitive-inventory-incomplete",
+    );
+    expect(result.findings.map((x) => x.reason)).toContain(
+      "primitive-inventory-binding-mismatch",
+    );
+  });
+  it("refuses an omitted primitive even if remaining measurements pass", () => {
+    const f = fixture();
+    const trusted = structuredClone(binding);
+    trusted.primitiveInventory!.entries.push({
+      ...trusted.primitiveInventory!.entries[0],
+      id: "unregistered-but-present",
+    });
+    f.packet.primitiveInventory = structuredClone(trusted.primitiveInventory);
+    const result = decideAutonomousEpisode(f.packet, trusted, 0, f.policy);
+    expect(result.findings.map((x) => x.reason)).toEqual([
+      "primitive-inventory-membership-mismatch",
+    ]);
+    expect(result.decision).toBe("HOLD");
+  });
+  it("refuses substituted definitions under the same primitive ID", () => {
+    const f = fixture();
+    f.packet.primitiveInventory!.entries[0].definitionDigest = `sha256:${"b".repeat(64)}`;
+    expect(verdict(f).findings.map((x) => x.reason)).toContain(
+      "primitive-inventory-binding-mismatch",
+    );
+  });
+});
diff --git a/packages/run-contract/test/comicSlideReceipt.test.ts b/packages/run-contract/test/comicSlideReceipt.test.ts
index 32b75914..d148a557 100644
--- a/packages/run-contract/test/comicSlideReceipt.test.ts
+++ b/packages/run-contract/test/comicSlideReceipt.test.ts
@@ -72,12 +72,41 @@ describe("completed static-deck receipt", () => {
       width: 16,
       height: 12,
     });
+    expect(a.binding.primitiveInventory.coverage).toBe("render-requests-only");
+    expect(
+      a.binding.primitiveInventory.entries.map((e) => [e.id, e.kind, e.frames]),
+    ).toEqual([
+      ["render-request:0", "comic-slide", [0]],
+      ["render-request:1", "comic-outro", [1]],
+    ]);
+    expect(a.observation.primitiveInventory).toEqual(
+      a.binding.primitiveInventory,
+    );
+    expect(a.binding.primitiveInventory.sourceDigest).toBe(
+      a.receipt.inputsDigest,
+    );
     expect(a.observation.slides.map((s) => s.index)).toEqual([0, 1]);
     expect(a.observation.slides[0].digest).not.toBe(
       a.observation.slides[1].digest,
     );
     expect(await readComicSlideReceipt(f.receipt)).toEqual(a);
   });
+  it("binds request extension fields without stripping them from definitions", async () => {
+    const f = await fixture();
+    const before = await readComicSlideReceipt(f.receipt);
+    Object.assign(f.inputs[0], { futureRenderOption: { opacity: 0.2 } });
+    await withComicSlideRun(f.root, () =>
+      writeComicSlideReceipt(f.root, f.inputs),
+    );
+    const after = await readComicSlideReceipt(f.receipt);
+    expect(
+      after.binding.primitiveInventory.entries[0].definitionDigest,
+    ).not.toBe(before.binding.primitiveInventory.entries[0].definitionDigest);
+    expect(after.binding.primitiveInventory.entries[0].sourcePath).toBe("/0");
+    expect(after.binding.primitiveInventory.coverage).toBe(
+      "render-requests-only",
+    );
+  });
   it.each([
     "changed",
     "missing",

```
