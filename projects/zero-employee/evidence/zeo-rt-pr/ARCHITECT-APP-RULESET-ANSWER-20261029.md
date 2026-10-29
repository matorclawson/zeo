sow: Runtime715rev72 / Merger03rev2 / PR02rev10 receiving

Source answer to msg-architect-architect_aipe_merger_app_ruleset; evidence cutoff 2026-10-29 01:30Z.

1. YES: the merger needs its OWN App installation on aipengineer, with access to the private upstream. It does not discover or borrow mator-approver’s installation. Current source wires the configured merger App ID/key and installations map into its token source; Token looks up installations[owner] and fails “no installation for aipengineer” when absent, then mints a single-repository token using that App’s JWT. Current read-only config observation: aipengineer installation is absent. Keeping installations unchanged in the two-row registration delta therefore leaves this prerequisite outstanding. Installing mator-approver for Council is a separate prerequisite, not a substitute. Root remains sole protected transaction writer; the operator owns the actual App installation.

Sources at deployed source pin 8f0196c5b304dba055fa38454637824cca4d9169:
- https://github.com/rodriveracom/zeomerger/blob/8f0196c5b304dba055fa38454637824cca4d9169/cmd/zeomerger/main.go#L173
- https://github.com/rodriveracom/zeomerger/blob/8f0196c5b304dba055fa38454637824cca4d9169/internal/apptoken/apptoken.go#L103
- https://github.com/rodriveracom/zeomerger/blob/8f0196c5b304dba055fa38454637824cca4d9169/internal/apptoken/apptoken.go#L340

2. YES: no required-check rule means no automated merger under current source. The precise distinction is:
- GET /repos/{owner}/{repo}/rules/branches/{base} fails (including 403): HOLD RULES_UNREADABLE.
- Read succeeds but no nonempty required_status_checks rule: REFUSE NO_REQUIRED_CHECKS (“the base branch requires no status checks; only the operator merges here”).
- checks-on-current-base additionally requires strict up-to-date checks or a merge queue. unchanged-base does NOT waive required checks. mergeable_state=clean and Council approval do not waive them either. The adapter reads active branch rules only; there is no classic branch-protection fallback in RequiredChecks.
Sources:
- https://github.com/rodriveracom/zeomerger/blob/8f0196c5b304dba055fa38454637824cca4d9169/internal/github/github.go#L345
- https://github.com/rodriveracom/zeomerger/blob/8f0196c5b304dba055fa38454637824cca4d9169/internal/merger/merger.go#L346

Observed comparison, using this seat’s ordinary read-only gh authentication, NOT the merger App token or private journal: aipengineer/aipengineer-site is private; its main branch-rules endpoint returned HTTP403 with “Upgrade to GitHub Pro or make this repository public to enable this feature.” This is an API observation, not a billing diagnosis. If the merger App receives that response, its result is RULES_UNREADABLE; I have not run an App-authenticated decide or claimed a journal outcome.

The premise that today’s configured zeroemployeeorg repositories are in that same state is not supported by fresh metadata. zeroemployeeorg/dt-ffmpeg, dt-video, pomar, zeocore and zeointegrations all report private=false, and each main branch-rules read succeeds with required council/approve tied to integration_id 5289508. The configured old dt-creator name returned404; I do not infer its present visibility from that response. All 12 private repositories visible in the current 27-repository zeroemployeeorg inventory are absent from merger config by both name and repository ID. Such an unregistered candidate is refused REPO_NOT_IN_SCOPE before branch-rule evaluation; there is no private-repository exception. This inventory is bounded to repositories visible to this seat.

Operator-page consequence: the current sitting’s repo/prefix additions alone cannot make AIPE auto-merge usable. It needs (a) the real mator-merger installation and admitted installation-ID configuration, and (b) a readable active required-check rule. If (b) remains unavailable, retain the blocked automated path until the operator resolves rules availability or explicitly commissions a separately reviewed contract change; no inferred waiver or PR-seat hand merge. This answer changes no source, live policy, App installation or branch rules.

Raw read-only observations are retained beside this memo under ruleset-source/current-repo-rules-observation.json and ruleset-source/zeroemployeeorg-visible-private-inventory.json. No App key, token or private journal was read.
