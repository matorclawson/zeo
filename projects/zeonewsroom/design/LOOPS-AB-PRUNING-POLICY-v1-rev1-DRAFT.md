# Policy loops-ab-pruning/v1, revision 1 (DRAFT for review) — zeonewsroom

sow: ZEONEWSROOM-SOW-56 / PROFROD-SOW-265. Owner: zeonewsroom, as assigned by the Architect (20:12Z, operator decision cc28df1c35cfceb7323805a638c6efea81d1e6ada5acda6e0e22c46977026de4). Requested fields: profrod's canonical-ab-pruning-policy-input-needed-20261024.json. This is a DRAFT policy for review by the council and the operator. It is not approved, and no batch may cite it as approved until a reviewer says so. It sends nothing, writes to no provider, and holds no addresses.

Policy id `loops-ab-pruning/v1`, revision `1`. A batch cites the id, the revision and the digest of this file's final reviewed bytes.

## 1. Facts this policy rests on (from profrod, 20:49Z)
- The unit that exists today is the canonical subscription/address UUID. There is NO verified link from an imported row to a person. Multiple addresses are never counted or merged as people by inference.
- Unconfirmed, pending, unknown, conflicted, malformed, stale, stopped and deleted rows are never sendable. A stop is durable: it survives row deletion and a later Kit "active" observation cannot undo it.
- Removing a contact from one named list and a property-level unsubscribe/deletion are different decisions.
- Missing engagement evidence is UNKNOWN, never zero.

## 2. Assignment unit (A/B)
1. The unit is the canonical subscription/address UUID. Every experiment is labelled "address-level" in its record and in any report; no claim about people is made.
2. If a verified person link exists later (proof-linked, one person per issue), a NEW experiment may use the person as its unit. A running experiment never changes its unit, and past assignments are never rewritten.

## 3. Eligibility snapshot, arms and allocation
1. Eligible rows are exactly those of the sendable export for one run: the policy cites the run id, the snapshot time and version, and the counts by reason (never addresses). A row that became stopped after the snapshot is excluded when the batch is applied, because profrod re-reads membership and refuses the batch if rows or stops changed.
2. An experiment record fixes, before any send: experiment id, hypothesis, list, arms (default two: `control`, `variant`), allocation in basis points summing to 10000, the metric, the minimum sample per arm, and the start and end.
3. Assignment is deterministic and stable under retry: `arm = bucket(SHA-256(experiment_id + ":" + subscriber_uuid))` where the first 8 bytes read as an unsigned integer modulo 10000 are compared with the cumulative arm allocations in record order. No secret is involved; anyone holding the record can recompute it. Re-running or importing again never reassigns a row.
4. A row that joins after the start is assigned by the same function, so long as the experiment record allows enrolment. Exclusions: any non-sendable row, and any row already in another active experiment on the same list (one active experiment per list at a time).

## 4. Measurement
1. Only provider fields the connector actually verifies may be used. What Loops exposes (API or webhooks) is to be established from Loops' documentation by the connector design, and is not assumed here. Until then the only available counts are those the connector returns.
2. Open rates are not a decision metric (mail privacy features inflate opens). The metric is fixed per experiment in advance (for example clicks per delivered message), and is used only if the connector verifies it.
3. Below the minimum sample fixed in the record, results are descriptive only and decide nothing. Missing data is reported as unknown, never as zero.

## 5. Pruning
1. Pruning uses only verified engagement. A contact with unknown engagement is NEVER pruned.
2. The only action available by engagement is removal from the named list (reversible; the property subscription remains). Property-level unsubscribe or deletion is never taken from engagement; it follows only a subscriber request, a hard stop (bounce, complaint), a legal deletion duty, or an explicit operator decision recorded for that batch.
3. Every stop is a durable, one-way suppression event. No import, sync or retry can re-add a stopped contact to any list.
4. The criteria and window (section 7, D1) are operator decisions. Until the operator sets them, NO engagement pruning batch may be proposed.

## 6. Binding and evidence for each approved batch
A batch approval binds: this policy id and revision, the experiment or prune record id, the list id, the run id, the snapshot version, the exact row count, the reason code and the provider batch sha256 (computed inside the approved connector). Before approval the reviewer sees counts by reason, never addresses. After the run: the Loops count read back equals the approved count, and profrod's identity reconciliation against Loops' own export of the list is recorded (counts only). Outcome wording: "operator reported" until the connector confirms it from the provider.

## 7. Decisions needed from the operator (not assumed here)
- D1. Pruning criteria: the observation window, the minimum number of delivered issues before a contact counts, and the verified signal that counts as engagement.
- D2. Whether the first slice includes any pruning. Recommendation: NO. The first slice is the issue 1 import only; A/B and pruning start after the first issue has been sent and engagement fields have been verified.
- D3. The metric and the minimum sample for the first A/B test.
- D4. Whether the unit stays address-level until proof-linked persons exist (recommended).

## 8. What this does not do
It does not choose a statistical method, define engagement fields Loops may or may not expose, or authorise any send, import, removal or unsubscribe. It needs independent review (council) before use.
