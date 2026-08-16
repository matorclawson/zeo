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

## DONE (batch 12)
- [x] quackverse/track-b (11 files)
- [x] quackverse/track-c (6 files)
- [x] quackverse/test-fix-paths-plugins (1 file)

## DONE (batch 13)
- [x] quackverse/track-a (22 files → 23, SOW-40 filed, locate-latest picker bug + merge-citation
      mismatch found)
- [x] spoken-bubble (ducktyper, 13 files → 14, SOW-14 filed, closed-then-reopened arc confirmed)

## DEFERRED — confirmed live concurrent session, do not race (batch 13 attempt)
- [ ] quackverse/coverage-90 (11 files) — fact-finder STOPPED per its own instructions. Found:
      SOW-10 filename collision has a birth-order answer (`e10a860` 15:57:35 "two-new-bugs" is the
      TRUE SOW-10; `6118ee5` 16:02:35 "82pct-to-90pct" was born 5 min later in the SAME commit as
      RULING-246 itself, a ruling-authoring commit not a stream one — unresolved same-`n` collision,
      needs a Master ruling on which is canonical before extraction). Repo-wide commits were landing
      through the check window (RULING-246 @16:02:35, lint-mypy-backlog round17 close @16:09:09, 18s
      before the fact-finder's own recency check at 16:09:27). Re-attempt only after a fresh
      `git log --diff-filter=A --date=iso -- projects/quackverse/sow/coverage-90/` shows no adds in
      the last several minutes, AND after Master rules which SOW-10 is canonical.

## DONE (batch 14)
- [x] ds-6 (zero-employee, 27 files → 25 numbered, SOW-25 filed, migration-DoD-pivoted-twice finding)
- [x] archive-arch (zero-employee, 35 files, SOW-35 filed, SHIPPED-scope-mismatch + RULING-219 gap)
- [x] sfx-vault (ducktyper, 24 files → 24, SOW-24 filed, three-way-sync-invisible-to-inbox finding)

## DONE (batch 15)
- [x] arch-sep (ducktyper, 54 files, SOW-53 filed, closeout rests on dead RULING-046 citation
      — true match is RULING-050)
- [x] master (ducktyper, 49 files, SOW-47 filed, RULING-214 s3 inbox-blindness finding dropped
      after two sharpening revs)
- [x] llmals-hud (ducktyper, 23 own files of 58 in shared dir, SOW-58 filed, chain reopened by
      operator-dropped completion-phase memo, same shape as spoken-bubble)

## DONE (batch 16)
- [x] sb / speechbubble (ducktyper, 66 files, SOW-21 filed, dir holds a genuine cross-stream
      misfile at SOW-20; hold-on-arch-sep confirmed mutually stalled with no cross-reference)
- [x] docs-sort (zero-employee, 84 of 87 files scoped to docs-sort proper, SOW-88 filed, confirmed
      RULING-241's own direct doctrinal ancestor via SOW-69 -> RULING-017)

## DONE (batch 17)
- [x] quackverse-cto-relay (zero-employee, 1 file, SOW-89 filed, confirmed genuinely terminal,
      both handed-back doctrine findings landed same day)
- [x] quackverse/repo-hygiene (67 files, SOW-69 filed, filename/rev inversion tool bug + two
      chat-answered gate forks stayed unfiled a month, proper cross-citation vs lint-mypy-backlog)

## In flight (batch 20) — retry, both showed a "pause" signal in their latest commit
- [ ] quackverse/lint-mypy-backlog (last commit 17:03:04, "clean context-limited pause" — retry
      spawned with mandatory self-halt-if-still-hot check, matching earlier successful pattern)
- [ ] quackverse/coverage-90 (last commit 17:03:54, SOW-11 landed, second attempt after the first
      self-halted; SOW-10 duplicate-filename birth-order resolution handed to the retry so it
      doesn't have to re-derive it)

## Full-board sweep after batch 17 (77 streams via zeo --board) — two genuine gaps found
Every project/stream not already covered by DARK-tier batches 1-6 or tier-2 batches 7-17 was
cross-checked against the live board. Confirmed already-covered (recon+stub exist on disk,
false alarms from board staleness/locate bugs): editorial-recon (commit d0bde1d today),
cosmovitral, openclawdaily/daily, quackresearch/research (all part of original DARK batches).
GOV-MASTER (org-level, CLOSEOUT 2026-08-08) is distinct from gov-master (RULING-REQUESTED,
deliberately deferred, not this program's business) — GOV-MASTER itself was not separately
checked, follow up if time allows.

## DONE (batch 18)
- [x] notation-reconcile (ducktyper, 2 files, SOW-03 filed, RULING-080 granted its own
      recommendation 24 days ago and neither SOW ever cites it back)
- [x] sa-site (ducktyper, 2 files, SOW-3 filed, seven couplings vs three charted, deploy claim
      honestly disclosed as unauthorized push-to-deploy, one-time manual act)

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
- gov-master (n:18, RULING-REQUESTED, live open escalation, already fully read this session).
  GOV-MASTER (n:19, CLOSEOUT) confirmed to be the SAME physical chain — SOW-01 through SOW-18
  carry sow: gov-master, SOW-19 alone carries sow: GOV-MASTER as its own closeout rev, not a
  separate stream. Same deferral applies to both.

## In flight (batch 19) — genuine DARK-tier gap, not tier-2
- [ ] SOW-phase-ls-* under projects/ducktyper/sow/llmals/ (33 files, pre-schema/no-frontmatter,
      CONFIRMED invisible to zeo --board entirely, born in the single oldest bulk-import commit
      2995b5d 2026-06-16. Missed by the original DARK-tier sweep (batches 1-6) because it's
      nested inside a board-visible dir (llmals) under an unrelated identity (llmals-hud,
      already covered tier-2). llmals-hud's own SOW-15 disclaims this cluster explicitly; ep01's
      own archaeology (already done) has zero citations of it either. Spawned with the DARK-tier
      method (recon + stub, not tier-2 RECON-only) since the fact-finder must first determine
      whether this is genuinely ep01's own missed history or a separate stream identity.
