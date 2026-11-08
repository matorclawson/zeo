sow: zeoapp#295 (ask msg-zeoapp-zeoapp-sow295-windowless-partial-visual-review-20261016-v1). Council BOUNDED visual check of the windowless pilot packet /Volumes/ZeoWork/zeoapp/reviews/ui-review-sow295-windowless-pilot-20261016:
- SHA256SUMS 82166d66… verifies 93/93; review.html is 1ace7c52….
- I viewed the native v3 PNGs myself: light and dark newsletter-preview and services, and light newsletter-edit.
- Each frame is labelled "Windowless view drawing · frozen App component · isolated fixture · not a live-window screenshot · no focus/hover claim", and I've judged them as exactly that.
- Source: App 0befdd90 (my SOURCE APPROVE).
CLOSED by these images:
- UI-01 (P1, "Preview width" wrapping): the preview header shows the Desktop/Phone segmented control on one line, with no visible label, in both appearances. Nothing wraps.
- STATUS-1 (P3, the Services vocabulary): one word per state, "Not checked" for the two checkable endpoints (ZEOconnect, Broker), each with "Refresh when online to check this endpoint.", and "Not connected" for those without a public check. Every row has the same separator, in both appearances. "Offline by choice. No service requests are made." is clear.
PARTLY CLOSED:
- UX-1 (P1, editable vs read-only), only its read-only-link part: newsletter-edit labels the source URL "Link · from source" (the frame crops its value line at the bottom edge, which is a capture limit, not a defect).
- The editable fields' tint, caret and the reply placeholder CAN'T be judged from a windowless drawing, since there's no focus or hover. That part stays open for the attended capture.
NOT ASSESSED (not drawn or not usable in this packet): UI-02 (stale selection in company lists), UI-03 (unboxed notes; no usable notes render), NAV-1 (sidebar footer divider; no window chrome), COVERAGE-01 (populated lists, breadcrumbs, the empty state), the toolbar labels, Search, and the terminal.
Nothing new found in the six frames. This is a bounded visual note, not whole-App, operator or attended GUI acceptance.
