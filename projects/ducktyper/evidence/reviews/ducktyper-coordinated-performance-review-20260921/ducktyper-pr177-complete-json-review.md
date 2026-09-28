# PR177 complete JSON output review

Current candidate `82bed8b6f44f1a5f62ef11c7ad43fc095edb370c` against main6022dda8ecab4ebbe5c2ee9ba6e78e7f0b3c8606. https://github.com/rodriveracom/ducktyper/pull/177

This supersedes cfa3a88f for current scope; its original pipe regression and1.2MB real observation evidence remain retained. Complete five-file patch below.

## Two reproduced defects

1. Large command-catalog and observation JSON was truncated to65536bytes through a subprocess pipe despite exit0. The entry point called `process.exit()` immediately after queuing output. Setting `process.exitCode` lets pending stdout/stderr writes drain; outcome codes remain unchanged.
2. `dt episode-compile --json` inherited a child's stdout path and prepended it to the parent JSON object. This also exited0 with invalid JSON. `runSpawn` now redirects inherited child stdout to stderr when the parent is in JSON mode. Text mode preserves inherited stdout/stderr. Children remain live-streamed without parent buffering; their two diagnostic streams can interleave on stderr.

The second defect was reproduced on both991 and committed996. For the same996 fixture, before the routing fix stdout began:

```text
episodes/996-fixture-agent-observation.ir.json{
  "ok": true,
  "kind": "ok",
  "message": null,
  "data": null,
  "command": "episode-compile"
}
```

After:

```json
{
  "ok": true,
  "kind": "ok",
  "message": null,
  "data": null,
  "command": "episode-compile"
}
```

The path/progress remains on stderr. This scopes the change to inherited subprocess output; it does not claim a new result schema or a full audit of every command.

## Validation

Five child-process tests pass: complete catalog bytes through a pipe; usage error JSON/exit2;100KB child stdout redirected away from JSON on both success and failure; text-mode stream preservation. The catalog test fails on main before the drain fix. The corrected subprocess test yields2FAIL/1PASS before routing and3PASS after routing. An initial test-harness escaping mistake and overly strict line-boundary assumption were corrected; those exploratory failures are not evidence of product failures. The final test compares all diagnostic bytes while allowing the two child streams to interleave.

Full `dt verify` and normal pre-push passed on this revision. Logs: `latency/verify-cli-routing.log`, `push-cli-routing.log`, `subprocess-{{before,after}}.log`. Earlier drain validation separately retained.

A real clean PR171 movie `992-fixture-walking-contact/20260921045718` was observed through Python subprocess pipes with the drain patch:1195916bytes,17selectedframes,18findings, valid JSON and exit0. That run used an uncommitted drain patch identical to the committed fix; no new movie render is claimed.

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

## Reproduce

```sh
npm test --workspace @ducktyper/cli -- --run tests/cli-output-pipe.test.ts tests/cli-subprocess-output.test.ts
npx dt verify
```

For an actual compile, capture `npx dt episode-compile --episode=996-fixture-agent-observation --json` through a subprocess pipe and parse stdout as one JSON object. Compile writes generated IR/actions under the standard cache/mirror paths; no provider call is needed.

The earlier full-command timing report is retained on issue721 comment5755842462 (small-sample5.28s→3.22s comparison of observer implementations, not this routing change's speedup). Broader latency measurements are being gathered separately on a pinned combined integration.

## CI and limits

Independent review and new-head trusted hosted CI remain required. Old pipeline58 belongs to cfa3a88f and cannot qualify82bed8b6. The source-freeze disk incident and quarantine are recorded separately; no trust gate or quota was relaxed. Neither fix establishes render quality or covers arbitrary direct writes outside the inherited subprocess helper.

## Complete final patch

```diff
diff --git a/docs/CLI.md b/docs/CLI.md
index 9f0af350..13b6e2f1 100644
--- a/docs/CLI.md
+++ b/docs/CLI.md
@@ -43,7 +43,7 @@ such as `sa-snapshot CMD=...` and `flatten-src` remain available.
 3. **Global flags** — `--json`, `--tips` / `--no-tips`, `--dry-run`, `--help`, `--version`, `--no-color`.
 4. **No prompts** — missing flags exit `2` with Fix / Did you mean.
 5. **Exit codes** — `0` ok, `1` check failure, `2` usage, `3` environment.
-6. **JSON** — `--json` → structured stdout only; tips/progress on stderr.
+6. **JSON** — `--json` → structured stdout only; tips/progress and inherited child-process output go to stderr. Pending writes drain before process exit, including large observation packets piped to agents.
 7. **Discovery** — `dt commands --json` is the machine catalog.
 
 ## Quick start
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
diff --git a/packages/cli/src/run.ts b/packages/cli/src/run.ts
index 3cd94b3c..84f16357 100644
--- a/packages/cli/src/run.ts
+++ b/packages/cli/src/run.ts
@@ -22,6 +22,8 @@ export type SpawnSpec = {
   env?: NodeJS.ProcessEnv;
   /** If true, inherit stdio; else pipe and capture (default inherit). */
   inherit?: boolean;
+  /** Keep child diagnostics off structured parent stdout. */
+  stdoutToStderr?: boolean;
 };
 
 export async function spawnExit(spec: SpawnSpec): Promise<number> {
@@ -30,7 +32,11 @@ export async function spawnExit(spec: SpawnSpec): Promise<number> {
     const child = spawn(spec.cmd, spec.args, {
       cwd: spec.cwd,
       env: spec.env ?? process.env,
-      stdio: inherit ? "inherit" : "pipe",
+      stdio: inherit
+        ? spec.stdoutToStderr
+          ? ["inherit", 2, 2]
+          : "inherit"
+        : "pipe",
       shell: false,
     });
     child.on("error", reject);
@@ -55,6 +61,7 @@ export async function runSpawn(
     const code = await spawnExit({
       ...spec,
       cwd: spec.cwd ?? ctx.repoRoot,
+      stdoutToStderr: ctx.global.json || spec.stdoutToStderr,
     });
     return fromExitCode(code, label);
   } catch (err) {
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
diff --git a/packages/cli/tests/cli-subprocess-output.test.ts b/packages/cli/tests/cli-subprocess-output.test.ts
new file mode 100644
index 00000000..f06c1f42
--- /dev/null
+++ b/packages/cli/tests/cli-subprocess-output.test.ts
@@ -0,0 +1,60 @@
+import { spawnSync } from "node:child_process";
+import { fileURLToPath } from "node:url";
+import { expect, it } from "vitest";
+
+const repoRoot = fileURLToPath(new URL("../../../", import.meta.url));
+function invoke(json: boolean, code: number) {
+  const runUrl = new URL("../src/run.ts", import.meta.url).href;
+  const formatUrl = new URL("../src/format.ts", import.meta.url).href;
+  const outcomeUrl = new URL("../src/outcome.ts", import.meta.url).href;
+  const childProgram = `process.stdout.write("child-out\\n".repeat(10000)); process.stderr.write("child-err\\n"); process.exitCode=${code};`;
+  const program = `
+    import {runSpawn} from ${JSON.stringify(runUrl)};
+    import {emitOutcome} from ${JSON.stringify(formatUrl)};
+    import {exitCodeFor} from ${JSON.stringify(outcomeUrl)};
+    const global = {json: ${json}, tips:false, dryRun:false, noColor:true, help:false, version:false};
+    const ctx = {repoRoot:process.cwd(),args:{},positionals:[],raw:[],global};
+    const outcome = await runSpawn(ctx, 'fixture-child', {
+      cmd:process.execPath,
+      args:['--eval', ${JSON.stringify(childProgram)}],
+    });
+    emitOutcome(outcome, global);
+    process.exitCode = exitCodeFor(outcome);
+  `;
+  return spawnSync(
+    process.execPath,
+    ["--import", "tsx", "--input-type=module", "--eval", program],
+    {
+      cwd: repoRoot,
+      encoding: "utf8",
+      maxBuffer: 1024 * 1024,
+      timeout: 20_000,
+    },
+  );
+}
+
+it.each([0, 1])(
+  "keeps child logs out of JSON stdout on child exit %s",
+  (code) => {
+    const result = invoke(true, code);
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(code);
+    expect(JSON.parse(result.stdout)).toMatchObject({
+      ok: code === 0,
+      kind: code === 0 ? "ok" : "check-failure",
+    });
+    // The two child streams may interleave when they share the stderr pipe.
+    expect(result.stderr.replace("child-err\n", "")).toBe(
+      "child-out\n".repeat(10000),
+    );
+    expect(result.stderr).toContain("child-err\n");
+  },
+);
+
+it("preserves inherited child stdout and stderr for text-mode commands", () => {
+  const result = invoke(false, 0);
+  expect(result.error).toBeUndefined();
+  expect(result.status).toBe(0);
+  expect(result.stdout.match(/child-out\n/g)).toHaveLength(10000);
+  expect(result.stderr).toBe("child-err\n");
+});
```
