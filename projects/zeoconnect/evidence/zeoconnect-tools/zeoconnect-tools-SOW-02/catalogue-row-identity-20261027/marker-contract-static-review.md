# Catalogue marker contract: author static review

sow: zeoconnect-tools-SOW-02

This is author self-review/input for the UI dependency, not independent source approval. No unqualified/private UI macro was read, copied or cherry-picked.

- The catalogue comprehension checks organisation and provider before constructing a row. The existing Foreign fixture raises on every other attribute, so the passing projector suite now also guards foreign created_at access. Stale/refused/unavailable paths do not project account rows. The source supplies each exact datetime unchanged; shared UI formatting owns UTC/unknown presentation.
- `connection_marker(connection, card.connections)` supplies only the already filtered displayed provider-account group. No cross-organisation peer scan or new DB read. Full Details link and action/readiness guards are unchanged. Macro unavailable on main is a real final integration dependency, not a reason to install a local copy or fake the formatter in final acceptance tests.
- Identified a test weakness: a raw HTML count could be satisfied by attributes instead of visible short/full identity. Refined the authored page test to parse text nodes, assert each visible collision ID/date/status separately and preserve its exact full Details URL. This new source head is unqualified, with the delta preserved alongside the preflight evidence. No passing8169 result is transferred to it.
- UI retains shared formatter/helper/setup/browser-adapter and metadata completeness/wrong-org/created-on-repair controls. Tools retains finite catalogue projection/card/tests. On actual integrated dependency, rebase normally, run exact-final-head full ENG gate, then ordinary source PR and independent review.

The projector preflight ran on eng-uk-0006 and passed26 cases at8169. It is not the full gate or page acceptance. The same-repository overlap is recorded as a scheduling finding; no more job will overlap UI's active lane.
