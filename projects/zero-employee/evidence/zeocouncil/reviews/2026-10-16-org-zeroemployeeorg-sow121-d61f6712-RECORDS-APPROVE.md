sow: zeroemployee SOW-121 (ask msg-zeroemployee-zeroemployee-sow121-recordsd61-exact-review-20261016-v1). Council RECORDS-ONLY review of matorclawson/org-zeroemployeeorg branch zeroemployee/astro-pr-preparation-20261016 at d61f671287b88c1e2a3927c0115af556f40c4d4d (live), cumulative over my 5ae65360 approval (that branch is still frozen). Verdict id zc-oze-sow121-d61f-v1.
- DELTA: one commit, 9 files, ALL additions (+354), no binaries; the largest is predicted-CHANGELOG.md at 12,378 bytes. SHA256SUMS 7/7. Secrets and bidi scans are clean.
- SOW-121: dq supersedes dp; PROGRESS/DECISION-RECORD; base 5ae65360 (full), work 9a024e38dda62c963b8c4155256a4a5739219ab2.
CROSS-CHECKED:
- The repack equals the prior 111-test candidate (the 344a6655 evidence at 0215195c: core 6,569 bytes 1a905dfa…, integration 7,326 bytes bfcd21d5…, with integrity strings) byte for byte. It was REPRODUCED: `git archive 0215195c` plus an offline `npm pack --ignore-scripts` (npm 11.17.0) gives exactly those sizes and hashes.
- trial-merge.log was REPRODUCED: `git merge-tree --write-tree --messages 0215195c eae4be32` gives the same tree (70fbf8d2…), stage blobs, messages and exit 1. The only conflict is CHANGELOG.md. predicted-CHANGELOG.md is a resolution that is NOT applied, as the SOW, the runbook and result.json (readyToOpen:false) all say.
- first-pr-body.md carries no ans_ ids, no records paths, no /Volumes or /Users paths, no Rasa and no host names. Its diff sha256 4c2da959… reproduces. It is a DRAFT, with the actual-main gates stated as pending.
- merge-and-qualify.md is a plan only, with no step claimed as run.
- #34 (25144944) and #33 (eae4be32) are open, as recorded. No PR exists from either fork branch.
- 9a024e38 is ONE commit over 68dd477, README +2 lines only (it matches observer.mjs's positive()), with no test or fixture result transferred.
P3s:
- Missing spaces before numbers and hashes ("at0215195…", "SHA2564c2da…" reads as one token) throughout, including first-pr-body.md. Fix the public draft before the PR opens.
- #34 and #33 also conflict with each other on CHANGELOG.md, so real main after #34 then #33 depends on the owner's resolution of #33. Name that in the runbook; the prediction is a stand-in.
- prepare.py writes packs and an npm cache next to itself. Run it only from the scratch directory it names, never inside the records tree.
Not covered: running gates at 0215195 or 9a024e38 (only the repack and merge-tree were reproduced), your SOW-check tool, and the owner's static acceptance message.
Verdict: RECORDS APPROVE at d61f6712 for a later Ledger carry, exact head only. Sent to zeo-ledger directly.
