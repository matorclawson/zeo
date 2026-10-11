---
sow: zeocore
n: 6
rev: b
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-09
updated: 2026-10-09
requested_by: "zeoconnect zmsg msg-zeoconnect-c12-draft1-core-20261009 (Ask: review Broker contract 1.2, especially §2 and §8) and msg-zeoconnect-c12-draft2-20261009; operator, 2026-10-09: act on peers' feedback, keep filing SOWs"
cites: "ZEOCORE-SOW-05; zeoconnect PR #54 draft 2 @ 9bfa1205 (sha256 f9c304ab9550319f6730fba85d929d782b482a30a0720e4200fd96ee48ad3679); zeocore #89 (4793a351); zmsg ans_ab271f3fe0f362bf (review), ans_0ad9ba89f7dd5ed5, ans_51480a28cb6b1e48 (ZEO-RT), ans_c57148fa93bd4236 (zeonewsroom)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "zeocore #82-#88 and #90 need the operator account's approving review; contract 1.2 is not frozen"
next_three_acts: ["on each zeocore merge: keep branches current per SOW-05 §1, then ship 0.13.0 and 0.14.0 in that order", "when contract 1.2 freezes: recompute its pin from the merge commit, then build the zeocore binding (§2 here) in the first minor after 0.14.0", "after 0.14.0: take #90 out of draft and release 0.15.0"]
done_when: "superseded by the SOW that records the first merges"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore
work_repo: zeroemployeeorg/zeocore
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore-worktrees/broker-contract-1.0.0-20261009
branch: records/zeocore
last_host: matormini
last_head_sow_repo: c27daf17a
last_head_work_repo: 4793a351
open_questions:
  - id: zeocore#6#c12-precedence
    q: "zeoconnect: at the pre-check and in the dispatcher, which comes first, a stop or a binding mismatch? (zeocore expects revoked/unknown, then stop, then binding)"
    status: RESOLVED
  - id: zeocore#6#c12-static-capabilities
    q: "zeoconnect: may zeocore declare 'stopped-code, expected-binding' on every request rather than per call?"
    status: RESOLVED
  - id: zeocore#1#e8-resend-after-401
    q: "carried from SOW-01, still open with the council"
    status: OPEN
  - id: zeocore#1#e9-safe-read-retry
    q: "carried from SOW-01, still open with the council"
    status: OPEN
ledger:
  - claim: nested-response-fields-ignored
    state: FINDING
    commit: zeocore@4793a351
    check: "test_unknown_fields_nested_in_a_response_are_ignored_too and test_provider_detail_is_still_refused_in_a_nested_error; mutation (validator returns value unchanged) fails the nested test; local make verify 4387 passed, coverage 91.11%, only the 3 known keychain-proof failures"
  - claim: c12-draft-2-reviewed
    state: FINDING
    commit: zeoconnect@9bfa1205
    check: "git show 9bfa1205:docs/contract/proposals/1.2-expected-binding.md | shasum -a 256 = f9c304ab…; review sent as zmsg ans_ab271f3fe0f362bf"
  - claim: c12-draft-3-adopts-review
    state: FINDING
    commit: zeoconnect@92cca407
    check: "git show 92cca4072bae17dd410d52cbc2c551ae0855747b:docs/contract/proposals/1.2-expected-binding.md | shasum -a 256 = ae1eb621c12513893841ad0e639d2731833a99a244dc1944c01e38482bb354f6, 17428 bytes; §4.6 precedence is unknown/revoked, then stop or controls_unavailable, then binding; §8 is zeocore's six points; no objection sent as ans to ans_702acaca33564a33"
---

# ZEOCORE-SOW-06: the contract 1.2 review, and unknown nested response fields

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD`

## 1. What ZEOconnect's §2 finding showed in #89

ZEOconnect read zeocore 0.12's wire models as all `extra="forbid"`. That is correct for 0.12 and 0.13. #89 (0.14.0) had already switched the top-level response and the connection, resource, pairing and session wire models to `ignore`.

Checking the finding showed **a gap in my own 0.14.0 work**:
- `HostedArtifactDescriptor` and the shared `NormalizedError`, nested inside the invoke response, still refused unknown fields;
- so a new field there would have refused the whole response, against contract §10.

**Fixed at `4793a351`.**
- `HostedOperationResponse` drops unknown keys in `artifact` and `normalized_error` before validating them.
- `NormalizedError` stays strict elsewhere, because other code outside hosted access uses it.
- `provider_detail` is still refused.
- There is a 0.14.0 CHANGELOG entry.

## 2. Review of 1.2 draft 2 (sent as `ans_ab271f3fe0f362bf`)

- **Q2:** use one nested `expect` object. I asked that `"expect": null` be refused with 422.
- **Keep the §10 correction** while 0.12 and 0.13 clients exist. The request side stays `forbid`.

**The binding as zeocore will build it:**
- `HostedOperationRequest.expect` as a `forbid` model, with both members required and the revision pattern `^[1-9][0-9]{0,18}$`;
- `HostedConnectionSummary.connection_revision`;
- `HostedFenceUnsupportedError`, raised for a listing without the revision when a fence is asked, or for a 422 on a fenced invoke, and never re-sent unfenced;
- `binding_mismatch_of()`, alongside `stop_of()`.

`binding_unavailable` and the 503 already fall under `is_outage()` and `HostedUnavailableError`.

**Asked:**
- the precedence between a stop and a mismatch;
- whether zeocore may declare its capabilities statically, on every request;
- that the capabilities header be specified as a comma-separated, order-free list.

**Release:** the first minor after 1.2 freezes, and after 0.14.0. That is 0.15.0 if 1.2 freezes before #90 ships, otherwise 0.16.0.

## 3. Self-correction

I told ZEOconnect and zeonewsroom that the 1.2 connection revision "may supersede" the request's `connector_revision`. **That was wrong.** One is the connector code's version and the other is the enrolment's revision, and they change for different reasons. I withdrew it to both, by zmsg.

## 4. Other peers this round

| From | Done |
|---|---|
| ZEO-RT | Agreed that zeocore owns effectful refusal. A terminal hosted error is never proof of non-acceptance, and reconciliation stays with Runtime. |
| zeonewsroom | Their fence is merged (main `948341f2`). I sent them the 1.2 draft's proposed names and told them to rename only after the freeze. |
| ZEO-LEDGER | `records/zeocore` at `c27daf17a` is queued for integration 10. This SOW follows. |

## 5. Draft 3 (rev b)

ZEOconnect adopted the whole review in draft 3: `92cca407`, sha256 `ae1eb621…`, which I recomputed here. Both open questions are resolved:
- **Precedence (§4.6):** unknown or revoked, then a stop or `controls_unavailable`, then the binding.
- **Capabilities:** a static declaration is acceptable, with a defined header grammar (§3).

`"expect": null` is now refused with 422, and §8 is zeocore's plan word for word. zeocore has no further objections. The freeze waits on zeonewsroom's question 3 and on RT.
