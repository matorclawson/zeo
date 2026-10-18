# PR176: visible authored performance findings in Studio

PR: https://github.com/rodriveracom/ducktyper/pull/176
Exact standalone head: **da8c456bfe8dc5b3cdc16fb594f046329bfa0024**
Base main: **6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606**
Scope: four frontend/test files and one documentation paragraph. No renderer, observer, schema or pipeline change.

## Trigger and result

The real negative-control platform movie contains three failed motion findings (two160px support drifts and a160px carry jump). The old Studio Evidence view did not render packet.performance/contracts at all. A real browser baseline confirms zero performance summaries while showing the movie.

Studio now displays failed/passed/unknown/not-applicable counts, an expandable failure-first list, recorded measurements and authored limits, and buttons to the current source. The list scrolls within a bounded height. Empty evidence is described as unmeasured; it is not shown as passing. Tiny values use four significant digits rather than silently becoming exact zero. Missing/nonfinite measurements say not recorded. Source links are explicitly current-source navigation; historical results are not rewritten when source changes. Overall qualification remains the packet's UNKNOWN.

For the actual negative packet the UI shows **3 failed /12 passed** and the160px errors. Opening the list makes zero additional observation requests. A compact source round trip preserves the exact run/frame URL. Navigating to the repaired packet shows **0 failed /15 passed**, with no stale negative counts. Desktop1440×1000 and compact390×844 have no page errors or horizontal overflow. Screenshot inspection confirms the visible failing values and limits.

## Validation and provenance

Five focused SSR/formatter tests passed: distinct statuses including cuts/unknown, no false pass for empty data, bound stress limits/minimum, worst boundary values with units/limits, and absent/nonfinite values. Full dt verify passed both on this standalone main-based candidate and on the combined overnight backend. Normal pre-push passed. Initial lint correctly rejected exporting a helper from a fast-refresh component; moving it to the library module fixed that warning. No suppressed warning or skipped check.

The final browser probe ran against clean local combined commit **1347faabd636bf67105a57b2c51798fa9bc56cde**, whose parent is the previously reported integrated engine d7894c53919b9d97cd43cd0536302afda09392f0. The four frontend/test files are byte-identical to this standalone PR; their hashes appear below. The browser backend includes the moving-support study so it can serve the actual historical packets. This is not represented as a browser run of the entire standalone backend tree. The standalone full gate passed independently.

Negative movie:991-fixture-moving-support/20260921054658, packet e824ee0b8c1f382cccfdd87e8d08aaf7648e00944e330dc6042ae0e3596bcf5e, frame59. Repaired movie:991/20260921054901, packet22b3a69e6b513795457ca5e8ece970b0b1f50a9bc0f8a25d9c6443cd8b55d4db. Those movie identities remain the earlier clean d789 engine, not this UI revision.

This surfaces measured declared constraints; it does not add artistic, painted-contact, balance, gait or listening qualification. The list is not a new analyzer and never resolves a rig. Local screenshots/probes are retained at SA_Media/recon/overnight-20260921/performance-ui; local pixels are not remotely accessible through these paths. Hosted CI and independent review are pending at filing.

## Before and after browser records
```json
{
  "mode": "before",
  "link": "#evidence=zero-employee/20260921054658/e824ee0b8c1f382cccfdd87e8d08aaf7648e00944e330dc6042ae0e3596bcf5e/59",
  "performanceSummaries": 0,
  "pageErrors": [],
  "overflow": 0,
  "extraRequestsWhenOpening": 0
}

{
  "mode": "after",
  "link": "#evidence=zero-employee/20260921054658/e824ee0b8c1f382cccfdd87e8d08aaf7648e00944e330dc6042ae0e3596bcf5e/59",
  "performanceSummaries": 1,
  "pageErrors": [],
  "overflow": 0,
  "extraRequestsWhenOpening": 0,
  "sourceRoundTrip": true,
  "repairedSummary": "Performance checks: 0 failed · 15 passed · 0 unknown · 0 not applicable"
}
```

## Frontend byte parity
```json
{
  "standalone_head": "da8c456bfe8dc5b3cdc16fb594f046329bfa0024",
  "combined_browser_head": "1347faabd636bf67105a57b2c51798fa9bc56cde",
  "identical_files_sha256": {
    "apps/studio-web/src/app/components/EvidencePanel.tsx": "2da85258a38839533551726f4399aa589f96f716fed1118b51f62f06084e0098",
    "apps/studio-web/src/app/components/EvidencePerformance.tsx": "21e2cd91343f4cc72bf4b58e856f589b7e1ccc6e6b023ce298df613e14158899",
    "apps/studio-web/src/app/lib/performance-checks.ts": "514faac03ed85c02588a022bd3ca6c83814a5c63944e2756fc0f81b8b323f52d",
    "apps/studio-web/tests/performance-checks.test.ts": "68909bd7ba147e1b05f87e3bb116882b9f656118611a3f92037d2d2abf44d40e"
  }
}
```

## Complete standalone patch
```diff
diff --git a/apps/studio-web/src/app/components/EvidencePanel.tsx b/apps/studio-web/src/app/components/EvidencePanel.tsx
index 4e4072bb..be908e5c 100644
--- a/apps/studio-web/src/app/components/EvidencePanel.tsx
+++ b/apps/studio-web/src/app/components/EvidencePanel.tsx
@@ -8,6 +8,7 @@ import {
   type EvidenceSelection,
 } from "../lib/evidence-selection.js";
 
+import { EvidencePerformance } from "./EvidencePerformance.js";
 import { EvidenceComparison } from "./EvidenceComparison.js";
 
 type Run = {
@@ -272,6 +273,11 @@ export function EvidencePanel({
               {packet.analysis.artisticQuality}.
             </p>
           </details>
+          <EvidencePerformance
+            performance={packet.performance ?? []}
+            qualification={packet.analysis.performanceQualification}
+            onSource={onSource}
+          />
           {frame && run && (
             <>
               <label>
diff --git a/apps/studio-web/src/app/components/EvidencePerformance.tsx b/apps/studio-web/src/app/components/EvidencePerformance.tsx
new file mode 100644
index 00000000..f577c9a7
--- /dev/null
+++ b/apps/studio-web/src/app/components/EvidencePerformance.tsx
@@ -0,0 +1,91 @@
+import type { ObservationPacket } from "@sa/render-cli/episode-observe";
+import { findingMeasurement, type Finding } from "../lib/performance-checks.js";
+
+const labels = {
+  pass: "Passed",
+  fail: "Failed",
+  unknown: "Unknown",
+  "not-applicable": "Not applicable",
+};
+const colors = {
+  pass: "text-green-700 dark:text-green-300",
+  fail: "text-red-700 dark:text-red-300",
+  unknown: "text-amber-700 dark:text-amber-300",
+  "not-applicable": "text-sa-muted",
+};
+
+export function EvidencePerformance({
+  performance,
+  qualification,
+  onSource,
+}: {
+  performance: ObservationPacket["performance"];
+  qualification: string;
+  onSource: (line: number, momentId: string | null) => void;
+}) {
+  const findings = performance.flatMap((group) =>
+    (group.contracts ?? []).map((finding) => ({
+      entity: group.entity,
+      finding,
+    })),
+  );
+  const priority = { fail: 0, unknown: 1, pass: 2, "not-applicable": 3 };
+  findings.sort(
+    (a, b) => priority[a.finding.status] - priority[b.finding.status],
+  );
+  if (!findings.length)
+    return (
+      <p className="text-xs text-sa-muted">
+        No authored performance checks recorded.
+      </p>
+    );
+  const count = (status: Finding["status"]) =>
+    findings.filter(({ finding }) => finding.status === status).length;
+  return (
+    <details
+      aria-label="Performance checks"
+      className="rounded border border-sa-border p-2 text-sm"
+    >
+      <summary className="cursor-pointer">
+        Performance checks:{" "}
+        <span className={count("fail") ? colors.fail : ""}>
+          {count("fail")} failed
+        </span>{" "}
+        · {count("pass")} passed · {count("unknown")} unknown ·{" "}
+        {count("not-applicable")} not applicable
+      </summary>
+      <p className="my-2 text-xs text-sa-muted">
+        Authored numeric checks for this render. Overall qualification:{" "}
+        {qualification}.
+      </p>
+      <ul className="max-h-80 space-y-3 overflow-y-auto">
+        {findings.map(({ entity, finding }) => (
+          <li key={`${entity}/${finding.id}`} className="break-words">
+            <div className="flex flex-wrap items-center gap-x-2">
+              <strong className={colors[finding.status]}>
+                {labels[finding.status]}
+              </strong>
+              <span>
+                {finding.momentId} · {finding.id}
+              </span>
+              {finding.sourceLine !== null &&
+                Number.isSafeInteger(finding.sourceLine) &&
+                finding.sourceLine > 0 && (
+                  <button
+                    type="button"
+                    className="underline"
+                    onClick={() =>
+                      onSource(finding.sourceLine!, finding.momentId)
+                    }
+                  >
+                    Current source
+                  </button>
+                )}
+            </div>
+            <p className="text-xs">{findingMeasurement(finding)}</p>
+          </li>
+        ))}
+      </ul>
+    </details>
+  );
+}
diff --git a/apps/studio-web/src/app/lib/performance-checks.ts b/apps/studio-web/src/app/lib/performance-checks.ts
new file mode 100644
index 00000000..960fe7e5
--- /dev/null
+++ b/apps/studio-web/src/app/lib/performance-checks.ts
@@ -0,0 +1,51 @@
+import type { ObservationPacket } from "@sa/render-cli/episode-observe";
+
+export type Finding = NonNullable<
+  ObservationPacket["performance"][number]["contracts"]
+>[number];
+const value = (input: unknown, unit: string) =>
+  typeof input === "number" && Number.isFinite(input)
+    ? `${Number(input.toPrecision(4))} ${unit}`
+    : "not recorded";
+
+export function findingMeasurement(finding: Finding): string {
+  if (typeof finding.reason === "string") return finding.reason;
+  const contract =
+    finding.contract !== null &&
+    typeof finding.contract === "object" &&
+    !Array.isArray(finding.contract)
+      ? (finding.contract as Record<string, unknown>)
+      : {};
+  if (finding.kind === "stance") {
+    const label =
+      finding.mode === "placement"
+        ? "Placement error"
+        : finding.mode === "support-relative-drift"
+          ? "Support-relative drift"
+          : "Drift";
+    return `${label}: ${value(finding.maximumDistancePixels, "px")} · limit ${value(finding.tolerancePixels, "px")}`;
+  }
+  if (finding.kind === "gaze")
+    return `Angle error: ${value(finding.maximumAngleDegrees, "°")} · limit ${value(finding.toleranceDegrees, "°")}`;
+  if (finding.kind === "gesture-stress")
+    return `Stress offset: ${value(finding.maximumOffsetFrames, "frames")} · limit ${value(contract.maxOffsetFrames, "frames")} · excursion ${value(finding.excursionPixels, "px")} · minimum ${value(contract.minExcursionPixels, "px")}`;
+  if (finding.kind === "carry" && Array.isArray(finding.measurements)) {
+    const values = finding.measurements as {
+      jumpPixels?: unknown;
+      velocityDeltaPixelsPerSecond?: unknown;
+    }[];
+    const maximum = (key: keyof (typeof values)[number]) => {
+      const numbers = values
+        .map((item) => item?.[key])
+        .filter(
+          (item): item is number =>
+            typeof item === "number" && Number.isFinite(item),
+        );
+      return numbers.length === values.length && numbers.length
+        ? Math.max(...numbers)
+        : null;
+    };
+    return `Boundary jump: ${value(maximum("jumpPixels"), "px")} · limit ${value(contract.maxJumpPixels, "px")} · velocity change ${value(maximum("velocityDeltaPixelsPerSecond"), "px/s")} · limit ${value(contract.maxVelocityDeltaPixelsPerSecond, "px/s")}`;
+  }
+  return "No numeric measurement recorded.";
+}
diff --git a/apps/studio-web/tests/performance-checks.test.ts b/apps/studio-web/tests/performance-checks.test.ts
new file mode 100644
index 00000000..a7d646d1
--- /dev/null
+++ b/apps/studio-web/tests/performance-checks.test.ts
@@ -0,0 +1,107 @@
+import { expect, it } from "vitest";
+import { createElement } from "react";
+import { renderToStaticMarkup } from "react-dom/server";
+import {
+  findingMeasurement,
+  type Finding,
+} from "../src/app/lib/performance-checks.js";
+import { EvidencePerformance } from "../src/app/components/EvidencePerformance.js";
+const finding = (values: Partial<Finding>): Finding => ({
+  id: "check",
+  kind: "stance",
+  momentId: "travel",
+  sourcePath: "episode.md",
+  sourceLine: 26,
+  status: "fail",
+  ...values,
+});
+it("keeps failed, unknown and intentional cuts distinct from passing checks", () => {
+  const contracts = [
+    finding({ id: "slip", maximumDistancePixels: 160, tolerancePixels: 0.5 }),
+    finding({
+      id: "held",
+      status: "pass",
+      maximumDistancePixels: 0,
+      tolerancePixels: 0.5,
+    }),
+    finding({ id: "missing", status: "unknown", reason: "Missing capture" }),
+    finding({
+      id: "cut",
+      kind: "cut",
+      status: "not-applicable",
+      reason: "Editorial cut",
+    }),
+  ];
+  const html = renderToStaticMarkup(
+    createElement(EvidencePerformance, {
+      performance: [
+        {
+          entity: "articulated:travel/performer",
+          rootDistancePixels: 160,
+          contracts,
+          status: "unknown",
+        },
+      ],
+      qualification: "UNKNOWN",
+      onSource: () => {},
+    }),
+  );
+  expect(html).toContain("1 failed");
+  expect(html).toContain("1 passed");
+  expect(html).toContain("1 unknown");
+  expect(html).toContain("1 not applicable");
+  expect(html).toContain("Overall qualification: UNKNOWN");
+  expect(html).toContain("160 px");
+  expect(html).toContain("limit 0.5 px");
+  expect(html).toContain("Missing capture");
+  expect(html).toContain("Editorial cut");
+});
+it("does not show an unmeasured render as passing", () => {
+  const html = renderToStaticMarkup(
+    createElement(EvidencePerformance, {
+      performance: [],
+      qualification: "UNKNOWN",
+      onSource: () => {},
+    }),
+  );
+  expect(html).toContain("No authored performance checks recorded");
+  expect(html).not.toContain("passed");
+});
+it("shows authored stress tolerances and excursion minimum from the bound contract", () => {
+  const text = findingMeasurement(
+    finding({
+      kind: "gesture-stress",
+      maximumOffsetFrames: 4,
+      excursionPixels: 20,
+      contract: { maxOffsetFrames: 2, minExcursionPixels: 50 },
+    }),
+  );
+  expect(text).toContain("4 frames");
+  expect(text).toContain("limit 2 frames");
+  expect(text).toContain("minimum 50 px");
+});
+it("summarizes the worst boundary measurements with delivery units and limits", () => {
+  const text = findingMeasurement(
+    finding({
+      kind: "carry",
+      measurements: [
+        { jumpPixels: 2, velocityDeltaPixelsPerSecond: 30 },
+        { jumpPixels: 160, velocityDeltaPixelsPerSecond: 0 },
+      ],
+      contract: { maxJumpPixels: 0.5, maxVelocityDeltaPixelsPerSecond: 1 },
+    }),
+  );
+  expect(text).toContain("160 px");
+  expect(text).toContain("30 px/s");
+  expect(text).toContain("limit 1 px/s");
+});
+it("does not invent missing or non-finite measurements", () => {
+  const text = findingMeasurement(finding({ maximumDistancePixels: NaN }));
+  expect(text).toContain("not recorded");
+  expect(text).not.toContain("NaN");
+  expect(
+    findingMeasurement(
+      finding({ status: "unknown", reason: "Singular support bone matrix" }),
+    ),
+  ).toBe("Singular support bone matrix");
+});
diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index e32e88cf..acc79885 100644
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -61,6 +61,14 @@ preview requires explicit experimental opt-in and stays UNKNOWN. The Evidence
 tab displays decoded final-output frames, source navigation, interval playback
 and the state recorded during the render. It verifies served artifact digests.
 
+The evidence view summarizes authored performance checks separately from overall
+qualification: failed, passed, unknown and not-applicable counts. Expanding the
+summary lists failures and unknowns first, with recorded measurements, authored
+limits and links to the current source. An empty or unmeasured packet is never
+presented as passing. Results belong to the selected historical render; editing
+current source does not rewrite its findings. Opening the list uses the already
+loaded packet and makes no additional observation request.
+
 ## Coordinated-performance audit
 
 The reference is the org IR bible draft v4 §§14.4–14.5 and painted-bounds design

```
