# Interim zeocouncil design review: zeoconnect model-ops (rev a, rev b, SCHEMA draft 1, draft-2 deltas a/b/c)

Interim lane, not an elder's advice. Design review only: nothing is approved for build, allowlisting or funding.
Directory: /Volumes/ZeoWork/zeoconnect/design/model-ops-20261013/ (hashes re-read 2026-10-14):
- DESIGN-NOTE-rev-a.md 7ad6355e (given), DESIGN-NOTE-rev-b.md 5c721ca3 (given), SCHEMA-draft-1.md 4b45e591 (given): all match.
- SCHEMA-draft-2-delta.md 89216308, delta-b e737e8fe (it cites 89216308 as its base: match), delta-c f9b85f19 (names no base).

## Verdict: AMEND. 2 HIGH, 8 MEDIUM, LOWs. Shape (closed request set, catalogue, reserve-then-settle, recording double) is right.

HIGH-1 The reservation isn't atomic (rev-a:25, rev-b:11). "settled + reserved + worst case <= ceiling" is a read-then-insert. With rasahq at
$44.20 committed, two parallel $0.70 worst-case calls both read $44.20 and both reserve: $45.60 held against $45. Required: one transaction
that serialises on a per-organisation ledger row (SELECT ... FOR UPDATE, or the SQLite equivalent BEGIN IMMEDIATE), checks the authority cap
and the provider's daily caps together, and inserts the idempotency row and the reservation before the provider call. A concurrent-race
test and a mutation on the check.

HIGH-2 The overshoot past a reservation is undefined (rev-a:25 "settles ... releases the rest"; rev-b section 3). The input bound "from the byte
length" leaves out per-message and system overhead tokens (64 one-byte messages are more tokens than bytes), cache-write premiums and
reasoning tokens. Required: a bound formula that includes the overhead and prices every input-side component at its highest rate;
settlement charges the full estimate, never capped at the reservation; an overshoot is recorded and alerted, and the cap then refuses
until headroom exists.

MEDIUM-1 Usage normalisation can double-count (delta section 4): providers differ on whether reasoning tokens sit inside output tokens and
whether cached tokens sit inside input tokens. State per provider whether reasoning_tokens and cache_read_tokens are subsets or additions,
with an adapter test each. (From the reviewer's knowledge of the providers' usage fields; check against their current docs.)
MEDIUM-2 Releasing an `unknown` reservation has no owner (rev-a:29 "the operator or the caller decides"). The caller must never release a
held reservation. Release is an operator entry through the Architect, with evidence, in the same append-only ledger as the external spend entry.
MEDIUM-3 Replay is less specified than image-ops rev b: state how long the idempotency record lives (it must outlive the artifact and never
be swept, or a replay spends again); that a concurrent duplicate key never reaches the provider; that the same key with a different request
digest is refused; and that the HTTP client has automatic retries off.
MEDIUM-4 Artifact read scope (rev-b section 4; draft-1:48 "same-organisation"). The request artifact holds the full prompt for about 75 minutes. Bind
fetch to the originating application, not the organisation, and state at-rest handling and whether backups outlive the sweep.
MEDIUM-5 Reason words aren't one closed list (draft-1:28; delta-b; delta-c): `stopped` is in draft-1 and the delta and dropped in delta-b;
revoked, repair, revision-gone and grant-expired have no fixed word, while delta-c makes an unknown word a parse failure. One closed list, one place.
MEDIUM-6 "Exactly as received" (rev-b section 4) versus a text/plain artifact (draft-1, delta section 3) loses stop_reason and the content blocks, and the
receipt has no stop_reason, so a max_tokens truncation reads as success. Three request digests are named (canonical rev-a:27, as sent rev-b,
as received delta-c request_sha256): pick one and define its bytes.
MEDIUM-7 No second line at the provider (rev-a "Key and connection"): recommend a dedicated provider workspace or project for rasahq with
its own spend and rate limits at or below the ceiling; refuse admin keys at paste; check the key and every catalogued id with the free
models-list call. Whether each provider's limit is a hard stop or only an alert must be checked, not assumed.
MEDIUM-8 A missing authority-cap row must refuse (fail closed), never mean unlimited. Say so and test it.

LOW: model_reported != model_requested has no rule (flag it; mark the estimate incomplete). Round reservation and estimate up (ceiling).
"Daily" needs a timezone, and a call charges to its reservation's day. Provider 4xx validation failures after reservation are unmapped,
and so is release on a definitive non-billable 429/5xx. receipt.budget doesn't name the provider of its day fields and has no field for
rev-b section 2's "Broker's own total only" note. Expiry state keys to the 15-minute fetch deadline, not the sweep.
INFO: exfiltration under rasahq's account is inherent to the capability; say it plainly, with its bounds (grant lifetime, budget, the 256 KiB
cap, no tools or URLs). The 256 KiB cap keeps calls below long-context price tiers: state that as an invariant. Consider a per-connection
max_output_tokens below the model ceiling.

## The notes' questions (opinions; the operator rules)
Q1 yes: a Broker-enforced, fail-closed lifetime cap plus daily caps, plus the provider-side limit as an independent second line.
Q2 the operator's money: a daily spend cap of about $10-15 and the 80% alert on settled + held, to the Architect.
Q3 pin dated model ids only, never -latest aliases; one or two models per provider.
Rev b's question: yes, the external spend entry is right: append-only, positive-only, operator-authored through the Architect with a
source; the same mechanism reconciles `unknown` holds. No seat or application authors entries.
zeocore#127 binding: the shape changed four times in a day (artifact_ref to artifact_id, the sha256 prefix, outcome to status, the reason
moved to receipt.reason) and delta-c has no base hash. Consolidate into one draft 2 with a hash before review continues; the double
stamps the draft id into every receipt; rasa-bench's candidate says "binds draft-2 <sha>, not contract". No council approval on zeocore
before 6.1 PROVED in any case.

Not verified: provider documentation (usage fields, price tiers, workspace limits, SDK retry defaults), zeo_core's installed
HostedOperationResponse/NormalizedErrorCode, the rasa-bench requirements record, zeocore#127.
