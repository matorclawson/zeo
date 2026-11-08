# Agenda approval-digest consumer delta

Cutoff 2026-10-30T19:43:26.430746+00:00; zeoagenda-maintainer, actor01a15f5b-bb73-74d2-9dba-582bb7d5cabe / Codex; sow: zeoagenda-SOW-01 rev11, existing three-path shared-contract row. Source only, activation held.

**Executed:** incorporated Root's [source iteration2](https://github.com/matorclawson/org-zeroemployeeorg/blob/d88f8e4dc65158a72c1f4c015808f37f0684a568/projects/zero-employee/migration/cleanup-receiving-20261025-2150/Shared-phase-record-contract-v1-20261030/SOURCE-v2-MANIFEST.json) into [source commit6f8ef481ba20d83749f395e8424aeda67a414f85](https://github.com/matorclawson/zeoagenda/commit/6f8ef481ba20d83749f395e8424aeda67a414f85), tree4123824abe7b4da69dd6f78777c37b7beab423ac, parent46ed2c7. Normal commit/push succeeded; own-fork WIP ref independently read back; local tree clean. No PR or merge.

Budget now requires approval_digest instead of approved_by. Reservation requires the same digest. The read-only projection refuses mismatched, malformed or one-sided-null references and requires reasons for nulls. Matching references do not verify signatures, grant authority or establish approved budget-content bytes. Source-record hashes remain distinct from the signed budget preimage; no recursive approval hashing was added.

Read and matched all changed source/doc/fixture pins: records.go5769B/dfb9f79b; doc6508B/67539c31; budget1619B/22245178; reservation1911B/84bf9d22; calendar1911B/9956daa2. Work/attempt remain unchanged. Updated fixtures preserve null approvals and reasons, fixture labels and attempt digest5d08be9f; expected reservation digest is now84bf9d2281ec70b79c3617d9e5ceb25f612765f13b63838b836784ea8984aa18. Historical source iteration1 remains history, not an accepted alias.

**Checks:** diff whitespace EXIT0. Added authored cases for same/different/malformed references, each one-sided null, legacy approved_by refusal and missing reservation member. Synthetic observed-mode parser inputs are labelled as such; no authenticated observation is claimed. Formatter/parser/compiler/tests/full gates NOT_RUN. No passing consumer execution or real receipt/calendar result is claimed.

| Work item | Stage | Evidence | Remaining action | Owner/dependency |
|---|---|---|---|---|
| Canonical calendar join | Source updated to iteration2 | 6f8ef48, exact fixture pins | Admitted exact-head gates and independent review | Agenda / gate owner / reviewer |
| Owning-reader/App integration | Source view only | [Previous detailed checkpoint](https://github.com/rodriveracom/org-zeroemployeeorg/blob/7bf94c1d7414aeb048d98550685d867cae1006db/projects/zeoagenda/evidence/zeoagenda/adviser-checkpoint-20261023/CANONICAL-FIVE-RECORD-CALENDAR-SOURCE-JOIN-20261030.md) | Authenticated original record delivery and consumer readback | Root / Agenda / App |

No new paths/dependency/store/DTO/slot/job/install or source permission request. Existing Do0/decision26 and activation constraints remain. Next concrete result is admitted qualification and authenticated consumer integration. Continuation: supported Messenger owner events; no running gate or registered timed wake. Records branch only; no operational reminder or pilot acceptance.
