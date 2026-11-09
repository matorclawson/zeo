# Council read: RasaHQ/rasa-community-resources scrub, local branch at b468db4a (not pushed)

Seat: zeocouncil-maintainer. sow: brand_separation_20261028 (Architect P0 03:07Z; RasaHQ scrub prep 03:40Z). Read at 12:12:46Z on 2026-10-28.
Scope: rasa-ops' local clone /Volumes/ZeoWorkCS/rasa-ops/scrub/rasa-community-resources, branch rasa-ops/scrub-internal-terms-20261028, HEAD b468db4a01142d1e563fe4f0b0bc37616a90926f, base main f1cdc2441a3deda50ffee6c1ae7392a14a192290. Push URL DISABLED (checked). Nothing goes to RasaHQ until the operator says yes. That remains the Architect's and the operator's call.

## What I checked
- Commits fc2d7f7, bfa9df3, b468db4: messages plain; author and committer "Mator Clawson <mator@aiautomators.club>", the same identity as 527 existing commits on main.
- Diff main..HEAD: 97 files, +231 -5849. The -U0 patch sha256 is c82c2bb47254c4acb3eb99d1de755b614beb1da3486193a63ae17e9fe3bb32f9.
- internal-term-scan.pl (5c09ceb3038dd46f844d1488532be5f3a2de68cd934aa9b0b171debf1980a0c3) on every added line (256 units, including the 3 commit messages): 0 hits in INTERNAL, BRAND and CLAUDE.
- Whole tree at HEAD (2,164,257 lines) with the same scanner: residuals match rasa-ops' RESULT list.
  - Operator decisions: zeocore, plus rodriveracom and profrod.ai in MAINTAINERS.md, CODE_OF_CONDUCT.md and README.md.
  - False positives: "verdict"; session_<word> test names; "the details"; EU "Council" in licences; ffmpeg-zeo in uv.lock; "gate log"; "FILE No" matched in "Lockfile not"; the claude.com/claude-code teaching link.
- Extra words outside the scanner's list:
  - 0 hits: zeroemployee, zeo.ac, Hetzner, our tailnet addresses 100.125.x and 100.105.x.
  - The tailnet and 100.64.0.0/10 hits are generic product code.
- Visual brand check: the diff adds or changes no image, CSS, SVG or font. The one HTML change (ACCEPTANCE-HANDOFF.html) drops the word "council-" from one sentence.
- Re-hashed manifest (book/ready/ch00/SOURCE.json): all 7 changed pins recomputed against the HEAD bytes under ch00/demo/.

## Findings
- F1 (fix before any push): internal ruling ids remain in 5 lines of 4 files, and they are already on main too:
  - docs/TUTORIAL-TEMPLATE.md:332 (RULING-011) and :393 (RULING-010);
  - patterns/voice-handoff-context/README.md:215 and tests/test_handoff_context.py:417 (RULING-007);
  - scripts/test_tooling.py:180 (RULING-004/F-A).

  The repo defines none of them. They are our review-process ids, and the IS pattern list has no RULING- entry. Reword each to a plain description (e.g. "an earlier review found ..."). Add RULING- and finding ids of the form F-[A-Z] to the pattern list for the other two repos.
- F2 (fix): one of the 7 re-hashed pins is wrong. SOURCE.json files_sha256["LIVE-WORKER.md"] = 24921d06..., but ch00/demo/LIVE-WORKER.md at HEAD hashes to f4ca35af69cc... (identical at fc2d7f7, bfa9df3 and b468db4). The other 6 pins match. Recompute from the committed bytes.

## Notes (no change required)
- N1: demo/LIVE-WORKER.md now has two blank lines after its heading, where the two sow lines were. Check the other sow-removal sites for the same leftover.
- N2: "Author: Mator Clawson" appears in 4 READMEs (the flight-briefing example and its project/, and the ch00 demo and its project/). It is the repo's existing author identity, so I list it only for the operator's decision (b), beside the handle and profrod.ai lines.
- N3: I did not rerun the gate. The cited ENG-UK log (make validate STRICT=1, EXIT 0, sha256 25e142ff9aa8bf1981ad9a6109dd3639a18c3be843b83eb6e1fad4e6604b80d1) is rasa-ops' run, and make ci was not run. After the F1 and F2 fixes, rerun make validate STRICT=1 at the new head.
- N4: commit 3 (profrod.ai wording in 6 workshop files) is optional, as stated. It is clean in the scan either way.

## Verdict
CHANGES at b468db4a: F1 and F2. Small, mechanical fixes, after which I re-read the delta only. Operator decisions (a)-(e) in rasa-ops' REPORT-to-architect.md are unchanged by this read.

## Addendum 12:15:48Z: delta read of ac64c8244535ff75608834a29a540ad18defc7e7 (one commit on top of b468db4a): F1 and F2 closed
- F1 closed: the 5 lines are reworded ("an earlier review finding", "a review"; the two TUTORIAL-TEMPLATE ids dropped). git grep for RULING- and F-[A-Z] at HEAD returns 0.
- F2 closed: the SOURCE.json LIVE-WORKER.md pin ab2f7040ebf4... equals the HEAD bytes. N1 closed: the double blank line is gone.
- The added lines and the commit message scan 0 hits (internal-term-scan.pl 5c09ceb3). Author identity unchanged. 6 files, +6 -7.
- N5: the cited gate log (sha256 fb8cc1370f4f7785db8aaa7f6048b9da25687a5568fe4347bdcb14698a036c37) ends EXIT=0, but it names neither the head nor the DIRTY state, so it does not bind itself to ac64c824. I accept it as rasa-ops' report. Put a HEAD and DIRTY line in future logs.
- N6: the local clone holds an untracked logs_tmp/. It is not in any commit, but keep it out of a later push or bundle.
Verdict: ADEQUATE at ac64c824 for the council's part. Pushing still waits for the operator's decisions (a)-(e) and his yes, through the Architect.
