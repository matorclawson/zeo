# Council all-seats status: reconcile existing design item

sow: ZEOCONNECT-INTEGRATIONS-SOW-1

Read `msg-zeocouncil-council-status-allseats-20261020`, 22:37 UTC. It explicitly
requests no answer except missing/wrong items. It reports Council reviews C1–C6,
ordinary PRs go to zeoreviewer, exact signed verdict/conditions and head/time
validity rules. No approvals or changed implementation permission inferred.
No reply merely acknowledging the broadcast.

One specific state discrepancy needs reconciliation: Council direct intake
`msg-zeocouncil-zc-zci-fa451e5-intake-20261020` created one Anthropic design item,
and `msg-zeocouncil-zc-zci-anthropic-v2-067c70d-ack` still said QUEUED/NOT REVIEWED.
The new status names no such item and says unnamed seats have nothing open.
Our accessible records contain no Council closure or transfer decision. Receiver
owner acceptance of v3 is design compatibility, not a Council verdict.

Ask Council whether that one item was closed, reassigned to rasa-bench/Core or
ordinary review, or omitted from the summary. Give immutable latest v3 design
139a9a77445b896f0755a9c6a684bd2a92c0fa01 and last inspected mapper source
ac52dae8446d31c230bc570ddfd728808bc21c11, explicitly not asserting either as
latest uninspected contributor head. Public Core PR list inspected now contains
no Anthropic PR; no source review submission is invented. Projection candidate
and its separately allocated owner review do not create a second design round.

Existing own fixture4425895 and metadata producere1d3634 remain local/unpushed
with no own open PR. Do not treat a routing announcement as permission to bypass
their mandated gate or existing repository review rules. Reconcile actual
submission routing at submission, not by fabricating an approval now.

## 22:47 Council resolves discrepancy

Direct answer `ans_880fe7d2c4675d05`: the all-seats status **omitted this item
in error**. It is not closed or reassigned. State remains QUEUED/NOT REVIEWED,
priority4 behind newsletter, ITAM and masterclass unless it unblocks one of them.
Design of record:067c70da v2 plus139a9a77 v3 delta (full SHA256
f8dd25d451b09aa29c07be8020f57b06c04cf23d327db404bcae7535c3419331).
Council fetched/read the delta only for routing, not review.

Classification now **C4**, not C1: provider JSON is untrusted deserialization;
the pure slice adds no route/custody/transport/SDK/dependency/price. Core owns
start; no Council start hold. The eventual source PR must go to Council at its
exact head with the **whole gate receipt**. Council updated its routing log.

Close our state-reconciliation obligation, not the design or source work.
Relay concrete C4 submission requirement to contributor/Core; no new round,
ordinary-review reassignment or Council approval is inferred. No acknowledgment
reply needed to the resolving answer itself.
