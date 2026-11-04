# Requested retirement inventory

Base 44561216f4e83315e7a1dc8f589e4aab03c4c806; 33 tracked paths; 206 matching source lines. Counts include tracked cache/generated fixture outputs and two filenames whose content has no matching word. No PR opened.

| Path | Total lines | Matching lines |
|---|---:|---:|
| .episode-cache/945-fixture-postiz-watcher-scheduler.9x16.props.json | 5 | 2 |
| .episode-cache/945-fixture-postiz-watcher-scheduler.actions.json | 36 | 0 |
| .episode-cache/945-fixture-postiz-watcher-scheduler.ir.json | 3335 | 26 |
| .episode-cache/fixture-postiz-watcher-scheduler.audio-report.json | 40 | 5 |
| CAPABILITIES.md | 492 | 1 |
| Makefile | 1818 | 3 |
| apps/studio-web/src/server/api.ts | 1598 | 1 |
| apps/studio-web/src/shared/api.ts | 1050 | 1 |
| capabilities.generated.json | 4005 | 3 |
| content-collections.ts | 1909 | 1 |
| content/episodes/945-fixture-postiz-watcher-scheduler.md | 264 | 22 |
| docs/SOCIAL_DISTRIBUTION.md | 46 | 1 |
| docs/history/experiments.json | 625 | 2 |
| docs/history/remote-reconciliation-20260919.json | 27068 | 10 |
| docs/reviews/agent-eyes-pr161-dossier-v1.md | 89984 | 13 |
| packages/assets/public/episodes/945-fixture-postiz-watcher-scheduler.actions.json | 20 | 0 |
| packages/assets/public/episodes/945-fixture-postiz-watcher-scheduler.ir.json | 3289 | 26 |
| packages/studio/package.json | 111 | 3 |
| packages/studio/scripts/postiz-native-smoke.ts | 234 | 6 |
| packages/studio/src/index.ts | 35 | 1 |
| packages/studio/src/postiz/completeness.ts | 139 | 2 |
| packages/studio/src/postiz/idempotency.ts | 121 | 3 |
| packages/studio/src/postiz/index.ts | 17 | 4 |
| packages/studio/src/postiz/scheduler.ts | 200 | 12 |
| packages/studio/src/postiz/schema.ts | 64 | 3 |
| packages/studio/src/postiz/validate.ts | 74 | 2 |
| packages/studio/src/postiz/watcher.ts | 302 | 6 |
| packages/studio/tests/unit/postiz-completeness.test.ts | 145 | 2 |
| packages/studio/tests/unit/postiz-idempotency.test.ts | 131 | 2 |
| packages/studio/tests/unit/postiz-manifest.test.ts | 151 | 2 |
| packages/studio/tests/unit/postiz-scheduler.test.ts | 163 | 12 |
| packages/studio/tests/unit/postiz-watcher.test.ts | 541 | 28 |
| packages/studio/tsconfig.json | 30 | 1 |
| packages/studio/scripts/native-smoke-evidence.ts | 32 | 0 (sole consumers are the removed native smoke and watcher test) |

Additional dependency analysis: this orphan helper is also removed, making34affectedpaths. Shared Buffer/manual distribution remains; chokidar is used by that remaining watcher, so its dependency is retained. No matching package-lock entry or .env.example/CI/env key found in this fresh source tree. Generated capability indexes will be regenerated. Historical dossiers are curated without leaving embedded feature source or invalid byte hashes.

Read-only host check: Mac-mini.local UID501 and ENG-UK-0006 UID503: no matching process, loaded launchctl label or plist under user/system LaunchAgents/LaunchDaemons. Nothing removed. Original malformed-plist probe stop preserved; corrected parser handles invalid plists and does not classify them as a successful decode. Raw JSON proofs are mac-host-inventory.json and eng-host-inventory.json in this packet.

No PR opened. Current branch ducktyper/wip/retire-unused-distribution-20261104 from44561216. Full ENG gate and both readers follow cleanup; no featureflag or compatibilityshim. Asset and return work preserved and now priorityTHREE.
