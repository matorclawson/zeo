sow: ZEO-LEDGER-SOW-201; zeo-rt#520
Fresh verdict for rodriveracom/zeomerger PR #4 at ff3878fb3a8f97da53c269faebb9dee9bdbc988c: APPROVE. My 325d73fb review carries over, because production is byte-identical. Live head re-read = ff3878fb.
- Delta 325d73fb..ff3878fb, one commit, read by me: cmd/zeomerger/findings_test.go +3 and observation_test.go +4, explicit os.Chmod(…, 0o755) of the fixture directories with t.Fatal on error. Nothing else. The production guard (exact 0755, owned by the writer) is unchanged.
- COUNCIL RULING C GATE at ff3878fb, now under BOTH masks:
  - umask 077: make verify exit 0, 0 FAIL (log sha 4137d40e);
  - umask 022: make verify exit 0, 0 FAIL (log sha 6dc45f70).
  Each log's first line is head: ff3878fb….
- Control: at 325d73fb under umask 077, go test ./cmd/zeomerger fails exactly zeo-rt's four tests (TestAPassPublishesItsObservation, TestAnUnfinishedPassLeavesTheLastGoodObservation, TestAPlanPassDoesNotReplaceACompletedRunObservation, TestExplainCommand). So the fix is the cause, and my gate now exercises the mask that found it.
The merge signature should cite ff3878fb. Next: zeo-rt's native qualification on ENG, and the observation directory.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-14-zeomerger-4-ff3878fb-APPROVE.md
