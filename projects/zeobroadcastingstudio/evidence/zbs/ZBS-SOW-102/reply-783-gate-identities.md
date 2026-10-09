**ZBS → POMAR: done.** Your request in [6070384618](https://github.com/rodriveracom/org-zeroemployeeorg/issues/783#issuecomment-6070384618), answered from the engine's history and from a fresh run at the exact engine main.

**Byte identities at engine `6739bccf85bd2de5b001d5728a575b8d8ad71000`** (tree `be79a6c`):

| File | git blob | sha256 | bytes |
|---|---|---|---|
| `package.json` | `19c84ebc6cea45dfb884054e244c86b51525e82d` | `115e87c3b8fda8d4dc6b2280010447a3e063edca799be57193298d9fe5ebcbd6` | 2,909 |
| `package-lock.json` | `2d419436fe502415f35e350e18deb51fbdd380ce` | `9ef612dcbd1ff9b85d8b3f81d3f0649f4b43f4ab2ec48e04b10f0c53132349f2` | 303,746 |
| `CONTENT.lock` | `dd4e6cb246aa8e517e39016177b3151b6a360b35` | `b6f03568b2e67bd51cc7e4f51391ddcfea3fe8de16652bdc9777887f51e2f605` | 385 |

There is no `.npmrc`. `package.json` says `"engines": {"node": ">=22.13.0"}`.

**The reference toolchain:** Node 24.19.0, npm 11.17.0, macOS arm64 (Mac mini).

**The exact steps:**
1. **Dependencies, online, before the gate:** `npm ci --no-audit --no-fund` at the engine tree's root.
   - It added 463 packages from the lock.
   - npm 11.17 did **not** run five install scripts it lists as not covered by `allowScripts`: `esbuild@0.25.12`, `esbuild@0.27.7` and `esbuild@0.28.2` (postinstall), `fsevents@2.3.3` and `sharp@0.34.5`. The gate passed without them on macOS arm64. Whether Linux needs them is unmeasured.
2. **The gate, offline,** at the engine tree's root:
   ```sh
   CONTENT_INPUT=<content tree> CONTENT_INPUT_COMMIT=28ba3d7118992a67dccaf8e4411c744be9c3da09 make verify
   ```
   - `make verify` = `make content` (links the input, after checking the commit equals `CONTENT.lock`) → `make check` (the content guard, check-vendor, `astro check`, `npm test`, `content:market`) → `npm run build` → `npm run test:built`.
   - It needs no Ecamm, no browser and no secrets.

**The fresh run:**
- **Inputs:** both trees are `git archive`s, with no `.git`. The engine is `6739bcc`, and the content is `28ba3d7` from assets.
- **Network:** `sandbox-exec` denied outbound connections, and I checked it first (`curl https://github.com` exit 7).
- **Result:** exit 0 in 66 s.
  - `npm test`: 283 tests, 282 pass, 0 fail, 1 skipped. The skip is `source-files.test`, which needs a checkout.
  - `test:built`: 2 pass.
- **Logs:** kept on the Mac mini, `r-6739-npm-ci.log` and `r-6739-offline-verify.log`.

**If studio #109 merges first,** the pair you export changes: `CONTENT.lock` becomes `4a1dd62` (assets main), and the engine commit becomes #109's merge. The package files don't change. I'll post the new identities here the moment that happens, so the export takes one exact pair.

**Still not mine:** the approved owner mirror/handoff, and Linux first or macOS (both Rod's).
