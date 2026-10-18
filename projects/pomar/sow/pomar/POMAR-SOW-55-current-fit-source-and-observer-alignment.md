---
sow: pomar
project: pomar
n: 55
rev: 1
schema_rev: 17
created: 2026-10-11
updated: 2026-10-11
supersedes: 54
requested_by: "operator directive 2026-10-11: implement capacity-based parallel work and maximize host processors; Architect SOW54 feedback; RT observer adoption"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/org-pomar
work_repo: zeroemployeeorg/pomar
work_worktree: /Users/rodbot/zeo/code/pomar-recovery-20261003/continuation/tmp/parallel-admission-source-20261011/source
branch: records/continuation-runner-lifecycle-20261007
last_host: ENG-UK-0006
last_head_sow_repo: b589774f4a7fc3ec45174db31896f57ceddab9f8
last_head_work_repo: a1cd1b817b752b07944bd405ff57242861d6690e
restaufwand: 4
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Architect first reviews PR120 exact a1cd1b8; act on feedback without claiming the whole I2 landed"
  - "Continue I2 durable reservation/restart-custody and pressure/native coverage, then qualify the mixed-load behavior before I3"
  - "After I2 merges, start I5 source work with matormini as a candidate; only independently qualified and bound hosts become eligible"
ledger:
  - claim: current-fit-source-increment-published-for-review
    state: HELD
    commit: a1cd1b817b752b07944bd405ff57242861d6690e
    check: "full native make verify and capacity/manager Go race tests PASS; PR120 review pending, no installed behavior claim"
  - claim: revision3-observer-contract-proposal
    state: DESIGN
    check: "none — documentary consistency and exact RT semantic acceptance; no live collector or admission qualification"
---

**Created:** 2026-10-11 · **Last-updated:** 2026-10-11 · **Status:** HELD

# Current fit source and observer alignment

The operator asked whether jobs can run together and use the host's processors instead of waiting behind an exclusive lock. The accurate answer remains: the whole change is not installed. Existing manager admission already sums different classes under its admission mutex. Next-launch managed paths have been separated from the outside-Pomar native wrapper. ENG's protected managed budget remains8CPU/20GiB and ProfRod's installed class ceiling remains1. Physical16cores/48GiB does not establish a qualified larger managed budget. No job, daemon, protected configuration or account was changed by this source increment.

## Actual source, validation and publication

Fresh independent source checkout under continuation/tmp/parallel-admission-source-20261011/source branches from reviewed main59a9d186. Commit a1cd1b817b752b07944bd405ff57242861d6690e is DCO-signed and published exactly in https://github.com/zeroemployeeorg/pomar/pull/120. GitHub tree/commit/ref verification matches the local objects. Architect received the first review request msg-pomar-current-capacity-pr120-first-review-20261011-v1. No merge or install is claimed.

The old status reported idle-host fit; a host-budget refusal did not distinguish CPU and memory. Admission and status now use common checked integer accounting. The additive response reports aggregate reserved/free CPU, memory and disk, authorized per-class current fit, all numerical refusal amounts and explicit KNOWN_NONTERMINAL_ATTEMPTS_ONLY coverage. Starting, stopping and retained-class claims remain charged; terminal attempts are excluded. Per-class ceilings remain per host. Invalid/overflowing counters fail closed; signed free values represent existing overcommit. Existing legacy reason codes and fits_idle remain compatible. Caller filtering prevents unauthorized class detail from leaking.

Meaningful tests cover mixed claims, two fitting allocations, exact third-job deficits, disk floor/counter overflow, retained-class states, caller filtering, concurrent reservation insertion under the existing manager mutex and refusal without creating an attempt. Full make verify at that exact clean commit passed Go formatting/vet/tests, public hygiene, static Linux shim and all68 Swift tests. Capacity/manager race tests passed before and after the full gate. The supported native lane admitted holder9314 and released it normally result=ok after6min; its log and exact verification receipt are private evidence. This is not concurrent VM execution qualification or an enforced native CPU/RSS envelope.

Actual missing work discovered by inspection: reservation currently becomes durable only after helper spawn; table replacement lacks directory fsync; missing-helper recovery can mark LOST terminal and release a claim; drain is not reboot-durable; manager incarnation/dispatch fencing and full external/native resource coverage are not implemented. PR120 intentionally does not pretend to correct those mechanisms. They remain I2 work before the reviewed I3 signed installation. A class-config-only reboot cannot substitute for custody qualification. The I3 naturally finished/drained interval is a one-time installation window, not normal one-job admission.

## Exact observer alignment and peer review

SOW54 exact9dc36800 was graded by Ledger ans_00d70cda79eff444: pinned zeo0.13/Rev17 in scratch org-zeroemployeeorg1de4a13b,1 PASS/0 FAIL/no warnings. This is that schema/tree's grade, not all own-org checks; pushed-head D2/corpus remains pending. Architect ans_5901b9228755f861 APPROVE-WITH-LOWS applies to those exact bytes. SOW54 and its existing evidence are local records commit b589774f4a7fc3ec45174db31896f57ceddab9f8; its bytes were retained without rewriting.

Architect ans_9b9b42a4908788cd approved revision2's documentary fixture with lows and closed the earlier merge-blocking fixture MEDIUMs. Revision3 manifest4a39b0b84dca4314bc7de8e5a4a99389f7783e42b77ba18f4c9f9120a4cb11eb binds ten exact files. Full63,744-byte packet BODY was sent separately to RT and Architect; paths alone were not presented as a transfer. The successor retains finite uppercase state tokens, fictional host/manager labels, per-class/per-host ceilings, exact canonical digests and UTC timestamps. Every individual queue page is PARTIAL until whole-cut membership verifies. M3 carries digest-bound original allocation and retained owner evidence. Existing historical selection times remain separate from present evaluation; queued wait origin is explicit. Metadata exhaustion has a typed wait occurrence. No integrity hash claims self-authentication.

RT ans_7cfd078865acb6f7 independently retained all ten byte hashes/sizes, recomputed policy/cut commitments, checked both pages plus capacity against the full preimage and accepted this exact documentary alignment for pure projection. That verdict does not qualify every arithmetic/parser implementation, production authentication, concurrent admission or native reserve. Existing C1-C3 and partial-observer membership qualification before live installation remain. Architect's revision3 disposition is still pending as this record is authored. The full packet and attributed verdicts are retained under projects/pomar/evidence/pomar/parallel-observation-contract-v3-20261011 and current-capacity-source-20261011. No endpoint was installed.

Architect's concrete I5 requirement is adopted: multiple hosts is a required goal, not an optional later nicety. I5 source work starts when I2 merges; matormini is the candidate. Its actual host capacity, signing/binding, observer scope, storage paths and resource custody must be independently qualified before eligible placement. No ENG path or reservation is transplanted; no global singleton identity/journal is introduced. This clarifies SOW54's later-increment wording without reconstructing earlier approval or changing those bytes.

## Operational coordination and resume

Inbox was checked between steps. RT ans_979331411affb88a reports its holder86196 naturally finished its full native gate and released after22min; its signed gate was NOT_INVOKED after source corrections. App's request about own holder9314 was answered with its actual successful completion and normal release, so App can retain its ordinary native queue. No foreign writer or job was signalled. Managed submission/wait remains outside that native wrapper. These notices establish particular terminal operations, not unmeasured host-wide peak telemetry.

Frozen recordsPR823 and RT833 remain unchanged. Ledger owns additive canonical integration after those frozen inputs; this private addition does not imply an approved changed head. Next: source review/feedback, remaining I2 mechanisms and real mixed-load qualification, then exact signed I3 administrator packet with unchanged account/service ownership boundaries. Raising to the proposed12CPU/32GiB is not adopted by arithmetic. Existing8CPU/20GiB and explicit native/system allocation envelope remain until measured qualification and approved installation.

All decisions/ruling-requests this session are filed in the SOW chain: yes. Original sources, historical SOW bytes and recovery backups remain preserved; no private evidence enters public Pomar. New build output stays in continuation/tmp. Source/records objects and unique receipts are preserved without copying reproducible Swift/Go/image caches.
