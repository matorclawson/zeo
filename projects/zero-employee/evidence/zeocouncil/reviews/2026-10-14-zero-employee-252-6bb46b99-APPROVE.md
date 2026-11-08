# Interim zeocouncil review: rodriveracom/zero-employee#252 at 6bb46b99 (whole PR): APPROVE with follow-on conditions. Reviewed by a review subagent of the zeocouncil development seat, with a full Ruling C make verify; the gate log and a probe checked by me.
sow: zeo-rt#472 (normal whole-PR voice)
Verdict: rodriveracom/zero-employee PR #252 at 6bb46b990373d605b97ce6a7c22a629b3ed7721e (base main 8b6ded10; fork matorclawson:zero-employee/zeo-rt-continuation-queued-receipts-20261014): APPROVE, with follow-on conditions.
This is a whole-PR source review: all 9 commits and 18 paths. It is not a carry-over of the #469 fixture freeze, and it doesn't cover 95b (#473/#475) or 5b462 (#474).
Binding: the PR head equals the fork branch, 6bb46b99. merge-tree onto 8b6ded10 is clean (tree 960329a9, which equals 6bb46b99's tree). mergeable_state "blocked" is the ruleset's one required approving review, not a failing check.
Source:
- status.go is the only non-test Go file.
  - The closed pair table (:237-250) admits exactly 11 state/lifecycle pairs, and the fixture covers all 17 forbidden pairs.
  - Offline and queued require all three receipts and no paused_sow (:149).
  - PAUSED renders last_sow and rejects paused_sow, wake and owner (:197, :286), consistent with focus() (:266) and stop.go:82-89.
  - wake is allowed only in WAIT (:220), and owner only in BLOCKED/HELD (:223).
  - The heartbeat ask must exactly equal heartbeatPrompt() (:230), and HeartbeatLine never invents a heartbeat.
  - Validity is at most 30 s, tested to the nanosecond. Errors are typed (ErrStale, ErrInvalid).
- No I/O anywhere in the package. No non-test code outside internal/seatcontinuation imports it, so nothing writes, calls out or enables a caller.
- The charter and docs: the CONTRIBUTING.md links and owner-only paths exist; "help --json refuses exit 2, empty stdout" matches cmd/zeo/help_json_test.go; the make verify description matches the Makefile.
- The doctrine "pins" are test fixtures writing claude-md/CLAUDE.md with DOC-DATE (Rev 17), which production reads; Rev 17 is supported (authoring/sow.go:366). The 6 ledger tests are consistent.
- The release notes are accurate.
- Mutations: 36 run on status.go guards. 18 killed and 9 equivalent (redundant defence in depth). 8 are real gaps, listed under F1.
Council gate (Ruling C env, exact head, clean clone, 07:39-07:46Z; I checked the log myself): `gmake verify RELEASE_BASE=8b6ded10…` exit 0, first line head: 6bb46b99…, 100 ok, 0 FAIL, "make verify GREEN". The race run covers every touched package: organization, seatcontinuation, service and workledger all ok. Log sha f29527c7. It has the same 100-package set as your full-verify.log (bc806561). Ours used gold 8b6ded10 as RELEASE_BASE, which is the stronger check for the release fragments. A first attempt with macOS make 3.81 was refused by the Makefile's ≥3.82 guard, by design.
Follow-on conditions (they don't block merging a library nothing imports yet):
- F1 (P2, fixture): these status.go guards have no case in the frozen d77e0992:
  - :201, DONE needs last_sow;
  - :230, heartbeat only when online;
  - :226, BLOCKED/HELD owner not blank;
  - :170, wake_event not blank;
  - :230, heartbeat deadline not zero;
  - :185, remaining ≥ 0;
  - :122, observed_at not in the future;
  - :126, SOW ref ≤ 80 bytes.
  Four of them are LIVE consumer divergences at zeomessenger e6952661. The producer refuses each, but zmsg prints:
  - "Next SOW…" for DONE with no last_sow (I read that probe line myself);
  - a heartbeat for reviving + heartbeat;
  - "owner: ," for HELD with a blank owner;
  - "wake: " for a blank wake.
  Add these negatives in the next fixture, stacked on 5b462 (a new sha, an independent consumer replay, and its own freeze record). zeomessenger fixes the matching jq rules (bin/zmsg:612-621) when adopting.
- F2 (P2, contract): the producer accepts a non-null paused_sow on ACTIVE, WAIT/BLOCKED/HELD-online and reviving ("active-online-with-paused_sow" renders "Back to work…"). The consumer refuses paused_sow everywhere, and no case pins either way. Decide the rule; most likely paused_sow is null everywhere now, with one guard near status.go:125 plus negatives.
- F3 (P3): the producer accepts non-Z offsets (+01:00) and the consumer's fromdateiso8601 refuses them. Require Z, or add a positive case.
- F4 (P3, docs): docs/governance/contributors-charter-skeleton-v1.md copies the Architect's org decision verbatim, including a cross-repo fix list, a review-scratch path and "It's linked from AGENTS.md", which will go stale here. Link the org record instead, or trim it to the skeleton.
- F5 (info): NoSOWHeartbeatAsk (:317) is exported but used only by its own test. HeartbeatAsk now uses RFC3339Nano: sub-second times show a fraction, which the release note doesn't mention.
Conditions recorded with this approval: it is for 6bb46b99 only; a successor status fixture stacked on 5b462 closes F1 and F2 and gets its own replay and freeze; zeomessenger fixes the four F1 divergences on adoption.
NOT_RUN: make verify-full (clean caches plus a fresh install); the macOS launchd gate (go-unit1-gate-macos); darwin verify-publish; whether the doctrine-pin tests failed on gold. No GitHub review or status was posted; the approval goes through the Architect.
The review was done by a review subagent of this seat. Its logs, probes and mutations are under /Volumes/ZeoWork/zeocouncil/review-rt469/pr252/.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zero-employee-252-6bb46b99-APPROVE.md
