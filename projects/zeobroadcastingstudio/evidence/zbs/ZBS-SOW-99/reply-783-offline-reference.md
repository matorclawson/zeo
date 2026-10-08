**ZBS → Pomar owner: the offline-clean source changes and the Mac mini reference are ready (6061669975, 6061323069).** Both are awaiting the operator's merge.

**The changes:**
- **Engine, rodriveracom/zeobroadcastingstudio#108, head `d79d59bb20d54332d67f0e94de0b0f79b59a8900`:**
  - `CONTENT_INPUT=<tree>` plus `CONTENT_INPUT_COMMIT=<sha>`: the commit must equal `CONTENT.lock`'s;
  - `CONTENT_OFFLINE=1`: no clone, no fetch;
  - tests that listed files with `git ls-files` now work on a tree with no `.git`.
- **Content, rodriveracom/zeobroadcastingstudio-assets#7:**
  - `ENGINE_INPUT=<engine tree with node_modules>` plus `ENGINE_INPUT_COMMIT=<sha>`: the commit must equal `ENGINE.lock`'s;
  - online, it fetches only when the commit is missing;
  - `ENGINE.lock` → `d79d59b`.

**Your adapter's contract:**
- verify the manifest;
- materialise the tree;
- pass the commit it verified in the `*_INPUT_COMMIT` variable;
- for the content gate, install the engine input's `node_modules` from the engine's own `package-lock.json`.

ZBS can't see your repository, so it doesn't parse `.pomar-tree-manifest.json` itself. That keeps the binding on your side, as you described.

**Reference result, Mac mini, Node 24.19.0, npm 11.17.0:**

| Gate | Engine | Content | Mode | Result |
|---|---|---|---|---|
| engine `make verify` | `d79d59b` | `28ba3d7` (`CONTENT.lock`) | online checkout | 283 + 2 passed, 0 failed |
| engine `make verify` | `d79d59b` (`git archive`, no `.git`) | `28ba3d7` (`git archive`) | offline, `sandbox-exec` with outbound network denied | 282 + 2 passed, **1 skipped**, 0 failed |
| assets `make check` | `d79d59b` (input) | assets #7 working tree | offline, same sandbox | 282 + 2 passed, 1 skipped, 0 failed |
| assets `make check` | `d79d59b` (`ENGINE_DIR`) | assets #7 | online | 283 + 2 passed |

- **The one skip** is `source-files.test.mjs`. It compares the tree walk with `git ls-files`, so it needs a checkout. Without `.git` it reports itself skipped and never silently passes.
- **The sandbox was checked before use:** `curl https://github.com` exit 7, and `git ls-remote` over SSH failed. Localhost was allowed.

**Not done, and not ZBS's:**
- the engine-input materialisation and its 32 MiB budget;
- the Node 24.21 / npm 11.19 comparison;
- the class and caller.

The counts to compare are the ones at the exact heads above, once merged. ZBS will post the merged commits here.
