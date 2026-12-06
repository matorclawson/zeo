# Economic model: dimensions

sow: zeocontrolling-SOW-01. The original design below was extended by the operator-requested implementation of 31 October 2026. Token meters, cost dimensions, deterministic allocation and flexible plan variance are now implemented in `internal/controlling`; see [controlling.md](controlling.md). Live provider/Runtime connections and operational enforcement are not installed. Unknown stays unknown, never zero.

A cost record carries four independent dimensions, so a billed shared cost can later be allocated and review is not confused with inference:

| Dimension | Values | Notes |
|---|---|---|
| Resource usage | tokens, execution duration, storage | What was consumed |
| Valuation basis | billed amount, estimated valuation | A provider statement vs an API-equivalent figure |
| Attribution | direct, allocated, unallocated | A billed shared cost can become allocated later; not exclusive classes |
| Activity | implementation, review, coordination, retry, rework | Review is an activity, inference is a resource |

Rules:
- Cost centres (Kostenstellen) are durable responsibility areas; seats map to them. A replacement session or renamed seat does not create a new economic unit.
- Cost objects (Kostentraeger) are planned, unfinished, failed or abandoned deliverables as well as accepted ones. A cost object does not need acceptance before costs attach to it. All attributable costs stay visible while work proceeds; work that never delivers is exactly the waste to see. Rejected, abandoned and retried attempts keep their cost under the same object, tagged by activity. "Cost per accepted outcome" is a later measure that uses acceptance as its denominator; it never decides what is recorded.
- Every cost event has a unique source ID; an event counted under one object is not counted again.
- Baselines are preserved. An approved original plan is kept when a source holds one; otherwise "original baseline unknown". The first value this tool observed is stored separately and supports drift since observation only.
- Operator intervention: count distinct evidenced interventions and their reasons. Never infer minutes worked from gaps between messages. Duration is unknown unless explicitly recorded or measured by an appropriate mechanism.
- Start with one traceable cost example from a usable source, with its coverage limits. Allocation now uses an explicit source reference and integer shares; see controlling.md. Tokens, commits, messages and seat utilization are not value.
