---
sow: llmals-shared-episode-world-bubble-contract
n: 26
schema_rev: 17
project: ducktyper
status: HELD
lifecycle: DESIGN-MEMO
created: '2026-08-30'
updated: '2026-08-30'
genre: sow
done_when: "Sparring accepts D5-H; checkpoint A remains separately unauthorized until explicitly granted."
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: zeroemployeeorg/ducktyper
requested_by: "operator directive 2026-08-30"
depends_on:
  - "ruling: RULING-383"
  - "ruling: RULING-397"
  - "ruling: RULING-398"
supersedes: llmals-shared-episode-world-bubble-contract-SOW-25-d5g-deterministic-baseline-contract-2026-08-30.md
---

# SOW-26 — D5-H hermetic Vitest baseline design

## Binding state

D5-G is **MODIFY**. D5-H is the sole authorized read-only correction. Checkpoint A must not start. DuckTyper source, checkpoint B, D6, rendering, E04 and PR work remain held. DuckTyper remains clean at `661cc81937c8692b2d607e2bd1483d2268fcfddb`.

## Corrected reachable production context matrix

The prior `grounded-depth-on-foreground` row is removed: it is unreachable. `NarrativeStage` passes `propDepthOpt` only to the background `renderElement` call; its foreground call always passes `undefined` depth. The production rows are:

- background grounded depth: depth scale, depth blur, contact shadow, supplied ground color;
- background non-grounded: depth bypass and production-reachable zero tint strength;
- foreground grounded: depth absent, no shadow, supplied ground color;
- foreground non-grounded blur: depth absent and CSS blur, still fail-closed for containment; and
- background grounded tint-present: paired filter ID/reference canonicalization.

`synthetic-foreground-depth` and `synthetic-groundColor-omitted` remain explicitly synthetic direct-API cases, outside production-context completeness. All accepted D5-F producer census, dynamic HorizonStrip/RollingHill ranges, DataPipe 2/3/4 arrows, pins, local-shape branches, parser, exact Fixture control flow, single-cure rule, baseline chronology and later holds remain unchanged.

## Test-only hermetic brand configuration for a future checkpoint A

If and only if checkpoint A is later explicitly authorized, it adds **only**
`packages/render-remotion/vitest.config.ts` alongside the test-side baseline
manifest/census/parser/fixtures. This is test configuration, not production
source; no `sceneEngine.ts`, `worldProps.tsx`, `NarrativeStage.tsx`, package
metadata, renderer component, or runtime brand-selection byte changes.

The config copies the proven virtual-brand YAML idiom from
`packages/office-hours-scenes/vitest.config.ts:63-90`, but pins it rather than
calling `resolveActiveBrand()`:

```ts
const zeroEmployeeYaml = path.resolve(
  here, "../../brands/zero-employee/zero-employee.brand.yaml",
);
const brandYamlRaw = (): Plugin => ({
  name: "brand-yaml-raw",
  transform(src, id) {
    if (id.endsWith(".brand.yaml")) {
      return { code: `export default ${JSON.stringify(src)};`, map: null };
    }
  },
});

export default defineConfig({
  plugins: [brandYamlRaw()],
  resolve: {
    alias: [
      { find: "virtual-active-brand.brand.yaml", replacement: zeroEmployeeYaml },
      ...workspaceAliasesNeededByRenderRemotion,
    ],
  },
  test: { environment: "node", sequence: { shuffle: false, concurrent: false } },
});
```

This uses the exact virtual specifier imported by
`render-remotion/src/brand/active.ts`; the transform exports YAML as one raw
string, the Vitest counterpart to the proven webpack `asset/source` rule. It
does not read `SA_BRAND`, `SA_BRAND_PATH`, or any ambient brand variable. The
fixture manifest records the pinned descriptor path and SHA-256:

```text
brands/zero-employee/zero-employee.brand.yaml
3419c79fe76d2270be4c2d6a560206b32fbcace5d8b6a4a893cc71b524762d9f
```

Baseline setup asserts that the raw imported string hashes to that value and
`parseBrandDescriptor(...).meta.id === "zero-employee"`; a different ambient
brand cannot alter the capture. A descriptor-byte change fails comparison and
requires a new separately reviewed baseline packet, never silent regeneration.

## Determinism and ownership retained

Tint IDs are still canonicalized case-locally with paired ID/reference
validation before stored hashing; repeat and reversed-manifest-order captures
must agree. `producerCaseId` remains entirely in the test-side manifest/AST
census and no production construction site gains an annotation. Normal tests
are compare-only and cannot overwrite baseline fixtures.

Checkpoint A, if later cleared, remains an independently remotely durable,
baseline-only review gate before resolver checkpoint B. D5-H itself makes no
DuckTyper change and grants no checkpoint authority.

## Handoff

D5-H is read-only review material. All decisions and findings in this session are filed in this SOW chain: yes.
