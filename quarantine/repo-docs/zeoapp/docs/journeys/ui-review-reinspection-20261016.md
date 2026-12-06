# Source reinspection after the current UI review

Inspected implementation commit: `833f217835b92315ae531587b578c5770a28e075`. This is source inspection, with no build identity or human observation transferred. The source-bound definition preserves both goals and all edges. Every assessment stays `not_run`; source steps retain `observed: null` and build fields stay null. No validator/test is weakened.

The prior definition inspected `1108e895481fb8f9367be9e0c5d5ca333068411b`. Four of its sixteen existing bindings changed: OperatorShell, OperatorRichEditor, OperatorThreads and OperatorRecords. The other twelve still byte-match. The shared DesignRoles and ThreadsStore are now bound too, because they supply the new editing affordance and scope-membership predicate.

- Shell: isolated capture-only journal/stores and driver coverage do not affect shipping composition. Shipping changes are the footer separator and explicit toolbar accessibility labels; source navigation, retained request drafts and Back origins are preserved.
- RichEditor: notes lose the nested border and receive hover/focus tint. The native NSTextView reports actual responder changes through its coordinator; writing model, selection, persistence, undo, dictation and ownership are not replaced. A native focus/selection regression is prepared but has not run on this implementation.
- Threads: a reader must match the effective company/project/stream scope. Automatic restoration selects only a visible saved thread; an explicit request outside a retained company scope cannot display under that breadcrumb. Global explicit navigation may leave a local filter. The focused scope-change regression is prepared but not run.
- Records: an empty scoped list gains a named empty state. Record bytes, source verification, selection identity and reading-context return are unchanged.

The request/send/answer/decision paths remain source-defined under their existing supported interfaces; their live implementation gaps and unavailable authority boundaries remain. A local layout preview is not as-sent email; an offline captured message is not delivered mail.

Full `make verify` on the earlier capture-only cbb9debc source terminated exit2 after630.083s, with all checked source bytes unchanged and normal host release. Its journey-report tests correctly refused the changed Shell binding before validating the expected negative cases. That failed result is retained in `/Volumes/ZeoWork/zeoapp/reviews/ui-review-sow295-native-gate-20261016`, not relabelled PASS.

The current source still requires a new exact native gate and actual affected-state recaptures through the tested resource-capacity interface. The earlier 36-image packet stays immutable at `/Volumes/ZeoWork/zeoapp/reviews/ui-review-sow295-20261016`; it represents the pre-fix App and the Council's findings, not these corrections.
