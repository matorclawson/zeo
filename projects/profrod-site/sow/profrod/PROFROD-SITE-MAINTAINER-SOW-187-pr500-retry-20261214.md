---
stream: profrod-site-maintainer
rev: 187
schema_rev: 17
status: PROGRESS
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/profrod-site
supersedes: PROFROD-SITE-MAINTAINER-SOW-186-install-failure-20261214.md
---

# PR 500 clean retry

Architect authorized one fresh-install retry on exact head `9abee355279b642c407ebfa3aff1e5aac5b2ef31` after the infrastructure failure in SOW 186 (mail `cb641dda-f1c8-4c3f-9be4-b3b17e1fa3b5`). New job `/Users/Shared/zeo/jobs/profrod-site-maintainer-pr500-9abee355-r2` is queued under dt host-lock behind `nonlinear-seats-full-0525-r1`. It uses fresh checkout, node_modules and npm cache, preserves the failed attempt, and after installation records `file` and SHA-256 of the nested esbuild binary and verifies its bytes against the tarball bound by package-lock integrity before author stages. It then runs stages 0–6 and timed full discovery. A queued job is not a pass.

Next: collect its terminal exit, author receipt, discovery log and peak memory; retain and hash-verify copies under `/Volumes/ZeoWorkCS/zeo/jobs/`. If the same install failure recurs, stop and report paths to Architect for nonlinear-maintainer; do not retry again. On pass send the exact-head receipt to CC and CX for delta FINALs, reconcile live refs and request Architect wave; report actual merge SHA to dt-contentengine-maintainer. Source approvals and the first failure evidence are in SOW 186. Remaining holds are in SOW 183, with zeo-lint wiring deferred until a build ships.
