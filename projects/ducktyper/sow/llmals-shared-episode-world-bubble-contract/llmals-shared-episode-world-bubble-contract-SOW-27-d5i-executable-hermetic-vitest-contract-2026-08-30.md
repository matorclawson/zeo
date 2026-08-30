---
sow: llmals-shared-episode-world-bubble-contract
n: 27
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
done_when: "Sparring accepts D5-I; checkpoint A remains separately unauthorized until an explicit bounded grant."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "ruling/SPARRING-VERDICT-DUCKTYPER-D5G-2026-08-30.md"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-398"
  - "ruling/SPARRING-VERDICT-DUCKTYPER-D5G-2026-08-30.md"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-26-d5h-hermetic-vitest-baseline-design-2026-08-30.md
---

# SOW-27 — D5-I executable hermetic Vitest contract

## Exact predecessor and holds

This filing incorporates and cites exact D5-G verdict `5ecede77d45c1abeb5c71200718dd917eef6e82f`. Checkpoint A remains unauthorized. D5-I changes no DuckTyper byte; source, checkpoint B, D6, rendering, E04 and PR work remain held. DuckTyper ground remains clean at `661cc81937c8692b2d607e2bd1483d2268fcfddb`.

The two existing intentional A/A RED receipts remain evidence, not failures to overwrite:

| receipt | SHA-256 | assertion |
| --- | --- | --- |
| `/tmp/ducktyper-d5g-render-remotion-aa-gBZT6u/output.log` | `b7edf63bd5345b9b2e26db928e2df747aba4fee67bace2c6675a4b305a27f6b2` | package test has no test files/configuration |
| `/tmp/ducktyper-d5g-worldprops-import-aa-1qWYsx/output.log` | `f8603e4adbbf00ab8d2eca445586c398728cc0fb24450c7ff83953c13ba6b0f7` | direct worldProps import cannot resolve virtual brand YAML |

## Reachable production matrix only

Delete every grounded-foreground production row. Actual production rows derive from semantic AST call anchors, not durable line numbers: `NarrativeStage`'s `bgElements.map` call invokes `renderElement` with `propDepthOpt` and `groundColorFor(variant)`; its `fgElements.map` call invokes it with `undefined` depth and the same ground-color expression. The only current foreground producer class is promoted suspended props. A grounded-foreground direct API test is synthetic, explicitly excluded from production completeness. All D5-F producer domains, local shapes, outer contexts, tint determinism, parser, pin cases, Fixture arithmetic and single-cure constraints remain carried.

## Exact future test-only Vitest resolution contract

If later checkpoint A is expressly granted, its bounded test-only scope includes `packages/render-remotion/vitest.config.ts`, baseline tests/fixtures and the test-side AST manifest/census/parser only. Its configuration is executable without `resolveActiveBrand`, ambient selection, package metadata, lockfile, production-source, or external-dependency changes:

```ts
import path from "node:path";
import { fileURLToPath } from "node:url";
import { defineConfig, type Plugin } from "vitest/config";

const here = path.dirname(fileURLToPath(import.meta.url));
const repo = path.resolve(here, "../..");
const zeroEmployeeYaml = path.join(
  repo, "brands/zero-employee/zero-employee.brand.yaml",
);
const rawBrandYaml = (): Plugin => ({
  name: "d5-baseline-brand-yaml-raw",
  transform(source, id) {
    if (id.endsWith(".brand.yaml")) {
      return { code: `export default ${JSON.stringify(source)};`, map: null };
    }
  },
});

export default defineConfig({
  plugins: [rawBrandYaml()],
  resolve: {
    alias: [
      { find: "virtual-active-brand.brand.yaml", replacement: zeroEmployeeYaml },
      { find: /^@sa\/core$/, replacement: path.join(repo, "packages/core/src/index.ts") },
      { find: /^@sa\/core\//, replacement: path.join(repo, "packages/core/src") + "/" },
      { find: /^@sa\/brand-descriptor$/, replacement: path.join(repo, "packages/brand-descriptor/src/index.ts") },
      { find: /^@sa\/brand-descriptor\//, replacement: path.join(repo, "packages/brand-descriptor/src") + "/" },
    ],
  },
  test: { environment: "node", include: ["tests/**/*.test.ts"], sequence: { shuffle: false, concurrent: false } },
});
```

This is the proven transform-only virtual-brand YAML shape, now with no placeholder alias spread. The raw YAML transform runs once; the exact virtual specifier resolves to a fixed catalogued descriptor. `packages/render-remotion` currently imports only the two named workspace packages in the baseline load path, and each exact/subpath alias is declared above. An unresolvable workspace import is a test-collection RED, never an ambient fallback.

## Pinned descriptor and hostile-environment proof

The canonical baseline descriptor is fixed independently of `SA_ACTIVE_BRAND` and `SA_BRAND_PATH`:

```text
path: brands/zero-employee/zero-employee.brand.yaml
SHA-256: 3419c79fe76d2270be4c2d6a560206b32fbcace5d8b6a4a893cc71b524762d9f
meta.id: zero-employee
```

Baseline setup reads the aliased raw module, hashes it, and asserts both that hash and `meta.id`; it never reads brand env variables. The normal compare-only commands required after a future A exists are:

```bash
env -i PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:/usr/bin:/bin \
  npm test --workspace @sa/render-remotion -- worldPropBaseline

SA_ACTIVE_BRAND=profrod \
SA_BRAND_PATH=/private/tmp/ducktyper-master-production-reseat-20260829/brands/profrod/profrod.brand.yaml \
PATH=/Users/rodbot/.nvm/versions/node/v24.19.0/bin:$PATH \
  npm test --workspace @sa/render-remotion -- worldPropBaseline
```

Each must report Node `v24.19.0`, zero test failures, the pinned descriptor path/hash/meta ID, the same manifest-indexed canonical hashes (including repeat/reversed-order tint proof), unchanged `git rev-parse HEAD` at the A checkpoint, zero fixture changes (`git diff --exit-code -- tests/fixtures`), and clean worktree (`git status --short` empty). The hostile ProfRod command is a GREEN only when its canonical hashes are identical to the clean-environment result; any descriptor/hash divergence is fail-closed.

## Retained chronology and ownership

`producerCaseId` remains only in test-side AST census/manifest. Tint IDs remain case-local canonicalized paired definition/references before hashing. A remains independently remote-durable and reviewed before B; B must consume its fixtures read-only. D5-I does not authorize A, tests, source mutation or any later queue item.

## Handoff

D5-I is review material only. All decisions and findings in this session are filed in this SOW chain: yes.
