# Tier-2 worklist — every board stream not covered by RULING-241's DARK pass

Scratch tracking file, not a filed SOW (no frontmatter, not lint-graded). Master's own working
notes for the "all streams, not just DARK" expansion. Delete or fold into a SOW at closeout.

Board snapshot: 77 streams, 2026-08-16 ~14:59. Excludes: `archaeology` (this program's own
stream), the 23 already covered by RULING-241 batches 1-6, and `gov-master` (zero-employee, n:18,
RULING-REQUESTED — a live, unresolved, already-fully-read escalation; archaeologizing an open
ruling-request in flight is not this program's business, skip).

KNOWN SHARED-DIRECTORY COLLISIONS (fact-finder must scope to files matching its own stream id,
never read the whole dir as one chain unless confirmed single-identity):
- `zero-employee/sow/docs-sort/` holds BOTH `docs-sort` (n:80) and `quackverse-cto-relay` (n:87)
- `zero-employee/sow/master/` holds BOTH `GOV-MASTER` (n:19) and (need to confirm) `gov-master`
  files, possibly `ds-6`-adjacent content too — verify file-prefix split before assigning

## DONE (batches 7-8, committed and pushed as of ba195a4..282dec3)
- [x] acting, audience-eval, dep-lint, hud-recovery, ls-notation, music-sidecar, profrod-site,
      doctrine-migration (batch 7)
- [x] char-assets, d2, d2-watcher-voice, props, animated-variants, ep01 (batch 8)

## DONE (batch 9)
- [x] voice-cast, doctrine-recon, font-infra, asset-additions, d1

## DONE (batch 10)
- [x] contracts-typing, cli-legacy-retire, contracts-media-fix, errors-http-registry-fix,
      fs-internals-fix, lint-ann-fs-core, lint-ann-integrations, lint-ann-remainder

## DONE (batch 11)
- [x] editorial-recon, quackverse/fs-test-suite-fix, quackverse/lint-e501-c901-n803,
      quackverse/mock-path-drift-fix, quackverse/paths-resolver-fix,
      quackverse/test-fix-integrations-http

## In flight
- [ ] quackverse/track-b (11 files)
- [ ] quackverse/track-c (6 files)

## Remaining, not yet batched
- [ ] quackverse/test-fix-paths-plugins (1 file)

## Large — save for a dedicated batch, high concurrency risk (peer session very active)
- [ ] GOV-MASTER / gov-master shared dir (zero-employee, ~19 files, scope carefully — two
      distinct stream ids in one dir)
- [ ] sb / speechbubble (ducktyper, 66 files in dir — verify single-identity or split)
- [ ] sfx-vault (ducktyper, 24 files)
- [ ] ds-6 (zero-employee, 27 files)
- [ ] quackverse/track-a (22 files, HANDOVER — check concurrency, old date 2026-07-11 likely safe)
- [ ] quackverse/lint-mypy-backlog (33+ files, HANDOVER — VERY active concurrent session,
      round 17+ in flight, defer to last or skip)
- [ ] archive-arch (zero-employee, 35 files)
- [ ] llmals-hud → llmals dir (ducktyper, 59 files in dir — verify single-identity)
- [ ] master (ducktyper, 49 files in dir — distinct from quackverse/master already done)
- [ ] arch-sep (ducktyper, 54 files)
- [ ] quackverse/repo-hygiene (67 files — HIGH concurrency risk, SHIPPED 2026-08-16 very recent)
- [ ] docs-sort (zero-employee, shares dir with quackverse-cto-relay, 87 files combined — scope
      carefully by filename prefix)
- [ ] quackverse-cto-relay (zero-employee, shares dir with docs-sort — scope carefully)
- [ ] spoken-bubble (ducktyper, 13 files, status DESIGN — check if still active)
- [ ] quackverse/coverage-90 (9 files, HANDOVER — check concurrency)
- [ ] quackverse/track-b -- wait, in flight above
- [ ] quackverse/lint-e501-c901-n803 (2 files)
- [ ] quackverse/mock-path-drift-fix (4 files)
- [ ] quackverse/contracts-media-fix, cli-legacy-retire, errors-http-registry-fix,
      fs-internals-fix, lint-ann-fs-core, lint-ann-integrations, lint-ann-remainder,
      paths-resolver-fix, test-fix-integrations-http, test-fix-paths-plugins (all 1 file each,
      10 streams — CONCURRENT SESSION CAUTION, verify not mid-edit before spawning, these are
      quackverse-coverage-90-adjacent and were landing SHIPPED as recently as 2026-08-16)
- [ ] quackverse/track-c (6 files)

## Large — one at a time or paired, same care as worldprops/hud
- [ ] spoken-bubble (ducktyper, 13 files, status DESIGN — check if still active)
- [ ] quackverse/coverage-90 (9 files, HANDOVER — check concurrency)
- [ ] quackverse/track-b (11 files)
- [ ] GOV-MASTER (zero-employee, shares dir with gov-master — scope carefully, 19 files claimed)
- [ ] sb / speechbubble (ducktyper, 66 files in dir — verify single-identity)
- [ ] sfx-vault (ducktyper, 24 files)
- [ ] ds-6 (zero-employee, 27 files)
- [ ] quackverse/track-a (22 files, HANDOVER — check concurrency)
- [ ] quackverse/lint-mypy-backlog (33 files, HANDOVER — HIGH concurrency risk, saw a live new
      SOW-30 appear mid-session from the peer quackverse session)
- [ ] archive-arch (zero-employee, 35 files)
- [ ] llmals-hud → llmals dir (ducktyper, 59 files in dir — verify single-identity)
- [ ] master (ducktyper, 49 files in dir — distinct from quackverse/master already done)
- [ ] arch-sep (ducktyper, 54 files)
- [ ] quackverse/repo-hygiene (67 files — HIGH concurrency risk, SHIPPED 2026-08-16 very recent)
- [ ] docs-sort (zero-employee, shares dir with quackverse-cto-relay, 87 files in dir combined —
      scope carefully)
- [ ] quackverse-cto-relay (zero-employee, shares dir with docs-sort — scope carefully)

## Explicitly deferred / not this program's business
- gov-master (n:18, RULING-REQUESTED, live open escalation, already fully read this session)
