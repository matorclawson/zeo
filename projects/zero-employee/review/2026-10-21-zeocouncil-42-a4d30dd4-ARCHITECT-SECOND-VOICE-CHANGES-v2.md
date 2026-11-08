# Review r2: zeocouncil PR #42 at a4d30dd4d8a9c27f4060d7681081cf960900b5c2

Verdict: CHANGES (one P1; the four earlier probes no longer reproduce)

## Verified
- a4d30dd4 is exactly one commit on fd590562 (parent fd590562, count 1). Found in /Volumes/ZeoWork/zeocouncil/wt-conditions; cloned to review-zeocouncil-42-r2/repo.
- The gate log sha256 matches 9e1a6951...dff349 (PASS, 335 killed). But its START line says "base=fd590562 (uncommitted round-2 changes)": it was run on a working tree, not on the commit. So I re-ran the gate at the commit, on a clean clone at a4d30dd4: `make verify` PASS, 335 mutations all killed, rc=0. Log: review-zeocouncil-42-r2/make-verify.log, sha256 cc96e72953087a010f3d3d6276f90df5c9ad3863fe8f28b424778429705eaad5.
- `go vet ./...` and `go test -count=1 ./...` pass at a4d30dd4.
- I read the whole delta: AGENTS.md, lane.go, conditions_test.go and mutations.txt.
- Ported probes (probe_r2_test.go.txt): A, B, C and D are all fixed. A: held, not eligible. B: condition_conflict. C: not_approver. D: no_conditions.
- New probes pass: a veto after a recondition still withdraws, and a later satisfy is refused. A sensitive recondition keeps the 2-voice quorum and only its setter satisfies. An old held head never touches the new head's ready line (Register.Hold writes only over a ready line for the same head). Terminal and merged heads are not revived (ErrTerminal makes completeHold return nil).
- Identity spoofing by case or Unicode is not possible. Condition ids are ASCII `[A-Za-z0-9._-]` (verdict.go:155) and fold the same way everywhere. Identities come from trusted keys and are compared exactly.

## P1
- lane.go:702 and 931, and AGENTS.md:75 ("either signs"). A later co-setter can lift another voice's condition. elder-a's approval is held on pre_merge `verify`. In a later round, elder-b approves with a byte-identical `verify` and so becomes a setter. elder-b then signs satisfy, and the head is approved with voices [elder-b]: probe E, eligible=true. This reopens the earlier cross-voice P1 for anyone who can copy the condition's text and required_evidence. Fix: only the identities in the round that first set the id are setters, or every setter's evidence is needed.

## P2
- lane.go:483-509. A replay of a reconditioning set is refused as `consultation_state`, while the hold it made stands (probe G). A serve retry gets a refusal, not Held. It fails closed.
- AGENTS.md:80 against lane.go:509. A recondition that mixes pre_merge with post_deploy is accepted (probe I). Only a deploy-only set is refused, but the doc says any deploy-phase condition is refused.
- lane.go:1309. Reconcile runs completeHold on every held consultation in history, including abandoned heads that stay open forever. That is a GitHub status read under the lane lock each tick. If the read fails (repo gone, App removed), the error is returned on every Reconcile (probe J). The same pattern already exists for completeWithdrawal.
- There is no legacy fallback for SetBy. gold/main (6e7e1924) has no Conditioned events, so this is safe if no branch binary ever served production. I did not check that (production journals are off-limits). A legacy row fails closed: no one can satisfy it.
- condition_conflict is not a lasting denial of service: the voice can rename its id.

## Not verified
- Production journals and serve end to end.
