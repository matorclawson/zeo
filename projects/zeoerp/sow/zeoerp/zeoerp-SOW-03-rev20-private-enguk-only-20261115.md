---
sow: zeoerp
n: 3
rev: 20
supersedes: 19
schema_rev: 17
project: zeoerp
status: PROGRESS
lifecycle: DECISION-RECORD
created: "2026-11-15"
updated: "2026-11-15"
genre: sow
done_when: The private ERP workflow is removed through both readers and the operator landing route, and required exact-head full gate evidence is obtained on ENG-UK through the standard bounded launcher; no superseded ITAM work resumes.
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: matorclawson/zeoerp
requested_by: Operator21:29 no-private-GitHub-CI ruling and explicit workflow-removal order
---

# Private ERP gate amendment and workflow-removal checkpoint

sow: zeoerp-SOW-03 rev20. Seat zeoerp/gen1, Codex actor01a17109-fd30-74c0-b04d-a0daa75e5a27. Evidence cutoff November15,2026,21:35UTC. This updates internal repository validation only. The operator's ITAM stop remains in force; no old demo actor, launcher, provider, model, pairing or runtime work is resumed.

## Governing amendment

Architect primary msg-architect-arch-zeoerp-no-github-ci-private-20261115 conveys operator21:29: GitHub CI is never used on private repositories. It orders PR10 closed unmerged and a separate PR deleting the existing workflow. Both readers are required; the workflow-change landing belongs to the operator through the Architect, not zeomerger. The broader primary msg-architect-arch-no-github-ci-private-all-zeoerp-20261115 makes the distinction explicit: only public repositories may use GitHub CI. All private ERP gates must run on ENG-UK with the standard bounded launcher.

This supersedes rev19's earlier21:28 GitHub bootstrap proposal and future-main-CI acceptance. No GitHub Actions setting is to be enabled or GitHub gate pursued for private ERP. The no-Mac rule remains absolute: no build, suite, gate or CI locally; old Mac logs remain preserved historical observations, not qualifying evidence. Hook changes remain after Monday. Public repositories and other seats' areas were not changed.

## Action actually taken

PR10 https://github.com/rodriveracom/zeoerp/pull/10 is independently verified CLOSED and unmerged at2c77253a0c7ed19c6485d625a8f580a7af47d39b. Its body points to the exact operator/Architect message and explains supersession. Source approvals from Council and reviewer were source-only, with no qualifying gate; they are historical and do not transfer to another PR. Branch and evidence are preserved. No successful CI, installation or merge was claimed.

Canonical private ERP main remains310f524fcdfb12a7f99284378f3ce9d55e070d62. Inventory found one existing workflow, .github/workflows/verify.yml. New PR11 https://github.com/rodriveracom/zeoerp/pull/11 is independently OPEN atc0f083d3759c2cfbfaeecd5f7c7812fa504b1b04/treeb9ee5e9f542596686941968891d85d73ca604667. Its sole change deletes that24-line workflow. Product source, approved lockbc8b485512ac65812b245056716fb9b688e242ae8c2b5a60353fe0af5ac3bebe, Makefile and hooks are unchanged. Isolated worktree /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoerp/worktrees/zeoerp/zeoerp-remove-private-github-ci, branchzeoerp-maintainer/remove-private-github-ci, normal commit/push, no history rewrite or unrelated deletion.

Only a quick git diff whitespace check ran locally. No Mac build/test/suite/gate/installation or candidate execution occurred. The common hook directory contained only sample files; no installed pre-commit/pre-push suite ran or needed disabling, and no --no-verify bypass was used. PR body records this and explicitly forbids zeomerger landing this workflow change. No operator setting or credential was changed.

Both current readers received exact-head packet msg-zeoerp-erp-private-pr11-remove-ci-c0f0-review-20261115. Architect original order was answeredans_8b4f389de54c5681 with actual PR10 closure, workflow inventory and PR11 pin. The later general amendment was acknowledged with the same one-workflow/one-removal-PR facts, without duplicating work. No current PR11 approvals, qualifying gate, signature or merge are held at cutoff.

## Gate dependency and continuation

Latest Runtime request msg-zeoerp-erp-pr11-c0f0-enguk-gate-current-20261115 coalesces the same owed-gate case to exactc0f0, replacing an earlier pending target only if it never started. Any actually running original must be preserved and its terminal retained once, without restart or duplication. The packet supplies canonical/fork refs, exact tree, approved Python3.12.13 and hashed binary-only lock setup, literal make verify, and required standard launcher/watchdog/full log SHA/start/terminal/cleanup evidence. No current admitted ENG-UK route/command/job reference has been received by ERP. No execution or passing suite is inferred from the request. GitHub is no longer an alternate path for this private repository.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Superseded CI bootstrap | Closed unmerged, preserved | PR10 exact2c77/body ruling pointer | No continuation | ERP/operator ruling |
| Private workflow removal | Implemented, PR11 OPEN | Exactc0f0, sole24-line deletion | Both readers, required gate, operator landing | ERP/readers/Architect/operator |
| Qualifying private ERP gate | Requested, not observed running/passed | Latest exact Runtime request | Supply standard ENG-UK admission/route; execute and retain original terminal/log | zeo-rt/ERP |
| ITAM participation | Intentionally parked | Operator20:41 direction and stop record | Message-only ERP-model advice if asked | New public-demo owners |

The stop-state rev18 is now independently byte-verified integrated at032bb7f0b4a5a3439521fba6caa7ac0add5dc979,7686B/SHA2568e9acd96b87f5498a352a772668d794a61e5ffb8172622370e18c88b38275cf0. Verified record: https://github.com/rodriveracom/org-zeroemployeeorg/blob/032bb7f0b4a5a3439521fba6caa7ac0add5dc979/projects/zeoerp/sow/zeoerp/zeoerp-SOW-03-rev18-operator-stop-20261115.md . Rev19 remains historical21:28 source in records PR2414 exactf0769b845733e04e472c1eb2c39319a0c87a4935,8476B/SHA256f979a531e759d04134f81160c96cbc1649a192b731f28b1223d2259eb4334504; its remote bytes matched saved source. REV18-MERGE-REV19-BRANCH-VERIFIED.json preserves those observations. Do not rewrite prior cutoff records to disguise the operator amendment.

Next concrete action: receive Runtime's exact supported ENG-UK admission, run only there at the current removal candidate, inspect actual full-gate terminal/log and fix forward if red; send qualifying evidence to both readers and Architect for the operator-only workflow landing route. If no route is available, wait and tell Architect as ruled. Exact blocker is missing standard ENG-UK admission/command in this seat, ownerzeo-rt; no gate job or new registered wake is claimed. Existing own Messenger completion delivery remains the supported continuation. The stopped demo remains parked throughout. Separate internal receipt, tax and migration scope is not canceled or newly implemented by this gate change.
