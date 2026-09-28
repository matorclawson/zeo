# PR176 performance findings and measured-frame navigation — complete current review

Candidate `31f03e847c37355c38f1e6d40091c27e7ea4c9d9` against main `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`. https://github.com/rodriveracom/ducktyper/pull/176

## Behavior

Studio now displays authored performance findings, with failed/unknown checks first, explicit measured units/limits, optional accumulated stance slip and Current source navigation. Empty and unknown evidence never becomes an artistic pass.

A failed check now offers Inspect frame only when its numeric location is present in the verified packet. Slip failures prefer the worst interval endpoint; displacement/gaze use worstFrame; gesture stress prefers the greatest apex offset; carry uses the destination boundary. Passing/unknown checks and unavailable frames show no inspection button. The existing frame selection preserves the exact historical run and packet. No metric recomputation or additional packet fetch is introduced.

After the new frontend head was confirmed remote, its superseded63a/pipeline60 terminal CI record was archived with signed-receipt verification and exact file hashes in server-history-pr176-navigation-20260921/manifest.json:483215810 bytes retained. This does not qualify the new head or change the source quota.

Nine focused formatter/SSR tests, standalone full verification, normal pre-push and full combined verification pass. The real negative movie shows2FAIL/13PASS,0.4px drift within0.5px and4px total slip over0.5px. From frame59, Inspect frame1 loads and decodes the actual selected image, updates the exact URI, and retains it through Current source→Review. Repaired movie shows0FAIL/15PASS with no Inspect buttons. Desktop1440×1000 and compact390×844 were captured; compact screenshot inspected. Browser records zero page errors/overflow/extra packet fetches. The first probe reached decoded frame1 but incorrectly asserted a literal-slash URL suffix; Studio percent-encodes the evidence value. The corrected probe compares the entire parsed brand/run/packet/frame tuple. Initial script/log are retained; no product code changed for that harness correction.

## Identity and validation limits

Standalone observer `6f564a7bb5dd3fedc13171fd8a10f344c0218589`; standalone frontend `31f03e847c37355c38f1e6d40091c27e7ea4c9d9`; clean local combined code `54b68003aa21dc157990b42dabed44bd3116cc33`. The browser and negative moving-support assessment require the combined backend, which incorporates PR175. This is not a standalone-main backend or hosted qualification. Candidate file byte parity is recorded below. No new movie was rendered for these observer/viewer-only changes: the original bound movie receipts are retained. Numeric captured samples do not qualify natural acting, painted contact, subframe motion, or listening quality. Overall performance qualification remains UNKNOWN. Independent review and exact-head trusted CI remain required.

```json
{
  "negativePacket": "c9d2d043ea5753f3f2ee2cc5a616faa2eb6546621c99f110c752391dc545a27e",
  "positivePacket": "f37d163cd446781fec94c3885ea76ad59800fa97ba97d62c137bd818bd237e3e",
  "initialFrame": 59,
  "inspectedFrame": 1,
  "exactRunFrameUrl": "http://127.0.0.1:4298/episodes/991-fixture-moving-support#evidence=zero-employee%2F20260921063252%2Fc9d2d043ea5753f3f2ee2cc5a616faa2eb6546621c99f110c752391dc545a27e%2F1",
  "extraPacketRequestsOnInspect": 0,
  "sourceRoundTrip": true,
  "repairedSummary": "Performance checks: 0 failed · 15 passed · 0 unknown · 0 not applicable",
  "noInspectionButtonsForPassingChecks": true,
  "pageErrors": [],
  "overflow": 0
}
```

```json
[
  {
    "case": "negative",
    "originalPacket": "df983777ad5f8277cef3b2ae8439c2bd95b0485ba27b69cc90d1699e7f654965",
    "currentPacket": "c9d2d043ea5753f3f2ee2cc5a616faa2eb6546621c99f110c752391dc545a27e",
    "oldPngCount": 32,
    "newPngCount": 35,
    "addedFrames": [
      1,
      3,
      4
    ],
    "allOriginalPngDigestsAndMetadataIdentical": true,
    "all360FrameHashesIdentical": true,
    "all15FindingsIdentical": true
  },
  {
    "case": "positive",
    "originalPacket": "77836218e2f019f5928a1b1c268a51e1e430ebcb1324679f0706fb5287b66513",
    "currentPacket": "f37d163cd446781fec94c3885ea76ad59800fa97ba97d62c137bd818bd237e3e",
    "oldPngCount": 32,
    "newPngCount": 32,
    "addedFrames": [],
    "allOriginalPngDigestsAndMetadataIdentical": true,
    "all360FrameHashesIdentical": true,
    "all15FindingsIdentical": true
  }
]
```

```json
[
  {
    "file": "packages/render-cli/src/episode-observe.mjs",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "e031871f92f2380261d1fe80c6024ce1f8904b2db9d1118853e26646c3cff91a",
    "identicalToCombined": true
  },
  {
    "file": "packages/render-cli/src/episode-observe.d.ts",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "af059be3bc4f98c5f26b4dc209f63e5aa07829cec9fba6e7ded31f5739634bef",
    "identicalToCombined": true
  },
  {
    "file": "packages/render-cli/src/observation-frames.mjs",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "69543aaa3d6f22396e6184990075599ce911745bc71e3614fc5365f6537a68e8",
    "identicalToCombined": true
  },
  {
    "file": "packages/render-cli/src/observation-packet.test.mjs",
    "standaloneBranch": "codex/contract-inspection-frames",
    "sha256": "55133a36cb431827cbdc5619e8c3d6447e99d6b507920474005672a4ae0bc4e9",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/src/app/components/EvidencePanel.tsx",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "294ac48f6a47afbedbcc4c22a8a2b1faae9323ac1ea8aa89644887f8b6d95c2c",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/src/app/components/EvidencePerformance.tsx",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "d35581c606298f3e15244513ce52f57be7fc285d186cc04cddf9aa6c85f0b972",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/src/app/lib/performance-checks.ts",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "9ac199278a46deb887adf942716d886f97c6be65b39a5ee68ab7fd29c7e97608",
    "identicalToCombined": true
  },
  {
    "file": "apps/studio-web/tests/performance-checks.test.ts",
    "standaloneBranch": "codex/studio-performance-findings",
    "sha256": "106aa41c417459930391741c5d4a8bb545a4af6d76dce658f461e5f7290cc947",
    "identicalToCombined": true
  }
]
```

Measured failures from the actual negative packet:

```json
[
  {
    "id": "ride-left-sole",
    "kind": "stance",
    "momentId": "travel-01",
    "sourceLine": 26,
    "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/991-fixture-moving-support.md",
    "contract": {
      "id": "ride-left-sole",
      "actorRef": "performer",
      "kind": "stance",
      "frames": [
        0,
        60
      ],
      "anchorRef": "left-sole",
      "support": {
        "kind": "bone",
        "actorRef": "platform",
        "boneRef": "root"
      },
      "maxDistancePixels": 0.5,
      "maxSlipPixels": 0.5
    },
    "status": "fail",
    "mode": "support-relative-drift",
    "referencePoint": [
      310,
      784
    ],
    "referenceLocalPoint": [
      -35,
      8
    ],
    "referenceFrame": 0,
    "maximumDistancePixels": 0.39999999999997726,
    "worstFrame": 3,
    "tolerancePixels": 0.5,
    "scope": "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
    "integratedSlipPixels": 4.000000000000455,
    "meanSlipPixelsPerSecond": 2.033898305084977,
    "maximumSlipPixelsPerSecond": 3.9999999999997726,
    "slipDurationSeconds": 1.9666666666666666,
    "slipTolerancePixels": 0.5,
    "worstSlipFrames": [
      0,
      1
    ],
    "slipScope": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
    "frames": [
      0,
      59
    ]
  },
  {
    "id": "ride-right-sole",
    "kind": "stance",
    "momentId": "travel-01",
    "sourceLine": 26,
    "sourcePath": "/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact/content/episodes/991-fixture-moving-support.md",
    "contract": {
      "id": "ride-right-sole",
      "actorRef": "performer",
      "kind": "stance",
      "frames": [
        0,
        60
      ],
      "anchorRef": "right-sole",
      "support": {
        "kind": "bone",
        "actorRef": "platform",
        "boneRef": "root"
      },
      "maxDistancePixels": 0.5,
      "maxSlipPixels": 0.5
    },
    "status": "fail",
    "mode": "support-relative-drift",
    "referencePoint": [
      450,
      784
    ],
    "referenceLocalPoint": [
      35,
      8
    ],
    "referenceFrame": 0,
    "maximumDistancePixels": 0.39999999999997726,
    "worstFrame": 3,
    "tolerancePixels": 0.5,
    "scope": "Delivery-pixel drift from the first-frame offset carried by the captured support bone; not painted contact, friction or balance",
    "integratedSlipPixels": 4,
    "meanSlipPixelsPerSecond": 2.0338983050847457,
    "maximumSlipPixelsPerSecond": 3.9999999999997726,
    "slipDurationSeconds": 1.9666666666666666,
    "slipTolerancePixels": 0.5,
    "worstSlipFrames": [
      0,
      1
    ],
    "slipScope": "Discrete captured anchor path length in delivery pixels; moving support advects the previous anchor to the next frame. No subframe or painted-contact claim",
    "frames": [
      0,
      59
    ]
  }
]
```

## Reproduction and retained evidence

`npx dt verify` on each standalone branch and the combined branch; ordinary git push hooks; observer focused tests under packages/render-cli/src; UI tests under apps/studio-web/tests/performance-checks.test.ts. Re-observe exact receipts for991 movies20260921063252 and20260921063351 using `dt episode-observe --episode=991-fixture-moving-support --receipt=<receipt.json> --json`. Local logs and PNGs are retained under `SA_Media/recon/overnight-20260921/failure-navigation/`. Original media and generated PCM are not embedded in this document.

## Browser reproduction script

```js
import {createRequire} from 'node:module';
import {spawn} from 'node:child_process';
import {mkdir,readFile,writeFile} from 'node:fs/promises';
import {setTimeout as delay} from 'node:timers/promises';
import assert from 'node:assert/strict';
const root='/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes';
const evidence='/Users/rodbot/Documents/SA_Media/recon/overnight-20260921/failure-navigation';
const out=process.argv[2]??evidence+'/browser';
const negative=JSON.parse(await readFile(evidence+'/negative-observe.json','utf8')).data;
const positive=JSON.parse(await readFile(evidence+'/positive-observe.json','utf8')).data;
const {chromium}=createRequire(root+'/apps/studio-web/package.json')('playwright');
const link=`#evidence=zero-employee/20260921063252/${negative.packetKey}/59`;
await mkdir(out,{recursive:true});
const server=spawn(process.execPath,['--import','tsx','apps/studio-web/src/cli.ts','--port=4298'],{cwd:root,stdio:['ignore','pipe','pipe']});let log='',browser;
server.stdout.on('data',b=>log+=b);server.stderr.on('data',b=>log+=b);
try {
 let ready=false;for(let i=0;i<150;i++){if(server.exitCode!==null)throw Error(log);try{if((await fetch('http://127.0.0.1:4298/api/observations/991-fixture-moving-support')).ok){ready=true;break;}}catch{}await delay(200);}assert(ready);
 browser=await chromium.launch();const page=await browser.newPage({viewport:{width:1440,height:1000}});const errors=[];let packetRequests=0;
 page.on('pageerror',e=>errors.push(String(e)));page.on('request',r=>{if(new URL(r.url()).pathname.endsWith('/'+negative.packetKey))packetRequests++;});
 await page.goto('http://127.0.0.1:4298/episodes/991-fixture-moving-support'+link);await page.getByAltText('Decoded final output, frame 59').waitFor();
 const checks=page.locator('summary').filter({hasText:'Performance checks:'});assert.match(await checks.innerText(),/2 failed/);assert.match(await checks.innerText(),/13 passed/);await checks.click();
 assert.match(await page.locator('details[aria-label="Performance checks"]').innerText(),/accumulated slip 4 px/);
 const before=packetRequests;await page.getByRole('button',{name:'Inspect frame 1',exact:true}).first().click();
 const img=page.getByAltText('Decoded final output, frame 1',{exact:true});await img.waitFor();await img.evaluate(el=>el.decode());assert.equal(new URLSearchParams(new URL(page.url()).hash.slice(1)).get('evidence'),`zero-employee/20260921063252/${negative.packetKey}/1`);assert.equal(packetRequests,before);
 await page.screenshot({path:out+'/desktop.png'});await page.setViewportSize({width:390,height:844});await page.screenshot({path:out+'/compact.png'});
 const selectedUrl=page.url();await page.getByRole('button',{name:'Current source',exact:true}).first().click();await page.getByRole('tab',{name:'Script',exact:true}).waitFor();await page.getByRole('button',{name:'Review',exact:true}).click();await img.waitFor();assert.equal(page.url(),selectedUrl);
 const repaired=`#evidence=zero-employee/20260921063351/${positive.packetKey}/59`;
 await page.goto('http://127.0.0.1:4298/episodes/991-fixture-moving-support'+repaired);await page.getByAltText('Decoded final output, frame 59').waitFor();
 const repairedSummary=await page.locator('summary').filter({hasText:'Performance checks:'}).innerText();assert.match(repairedSummary,/0 failed/);assert.match(repairedSummary,/15 passed/);
 assert.equal(await page.getByRole('button',{name:/Inspect frame/}).count(),0);
 const overflow=await page.evaluate(()=>document.documentElement.scrollWidth-document.documentElement.clientWidth);assert.equal(overflow,0);assert.deepEqual(errors,[]);
 const result={negativePacket:negative.packetKey,positivePacket:positive.packetKey,initialFrame:59,inspectedFrame:1,exactRunFrameUrl:selectedUrl,extraPacketRequestsOnInspect:packetRequests-before,sourceRoundTrip:true,repairedSummary,noInspectionButtonsForPassingChecks:true,pageErrors:errors,overflow};
 await writeFile(out+'/result.json',JSON.stringify(result,null,2)+'\n');console.log(result);
}finally{if(browser)await browser.close();server.kill('SIGTERM');await new Promise(resolve=>server.exitCode!==null?resolve():server.once('exit',resolve));await writeFile(out+'/server.log',log);}
```

## Complete standalone candidate patch

```diff
diff --git a/apps/studio-web/src/app/components/EvidencePanel.tsx b/apps/studio-web/src/app/components/EvidencePanel.tsx
index 4e4072bb..aa529ce9 100644
--- a/apps/studio-web/src/app/components/EvidencePanel.tsx
+++ b/apps/studio-web/src/app/components/EvidencePanel.tsx
@@ -8,6 +8,7 @@ import {
   type EvidenceSelection,
 } from "../lib/evidence-selection.js";
 
+import { EvidencePerformance } from "./EvidencePerformance.js";
 import { EvidenceComparison } from "./EvidenceComparison.js";
 
 type Run = {
@@ -272,6 +273,13 @@ export function EvidencePanel({
               {packet.analysis.artisticQuality}.
             </p>
           </details>
+          <EvidencePerformance
+            performance={packet.performance ?? []}
+            availableFrames={packet.frames.map((item) => item.frame)}
+            onInspectFrame={selectFrame}
+            qualification={packet.analysis.performanceQualification}
+            onSource={onSource}
+          />
           {frame && run && (
             <>
               <label>
diff --git a/apps/studio-web/src/app/components/EvidencePerformance.tsx b/apps/studio-web/src/app/components/EvidencePerformance.tsx
new file mode 100644
index 00000000..c8d330ac
--- /dev/null
+++ b/apps/studio-web/src/app/components/EvidencePerformance.tsx
@@ -0,0 +1,111 @@
+import type { ObservationPacket } from "@sa/render-cli/episode-observe";
+import {
+  findingMeasurement,
+  findingInspectionFrame,
+  type Finding,
+} from "../lib/performance-checks.js";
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
+  availableFrames = [],
+  onInspectFrame,
+}: {
+  performance: ObservationPacket["performance"];
+  qualification: string;
+  onSource: (line: number, momentId: string | null) => void;
+  availableFrames?: readonly number[];
+  onInspectFrame?: (frame: number) => void;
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
+        {findings.map(({ entity, finding }) => {
+          const frame = findingInspectionFrame(finding, availableFrames);
+          return (
+            <li key={`${entity}/${finding.id}`} className="break-words">
+              <div className="flex flex-wrap items-center gap-x-2">
+                <strong className={colors[finding.status]}>
+                  {labels[finding.status]}
+                </strong>
+                <span>
+                  {finding.momentId} · {finding.id}
+                </span>
+                {frame !== null && onInspectFrame && (
+                  <button
+                    type="button"
+                    className="underline"
+                    onClick={() => onInspectFrame(frame)}
+                  >
+                    Inspect frame {frame}
+                  </button>
+                )}
+                {finding.sourceLine !== null &&
+                  Number.isSafeInteger(finding.sourceLine) &&
+                  finding.sourceLine > 0 && (
+                    <button
+                      type="button"
+                      className="underline"
+                      onClick={() =>
+                        onSource(finding.sourceLine!, finding.momentId)
+                      }
+                    >
+                      Current source
+                    </button>
+                  )}
+              </div>
+              <p className="text-xs">{findingMeasurement(finding)}</p>
+            </li>
+          );
+        })}
+      </ul>
+    </details>
+  );
+}
diff --git a/apps/studio-web/src/app/lib/performance-checks.ts b/apps/studio-web/src/app/lib/performance-checks.ts
new file mode 100644
index 00000000..9beb508e
--- /dev/null
+++ b/apps/studio-web/src/app/lib/performance-checks.ts
@@ -0,0 +1,114 @@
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
+
+/** Navigate only to captured inspection frames explicitly named by a failed check. */
+export function findingInspectionFrame(
+  finding: Finding,
+  available: readonly number[],
+): number | null {
+  if (finding.status !== "fail") return null;
+  const frames = (value: unknown): unknown[] =>
+    Array.isArray(value) ? value : [];
+  let candidates: unknown[] = [];
+  if (finding.kind === "stance" || finding.kind === "gaze") {
+    const slipFailed =
+      typeof finding.integratedSlipPixels === "number" &&
+      typeof finding.slipTolerancePixels === "number" &&
+      finding.integratedSlipPixels > finding.slipTolerancePixels;
+    candidates = slipFailed
+      ? [...frames(finding.worstSlipFrames)].reverse()
+      : [finding.worstFrame];
+  } else if (finding.kind === "gesture-stress") {
+    candidates = stressApexFrames(finding);
+  } else if (finding.kind === "carry") {
+    const boundary = frames(finding.frames);
+    candidates = [...boundary.slice(2), ...boundary.slice(0, 2)];
+  }
+  return (
+    candidates.find(
+      (frame): frame is number =>
+        typeof frame === "number" &&
+        Number.isSafeInteger(frame) &&
+        frame >= 0 &&
+        available.includes(frame),
+    ) ?? null
+  );
+}
+function stressApexFrames(finding: Finding): number[] {
+  const apices = Array.isArray(finding.apexFrames)
+    ? finding.apexFrames.filter(
+        (frame): frame is number =>
+          typeof frame === "number" && Number.isSafeInteger(frame),
+      )
+    : [];
+  const window = finding.stressFrames;
+  if (
+    !Array.isArray(window) ||
+    window.length !== 2 ||
+    !window.every(Number.isSafeInteger)
+  )
+    return apices;
+  const offset = (frame: number) =>
+    Math.max(window[0] - frame, frame - window[1] + 1, 0);
+  return apices.sort((a, b) => offset(b) - offset(a));
+}
diff --git a/apps/studio-web/tests/performance-checks.test.ts b/apps/studio-web/tests/performance-checks.test.ts
new file mode 100644
index 00000000..5a61487e
--- /dev/null
+++ b/apps/studio-web/tests/performance-checks.test.ts
@@ -0,0 +1,194 @@
+import { expect, it } from "vitest";
+import { createElement } from "react";
+import { renderToStaticMarkup } from "react-dom/server";
+import {
+  findingMeasurement,
+  findingInspectionFrame,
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
+
+it("selects a measured slip endpoint, not a passing displacement peak, only if available", () => {
+  const result = finding({
+    integratedSlipPixels: 4,
+    slipTolerancePixels: 0.5,
+    worstSlipFrames: [0, 1],
+    worstFrame: 3,
+  });
+  expect(findingInspectionFrame(result, [1, 3])).toBe(1);
+  expect(findingInspectionFrame(result, [3])).toBeNull();
+  expect(
+    findingInspectionFrame({ ...result, status: "unknown" }, [1, 3]),
+  ).toBeNull();
+  expect(
+    findingInspectionFrame({ ...result, status: "pass" }, [1, 3]),
+  ).toBeNull();
+  expect(findingInspectionFrame(finding({ worstFrame: "3" }), [3])).toBeNull();
+});
+it("selects the greatest stress offset and destination side of a carry without mutating evidence", () => {
+  const apices = [12, 5, 25];
+  expect(
+    findingInspectionFrame(
+      finding({
+        kind: "gesture-stress",
+        apexFrames: apices,
+        stressFrames: [10, 20],
+      }),
+      [5, 12, 25],
+    ),
+  ).toBe(25);
+  expect(apices).toEqual([12, 5, 25]);
+  expect(
+    findingInspectionFrame(
+      finding({ kind: "carry", frames: [58, 59, 60, 61] }),
+      [58, 59, 60, 61],
+    ),
+  ).toBe(60);
+});
+it("offers inspection only for a verified packet frame", () => {
+  const props = {
+    performance: [
+      {
+        entity: "articulated:travel/performer",
+        rootDistancePixels: 160,
+        contracts: [finding({ worstFrame: 3 })],
+        status: "unknown" as const,
+      },
+    ],
+    qualification: "UNKNOWN",
+    onSource: () => {},
+    onInspectFrame: () => {},
+  };
+  expect(
+    renderToStaticMarkup(
+      createElement(EvidencePerformance, { ...props, availableFrames: [3] }),
+    ),
+  ).toContain("Inspect frame 3");
+  expect(
+    renderToStaticMarkup(
+      createElement(EvidencePerformance, { ...props, availableFrames: [0] }),
+    ),
+  ).not.toContain("Inspect frame");
+});
diff --git a/docs/EPISODE_OBSERVATION.md b/docs/EPISODE_OBSERVATION.md
index e32e88cf..76a393e6 100644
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
@@ -324,3 +332,11 @@ as source-linked numeric findings under `performance[].contracts`. See
 [Coordinated performance study](COORDINATED_PERFORMANCE.md) for the discrete-frame
 contract, reproduction and injected-violation evidence. Unasserted semantics and
 overall natural-acting/paint qualification remain UNKNOWN.
+
+Failed performance checks offer an **Inspect frame** action when a measured
+failure frame is included in the verified packet. It keeps the historical
+run/packet and changes only the selected frame. Accumulated-slip failures prefer
+the measured slip interval endpoint; stress failures prefer the apex furthest
+from the declared window; carries prefer the destination side. Older packets
+without that inspection frame, passing findings and UNKNOWN findings do not
+get an invented navigation target.
```
