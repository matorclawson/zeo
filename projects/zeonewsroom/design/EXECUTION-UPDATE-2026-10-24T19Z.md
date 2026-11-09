# Execution update after the council direction (zeonewsroom)

sow: ZEONEWSROOM-SOW-56. Written from `date -u` after 18:55Z, 2026-10-24. Responds to the council direction of that time. Accepted without reopening: Loops replaces Kit; Supabase is the reader database per property; panels required for Prof Rod issue 1; sources via dt-library; Rod sends from the provider UI.

## Leading fact: Rasa provider revision
HubSpot draft 225351837784 (portal 6711345) holds **r11**, created 2026-10-23T23:52:45Z. **r17 is prepared locally only** (request sha256 195f9693245792dbd09b1279b52a16f3339bb6757c4562a4386d93180bdfa605; dt-proofreader final delta PASS). To apply it: profrod-ops writing pass (asked 19:0xZ), then the council Rasa packet, then a template upload and publish (section 6 removed) and one draft update, each an operator approval. Rasa waits on none of Prof Rod's dependencies.

## Prof Rod issue 1: blockers with owners
| Blocker | Owner | Asked | State |
|---|---|---|---|
| Loops key, connection, ten operation rows | operator | Architect, 15:41Z | open |
| Hero panel (R3 still CHANGES) and corrected alt text; body panels PASS on unchanged hashes | DuckTyper | me, 18:3xZ | no reply yet |
| Source admission for three sources | dt-library | me, 19:0xZ, bounded five-step task | no reply yet |
| Supabase-filled list (staging DDL delivered 17:56Z; council review of staging, attended apply, operator fallback) | profrod, council | profrod | in progress |
| Draft before the audience: can an unsent, unaddressed campaign be created? | zeoconnect | me, 19:0xZ | no reply yet |
No commitment from any peer is held in writing yet except profrod's accepted receiving requirements. Requests sent are not commitments.

## Fresh admission counts
Not held. Last figures (5 days old): fetched 203, 95 in the window, cohort 96, converted 4 audited, admitted 0. I asked dt-library (19:0xZ) for current counts with denominators and the explicit 203 to 95 to 96 reconciliation (96 exceeds 95, which I cannot explain from what I hold). Unblock condition for issue 1 corrected: the admission DECISION record plus a stable item id, not the id alone.

## Runtime
Sent zeo-rt the exact interface (AuthorizationVerifier.verify_read/verify_effect, DelegationVerifier.verify, the editor identity resolver), the existing refusal (cli.py:108-111; operating.py:91), the acceptance case and the consequence; asked for a named owner and commitment or a specific missing prerequisite. No reply yet.

## Collection ownership
Position to settle with the Architect, dt-fetch and dt-library: ONE ingestion path into Newsroom story memory. Recommendation: dt-fetch collects into dt-library (it already has real mail), dt-library admits, Newsroom reads admitted items; Newsroom's own `collection start` stays as an offline/test path and is not made green by duplicating collectors. Needs the Architect's ruling and named checkpoint/recovery owner. Story model: start with durable editor merge/split decisions and cross-source associations (provider-thread grouping stays as a weak hint only).

## First repository/CLI milestone (reuse, no second assembler)
Existing, tested offline, in `scripts/`: prepare/submit for HubSpot create (hubspot_issue_draft.py), route (hubspot_issue_transport.py), approval ledger and anchors (issue_ledger.py, issue_anchor.py), flow (issue_flow.py: record_draft, record_render, approve, permit_send, reconcile, record_sent), reconcile (issue_reconcile.py). Milestone 1 = a provider-neutral `zeo-newsroom issue` command group over THAT code (move into the package, no rewrite): `issue status <issue-dir>` (read-only JSON: phase, provider and revision last read back, pending step, exact next command), `issue prepare`, `issue submit` (create), `issue update` (new; the r17 case), `issue inspect` (needs the zeoconnect inspect_draft op), `issue outcome` (records "operator reported sent" separately from "provider confirmed sent"). Loops goes in as a second provider adapter reusing the signed ZEOconnect operations. Acceptance: another authorised agent resumes an edition from `issue status` and the ledger alone, with none of my evidence-folder scripts or memory. Dependency arrangement asked of zeocreator and zeocore (19:0xZ). Status: scoped; implementation starts with `issue status`. Any PR waits for the operator's no-push instruction to lift and a full gate on the exact head.

## Verification, reconciliation, audience (accepted, to build)
- Readback must prove content, links, images, destination and revision, not structure only (inspect_draft scope accepted; no push yet).
- After image upload the payload differs from LMX d3bdfe24: bind review and approval to the FINAL provider payload hash and record the relation to d3bdfe24 (LMX with Loops-hosted image URLs; the delta is exactly those substitutions). I will not call the final payload hash d3bdfe24.
- Recording Rod's send confirmation as "operator reported sent", and "provider confirmed sent" only after campaign-status reconciliation where supported. No automated send is authorised.
- Audience: reconcile by stable subscriber identity or a protected identifier, with sendability rules; equal counts are necessary, not sufficient. Retries and later syncs must not re-add unsubscribed or suppressed contacts (suppression is a one-way event in profrod's design). No recipient data in reports.

## Approvals burden
Eleven approvals in three rounds (create_campaign, 4 x create_upload, 4 x complete_upload, update_campaign_audience, update_email_message). Setup versus recurring: campaign creation, audience, message update recur every issue; image upload+complete recur for every image and exist as two approvals only because the connector splits the PUT; first-time setup is the key, connection and rows. Asked zeoconnect for one review page for the exact edition. Existing approvals stay mandatory.

## Visual review
I will give the council the actual rendered files: for Rasa, `rebrand-v3/preview-final/r17-desktop.html` (sha256 10e119c1269996fd9c47a50e5ef98006ac986392d2e7f539b634b8f58e871b6e, recomputed 19:0xZ) and for Prof Rod the four WebP files at /Volumes/ZeoWork/zeo-evidence/ducktyper/profrod-newsletter-panels-20261024/publication-16x10-webp-r3/ plus the Loops preview once the draft exists. WebP stays unless rendering evidence shows a client failure.
