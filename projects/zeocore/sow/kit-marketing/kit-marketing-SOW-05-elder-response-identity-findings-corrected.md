---
sow: kit-marketing
n: 5
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-08'
updated: '2026-09-08'
genre: sow
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator elders issue feedback 2026-09-08
---

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** HELD

# Elder findings corrected and verified

Advances SOW04. Both elders posted their actual reviews in issue608, not621. Read sources: ZEOconnect Principal https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5578377104 and Steward https://github.com/rodriveracom/org-zeroemployeeorg/issues/608#issuecomment-5578379347. ZEOconnect Principal independently verified all222 dossier hashes and ran258marketing cases on finalCPython3.14.6, then reproduced two identity defects. Steward byte-reviewed the exact candidate and merge tree, confirmed N1-N3 and gave a scoped endorsement with live qualifications; their local rerun was unavailable. The concrete counterexamples take precedence over the other review not finding those defects. No broad architecture restart is indicated.

## Reproduction and correction

Hypothesis: Kit _record only binds IDs on GET, so malformed mutation identities become normal success; HubSpot minimal workflow metadata does not bind returned id to requested flow_id. Live bytes confirm those missing checks. Falsifier: baseline must already reject the supplied bodies with the required uncertainty and zero extra requests. New regression suites instead reproduce55failures with6valid-path passes on merged baseccedd94a. Blind spot: mocked provider responses establish response handling, not the occurrence or acceptance of those values in a live account.

Kit correction in src/zeo_core/integrations/kit/client.py: keyed mutations require strict positive integer IDs excluding bool/string/float/null/container values. Responses from by-ID update or existing-subscriber membership endpoints must match the target. A new-object send must return an ID distinct from the source draft. Invalid post-dispatch identity raises fixed KitAPIError RESPONSE with outcome_unknown=true, propagated as failed capability with no payload; no retry. Existing valid57to58send remains green. Tests cover direct and capability paths, creation and updates, tag membership, and exactly one dispatched mutation.

HubSpot correction in src/zeo_core/integrations/hubspot/client.py: get_workflow_identity validates requested input then requires returned id to be a matching string before exposing metadata or revision. Missing/wrong/malformed identity raises a fixed RESPONSE error after onlyGET; zero mapping calls and zeroDELETEs, through direct and capability paths. Valid identity still permits reviewed removal with an unsupported action graph. Two old fixtures omitted the real GET identity field; they now include it. No broad validation relaxation or test gate weakening.

## Candidate and evidence

Code https://github.com/profrodai/zeocore/pull/55 at d6e7bf2bcf443e48d950196e41517126380e2919 on merged baseccedd94ac729e52758eaba43d771e3b6458f9fb9. Local and origin session heads equal, both Zeocore worktrees clean, exactly main and principal session remain. Main has the original merged code; these fixes are pushed but not claimed merged.

61new regression cases. Combined HubSpot+Kit319passed. Full make verify and normal pre-push each3791passed,four skipped,90.38percent coverage. Source and wheel build pass; no release or dependency change. Red/green/full-gate/build/pre-push logs are embedded in the revised dossier. Hosted checks are a separate exact-head receipt in the PR and issues; no previous-head CI is relabeled.

Append-only flat Markdown dossier v2: projects/zeocore/reviews/marketing-code-review-d6e7bf2b-v2-20260908.md,227records,5249329bytes,110229lines; SHA2561ae75a1001a041524360a7d210e65c8c9bcb7a5c1ce4cc8414b174091c1569ae. It contains the full current source/tests/import closure/config, complete combined and bounded follow-up diffs, both elder comments, original HubSpot source, primary API snapshots and verification evidence. Every record round-trips by bytes/hash; every changed source path is included. v1 remains historical. Publish a commit-pinned direct-download link in issues621and608, verify the remote blob via base64 to avoid gh CLI terminal-escape rendering changes, and open the normal governance PR.

## Remaining qualifications and next act

ZEOconnect findings1High and2Medium are corrected in the candidate, awaiting independent review of those corrected bytes. Steward K1private POST scheduling and K2immediate timestamp are first live checks; K3partial PUT acceptance remains live-unverified. K4the100-email snapshot cap is documented and unchanged. K5source provenance and the monthly/pre-release API watch remain owned by Principal Zeocore,next2026-10-07; a reviewer unable to re-fetch source hash does not become a fresh live hash verification. N1null tolerance and N3sanitized schedule errors remain closed; N2graph-independent removal is preserved with actual response-ID binding now added.

No unproven fallback for HubSpot MANUAL workflow beta; no live render, provider entitlement or designated-recipient delivery claimed. Host admission/consent evidence/durable attempt ledger and Sovereign Agent external receipt acceptance remain separate. Merge sequencing was reported honestly in prior records; this candidate awaits normal last-push independent review. The Operator's flat Markdown handoff preference is followed.

Resting state: both concrete code defects reproduced, corrected, tested and pushed; flat review evidence complete; held for exact-head review/integration and separate live acceptance.
