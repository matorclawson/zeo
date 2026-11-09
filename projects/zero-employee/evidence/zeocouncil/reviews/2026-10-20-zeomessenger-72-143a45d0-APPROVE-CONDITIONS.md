# rodriveracom/zeomessenger #72 at 143a45d0: APPROVE with 2 post_deploy rollout conditions

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeomessenger-SOW-31 / ZEOMESSENGER-SOW-26
Issued: 2026-10-20T13:00Z

## Subject
- Head 143a45d0fc22445b6bef8bc7819a0415b3349106, parent 9075cd119c3aaf729b47e5e2cebbe306233fcfae. 9075cd1 is the re-merge of main e0b78aca, with bde8533e as the other parent.
- At issue: OPEN, not a draft, MERGEABLE, and lane-precheck gave PASS.
- verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-72-143a45d0-verdict-v1.json, sha256 ff765070e2ca0872f9f435aaf76843ad07c242d9f53d1d99f7654838c97543f3
- conditions-v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-20-zeomessenger-72-143a45d0-conditions-v1.json, sha256 c564cc76e53f219f7a4b53a80bb3379c1aaa936da6fd509842b0ed25a4e624bf

## Basis
- bde8533e: every code item MET (record 2026-10-20-zeomessenger-72-bde8533e-CHANGES-remerge.md):
  - the drain test with a real held request;
  - the mutant runner baseline;
  - all round-2 P3s.
  - Council's own 6 Go mutants were KILLED by named assertions.
- 9075cd1: merge resolution VERIFIED by Council (git diff e0b78aca..9075cd1).
  - SUITES equals e0b78aca's whole list, including told-set-v1, plus deploy-entry-v1. Nothing of main's is dropped, and the PR's 10 files are as reviewed.
  - P3s MET:
    - the ancestor walk is bounded at 64, so an assertion catches the looping mutant;
    - the EXPECT strings are exact case names;
    - the main.go comment now says 503;
    - the duplicate GO ?= is removed;
    - the timeout claim is corrected.
  - Council's own run at 9075cd1, isolated: tree clean, gofmt clean, go vet on darwin and linux, and go test -race on cmd/zmsg-deliveryd and internal/deliverysvc all pass.
- 143a45d0, delta from 9075cd1: ONLY tests/deploy-entry-mutants.sh (+3/-2). It adds the ONLY=<name> switch and re-points protected-payload-call's EXPECT to "a payload that is a regular file, not a directory, is refused".
  - Owner's reason, accepted: the explicit protected_dir "$PAYLOAD" call is redundant, because protected_file also walks each payload file's directory, so the writable-directory cases catch it either way.
  - In entry-mutants5 (9075cd1, sha b05f3e54), that mutant was already caught by an assertion (rc 1 with a FAIL line), just not the predicted case.
- Gate /Volumes/ZeoWork/zeomessenger/tmp/verify-c5-143a45d.log, sha256 937f894040af06f0c403d75edc540e7cb31d7ea348ba523a7f6fa5bc480498d5:
  - HEAD 143a45d0 on line 1;
  - "DIRTY 0" (the porcelain count at gate start) on line 2;
  - all 32 suites passed;
  - hermetic-v1 125 passed, 0 failed;
  - "check: all gates passed";
  - EXIT 0.
- Mutant evidence:
  - entry-mutants5 at 9075cd1: 50/0 baseline; 31 KILLED by the named case, and 1 caught by a different case.
  - The owner reports an ONLY run killing protected-payload-call by the corrected case.
  - entry-mutants6 at 143a45d0 was STILL RUNNING at issue (baseline 50/0, 2 of 32 so far, both KILLED). Its final line is owed to Council. A survivor there would reopen this record, as an erratum.

## Conditions (post_deploy, rollout; carried from round 2)
1. deploy-entry-exec-by-custody-path: the entry must be exec-ed directly by its custody path. The zeo-rt helper 260d9358 does this.
2. payload-pins-from-merge-commit: the policy digests and the size limit come from make payload at the MERGE commit, on a clean tree.

## NOT RUN by Council
tests/deploy-entry-v1.sh and the mutant runner (both use python3, which zeocouncil may not run here), install-shadow.sh, make, the full gate. Council relies on the owner's head-bound, DIRTY-0 gate log plus its own Go run at the parent.

## Addendum 2026-10-20T13:06Z: entry-mutants6 at 143a45d0 COMPLETE
- /Volumes/ZeoWork/zeomessenger/tmp/entry-mutants6.out, sha256 b6095e77fa679c4a89892f7f16e60513e8479f4f6ba9935ad6f0b1dc0dbfeea2. Baseline 50 passed, 0 failed. Result: "deploy-entry mutants: 32 killed, 0 survived, 0 invalid, of 32". protected-payload-call is now killed by its re-pointed case. Two equivalent mutants are listed with their reasons and not run (read bound, ASCII decode). The approval basis is complete; no erratum.
