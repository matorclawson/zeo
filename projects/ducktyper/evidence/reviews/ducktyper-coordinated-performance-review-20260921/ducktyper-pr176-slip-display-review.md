# PR176 current Studio performance-findings review

Current standalone candidate `63a22683d6ff49950da75be04687ebbd868e8e1f` against main6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606. https://github.com/rodriveracom/ducktyper/pull/176

This supersedes da8c456b for current scope. That head's real3FAIL/12PASS stopped-rider browser proof and trusted pipeline56 remain historical. Complete standalone patch below; no engine/schema dependency is added.

## User-visible behavior

Studio previously displayed no authored performance findings even when the verified packet contained failures. The Evidence view now shows failed/passed/unknown/not-applicable counts, with failures and unknowns first. Native expandable details use a bounded scroll list. Each finding displays measured units and limits, plus the existing Current source action. Empty packets are not shown as passing. The historical run/frame link survives source navigation. Overall qualification remains UNKNOWN.

New in this revision: show optional accumulated-slip amount, budget and peak px/s independently of the stance displacement. A movie can pass its displacement limit while failing accumulated slip; the UI now explains that result. Old packets retain their previous text, and missing/non-finite values are labelled not recorded. No extra observation request is introduced.

## Validation

Six focused SSR/formatter tests, standalone full `dt verify` and normal pre-push passed. The six include failure/unknown/cut separation, empty-evidence honesty, stress/boundary units and limits, missing values, new-slip versus legacy text.

A real browser probe used the actual PR175new-head negative movie `20260921063252`, packet `c8bb58bed71adc412dda945bdc27a2a6557bf1493c45ef7eeffdeef7aa0035e0`, frame59. The view reports2FAILED/13PASSED and shows each sole's0.4px drift within0.5px alongside4px accumulated slip over0.5px, peak4px/s. Both1440×1000 and390×844 layouts were captured; compact screenshot inspected. Source round-trip preserves the exact historical link. Navigating to repaired movie `20260921063351`, packet `d1ac4bffbe7956686080b9b734e7eddccb5d1632c0ded1b8ff97e11a215b2ff7`, shows0FAILED/15PASSED.

```json
{
  "mode": "after",
  "link": "#evidence=zero-employee/20260921063252/c8bb58bed71adc412dda945bdc27a2a6557bf1493c45ef7eeffdeef7aa0035e0/59",
  "performanceSummaries": 1,
  "pageErrors": [],
  "overflow": 0,
  "extraRequestsWhenOpening": 0,
  "sourceRoundTrip": true,
  "repairedSummary": "Performance checks: 0 failed · 15 passed · 0 unknown · 0 not applicable"
}
```

The browser ran the local combined backend, not standalone main: local base1347faabd636bf67105a57b2c51798fa9bc56cde plus staged175slip/176display/177drain changes. The staged tree at capture was `4d1b0760b966d19a830c82b1a526b9dfdae3aeaa`. This dirty integration run is not represented as a clean standalone backend run. All four relevant frontend/test files are byte-identical to the standalone candidate:

```json
[
  {
    "file": "apps/studio-web/src/app/components/EvidencePerformance.tsx",
    "sha256": "21e2cd91343f4cc72bf4b58e856f589b7e1ccc6e6b023ce298df613e14158899",
    "same_as_standalone_head": true
  },
  {
    "file": "apps/studio-web/src/app/components/EvidencePanel.tsx",
    "sha256": "2da85258a38839533551726f4399aa589f96f716fed1118b51f62f06084e0098",
    "same_as_standalone_head": true
  },
  {
    "file": "apps/studio-web/src/app/lib/performance-checks.ts",
    "sha256": "24b237948c194c48955f1fd7e4a51d0bb274aa24d046e2adab183d7c9c4abe0f",
    "same_as_standalone_head": true
  },
  {
    "file": "apps/studio-web/tests/performance-checks.test.ts",
    "sha256": "6a2ffb93deb720171317f2e2cc3774a5ed98a6dce7ceab541c0f0099fe301988",
    "same_as_standalone_head": true
  }
]
```

Logs/screenshots are retained in `SA_Media/recon/overnight-20260921/stance-slip/browser/`; verification logs are `verify-ui.log` and `push-ui.log`. Browser script follows for reproducibility; requires provisioned local paths and the exact receipts.

## Limits and CI

Numeric findings are not artistic or natural-performance qualification. The displayed frame59 is a resting endpoint; the packet-wide failure describes accumulated motion earlier in the stance, not visible slip at this single frame. This viewer does not recompute metrics or bind the current editable source to the historical movie. New-head hosted CI and independent review remain required; old pipeline56 cannot qualify this head. Its terminal superseded record was retained with byte-hash verification in `server-history-pr176-slip-display-20260921/manifest.json` (483209228bytes), retaining source quotas.

## Browser probe

```js
import {createRequire} from 'node:module';
import {spawn} from 'node:child_process';
import {mkdir,writeFile} from 'node:fs/promises';
import {setTimeout as delay} from 'node:timers/promises';
import assert from 'node:assert/strict';
const root='/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes';
const {chromium}=createRequire(root+'/apps/studio-web/package.json')('playwright');
const [mode,out]=process.argv.slice(2);
const link='#evidence=zero-employee/20260921063252/c8bb58bed71adc412dda945bdc27a2a6557bf1493c45ef7eeffdeef7aa0035e0/59';
await mkdir(out,{recursive:true});
const child=spawn(process.execPath,['--import','tsx','apps/studio-web/src/cli.ts','--port=4298'],{cwd:root,stdio:['ignore','pipe','pipe']});let log='',browser;
child.stdout.on('data',b=>log+=b);child.stderr.on('data',b=>log+=b);
try {
 let ready=false;for(let i=0;i<150;i++){if(child.exitCode!==null)throw Error(log);try{if((await fetch('http://127.0.0.1:4298/api/observations/991-fixture-moving-support')).ok){ready=true;break;}}catch{}await delay(200);}assert(ready);
 browser=await chromium.launch();const page=await browser.newPage({viewport:{width:1440,height:1000}});const errors=[],requests=[];page.on('pageerror',e=>errors.push(String(e)));page.on('request',r=>{if(r.url().includes('/api/observations/'))requests.push(r.url());});
 await page.goto('http://127.0.0.1:4298/episodes/991-fixture-moving-support'+link);await page.getByAltText('Decoded final output, frame 59').waitFor();
 const before=requests.length;const checks=page.locator('summary').filter({hasText:'Performance checks:'});
 if(mode==='before')assert.equal(await checks.count(),0);
 else {assert.equal(await checks.count(),1);assert.match(await checks.innerText(),/2 failed/);assert.match(await checks.innerText(),/13 passed/);await checks.click();await page.getByText('ride-left-sole',{exact:false}).last().waitFor();assert.match(await page.locator('details[aria-label="Performance checks"]').innerText(),/accumulated slip 4 px/);}
 const extraOpening=requests.length-before;
 await page.screenshot({path:out+'/desktop.png'});
 await page.setViewportSize({width:390,height:844});await page.screenshot({path:out+'/compact.png'});
 let sourceRoundTrip=false, repairedSummary=null;
 if(mode!=='before') {
  const selectedUrl=page.url();
  await page.getByRole('button',{name:'Current source',exact:true}).first().click();
  await page.getByRole('tab',{name:'Script',exact:true}).waitFor();
  await page.getByRole('button',{name:'Review',exact:true}).click();
  await page.getByAltText('Decoded final output, frame 59').waitFor();
  assert.equal(page.url(),selectedUrl);sourceRoundTrip=true;
  const repaired='#evidence=zero-employee/20260921063351/d1ac4bffbe7956686080b9b734e7eddccb5d1632c0ded1b8ff97e11a215b2ff7/59';
  await page.goto('http://127.0.0.1:4298/episodes/991-fixture-moving-support'+repaired);
  await page.getByAltText('Decoded final output, frame 59').waitFor();
  repairedSummary=await page.locator('summary').filter({hasText:'Performance checks:'}).innerText();
  assert.match(repairedSummary,/0 failed/);assert.match(repairedSummary,/15 passed/);
  await page.screenshot({path:out+'/repaired-compact.png'});
 }
 const overflow=await page.evaluate(()=>document.documentElement.scrollWidth-document.documentElement.clientWidth);assert.equal(overflow,0);assert.deepEqual(errors,[]);
 const result={mode,link,performanceSummaries:await checks.count(),pageErrors:errors,overflow,extraRequestsWhenOpening:extraOpening,sourceRoundTrip,repairedSummary};await writeFile(out+'/result.json',JSON.stringify(result,null,2)+'\n');console.log(result);
}finally{if(browser)await browser.close();child.kill('SIGTERM');await new Promise(resolve=>{if(child.exitCode!==null)resolve();else child.once('exit',resolve);});await writeFile(out+'/server.log',log);}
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
index 00000000..3c7b9a3d
--- /dev/null
+++ b/apps/studio-web/src/app/lib/performance-checks.ts
@@ -0,0 +1,62 @@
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
+  if (finding.kind === "stance") return stanceMeasurement(finding, contract);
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
+
+function stanceMeasurement(
+  finding: Finding,
+  contract: Record<string, unknown>,
+) {
+  const label =
+    finding.mode === "placement"
+      ? "Placement error"
+      : finding.mode === "support-relative-drift"
+        ? "Support-relative drift"
+        : "Drift";
+  const displacement = `${label}: ${value(finding.maximumDistancePixels, "px")} · limit ${value(finding.tolerancePixels, "px")}`;
+  if (
+    contract.maxSlipPixels === undefined &&
+    finding.slipTolerancePixels === undefined
+  )
+    return displacement;
+  return `${displacement} · accumulated slip ${value(finding.integratedSlipPixels, "px")} · limit ${value(finding.slipTolerancePixels, "px")} · peak slip speed ${value(finding.maximumSlipPixelsPerSecond, "px/s")}`;
+}
diff --git a/apps/studio-web/tests/performance-checks.test.ts b/apps/studio-web/tests/performance-checks.test.ts
new file mode 100644
index 00000000..0494472d
--- /dev/null
+++ b/apps/studio-web/tests/performance-checks.test.ts
@@ -0,0 +1,130 @@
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
+
+it("shows accumulated slip independently of passing displacement and retains legacy text", () => {
+  const measurement = finding({
+    mode: "support-relative-drift",
+    maximumDistancePixels: 0.4,
+    tolerancePixels: 0.5,
+    integratedSlipPixels: 4,
+    slipTolerancePixels: 0.5,
+    maximumSlipPixelsPerSecond: 4,
+    contract: { maxSlipPixels: 0.5 },
+  });
+  expect(findingMeasurement(measurement)).toBe(
+    "Support-relative drift: 0.4 px · limit 0.5 px · accumulated slip 4 px · limit 0.5 px · peak slip speed 4 px/s",
+  );
+  expect(
+    findingMeasurement(
+      finding({ maximumDistancePixels: 0, tolerancePixels: 0.5 }),
+    ),
+  ).toBe("Drift: 0 px · limit 0.5 px");
+  expect(
+    findingMeasurement(finding({ contract: { maxSlipPixels: 0.5 } })),
+  ).toContain("accumulated slip not recorded");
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
