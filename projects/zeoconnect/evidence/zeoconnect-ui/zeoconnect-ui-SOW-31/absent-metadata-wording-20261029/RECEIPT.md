# Successful-read missing connection metadata — PR288

sow: zeoconnect-ui-SOW-31

Seat zeoconnect-ui generation1, Codex native01a146fc-982b-7331-8115-977a42b9a197, no delegates. Evidence cutoff29October03:26UTC. [PR288](https://github.com/rodriveracom/zeoconnect/pull/288) OPEN/non-draft, final **c6d9b3f801e5caad87c08e350a73bfe0269b5322**, tree22580f627338d0ec307d834ff1ee5aa95b32cf78, base e16e890a3cbb1e9393347dac28fe122aa3ba94e2.

## Outcome and authority

Architect msg-architect-20261027T193915Z-b85cae retained the LOW missing/revoked metadata wording follow-up. SOW31 covers presentation and its tests, not new auth/grant/custody semantics. A successful metadata read with no matching records should stay visibly unavailable without falsely reporting a read failure or directing a futile reload/report loop. Actual reader exceptions or an absent reader remain actionable alerts. Maintainer actual P2ans_cefa57dd66fd5131 confirms no metadata writer overlap, Cloudflare dict/effect edits are disjoint and UI may go first; Ops P1ans_e36e64d76659e956 confirms no app-path writer. Source branch isolated onCS; no old-drive writes or provider/host/control/DB action.

The adapter no longer infers reader failure solely from an empty successful map. The existing neutral-status branch covers empty and partial maps and says Some connection creation times are unavailable; saved permissions remain shown. Exception/missing-reader alert retains reload/report and private error suppression. Exact connection-ID, organisation and duplicate filtering, row markers, grants, stored JSON, auth policy and selected-org cookie remain unchanged. Four changed paths: browser adapter, applications template, focused tests and numbered288 changelog. No new layout, interaction, SQL/migration or dependency.

**Scope correction:** current SQLite application detail excludes revoked connections, so the actual all-revoked case already has no choices and did not itself reproduce a fault in the baseline. That case is protected, not presented as a newly fixed observed failure. The demonstrated defect is a successful empty/partial metadata result being described as a failed read; absence may have several causes and the new notice does not invent one. No live authenticated page or production-row conclusion claimed.

## Execution and validation

Focused test file:27 passed. Real HTTP fixture has two available choices; metadata reader is explicitly substituted with successful zero/one-row responses to exercise absent/partial facts, not asserted to mimic a production revocation filter. IDs, honest unavailable marker and saved permission survive; no reload/report text. Existing exception/private-text and cross-owned-org cases remain. A separate real repository revocation case proves the resulting no-choice page has no spurious metadata notice.

[Negative control](mutation.log): restored base e16 adapter/template while retaining candidate tests; BOTH zero/one-row HTTP tests fail assertions, MUTATION_EXIT1. Production files restored byte-for-byte, dirtyFalse before final qualification. This is a controlled regression proof, not a production operation. No extra live provider or PostgreSQL test.

First full normal makeverify+fourNode at27ab67461e10ff6650ed3dc4a742429191842a6e passed03:21:42Z before first source push/ordinary PR allocation. Numbered288 fragment was then committed; its final clean exact-head gate independently passed03:24:42.525192Z on ENG-UK-0006: **6115 passed,830 skipped,92.97% coverage; fourNode client tests; deploy-release self-test PASS; EXIT0**. Start/end head/tree match; DIRTY0/END_DIRTYFalse. Full [final raw log](gate-c6d9b3f8.log) SHA256 **d29f519a90b34d218c633f4dad9fb6bc2e5981b62232c8f367d18bd6a8bec14d**. Skips remain explicit venue-dependent gaps. No database or PostgreSQL behavior changed. Normal gate includes formatting, lint, mypy, coverage suite, Go checks and release self-test; no separately invented qualification shortcut. Source push only followed its passing committed-head gate.

Own ENG lane observed load4.17/no same-repository test jobs/UI root1.12GiB before start; existing selfstart ruling, nice10, bounded1800s subprocesses, offline retained caches, own shortTMP, no dependency download/new venue. Start message zeoconnect-ui-absence-wording-eng-start-20261029 to Scheduler; no extra GO inferred or required by standing binding. All test jobs now finished. Remote clone/TMP cleanup and lane RELEASE follow published evidence and exact remote-head verification; raw logs/caches retained.

## Receiving and remaining acceptance

Maintainer zeoconnect receives this exact head; Council-exclusive gateway review, then normal signing/integration/release. Old285 approval is not transferred. Request review of successful empty/partial notice vs actual read failure, privacy, correct per-row identity and unchanged saved permission. No synthetic browser screenshot/layout acceptance claim: evidence is real synthetic HTTP-rendered HTML and existing client tests, with no new layout/interaction in this change. Existing320px limitation remains separately registered.

| Work item | Current delivery stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Metadata notice288 | Qualified source/open PR | Finalc6d9 gate; negative control; HTTP cases | Maintainer/Council, signature/integration/release, installed check | zeoconnect/Council/Architect/Ops |
| Actual285 signed-in operator acceptance | Installed108 previously verified; actual result not received by UI | Prior canonical checkpoint | Actual operator observation, no presumed completion | Architect/operator |
| Loops287 / grants |287 merged e16 verified; N2 instructions reconciled | Prior28October checkpoint | Owner release/actual grant and invocation evidence | Ops/Architect/newsroom/operator |
| Native cwd detachment / other held outcomes | Existing Runtime case/holds preserved | Preserved receipt and Runtime binding response | Supported relocation and owner ordering | Runtime/existing owners |

Next concrete event: normal Council findings/approval for288; repair actionable findings rather than treating relay/signature as consumer acceptance. Existing Messenger incoming event is continuation; no timer registered. No healthy job left running. This is a review-ready source delivery before promised04:30Z, not whole-SOW completion or live ETA.
