# CLI piped JSON completion and observation timing

Candidate `cfa3a88f71bd6b29c8f55bf2e4cc8bdbbc049df0` against main `6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606`. Branch `codex/cli-json-flush`. PR: https://github.com/rodriveracom/ducktyper/pull/177

## Defect and fix

The CLI called `process.exit(code)` immediately after synchronously queuing JSON to stdout. A subprocess pipe capture of both the real command catalog and a real movie observation returned exit0 but exactly65536 bytes ending mid-JSON. Direct regular-file redirection did not expose the defect. The entry point now sets `process.exitCode` and lets the event loop drain writes. Unexpected failures use the same rule with exit3; no outcome mapping changed.

## Executed evidence

A real child-process regression compares every catalog byte and parses the complete JSON. It fails on main and passes on the candidate. A second child verifies that usage errors still exit2 with valid JSON and stderr guidance. Full `dt verify` and normal pre-push passed. Before/after logs are retained in `SA_Media/recon/overnight-20260921/latency/pipe-regression-{before,after}.log`; normal pre-push in `push-cli-flush.log`.

The actual movie command used receipt `992-fixture-walking-contact/20260921045718/receipt.json`. The initial failed capture is retained as `observe-baseline-0.json` (65536 bytes). After the fix, a Python `subprocess.run(...,capture_output=True)` capture yielded:

```json
{
  "exit": 0,
  "bytes": 1195916,
  "seconds": 5.2600872500333935,
  "parseable": true,
  "frames": 17,
  "findings": 18
}
```

That observation ran on the uncommitted candidate patch. The committed patch is the same two-file change; no claim of a new movie render is made. It reads the existing clean PR171 movie and returns17 selected frames and18 findings. The analyzer and all movie contents are unchanged by this CLI fix.

## Separate full-command observation timing

Apple M4 Pro,64GiB RAM,macOS26.6.2 build25G83,Node24.19.0. Same12-second360-frame square movie in both modes. Three interleaved trials on a warm host with concurrent verification/hosted CI. Both redirect stdout directly to regular files. Baseline is main plus the uncommitted CLI exit fix; candidate is consolidated PR173 head6a464. The fix changes shutdown, not analysis. Every repeat packet is identical per mode. All movie hashes, findings and previously selected PNG metadata match across modes; candidate selects46 frames instead of17.

Median baseline5.2773seconds; candidate3.2189seconds. This is an exploratory small sample on one fixture, not p95, cold latency, an SLO or a representative episode population. Earlier extraction-only measurements remain separately scoped.

```json
{
  "heads": {
    "baseline": "6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606",
    "candidate": "6a4641ab91529655102211fde8dad1be9d01cc86"
  },
  "receipt": "/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/992-fixture-walking-contact/20260921045718/receipt.json",
  "capture": "stdout direct to regular files on both sides because baseline pipe capture truncates; baseline also includes uncommitted CLI exitCode fix, not analyzer changes",
  "context": "Interleaved warm-host full CLI calls, one12-second movie, concurrent verification and hosted CI;3trials each, no end-to-end SLO or cold-start claim; candidate extracts more frames",
  "runs": [
    {
      "mode": "baseline",
      "trial": 1,
      "seconds": 5.1655349161010236,
      "selected_frames": 17,
      "frame_count": 360,
      "packet": "4f3760317846aa20d6b89ea4b7b189e8f6ad001920d1f570e6f3649f86e9304d"
    },
    {
      "mode": "candidate",
      "trial": 1,
      "seconds": 3.1614659160841256,
      "selected_frames": 46,
      "frame_count": 360,
      "packet": "15dc7eda7a36a1a7f3db2cbf2cc976b864784910fcb6d1394f24cb253fd5b8e6"
    },
    {
      "mode": "baseline",
      "trial": 2,
      "seconds": 5.316789374919608,
      "selected_frames": 17,
      "frame_count": 360,
      "packet": "4f3760317846aa20d6b89ea4b7b189e8f6ad001920d1f570e6f3649f86e9304d"
    },
    {
      "mode": "candidate",
      "trial": 2,
      "seconds": 3.225020125042647,
      "selected_frames": 46,
      "frame_count": 360,
      "packet": "15dc7eda7a36a1a7f3db2cbf2cc976b864784910fcb6d1394f24cb253fd5b8e6"
    },
    {
      "mode": "baseline",
      "trial": 3,
      "seconds": 5.277335665887222,
      "selected_frames": 17,
      "frame_count": 360,
      "packet": "4f3760317846aa20d6b89ea4b7b189e8f6ad001920d1f570e6f3649f86e9304d"
    },
    {
      "mode": "candidate",
      "trial": 3,
      "seconds": 3.2188560420181602,
      "selected_frames": 46,
      "frame_count": 360,
      "packet": "15dc7eda7a36a1a7f3db2cbf2cc976b864784910fcb6d1394f24cb253fd5b8e6"
    }
  ],
  "median_seconds": {
    "baseline": 5.277335665887222,
    "candidate": 3.2188560420181602
  },
  "same_movie_hashes_and_findings": true,
  "same_retained_pngs": true,
  "repeat_packets_identical_per_mode": true
}
```

## Reproduction

From a provisioned worktree with Node24:

```sh
npm test --workspace @ducktyper/cli -- --run tests/cli-output-pipe.test.ts
npx dt verify
```

The complete timing probe below uses retained local receipt/worktree paths and creates only evidence JSON/stderr. Those paths need equivalent provisioned worktrees and receipt to reproduce. No generated PCM is embedded in this report.

```python
import os,json,pathlib,subprocess,time,statistics
root=pathlib.Path('/Users/rodbot/Documents/SA_Media/recon/overnight-20260921/latency/file-capture');root.mkdir(exist_ok=True)
env=dict(os.environ);env['PATH']='/Users/rodbot/.nvm/versions/node/v24.19.0/bin:'+env['PATH']
worktrees={'baseline':'/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes','candidate':'/Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/walking-contact'}
heads={name:subprocess.check_output(['git','rev-parse','HEAD'],cwd=cwd,text=True).strip() for name,cwd in worktrees.items()}
receipt='/Users/rodbot/Documents/SA_Media/renders/zero-employee/episodes/992-fixture-walking-contact/20260921045718/receipt.json'
rows=[];first={}
for trial in range(3):
 for name,cwd in worktrees.items():
  start=time.perf_counter()
  with (root/f'observe-{name}-{trial}.json').open('w') as out, (root/f'observe-{name}-{trial}.stderr').open('w') as err:
   p=subprocess.run(['npx','dt','episode-observe','--episode=992-fixture-walking-contact','--receipt='+receipt,'--json'],cwd=cwd,env=env,stdout=out,stderr=err)
  elapsed=time.perf_counter()-start
  assert p.returncode==0,name
  d=json.loads((root/f'observe-{name}-{trial}.json').read_text())['data'];assert all(c['status']=='pass' for g in d['performance'] for c in g['contracts'])
  if name in first:assert d==first[name]
  else:first[name]=d
  row={'mode':name,'trial':trial+1,'seconds':elapsed,'selected_frames':len(d['frames']),'frame_count':d['frameCount'],'packet':d['packetKey']};rows.append(row);print(row,flush=True)
a,b=first['baseline'],first['candidate'];assert a['hashes']==b['hashes'];assert a['performance']==b['performance'];assert all(f==next(x for x in b['frames'] if x['frame']==f['frame']) for f in a['frames'])
summary={'heads':heads,'receipt':receipt,'capture':'stdout direct to regular files on both sides because baseline pipe capture truncates; baseline also includes uncommitted CLI exitCode fix, not analyzer changes', 'context':'Interleaved warm-host full CLI calls, one12-second movie, concurrent verification and hosted CI;3trials each, no end-to-end SLO or cold-start claim; candidate extracts more frames','runs':rows,'median_seconds':{name:statistics.median(r['seconds'] for r in rows if r['mode']==name) for name in worktrees},'same_movie_hashes_and_findings':True,'same_retained_pngs':True,'repeat_packets_identical_per_mode':True}
(root/'observe-summary.json').write_text(json.dumps(summary,indent=2)+'\n')
```

## Complete candidate patch

```diff
diff --git a/packages/cli/src/main.ts b/packages/cli/src/main.ts
index 6e117fdb..be1751c7 100644
--- a/packages/cli/src/main.ts
+++ b/packages/cli/src/main.ts
@@ -130,10 +130,13 @@ const isMain =
 
 if (isMain) {
   run(process.argv.slice(2)).then(
-    (code) => process.exit(code),
+    (code) => {
+      // Let pending stdout/stderr writes drain, including large piped JSON.
+      process.exitCode = code;
+    },
     (err) => {
       writeErr(err instanceof Error ? (err.stack ?? err.message) : String(err));
-      process.exit(3);
+      process.exitCode = 3;
     },
   );
 }
diff --git a/packages/cli/tests/cli-output-pipe.test.ts b/packages/cli/tests/cli-output-pipe.test.ts
new file mode 100644
index 00000000..cb7d8b0e
--- /dev/null
+++ b/packages/cli/tests/cli-output-pipe.test.ts
@@ -0,0 +1,41 @@
+import { spawnSync } from "node:child_process";
+import path from "node:path";
+import { fileURLToPath } from "node:url";
+import { describe, expect, it } from "vitest";
+
+import { getCatalog } from "../src/catalog.js";
+
+const cli = fileURLToPath(new URL("../bin/dt.mjs", import.meta.url));
+const repoRoot = path.resolve(path.dirname(cli), "../../..");
+
+function invoke(...args: string[]) {
+  return spawnSync(process.execPath, [cli, ...args], {
+    cwd: repoRoot,
+    encoding: "utf8",
+    maxBuffer: 4 * 1024 * 1024,
+    timeout: 20_000,
+  });
+}
+
+describe("CLI output through a pipe", () => {
+  it("drains a complete catalog larger than the pipe buffer before exiting", () => {
+    const expected = `${JSON.stringify(getCatalog(), null, 2)}\n`;
+    expect(Buffer.byteLength(expected)).toBeGreaterThan(65_536);
+    const result = invoke("commands", "--json");
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(0);
+    expect(result.stdout).toBe(expected);
+    expect(JSON.parse(result.stdout)).toEqual(getCatalog());
+  });
+
+  it("preserves usage exit status and its JSON error payload", () => {
+    const result = invoke("not-a-ducktyper-command", "--json");
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(2);
+    expect(JSON.parse(result.stdout)).toMatchObject({
+      ok: false,
+      kind: "usage-error",
+    });
+    expect(result.stderr).toContain("Unknown command");
+  });
+});
```
