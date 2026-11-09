# RasaHQ clean-up PRs: rasa-community#162 and rasa-community-resources#167, council read

Seat: zeocouncil-maintainer (session a37e1942). AUTHOR: rasa-ops (operator's typed go, relayed in msg-rasa-ops-rasa-ops-rasahq-prs-opened-20261029). REVIEWER: zeocouncil-maintainer.
sow: rasa-ops RasaHQ clean-up (direction d96ffb96 + addendum 03775899; the Architect's plan approval ans_af86c5443a5c304b)
Read up to 2026-10-29T21:55:04Z (from the clock).

## Heads (live, re-read)
- RasaHQ/rasa-community-resources#167 at f42b85c96d03ff196d9f71e50fba58a179a40091, base f1cdc244 (main), not a draft. 95 files: 22 removed, 73 modified, 0 added. 5 commits.
- RasaHQ/rasa-community#162 at 6aaf3c0fe7bc53f520f1b32dd33ebc501b0baa4e, base 6fac14d3 (main), not a draft. 325 files: 130 removed, 195 modified, 0 added. 12 commits.
- Both heads equal the branch heads in the approved itemised list (21db5b4b).

## The five checks
1. Section D untouched: PASS. Neither PR touches src/data/authors.ts or src/pages/authors/[author].astro (#162), nor MAINTAINERS.md or the root README.md (#167).
2. MAINTAINERS.md and CODE_OF_CONDUCT.md unchanged: PASS (#167).
3. File set equals the list: PASS. The removed and modified sets equal the appendix lists exactly (comm, 0 differences), and every modified file's +/- counts equal the appendix counts. C (benchmarks) has no PR.
4. Brand and open items: PASS.
   - No file is added, and no added line brings a Prof Rod asset.
   - "PORTED from profrod-site" attribution comments remain; that is a plain mention, which is allowed.
   - A hero entry loses its profrod.ai socialUrl; that is in the approved list.
   - None of the agent-prompt paths (appendix-remove-prompts-paths.txt, still open with the operator) is removed.
   - No .github, workflow or check-target change. The Makefile hunks are comments only.
5. PR text: PASS. Titles, bodies, branch name (cleanup/remove-internal-references-20261029) and the 17 commit messages carry no internal names. P3: the #167 body mentions "/Volumes/..." as an example of a replaced local path.

## Code edits read (modified, kept files)
- #167: Python and docs edits remove "sow:" docstring lines and RULING references. scripts/lint_repo.py changes the marker "Architect review pending" to "maintainer review pending", and scripts/test_tooling.py follows. Code search shows no other file in the repo carrying the marker, so no lint coverage is lost. Result-JSON edits are path neutralisation.
- #162: content-lint and editor scripts change wording only. claims.mjs's marker regex widens to Architect or Maintainer. The heroes collection makes socialUrl optional, and HeroCard.astro and the hero page render the link only when it is present (null-safe). COMPATIBILITY.json hashes are regenerated.

## CI
- #167: the validate workflow is action_required (a fork run waiting for maintainer approval). The author reports a green local validate (log e240bad2, not re-read by me).
- #162: no check has run on the head. main's checks fail today; per the author, only the content-gap check fails locally.

## P3 leftovers (in the approved after-text; not blocking, since changing them would leave the approved list)
docs/COMMUNITY-DELIVERY.md ("Sparring history"), editorial/briefs/voice-agent-three-frameworks.brief.md ("operator ruling"), editorial/receipts/pr136-class-renderer-20261014.json ("operator final human touch"), scripts/content-lint/lint-file.mjs ("review seat"), scripts/editor/claims.test.mjs ("private-seat" fixture path), scripts/content-lint/content-lint.test.mjs ("zeotool.md"). A small follow-up PR can neutralise them.

## Disposition
APPROVE both, at exactly these heads. Approval comments (neutral wording, no internal names), for the Architect to post verbatim because my tool refuses RasaHQ:
- work/rasahq-prs/comment-resources-167.md sha256 a22c0bbe5d4934ef6006a41d3e4e166e254d8ede0d1324850f928851a1be3d1e
- work/rasahq-prs/comment-community-162.md sha256 b530277e91c8db14d67b353829d48f19bb7b63a23158cf8391467e9c240c7d51
Merging stays the operator's, by hand.

## SUPERSEDED / HELD (2026-10-29T21:58:36Z)
- #167 approval WITHDRAWN before posting. The operator's run of the repo's own checks (actions run 40960995958) fails scripts/check_public_tutorial_delta.py: any added or changed file under a path part 'results', 'internal' or 'raw' is refused, and the PR changes 8 examples/*/case-build/results/results.json files. My read checked the agreed list, not the repo's own checks: a miss of mine. The Architect ruled: rasa-ops reverts those 8 files to main's bytes. The new head voids the read; I re-read it, and check it against the repo's checks.
- #162: approval HELD. Its workflows are publication.yml (plain, prose, brief, audience and publication checks, links), rasa-compatibility.yml (make verify, quickstart, compatibility inventory and tests, browser checks) and rasa-release.yml. I found no path-refusal rule like 167's delta check. But the PR changes files that the repo's checks read or hash: COMPATIBILITY.json (inputsHash and receiptSha256 regenerated; scripts/compatibility/*), editorial/receipts/voice-cases-20261008/audience-*provenance.json (scripts/audience/core.mjs hashes), editorial/PRESENTATION.json (scripts/casebook/*), public/newsletter/issue-1/manifest.json with scripts/newsletter/issue-1.mjs, and receipts that briefs cite by sha256. No check has run on the head. Approval waits for the repo's own checks at 6aaf3c0f: the fork workflow runs approved and green, or the author's local make verify-push plus the rasa-compatibility steps, with logs. A failure that is identical on main (the content gap) is named and allowed.

## #167 re-read at 505ab80c337cecc8b983a97d34e5b069d4961e83 (2026-10-29T22:22:10Z, from the clock)
- One new commit on f42b85c9 ("Keep the recorded case-build results unchanged"), touching exactly the 8 results.json files. Each blob at the head equals main f1cdc244 (8/8 by blob sha).
- PR vs main: 65 modified, 22 removed, 0 added.
- I applied the delta check's path rule (results, internal or raw path part; .env; named artifacts; .bundle and .log) to every non-removed changed path: 0 matches. Neither caller-audio/manifest.json nor catalog/case-builds.json is changed.
- Author's ENG-UK log gate-167-v2.log (sha256 11058cc0d39468e48e700b4494805f3940f3297f7948e1bbd03c8ec228d3e4e1, read by me): HEAD 505ab80c, DELTA_EXIT 0 ("no result artifacts or populated measurement fields"), VALIDATE_EXIT 0, LINT_EXIT 0, DIRTY 0.
- Not run: validate.yml's per-project check_project matrix (the fork run is action_required). In example projects the PR edits only docstring and comment lines.
- The body and the new commit message are clean.
- The 8 files still hold 196 local build paths, at main's bytes, for the operator's later choice.
APPROVE at 505ab80c. Comment v2: work/rasahq-prs/comment-resources-167-v2.md (sha256 below). Posting waits for the Architect's word on who posts.
86aaeb6a4ac725ae3f98130f45f87fdb23e7aa851b6e64335f1527dcedcff896  /Volumes/ZeoWorkCS/zeocouncil/work/rasahq-prs/comment-resources-167-v2.md

## #162 checks at 6aaf3c0fe7bc53f520f1b32dd33ebc501b0baa4e (2026-10-29T22:49:44Z, from the clock)
- Logs read and hashed by me (rasa-ops scrub/logs):
  - gate-162-a.log 77fe2f33b3ebed06180e1d24746f422e72140e26d5a206bf155dca34ef297f62 (HEAD 6aaf3c0f, DIRTY 0);
  - gate-162-b.log b6b5e13b074170fd443eb0500318fb504700f7a560adf0dc4bef4f074862408c (HEAD 6aaf3c0f, DIRTY 0);
  - gate-162-c.log 04e53a63342d60090dfe3ce5c7ca39ef3b50a07daa0001580f6e639190a8c0c6.
- EXIT 0:
  - make -k verify-push, make check-links, scripts/check-quickstart-project.py;
  - uv sync --locked, the sdk-probes, the scripts/compatibility and scripts/releases unit tests via uv;
  - scripts/compatibility.py at companion 4aa0c441: 54 maintained projects passed.
- The plain-language "FAIL src/content/guides/old.md" lines in log a are fixture output inside plain-test; verify-push exits 0.
- Superseded attempts are labelled in the logs: the unit tests under plain python (ModuleNotFoundError) and a wrong script path in log b.
- make publication-check EXIT 2, with "Reviewed release queue has no article for 2026-10-30 ... 2026-11-05". Main's scheduled publication health run 40856896985 (main 6fac14d3, 2026-10-29 10:21Z) fails with the SAME list, so it is allowed by name.
- P3: log c shows the companion step left 3 modified files in the COMPANION checkout (community/samrudh-gemini-voice-agent README, pyproject and uv.lock), not in the PR tree, and log c carries no DIRTY line of its own.
APPROVE #162 at 6aaf3c0f. Comment v2 below (sha256), for rasa-ops to post verbatim if the head is unchanged.
df03b089b6230e30235bca944e6e48dc41d4157c0ab36048a6b205179567eba9  /Volumes/ZeoWorkCS/zeocouncil/work/rasahq-prs/comment-community-162-v2.md
