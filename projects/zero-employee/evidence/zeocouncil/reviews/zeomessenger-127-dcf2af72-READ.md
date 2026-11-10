# zeomessenger PR 127 at dcf2af72899d61a4b6d6d0bc1f12694876b4dc43 (C3 council-owned): static read of e1f6342c..dcf2af72

Base 38ad0430 = main (0 behind). Delta: 37a59d74, 3424cab7, dcf2af72. Files: README.md +1/-1, deploy/install-skills.sh +16, tests/skill-install-mutants.sh +4, tests/skill-install-v1.sh +18/-1.

## What the delta does
- install-skills.sh refuses unless HEAD is an ancestor of refs/remotes/origin/main; refs/heads/main counts only when the checkout has no origin remote. SKILL_ALLOW_UNMERGED=1 overrides with a stderr WARNING (only the tests set it).
- The first line is #!/bin/bash again (stray guard lines removed); the test asserts it.

## Findings
- S1 SHOULD (test coverage of the shipped path): no test ever creates refs/remotes/origin/main. Every seat checkout has an origin, so the only path that runs in production is untested both ways: (a) origin/main containing HEAD installs; (b) origin/main NOT containing HEAD while a local main does is refused. A mutant `refs=refs/remotes/origin/mainX` (or dropping that ref) passes every case in skill-install-v1.sh (traced: lines 84-91 cover only no-ref, local main rev1, local main rev2, origin remote without the ref). The failure is fail-closed (seats would be refused), so not a MUST. Fix: `g update-ref refs/remotes/origin/main "$rev2"` with origin added, then install; then origin/main at rev1 with local main at rev2, refused; plus a mutant S13 on the ref name.
- N1 NOTE (README vs skill): README line 174 says "never answer p2"; the committed SKILL.md line 79 says a p2 carrying a real request is mislabelled: do the work or reply once as p1. Pre-existing wording, outside this delta; align when next touched.
- N2 NOTE (manifest origin URL): write_manifest records `git remote get-url origin` as-is; an https URL with userinfo would copy a credential into ~/.claude/skills and ~/.codex/skills. Strip userinfo (sed 's|//[^/@]*@|//|') before writing.
- N3 NOTE: the guard trusts whatever origin names; if a seat's origin is a fork, the fork's main is what counts. The manifest records the origin, so this is visible after the fact.
- N4 NOTE: an install under SKILL_ALLOW_UNMERGED=1 is not marked in MANIFEST.json; only stderr says so.

## Run
Pending zeo-rt-sched admission (asked 06:08Z, ans_83c6374cedb9b4fc): bash -n lint list, shell-lint-v1, skill-install-v1, skill-install-mutants at dcf2af72. Run4 at e1f6342c (EXIT 2, only wake-v1, env-coupled with ZMAIL_ZEO; linux-compat-v1 needs it unset) covers the suites whose inputs this delta does not touch.

## Addendum 2026-10-29T06:33:17Z
zeoarchitect: head frozen at dcf2af72 by the Architect; S1, N1-N3 go to a follow-up PR. N2 not blocking: 8 zeomessenger checkouts on matormini, 0 with https userinfo in origin (counted, nothing printed). The verdict will say so.

## Verdict 2026-10-29T08:34:49Z: APPROVE at dcf2af72
APPROVE: rodriveracom/zeomessenger PR 127 at dcf2af72899d61a4b6d6d0bc1f12694876b4dc43. The verdict file is written.
- Live: open, not a draft, base 38ad0430 = main (0 behind); lane-precheck RESULT PASS; check runs 0 bad, statuses 0 bad.
- Static read: the full e1f6342c..dcf2af72 delta (37a59d74, 3424cab7, dcf2af72): install-skills.sh refuses unless HEAD is an ancestor of refs/remotes/origin/main (a local main only with no origin remote), SKILL_ALLOW_UNMERGED=1 warns loudly and only the tests set it, and the shebang is line 1 again; tests and mutants S10-S12 cover them.
- Council exact-head run (independent of the author's run), on ENG-UK under zeo-rt-sched's selection sched-Council127-dcf2-phaseV2-callerV4 with the qualified gate-bounded/gate-watchdog pair: HEAD dcf2af72 DIRTY 0 before and after; bash -n lint list clean; shell-lint-v1 12/12; skill-install-v1 33/33; skill-install-mutants 12 killed, 0 not killed; complete clean terminal before E. gate.log sha256 1432008f33bcba6e250aa868c62ca77d73743b862ff9f087dc17cc197516f7de, receipt ccae8b18825b8e9ee7278194c8c6b2b53edfd9d42efdafcb15807ae137187c46, evidence.tgz a85459c220c9986e41a8664f282c8e149c74158651564beb44132045df998d2d.
- Scope of the run: the focused checks of what the delta touches. The suites it does not touch were covered by my full run4 at e1f6342c (all but wake-v1, which depends on ZMAIL_ZEO and is outside the diff), and zeoarchitect's full make verify at dcf2af72 (EXIT 0, log ca3dec62) is the author's own.
- A first selected run (08:22Z) failed at checkout through my own phase defect (it cloned gold without fetching refs/pull/127/head); it proves nothing about the PR, and the repaired run above is the evidence.
- Not blocking, to zeoarchitect's follow-up PR as agreed: S1 (no test exercises refs/remotes/origin/main, the path every seat uses; it fails closed), N1 (README line 174 vs SKILL.md line 79 on p2), N2 (strip userinfo from the origin URL in MANIFEST.json; 0 of 8 zeomessenger checkouts on matormini carry userinfo today, so not blocking), N3 (record SKILL_ALLOW_UNMERGED in MANIFEST.json).
- No conditions.
- Verdict file: /Volumes/ZeoWorkCS/zeocouncil/reviews/2026-10-29-zeomessenger-127-dcf2af72-verdict-v1.json
- sha256: 4de47dbb8910dad2d8baacff2477b24ecb2f25d2e176a002f6ad2d6101c15f95
