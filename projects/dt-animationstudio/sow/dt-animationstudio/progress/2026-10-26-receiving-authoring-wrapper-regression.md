# Retained receiving evidence: authoring-wrapper-regression

sow: dt-animationstudio-SOW-01

This is historical receiving evidence, not a new execution or acceptance claim. Raw payload: [authoring-canonical-wrapper-regression.patch](https://github.com/matorclawson/org-zeroemployeeorg/blob/692946f1d4f5aa81c7ce580137dadf36bd3b43b5/projects/dt-animationstudio/sow/dt-animationstudio/progress/2026-10-25-receiving-evidence/authoring-canonical-wrapper-regression.patch), source commit `692946f1d4f5aa81c7ce580137dadf36bd3b43b5`, 1831 bytes, SHA256 `6c322cf7f09e3f610fd64f62214616973f5b067a3e6cb171e3a476ec156ebad7`. The fenced payload below is byte-preserved; wrapper text and fence delimiters are additional. Original source files remain on the retained fork and are excluded from this additive carrier.

````
--- a/packages/cli/tests/authoring-hooks.test.ts
+++ b/packages/cli/tests/authoring-hooks.test.ts
@@ -57,6 +57,36 @@
   });
   afterEach(() => rmSync(root, { recursive: true, force: true }));
 
+
+  it("recognizes the shipped delegating hook and propagates the ordinary gate refusal", () => {
+    for (const name of ["pre-push", "pre-push.mjs"]) {
+      writeFileSync(
+        path.join(root, ".husky", name),
+        readFileSync(new URL(`../../../../.husky/${name}`, import.meta.url)),
+      );
+    }
+    expect(installAuthoringHooks(root).kind).toBe("ok");
+    expect(checkAuthoringHook(root, env).ok).toBe(true);
+    const bin = path.join(root, "node_modules/.bin");
+    mkdirSync(bin, { recursive: true });
+    writeFileSync(path.join(bin, "dt"), '#!/bin/sh\nprintf "gate-refused:%s\\n" "$1"\nexit 7\n', { mode: 0o755 });
+    const result = spawnSync(path.join(root, ".husky/_/pre-push"), ["fixture", "fixture-url"], {
+      cwd: root,
+      input: "",
+      encoding: "utf8",
+      env: { ...env, HUSKY: "1", XDG_CONFIG_HOME: path.join(root, "config"),
+        npm_config_cache: path.join(root, "npm-cache"), npm_config_offline: "true" },
+      timeout: 5000,
+    });
+    expect(result.error).toBeUndefined();
+    expect(result.status).toBe(7);
+    expect(result.stdout).toContain("gate-refused:pre-push-verify");
+    writeFileSync(path.join(root, ".husky/pre-push.mjs"), "process.exit(0);\n");
+    expect(checkAuthoringHook(root, env).ok).toBe(false);
+    rmSync(path.join(root, ".husky/pre-push.mjs"));
+    expect(checkAuthoringHook(root, env).ok).toBe(false);
+  });
+
   it("does not mistake a tracked script for an installed hook", () => {
     expect(checkAuthoringHook(root, env)).toMatchObject({ ok: false });
     expect(checkAuthoringHook(root, env).detail).toContain("dt hooks-install");
````
