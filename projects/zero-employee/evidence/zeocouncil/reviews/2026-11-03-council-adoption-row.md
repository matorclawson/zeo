# Council row: external council returns adoption (zeocouncil-maintainer)
sow: ZEOCOUNCIL-SOW-002
Read from the live system at 18:17Z on 3 Nov. Sources: GitHub PR reads; /usr/local/libexec/zeocouncil/current (readlink, RELEASE.json, config hashes); serve /v1/health; the release bundle in /Volumes/ZeoWorkCS/zeocouncil/release/dist.

The three Council return branches (EXTERNAL-RETURNS-STORED): challenger-efficiency 277086e4, round2-challenger 67f1895c and go-native 80415009. They landed as PRs 70 and 71. PRs 72 to 76 are the follow-on work that the release carries.

| Piece | Implemented | Reviewed | Merged | Installed | Live-verified |
|---|---|---|---|---|---|
| Review machinery, scoped keys, challenge contract, flags off (both challenger returns) | PR 70 | zeoreviewer + Architect | 1 Nov 13:59Z, e113b971 | No | No |
| Native Go review worker (go-native return; the runtime patch went to zeo-rt) | PR 71 | zeoreviewer + Architect | 1 Nov 16:20Z, e6588fde | No | No |
| Fifteen split repos on the normal lane | PR 72 | zeoreviewer + Architect | 1 Nov 20:28Z, dfd632b8 | No: art-zeoledger is in the release config, not in the installed one | No |
| Visuals seat (dt-comic-slides-maintainer) | PR 73 | zeoreviewer + Architect | 2 Nov 08:53Z, 9072a438 | No | No |
| review-route (typed requests to the spool, no model) | PR 74 | zeoreviewer + zeo-rt-review + Architect | 2 Nov 15:17Z, 38ddd0e1 | No | No |
| Flag preconditions all CLOSED (docs/design/flag-preconditions-20261101.md) | PR 75 | zeoreviewer + zeo-rt-review + Architect | 2 Nov 23:42Z, e5b5efd2 | No: Do 148 (02:15Z) ended recovery_required and went back to dfb88175 | No |
| Rename fix + zeoconnect-ops seat | PR 76 | zeoreviewer + zeo-rt-review + Architect | 3 Nov 08:00Z, 01b76183 | No: release 20261103.075959-01b76183b09f built and signed 12:16Z, bundle checked by me and the Architect, not copied | No |

Installed now on the Mac mini: current -> versions/20261030.193521-dfb881756a0d (built 30 Oct, before every return PR). Serve health reports that version, and its reconcile_error is the zeo-site 404 that PR 76 fixes. Flags in the release policy: require_independent_review and require_challenge_review are absent, so off, by design.

## What is left
1. Install the PR 76 release, which carries PRs 70 to 76.
   - Owner: the operator, filed by the Architect. Time: about 15 minutes at his sitting.
   - The operator runs, in order, from /Volumes/ZeoWorkCS/zeocouncil/release/PR76-OPERATOR-SET-01b76183.md (sha256 848f0939):
     - Check 2 and Step 2 as rodbot: copy the bundle; expect four SAME lines with 9df14640, 0ad260d0, 0515d5fb and e6fcae14.
     - Check 3 and Step 3 as rodadmin: the pinned clear_do148_intent_v3 line; expect CLEARED and exit 0.
     - Check 4 and Step 4 as rodadmin: `sudo /usr/local/libexec/zeocouncil/current/zeocouncil update --to 20261103.075959-01b76183b09f`; expect RESULT zeocouncil update ok.
   - Install is forward-only: the way back to dfb88175 fails safe.
2. Live verification. Owner: me. Time: 20 minutes after step 4's RESULT.
   - health version 20261103.075959-01b76183b09f with an empty reconcile_error;
   - precheck passes for tools-zeroemployeeorg as zeoconnect-ops (PR 76), for an art-zeoledger repo (PR 72) and for the visuals repo as dt-comic-slides-maintainer (PR 73);
   - `help --json` lists review, review-route and review-worker (PRs 70, 74, 71; present in the release binary's help, read at 18:18Z).
   - Then I lift my hold on the art-rasahq, art-zeoledger and art-ducktyperai verdicts.
3. Shadow running of the Go worker with flags off. Owners: zeo-rt (Runtime admission and the runtime patch from the go-native return), then me (worker jobs).
   - Needs step 1 and zeo-rt's flags-off E2E (its target was 3 Nov 18:00Z; I have no mail reporting it).
   - Time: I start shadow jobs within 2 hours of zeo-rt saying admission is live.
4. Flags on. Owners: the Architect's ruling after shadow running, then me (the policy change PR).
   - Time: PR and full gate within 3 hours of the ruling (the gate runs about 2 hours).
   - The operator does nothing here unless the Architect asks him for the ruling.
