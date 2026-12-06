# Astro home and article slice

sow: zeroemployee-SOW-187

The experimental Astro consumer renders the existing rich home and
`/articles/sovereign-agents-what-is-it`. It reuses the property’s content,
retrofuturistic components, tokens, and unchanged assets. This is not the tiny
`homepage/` rollback page. It is also not the complete site migration: all other
route families still belong to the retained React application, and this partial
artifact must not replace the production site.

The shared private packages are `site-ui`, `site-config`, and `astro-integration`
at exactly `0.1.0-alpha.1`. The pure publication core remains alpha.4; its packed
archive still matches the approved `16a52122...` bytes. Package hashes are inputs
in `astro/package.json`, not a public registry release. The generic Button
primitive and class utilities are actually imported through slice-only aliases;
the property retains its existing Button variants. The root Button, utility,
dependency lock, rich build, and rollback producer remain unchanged.

Astro renders real HTML and hydrates the existing React interaction components
using the [official React integration](https://docs.astro.build/en/guides/integrations-guide/react/).
The static-route compatibility links use real browser navigation. A memory
router would intercept clicks without rendering an Astro destination. The
compatibility layer covers this finite slice, not a general replacement for
React Router across all remaining routes.

## Explicit preparation

Use the existing qualified Node 24.19.0 and npm 11.17.0. The separate slice lock
resolves React/ReactDOM 19.2.8, TypeScript 5.9.3, Astro 7.3.5,
`@astrojs/react` 7.1.9, and `oxc-transform-react` 0.156.0. No root upgrade occurs.

The initial tool-only preparation lock was 583,273 bytes, SHA256
`239bdac68e8b97614542844daf7859af58e1a34eab0dde72f8fda1c198acf59e`.
The explicit offline operation on November 14, 2026, at approximately 5:02 PM UTC
added the four compiled private `file:vendor` candidates with scripts ignored.
The build’s actual slice lock is 556,253 bytes, SHA256
`791dcb94d8fc20ba7e3e3846b36cdc130c5ed1508d3897f6a92ffd685b94c5e6`.
It is frozen in `astro/package-lock.json`. The earlier tool-only hash does not
identify the build graph.

1. Qualify the exact platform source. Its `scripts/verify_site_slice.ts --pack`
   command semantically checks and compiles the typed sources using the prepared
   compiler, then produces four private tarballs and a `PACK-RECEIPT.json`.
   Source TypeScript exports are compiled into normal JavaScript and declarations
   in those candidates; Node does not strip types from installed node_modules.
2. In a new private mounted graph directory, copy `astro/package.json` and its
   lock, then place the exact four archives in `vendor/`. Verify their hashes
   against `zeoPlatform.packages` and the platform receipt. Do not add archives
   or node_modules to the property source checkout.
3. Materialize the frozen lock using `npm ci --offline --ignore-scripts
   --no-audit --no-fund --prefix /absolute/owned/graph`, with explicitly private
   HOME, npm config, cache, and TMPDIR. Pre-acquire any missing exact registry
   inputs through the admitted preparation route; never silently retry online,
   enable lifecycle scripts, or substitute versions. The observed prepared
   graph has 882 host packages; counts are evidence, not an admission rule.

## Build and receiving

Run from the property worktree through the existing admitted ordinary source
execution route and pinned network-deny profile:

```sh
/path/to/qualified/node scripts/astro-slice.ts build \
  --tools /Volumes/ZeoWorkCS/zeroemployee/your-slice/qualified-tools \
  --scratch /Volumes/ZeoWorkCS/zeroemployee/your-slice/checks \
  --output /Volumes/ZeoWorkCS/zeroemployee/your-slice/output/new-artifact \
  --packages /Volumes/ZeoWorkCS/zeroemployee/your-slice/packages/run/PACK-RECEIPT.json
```

All paths are explicit owning examples, not permission to use another seat’s
workspace. Output must be new and disjoint. The command verifies the actual
prepared lock and archive identities, stages named source inputs without dotenv
or inherited application configuration, and builds under private HOME/TMP/XDG.
It also reuses the retained rich producer’s approved media validator and safe
readers to copy the exact 27 catalog payloads after validating all four provenance
sidecars. Images, fonts, and other catalog sources remain unchanged. It then
runs strict semantic checking and parses actual generated HTML to check
canonical URLs, language, metadata, rich server-rendered content, navigation,
footer, hydration entries, and local image/style/script/social-image resources.
Every input and output has a byte/hash receipt;
failed attempts and logs remain preserved. A dirty run is development evidence.
Qualify the final committed source and exact clean platform package receipt
before review.

Run the unchanged root rich/rollback gate separately with its existing locked
inputs. Slice success does not replace that gate. The slice adds its own
workspace-refusal and empty-client-shell tests. Existing dependency warnings and
the Astro large-chunk warning remain visible; no warning threshold is raised
and no new performance allowance is inferred. Actual artifact sizes are recorded
for review and the remaining route/island optimization work.

Both independent readers assess the exact source and artifacts. ProfRod must
exercise the same package versions and archive hashes in its actual Astro
consumer before the shared slice is delivered. Source, tested, reviewed,
visually accepted, merged, and installed remain separate stages. There is no
preview listener, deployment, DNS/TLS change, provider call, or registry publish
in this command. Visual/interaction and Operator receiving are still required
through the established Ops route; no positive verdict is invented.

The Python receiver pair remains held pending its designated tooling path. Old
`.mjs` helpers remain preserved until the reviewed migration and Architect’s
pinned cleanup path remove them; this partial slice is not a TypeScript-only
tree claim.
