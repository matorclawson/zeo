# Rich site, step 1

The active website is the existing React/Vite application. Its brand, characters,
fonts, colors, component layout, content slugs and routes are retained. Public
identity is Zero Employee Organization; its focus is zero employee organizations, including courses, workshops
and thought leadership. The shared Astro migration is a later step 2.

Use qualified Node 24.19.0 (Darwin arm64) and the existing root lock, SHA256
`ac3369da78333e2265c0f56dbaca70928379b58d260313a0cac7bab9864b731b`.
Dependency preparation is explicit, isolated and reviewed under Site184; no
upgrades or dotenv ingestion. `rich-site.mjs` consumes an already prepared graph;
it never installs dependencies or starts a service. Prepared dependencies and
scratch/output must be separate owned locations under `/Volumes/ZeoWorkCS/zeroemployee/`.

```sh
make verify NODE=/path/to/qualified/node \
  NPM_CACHE=/Volumes/ZeoWorkCS/zeroemployee/rollback-cache \
  SCRATCH_DIR=/Volumes/ZeoWorkCS/zeroemployee/rollback-checks \
  RICH_DEPS=/Volumes/ZeoWorkCS/zeroemployee/restore-20261112/deps \
  RICH_SCRATCH=/Volumes/ZeoWorkCS/zeroemployee/restore-20261112/candidate-scratch \
  RICH_OUTPUT=/Volumes/ZeoWorkCS/zeroemployee/output/new-rich-artifact
```

`verify` preserves the full rollback/core gate and separately qualifies the rich
application: engine boundary, zero-warning ESLint, content generation,
TypeScript, existing tests and production Vite build. The rich runner stages only
named inputs into fresh private source, supplies private HOME/TMP/XDG, and runs
checks under the pinned network-deny profile. The profile does not enforce
physical CPU/RAM limits. Record process/session cleanup separately.

Architect `ans_b7e83d19f38094c1` admits the four existing large-chunk warnings for
step 1 only. They remain visible. Limits are uncompressed JS bytes: wasm 622336,
cpp 626081, emacs-lisp 779854, index 2225000 (copy adjustment admitted by `ans_f78d79fe0995189e`). Any new or larger oversized chunk or
other production warning fails. No warning threshold or language support changes.
Performance belongs to step 2.

The external run directory retains a receipt with source hashes/head and dirty
state, exact tool/profile/lock, phase exits and log hashes, routes, and static
artifact names/lengths/SHA256. A dirty run is development evidence; qualify the
final committed candidate before review. Source/build success is separate from
rendered browser review, editorial approval, integration and live acceptance.

## Preserved placeholder and host boundary

`homepage/` remains the unchanged, independently qualified Astro rollback
producer. `site/index.html` is the exact original 5761-byte approved rollback
source; only its fixed lookup moved from root `index.html`. The frozen approved
manifest, core, profile, tools and all other rollback inputs remain unchanged.
The rollback output remains five files, including the original 5760-byte index.
`make rollback-verify`, `rollback-build` and the existing `artifact`/`packet`
commands retain their five-file meaning; do not feed the rich artifact to the
five-file transport or proposed receiver.

zeoconnect-ops owns actual host facts, the reviewed narrow activation line,
compatible CSP/static and route allowlists, and one-line placeholder rollback.
Both independent readers review source, artifact and host line. Operator executes
the reviewed host operation. No build command deploys, changes DNS/TLS/services,
reads credentials, or reactivates Vercel. Public rich-site acceptance and unchanged
neighboring services are required after activation.
