# PR #170 — indexed performance capture lookup

Head `f6ed705fe06e4cac28f93eb4d0579464fde96c1c`, base `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`.

[PR #170](https://github.com/rodriveracom/ducktyper/pull/170) removes a whole-trace scan for every contract sample. A per-invocation entity/frame index retains every capture, including duplicates. Missing captures and duplicate actors still become UNKNOWN; there is no resolver rerun, interpolation, tolerance change, cross-invocation cache, or deduplication of evidence.

## Evidence

- 25 focused tests passed, including interleaved entities, shuffled order, duplicate actors and mutations of the same input array between analyses.
- Full `dt verify` and normal pre-push gate passed.
- The retained production trace (960 records, four groups, 13 contracts) produces deeply identical complete performance results before and after.
- Real `dt episode-observe` succeeded against the exact retained movie receipt; all performance fields match the previous packet. Its analyzer digest and packet identity changed as required.
- Hosted CI is pending at filing; independent review remains required.

The production movie remains the previous dirty-worktree-bound run `20260921030921`; this analyzer replay is not a new clean-head render or a new artistic/listening verdict. Media stays in the vault.

Synthetic benchmark: Node 24.19.0 on Apple M4 Pro, three calls per trace size, six stance contracts and nine unrelated records per articulated record. At 1,800 frames/18,000 records (60 seconds at 30 fps), before calls took about 1.48 seconds and indexed calls 2–5 ms. Small-sample timings cover only `measurePerformance`, not decoding, rendering, packet generation or Studio. The full raw timings follow.

## before-performance-benchmark.json

```json
{
  "node": "v24.19.0",
  "label": "before",
  "rows": [
    {
      "frames": 300,
      "traceRecords": 3000,
      "contracts": 6,
      "timesMs": [
        67.592708,
        60.22337499999999,
        64.653625
      ]
    },
    {
      "frames": 900,
      "traceRecords": 9000,
      "contracts": 6,
      "timesMs": [
        545.115375,
        368.93545900000004,
        377.0958330000001
      ]
    },
    {
      "frames": 1800,
      "traceRecords": 18000,
      "contracts": 6,
      "timesMs": [
        1485.2914580000001,
        1475.934166,
        1477.8115000000007
      ]
    }
  ]
}
```

## after-performance-benchmark.json

```json
{
  "node": "v24.19.0",
  "label": "after",
  "rows": [
    {
      "frames": 300,
      "traceRecords": 3000,
      "contracts": 6,
      "timesMs": [
        36.198166,
        0.7454589999999968,
        0.5238330000000104
      ]
    },
    {
      "frames": 900,
      "traceRecords": 9000,
      "contracts": 6,
      "timesMs": [
        26.170084000000003,
        1.8671250000000015,
        1.222166999999999
      ]
    },
    {
      "frames": 1800,
      "traceRecords": 18000,
      "contracts": 6,
      "timesMs": [
        4.725999999999999,
        2.133375000000001,
        3.7763340000000056
      ]
    }
  ]
}
```

## trace-parity.json

```json
{
  "run": "/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/993-fixture-coordinated-performance/20260921030921/",
  "records": 960,
  "groups": 4,
  "contracts": 13,
  "identical": true
}
```

## packet-parity.json

```json
{
  "oldPacket": "773ebe8c551b17ff62f4599ce4b3fb9c64ae29ed59853e9c885eb8145d302cbb",
  "newPacket": "28a910a17c669caafb510bebc255c81315a06a0dec6a9eebffa2418d92e8bb43",
  "performanceEqual": true,
  "analyzerDigest": "sha256:c4ade49c135113888152f2c9f517ef5382752a948f36866f559bd9a6adae7185"
}

```

## Complete patch

```diff
diff --git a/docs/COORDINATED_PERFORMANCE.md b/docs/COORDINATED_PERFORMANCE.md
index 0451c9df..ca48d71e 100644
--- a/docs/COORDINATED_PERFORMANCE.md
+++ b/docs/COORDINATED_PERFORMANCE.md
@@ -64,6 +64,20 @@ qualification stays UNKNOWN even if every declared numeric check passes.
 The observation key includes the performance analyzer modules' file digests, so
 changing measurement code produces a new packet identity for the same movie.
 
+Contract lookup indexes each invocation's captured records by entity and frame.
+Every matching record is retained: duplicate captures still yield UNKNOWN, and
+missing frames or duplicate actors are not replaced or collapsed. The index is
+rebuilt for each analysis, so changed evidence cannot reuse a stale lookup. This
+removes a whole-trace scan per contract sample without changing measurements.
+
+A local synthetic probe on Node 24.19.0 (Apple M4 Pro) used six stance contracts,
+1,800 sampled frames and 18,000 trace records. Three calls before indexing took
+1,485/1,476/1,478 ms; indexed calls took 4.73/2.13/3.78 ms. These are analyzer-only
+measurements, not episode-render or full observation-packet latency guarantees.
+Replaying the retained 960-record production trace for the four-moment study
+produced identical results for all four groups and thirteen contracts. The new
+analyzer digest still produces a distinct packet identity.
+
 ## Reproduce through production
 
 The tracked builder uses `996-fixture-agent-observation.md` as its base and
diff --git a/packages/render-cli/src/performance-contracts.mjs b/packages/render-cli/src/performance-contracts.mjs
index bb6f1e7a..e7bd5a1f 100644
--- a/packages/render-cli/src/performance-contracts.mjs
+++ b/packages/render-cli/src/performance-contracts.mjs
@@ -1,5 +1,18 @@
 /** Assess authored intentions using captured delivery anchors, never a second resolver. */
 const distance = (a, b) => Math.hypot(a[0] - b[0], a[1] - b[1]);
+/** Index this invocation's captures without resolving or deduplicating evidence. */
+export function indexPerformanceRecords(records) {
+  const entities = new Map();
+  for (const record of records) {
+    if (!record.entity.startsWith("articulated:")) continue;
+    let frames = entities.get(record.entity);
+    if (!frames) entities.set(record.entity, (frames = new Map()));
+    let captures = frames.get(record.frame);
+    if (!captures) frames.set(record.frame, (captures = []));
+    captures.push(record);
+  }
+  return entities;
+}
 const point = (actor, id) => {
   const p = actor?.anchors?.[id];
   if (!p || p.length !== 2 || !p.every(Number.isFinite))
@@ -7,9 +20,7 @@ const point = (actor, id) => {
   return p;
 };
 function sample(records, moment, actor, frame) {
-  const matches = records.filter(
-    (r) => r.entity === `articulated:${moment}` && r.frame === frame,
-  );
+  const matches = records.get(`articulated:${moment}`)?.get(frame) ?? [];
   if (matches.length !== 1)
     throw new Error(`Missing or duplicate capture at frame ${frame}`);
   const actors = matches[0].data.resolved.actors.filter((a) => a.id === actor);
diff --git a/packages/render-cli/src/performance-contracts.test.mjs b/packages/render-cli/src/performance-contracts.test.mjs
index 50e69dcc..21780fdf 100644
--- a/packages/render-cli/src/performance-contracts.test.mjs
+++ b/packages/render-cli/src/performance-contracts.test.mjs
@@ -107,6 +107,38 @@ it("does not certify missing, duplicate or degenerate captures", () => {
     assess(changed).some((c) => c.kind === "gaze" && c.status === "unknown"),
   ).toBe(true);
 });
+it("keeps interleaved entities and shuffled capture order from changing contract findings", () => {
+  const interleaved = records
+    .flatMap((r) => [
+      { frame: r.frame, entity: "bubble:unrelated", data: {} },
+      { ...r, entity: "articulated:unrelated" },
+      r,
+    ])
+    .reverse();
+  const sorted = (findings) =>
+    findings.sort((a, b) =>
+      `${a.momentId}/${a.id}`.localeCompare(`${b.momentId}/${b.id}`),
+    );
+  expect(sorted(assess(interleaved))).toEqual(sorted(assess()));
+});
+it("keeps duplicate actors unknown and rebuilds capture lookup after input changes", () => {
+  const changed = structuredClone(records);
+  const record = changed.find((r) => r.frame === 95);
+  record.data.resolved.actors.push(record.data.resolved.actors[0]);
+  const gaze = (findings) =>
+    findings.find((c) => c.kind === "gaze" && c.momentId === "plant-turn-02");
+  expect(gaze(assess(changed))).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate actor at frame 95",
+  });
+  record.data.resolved.actors.pop();
+  expect(gaze(assess(changed)).status).toBe("pass");
+  changed.splice(changed.indexOf(record), 1);
+  expect(gaze(assess(changed))).toMatchObject({
+    status: "unknown",
+    reason: "Missing or duplicate capture at frame 95",
+  });
+});
 it("refuses a flat gesture even when a plateau overlaps the stress window", () => {
   const changed = structuredClone(records);
   for (const r of changed.filter((r) => r.entity === "articulated:gesture-03"))
diff --git a/packages/render-cli/src/performance-observation.mjs b/packages/render-cli/src/performance-observation.mjs
index 4e328d04..14bbb6a7 100644
--- a/packages/render-cli/src/performance-observation.mjs
+++ b/packages/render-cli/src/performance-observation.mjs
@@ -1,6 +1,10 @@
-import { assessPerformanceContracts } from "./performance-contracts.mjs";
+import {
+  assessPerformanceContracts,
+  indexPerformanceRecords,
+} from "./performance-contracts.mjs";
 /** Measurements from render-emitted geometry only. No rig resolver is invoked here. */
 export function measurePerformance(records, fps, episode) {
+  const captures = indexPerformanceRecords(records);
   const groups = new Map();
   for (const record of records) {
     if (!record.entity.startsWith("articulated:")) continue;
@@ -61,7 +65,7 @@ export function measurePerformance(records, fps, episode) {
       anchorTravel: anchors,
       status: "unknown",
       contracts: assessPerformanceContracts(
-        records,
+        captures,
         fps,
         episode,
         episode.moments.find((m) => m.id === momentId),

```

## Benchmark reproduction

```js
import {performance} from 'node:perf_hooks';
import {writeFileSync} from 'node:fs';
import {measurePerformance} from '/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/render-cli/src/performance-observation.mjs';
const rows=[];
for(const count of [300,900,1800]){
 const episode={meta:{sourcePath:'benchmark.md'},moments:[{id:'walk',startMs:0,durationMs:count/30*1000,articulated:{production:{actors:[{id:'duck',rig:{bones:[{id:'root',parent:null}]}}]},performance:Array.from({length:6},(_,i)=>({id:`stance-${i}`,kind:'stance',actorRef:'duck',frames:[0,count],anchorRef:'sole',support:'first-frame',maxDistancePixels:0.5}))}}]};
 const actor={id:'duck',anchors:{sole:[100,100]},boneMatrices:{root:[1,0,0,1,100,100]}};
 const records=Array.from({length:count},(_,frame)=>[{frame,entity:'articulated:walk',data:{resolved:{actors:[actor]}}},...Array.from({length:9},(_,i)=>({frame,entity:`other-${i}`}))]).flat();
 const times=[];let result;
 for(let i=0;i<3;i++){const start=performance.now();result=measurePerformance(records,30,episode);times.push(performance.now()-start)}
 if(result[0].contracts.some(c=>c.status!=='pass'))throw Error('unexpected benchmark finding');
 rows.push({frames:count,traceRecords:records.length,contracts:6,timesMs:times});
}
const report={node:process.version,label:process.argv[2],rows};writeFileSync(`/Users/rodbot/Documents/SA_Media/recon/overnight-20260921/${process.argv[2]}-performance-benchmark.json`,JSON.stringify(report,null,2));console.log(JSON.stringify(report));

```

Change the import path to the candidate worktree for the indexed run. All numeric/artistic qualification boundaries in the accepted performance contract remain unchanged.
