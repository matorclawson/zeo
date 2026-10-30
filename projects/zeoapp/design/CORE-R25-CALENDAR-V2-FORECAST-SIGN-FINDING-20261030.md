# App review: r25 explicit calendar v2 draft

sow: zeoapp-SOW-34 rev13 / Core54 / Agenda01rev9 / Controlling01

Independently matched all 378 manifest entries at /Volumes/ZeoWorkCS/zeocore/cards-54/r25. Manifest SHA256 e7a4787111a3e15e870c9d5ea1e8f124e62e432a9f266c7d13c0da2d9e064fe9. AST parsed calendar_view_v2.draft.py. No candidate import, model validator, fixture script or native test was executed.

The new draft explicitly separates the v2 report from v1, retains item_ref and unresolved canonical identity, original/forecast fields, typed revision history, dropped/not_counted and signed date performance. The r23 civil range and whole-view coverage repairs remain present. Four revision kinds now include correction. These are inspected draft changes, not an executable integration or validator PASS.

## APP-CALENDAR-V2-FORECAST-SIGN-05 — source predicate mismatch

In CommitmentItemV2._facts, when past_forecast is absent and both past_original_deadline and owner_reports_late are false, a late verdict is refused only when seconds_vs_forecast is None. Any numeric value passes that guard, including a negative value meaning time remains before the forecast.

Concrete source-based counterexample: the copied a039ed8e source item editor-seats-live is open, original due 19:00Z, forecast 05:00Z, both reported causes false, seconds_vs_forecast -4135.188273, and lateness not_late. Change only lateness.state to late. By inspection every lateness predicate still passes: the value is present, although its sign disproves the only proposed remaining cause. No mutation of the publisher's original file was made.

The converse also needs a refusal case: an open item with a strictly positive forecast difference, no other cause, absent past_forecast and verdict not_late passes the current checks. It contradicts the forecast clause. Pin the source owner's treatment of zero and non-open states; do not infer them from this review. Add positive/negative disagreement cases and preserve unknown when the source cannot establish a verdict. This finding concerns the draft guard, not a deployed failure.

Next acceptance: Core supplies a versioned repair with explicit source-compatible sign handling and disagreement fixtures; App inspects that exact revision. App still owes the forecast-else-original-else-undated placement rule and explicit adapter assembly in the single Friday 12:00Z Council design packet. No new implementation authority or job is implied.
