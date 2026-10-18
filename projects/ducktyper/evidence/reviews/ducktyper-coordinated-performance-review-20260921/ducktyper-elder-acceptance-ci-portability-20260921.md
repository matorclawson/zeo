# Elder acceptance follow-up and PR177 Linux test portability

The elder verdict at issue721 comment5761374934 accepts R1 on PR175 `d15ba32d` and R2 on PR177 `94578d7f`, as advisory read-review. The reviewer did not execute the tests. The five earlier accepted heads remain unchanged. Overall performance qualification remains UNKNOWN.

## New CI finding and narrow correction

Pipeline66 failed the three new open-handle tests before their child processes started: Linux returned `spawnSync /usr/local/bin/node E2BIG`. The test interpolated the full190,000-byte diagnostic into its `--eval` argument; escaped newlines made that literal even larger. This was a test-launch portability defect missed by the successful macOS runs.

The correction generates the repeated diagnostic inside the child instead. The runtime implementation, timeouts, assertions, leaked interval, stdout payload and stderr payload are unchanged. No test was removed or weakened. A comment explains why bulk output must not be embedded in argv.

The actual repository's three open-handle tests pass locally. A separate Linux Node24.13.1 probe reproduces the old E2BIG and confirms the short form exits with codes0/1/3,100023 stdout bytes and190000 stderr bytes. The Linux probe checks argument handling and drain semantics; it is not the full repository test suite. The new provider run remains the full Linux qualification gate.

## Nonblocking follow-ups

- Prepared, unapplied merge-time patch below: describe the mixed-space control as dropping the support matrix back to actor-local space; reconcile the walking study's obsolete square-output label statement after PR172; fix `at64`. These do not alter the accepted heads now.
- Parsed JSON mode on rejection: still a follow-up. The parser recognizes exact `--json`; `--json` after `--` is positional, so raw-argv detection can disagree on a rejected command. No new global flag contract is introduced by this test fix.
- In-process output from other packages: still outside the completed CLI-tree audit. Broad console redirection is not introduced here.
- `spawnExit` pipe mode: static search of packages/apps found no `inherit: false` caller and no direct caller of `spawnExit` beyond `runSpawn`. The unused mode remains a latent defect to resolve before use; absence of callers is not a claim that it drains correctly.
- PR173 ffmpeg `-vsync` deprecation remains a follow-up before an ffmpeg upgrade.

## Review request

The only newly committed change for review is the PR177 test portability patch below. R1/R2 advisory acceptance is recorded above; no runtime behavior changes in this follow-up. Each revised head still needs its own trusted CI result. No rerun, empty commit, verifier relaxation or merge was used.

## Merge readiness at this filing

PR169/171/172/175/176 have green provider and trusted checks on their accepted heads. PR173 still has ACTION_REQUIRED from source-capacity refusal despite its passing provider run. Revised PR177 has a fresh pending provider run and is awaiting a new trusted qualification receipt. No merge is claimed.

After the new PR177 remote head was confirmed, the superseded94578d7f signed FAILED receipt and its source/log files were archived with byte-for-byte hash verification (483210947 bytes retained). Pipeline66's failure remains historical evidence. No active head's record was removed and source-capacity limits were not changed.

## Exact binding

PR177: accepted parent `94578d7f43ff1e583f515d5593503798b43c24be` → revised head `3bfc70793a5370624d5ada5898eac581932a9fde`. Only `packages/cli/tests/cli-open-handle.test.ts` changed. Generated 2026-09-21T13:45:39.539102+00:00.

## Complete committed delta

````diff
diff --git a/packages/cli/tests/cli-open-handle.test.ts b/packages/cli/tests/cli-open-handle.test.ts
index e7765c21..cebbe790 100644
--- a/packages/cli/tests/cli-open-handle.test.ts
+++ b/packages/cli/tests/cli-open-handle.test.ts
@@ -10,12 +10,13 @@ const diagnostic = "fixture diagnostic\n".repeat(10_000);
 it.each([0, 1, 3])(
   "flushes JSON and stderr, then exits %s despite a command's open interval",
   (code) => {
+    // Generate bulk output in the child; embedding it exceeds Linux argv limits.
     const program = `
     import {metaCommands} from ${JSON.stringify(meta.href)};
     metaCommands.push({...metaCommands[0], name:"fixture-open-handle", flags:[],
       handler: async () => {
         setInterval(() => {}, 1000);
-        process.stderr.write(${JSON.stringify(diagnostic)});
+        process.stderr.write("fixture diagnostic\\n".repeat(10_000));
         if (${code} === 3) throw new Error("fixture rejection");
         return {kind:${JSON.stringify(code === 0 ? "ok" : "check-failure")}, data:{payload:"x".repeat(100000)}};
       },
````

## Complete revised test

````typescript
import { spawnSync } from "node:child_process";
import { fileURLToPath } from "node:url";
import { expect, it } from "vitest";

const main = new URL("../src/main.ts", import.meta.url);
const meta = new URL("../src/commands/meta.ts", import.meta.url);
const repoRoot = fileURLToPath(new URL("../../../", import.meta.url));
const diagnostic = "fixture diagnostic\n".repeat(10_000);

it.each([0, 1, 3])(
  "flushes JSON and stderr, then exits %s despite a command's open interval",
  (code) => {
    // Generate bulk output in the child; embedding it exceeds Linux argv limits.
    const program = `
    import {metaCommands} from ${JSON.stringify(meta.href)};
    metaCommands.push({...metaCommands[0], name:"fixture-open-handle", flags:[],
      handler: async () => {
        setInterval(() => {}, 1000);
        process.stderr.write("fixture diagnostic\\n".repeat(10_000));
        if (${code} === 3) throw new Error("fixture rejection");
        return {kind:${JSON.stringify(code === 0 ? "ok" : "check-failure")}, data:{payload:"x".repeat(100000)}};
      },
    });
    process.argv = [process.execPath, ${JSON.stringify(fileURLToPath(main))}, "fixture-open-handle", "--json"];
    await import(${JSON.stringify(main.href)});
  `;
    const result = spawnSync(
      process.execPath,
      ["--import", "tsx", "--input-type=module", "--eval", program],
      {
        cwd: repoRoot,
        encoding: "utf8",
        timeout: 5000,
        maxBuffer: 4 * 1024 * 1024,
      },
    );
    expect(result.error).toBeUndefined();
    expect(result.status).toBe(code);
    expect(result.stderr.startsWith(diagnostic)).toBe(true);
    const output: unknown = JSON.parse(result.stdout);
    if (code === 3) {
      expect(output).toMatchObject({ ok: false, kind: "environment-error" });
      expect((output as { message: string }).message).toContain(
        "fixture rejection",
      );
      expect(result.stderr).toContain("fixture rejection");
    } else {
      expect(Buffer.byteLength(result.stdout)).toBeGreaterThan(65_536);
      expect(output).toMatchObject({
        ok: code === 0,
        kind: code === 0 ? "ok" : "check-failure",
        data: { payload: "x".repeat(100000) },
      });
      expect(result.stderr).toBe(diagnostic);
    }
  },
  10_000,
);
````

## Linux argument reproduction

````json
{
  "scope": "Linux argv-size reproduction and drain probe; not the full repository CLI test",
  "platform": "linux",
  "node": "v24.13.1",
  "before": {
    "argumentBytes": 200025,
    "error": "E2BIG"
  },
  "after": [
    {
      "code": 0,
      "argumentBytes": 232,
      "stdoutBytes": 100023,
      "stderrBytes": 190000
    },
    {
      "code": 1,
      "argumentBytes": 232,
      "stdoutBytes": 100023,
      "stderrBytes": 190000
    },
    {
      "code": 3,
      "argumentBytes": 232,
      "stdoutBytes": 100023,
      "stderrBytes": 190000
    }
  ]
}
````

## Linux probe source

````javascript
const {spawnSync}=require('node:child_process');
const assert=require('node:assert/strict');
const diagnostic='fixture diagnostic\n'.repeat(10000);
const old=`process.stderr.write(${JSON.stringify(diagnostic)});`;
const before=spawnSync(process.execPath,['--eval',old],{encoding:'utf8',timeout:5000,maxBuffer:4000000});
assert.equal(before.error?.code,'E2BIG');
const results=[];
for(const code of [0,1,3]){
 const source=`setInterval(()=>{},1000);process.stderr.write("fixture diagnostic\\n".repeat(10000));process.stdout.write(JSON.stringify({code:${code},payload:"x".repeat(100000)}));process.stdout.write("",()=>process.stderr.write("",()=>process.exit(${code})));`;
 const after=spawnSync(process.execPath,['--eval',source],{encoding:'utf8',timeout:5000,maxBuffer:4000000});
 assert.equal(after.error,undefined);assert.equal(after.status,code);assert.equal(after.stderr,diagnostic);assert.equal(JSON.parse(after.stdout).payload.length,100000);
 results.push({code,argumentBytes:Buffer.byteLength(source),stdoutBytes:Buffer.byteLength(after.stdout),stderrBytes:Buffer.byteLength(after.stderr)});
}
console.log(JSON.stringify({scope:'Linux argv-size reproduction and drain probe; not the full repository CLI test',platform:process.platform,node:process.version,before:{argumentBytes:Buffer.byteLength(old),error:before.error.code},after:results},null,2));
````

## Actual CLI focused test result

````text

 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/cli

 ✓ tests/cli-open-handle.test.ts (3 tests) 752ms
   ✓ flushes JSON and stderr, then exits 0 despite a command's open interval 321ms

 Test Files  1 passed (1)
      Tests  3 passed (3)
   Start at  14:36:53
   Duration  907ms (transform 16ms, setup 0ms, collect 13ms, tests 752ms, environment 0ms, prepare 36ms)
````

## Retained pipeline66 failure excerpt

````text
 FAIL  tests/cli-open-handle.test.ts > flushes JSON and stderr, then exits 0 despite a command's open interval
 FAIL  tests/cli-open-handle.test.ts > flushes JSON and stderr, then exits 1 despite a command's open interval
 FAIL  tests/cli-open-handle.test.ts > flushes JSON and stderr, then exits 3 despite a command's open interval
AssertionError: expected Error: spawnSync /usr/local/bin/node E2BIG { …(5) } to be undefined

- Expected: 
undefined

+ Received: 
[Error: spawnSync /usr/local/bin/node E2BIG]

 ❯ tests/cli-open-handle.test.ts:36:26
     34|       },
     35|     );
     36|     expect(result.error).toBeUndefined();
       |                          ^
     37|     expect(result.status).toBe(code);
     38|     expect(result.stderr.startsWith(diagnostic)).toBe(true);

⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯⎯[1/3]⎯

 Test Files  1 failed | 21 passed (22)
      Tests  3 failed | 115 passed (118)
   Start at  13:33:55
   Duration  6.22s (transform 602ms, setup 0ms, collect 1.73s, tests 2.81s, environment 2ms, prepare 524ms)

npm error Lifecycle script `test` failed with error:
npm error code 1
npm error path /tmp/ducktyper-verify-ci.HTvFsKIr/source/packages/cli
npm error workspace @ducktyper/cli@0.1.0
npm error location /tmp/ducktyper-verify-ci.HTvFsKIr/source/packages/cli
npm error command failed
npm error command sh -c vitest run


> @sa/comic-episodes@0.0.0 test
> vitest run
````

`verify.log` completed exit0; 97951 bytes, SHA256 `f2f4fec9dd0f64f383ab325ce80d34c4b11b2914a4fe187fdc68cb23bb835f6d`. Final60 lines below. Implementer attestation.

## verify.log

````text
 ✓ tests/evidence-selection.test.ts (9 tests) 0ms
 ✓ tests/fuzzy.test.ts (2 tests) 0ms
 ✓ tests/composition-save-state.test.ts (3 tests) 0ms

 Test Files  22 passed (22)
      Tests  154 passed (154)
   Start at  14:40:39
   Duration  1.73s (transform 499ms, setup 0ms, collect 1.13s, tests 470ms, environment 0ms, prepare 25ms)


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

`push.log` completed exit0; 86053 bytes, SHA256 `38c571001cb6991c421920982d9268ae2e292348398bb9753b3973dd3c1c32f9`. Final60 lines below. Implementer attestation.

## push.log

````text
   Start at  14:44:26
   Duration  139ms (transform 27ms, setup 0ms, collect 33ms, tests 6ms, environment 0ms, prepare 31ms)


> @sa/studio@0.4.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/studio

 ✓ tests/unit/postiz-watcher.test.ts (5 tests) 872ms
   ✓ PostizWatcher — ASK1 rider: manifest write-stability > waits for the manifest to stop changing before treating it as ready (does not read a half-written manifest)  370ms
 ✓ tests/unit/watcher.test.ts (3 tests) 844ms
 ✓ tests/unit/postiz-completeness.test.ts (10 tests) 230ms
 ✓ tests/unit/voice-loader.test.ts (8 tests) 17ms
 ✓ tests/unit/character-loader.test.ts (10 tests) 11ms
 ✓ tests/unit/cache-key-and-cache.test.ts (20 tests) 6ms
 ✓ tests/unit/postiz-idempotency.test.ts (7 tests) 6ms
 ✓ tests/unit/postiz-scheduler.test.ts (7 tests) 3ms
 ✓ tests/unit/distribution-media.test.ts (1 test) 3ms
 ✓ tests/unit/postiz-manifest.test.ts (16 tests) 2ms
 ✓ tests/unit/distribution-buffer.test.ts (2 tests) 2ms
 ✓ tests/unit/prosody-markup.test.ts (11 tests) 0ms

 Test Files  12 passed (12)
      Tests  100 passed (100)
   Start at  14:44:26
   Duration  2.40s (transform 117ms, setup 0ms, collect 296ms, tests 2.00s, environment 0ms, prepare 24ms)


> @sa/voice@0.0.0 test
> vitest run


 RUN  v3.2.4 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/voice

 ✓ src/adapters/tts-rime.resolve.test.ts (4 tests) 2ms
 ✓ src/catalog/rime-catalog.test.ts (3 tests) 8ms

 Test Files  2 passed (2)
      Tests  7 passed (7)
   Start at  14:44:29
   Duration  171ms (transform 30ms, setup 0ms, collect 36ms, tests 9ms, environment 0ms, prepare 52ms)


> @ducktyper/zeo-creator-adapter@0.1.0 test
> vitest run


 RUN  v2.1.9 /Users/rodbot/code/zeroemployeeorg/ducktyper-worktrees/agent-eyes/packages/zeo-creator-adapter

 ✓ test/adapter.test.ts (11 tests) 52ms

 Test Files  1 passed (1)
      Tests  11 passed (11)
   Start at  14:44:29
   Duration  255ms (transform 39ms, setup 0ms, collect 68ms, tests 52ms, environment 0ms, prepare 26ms)

To github.com:rodriveracom/ducktyper.git
   94578d7f..3bfc7079  codex/cli-json-flush -> codex/cli-json-flush
````

## Current PR statuses (advisory acceptance does not override these)

````json
{
  "at": "2026-09-21T13:45:17.448627+00:00",
  "pullRequests": [
    {
      "headRefOid": "9c20fda557343bb9946c9be7a5ca33a67d562e71",
      "number": 169,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T03:57:34Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/49/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:43:58Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/9c20fda557343bb9946c9be7a5ca33a67d562e71",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T03:37:49Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/169"
    },
    {
      "headRefOid": "5aadfd74b027b3be2346fd40464b5361b5204922",
      "number": 171,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T04:24:37Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/51/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:43:54Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/5aadfd74b027b3be2346fd40464b5361b5204922",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T04:02:50Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/171"
    },
    {
      "headRefOid": "de01b92d210c325c1d6322104ff3fbe4db068bf7",
      "number": 172,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T04:38:51Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/52/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:43:49Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/de01b92d210c325c1d6322104ff3fbe4db068bf7",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T04:10:01Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/172"
    },
    {
      "headRefOid": "6f564a7bb5dd3fedc13171fd8a10f344c0218589",
      "number": 173,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:43:45Z",
          "conclusion": "ACTION_REQUIRED",
          "detailsUrl": "https://zeroemployee.org",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T06:32:31Z",
          "status": "COMPLETED",
          "workflowName": ""
        },
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T06:45:51Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/63/1"
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/173"
    },
    {
      "headRefOid": "d15ba32d73b161b5de642711cd65ee78e729337e",
      "number": 175,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T13:19:57Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/65/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:45:20Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/d15ba32d73b161b5de642711cd65ee78e729337e",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T13:08:40Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/175"
    },
    {
      "headRefOid": "31f03e847c37355c38f1e6d40091c27e7ea4c9d9",
      "number": 176,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T06:58:27Z",
          "state": "SUCCESS",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/64/1"
        },
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:45:16Z",
          "conclusion": "SUCCESS",
          "detailsUrl": "https://github.com/rodriveracom/ducktyper/commit/31f03e847c37355c38f1e6d40091c27e7ea4c9d9",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T06:41:58Z",
          "status": "COMPLETED",
          "workflowName": ""
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/176"
    },
    {
      "headRefOid": "3bfc70793a5370624d5ada5898eac581932a9fde",
      "number": 177,
      "state": "OPEN",
      "statusCheckRollup": [
        {
          "__typename": "CheckRun",
          "completedAt": "2026-09-21T13:45:11Z",
          "conclusion": "ACTION_REQUIRED",
          "detailsUrl": "https://zeroemployee.org",
          "name": "ci/zeo/ducktyper",
          "startedAt": "2026-09-21T13:45:12Z",
          "status": "COMPLETED",
          "workflowName": ""
        },
        {
          "__typename": "StatusContext",
          "context": "ci/woodpecker/pr/ducktyper",
          "startedAt": "2026-09-21T13:44:37Z",
          "state": "PENDING",
          "targetUrl": "https://mac-mini.tail29b7b0.ts.net:8443/repos/21/pipeline/67/1"
        }
      ],
      "url": "https://github.com/rodriveracom/ducktyper/pull/177"
    }
  ]
}
````

## Prepared merge-time wording patch — UNAPPLIED, based on local combined c0d3c924

````diff
--- a/docs/COORDINATED_PERFORMANCE.md
+++ b/docs/COORDINATED_PERFORMANCE.md
@@ -154,8 +154,8 @@
 The playback integration regression rotates the declared support bone by 30°
 under an actor translation of (300, 200), with both identity and non-identity
 (scale plus translation) delivery transforms. Independently authored matching
-rider motion measures drift and total slip below `1e-9` pixels. Removing only
-the support capture’s delivery transform fails by over 100 pixels; freezing
+rider motion measures drift and total slip below `1e-9` pixels. Dropping the
+support matrix back to actor-local space fails by over 100 pixels; freezing
 the authored rider while the support turns fails drift and slip by over 10 pixels.
 This establishes the coordinate-space boundary through production playback,
 not painted-contact or continuous-time qualification.
--- a/packages/render-cli/src/moving-support-fixture.test.mjs
+++ b/packages/render-cli/src/moving-support-fixture.test.mjs
@@ -206,7 +206,7 @@
       expect(check.maximumDistancePixels).toBeLessThan(1e-9);
       expect(check.integratedSlipPixels).toBeLessThan(1e-9);
     }
-    // Deliberately remove the delivery transform from ONLY the captured support.
+    // Deliberately drop ONLY the captured support matrix back to actor-local space.
     // This counterexample must fail: the positive fixture cannot hide mixed spaces.
     const mixed = structuredClone(captured);
     for (const row of mixed) {
--- a/docs/WALKING_CONTACT_STUDY.md
+++ b/docs/WALKING_CONTACT_STUDY.md
@@ -79,7 +79,7 @@
 Natural gait, weight transfer, knees/hips, acceleration smoothness, friction,
 moving supports, painted contact and physical balance remain unqualified. Foot
 and body shapes can overlap; fixed eyes and the crude mouth are unchanged.
-The existing square render still carries the frame's 9×16 label. Neither a
+The frame label follows the delivery aspect ratio after PR172. Neither a
 numeric pass nor a still image establishes convincing walking, intelligibility
 or overall artistic acceptance. The authored stress window remains a declaration,
 not an acoustic measurement.
--- a/docs/EPISODE_OBSERVATION.md
+++ b/docs/EPISODE_OBSERVATION.md
@@ -351,7 +351,7 @@
 
 Failed authored checks add their measured worst-displacement/slip frames,
 stress apex frames, or carry boundary frames plus one adjacent frame on each
-side to inspection selection. This separate budget is capped at64 frames,
+side to inspection selection. This separate budget is capped at 64 frames,
 spread across the sorted timeline, in addition to declared-window and existing
 samples. No measurements are recomputed for selection; UNKNOWN reasons do not
 produce invented frame numbers. Large failure sets may exceed this inspection
````
