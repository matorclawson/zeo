---
authority: 'requester-implements: zeo-rt provisions, the council reviews the source, the Architect sequences, the operator approves the preview'
branch: zeonewsroom/records-sow56-20261016
created: 2026-10-16T00:00:00Z
done_when: 'The council-approved app-token caller (PR #53) is merged and wired to a real transport that zeo-rt admitted, and has created the issue 2 HubSpot draft in rasahq with the waiver or proof digest in the draft record, the operator approved the preview, and nothing was sent; and the newsletter inspect/edit/feedback workflow durably binds every draft version and the operator''s final approval: the approved version equals the sent version, any later change invalidates the approval, and send permission remains separately explicit'
genre: sow
issue_first: true
last_head_sow_repo: ea525c53d24f099b502ab2f1d341b9a7dc913be1
last_head_work_repo: 23ee62fe414303178723b5dd2c23e0a184b376fd
last_host: matormini
ledger:
  - check: 'merge of PR #53, then close #44 as superseded'
    claim: app-token-draft-caller-source
    commit: 'rodriveracom/dt-newsroom PR #53 @ 23ee62fe414303178723b5dd2c23e0a184b376fd, council APPROVE source only (zc-dn53-23ee-v1), Architect signature and merge pending'
    gate: make verify exit 0 (1118 passed), 61 of 61 mutants killed by a failed assertion with no bytecode cache, mypy --strict on the script; logs under evidence ZEONEWSROOM-SOW-56 with SHA256SUMS
    state: DONE
  - check: zeo-rt names the seat-run route; zeoconnect registers the rasahq app
    claim: app-token-draft-caller-wired
    commit: not started
    gate: 'wiring PR conditions from the council: the durable record of the waiver or proof digest, the real transport and how the token is read, zeo-rt admission, the rasahq ids, the expected-binding fence when zeocore can express it'
    state: PROGRESS
lifecycle: DESIGN-MEMO
"n": 56
open_questions:
  - id: zeonewsroom#56#q104-c5-formats
    q: 'Closed: the root readback and final manifest are dropped with the root registration design.'
    status: RESOLVED
  - id: zeonewsroom#56#q105-approval-origin
    q: 'Closed in code: the caller pins the approval link to a configured bare https origin and /approvals/<id>; the origin value comes from zeoconnect at wiring.'
    status: RESOLVED
  - id: zeonewsroom#56#q106-managed-execution
    q: 'May a seat-run app-token caller invoke through zeo_core, which refuses managed execution? Architect: yes in principle; zeo-rt adapts the refusal.'
    status: OPEN
project: zeonewsroom
requested_by: the Architect, zmsg 2026-10-16 (route B), then 2026-10-18 (the app-token decision and the issue 2 checklist)
restaufwand: 3
rev: d
schema_rev: 17
sow: zeonewsroom
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
status: PROGRESS
supersedes: 'rev a (route B: a root-registered service-user caller); the operator''s 2026-10-18 app-token decision replaces that design'
updated: "2026-10-18"
work_repo: rodriveracom/dt-newsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
---

# ZEONEWSROOM-SOW-56: the HubSpot draft caller (rev c: real-run pre-build)

## Rev d: the newsletter edit and approval workflow (2026-10-18)
Architect-assigned amendment, issued by zeo-rt-SOW-735 (exact amendment sha256 88fa78d05b07c351469db59061bd13a6e0865946658c6135d347665329808668), from the operator's decisions-v3 item 4. This SOW additionally covers proposing and implementing the concrete workflow: inspect, edit or give structured feedback, approve the FINAL version, on the best existing surface (HubSpot, zeonewsroom or the zeoapp CMS), with every version, edit, feedback and approval durable and immutable by identity; a direct HubSpot edit is reconciled as that exact version with the checks rerun and the unchecked gaps stated; the approved version equals the version sent; any later change voids the approval; send permission stays separate and explicit. It grants no send or scheduling authority and no second repository. Proposal: `/Volumes/ZeoWork/zeo-evidence/zeonewsroom/stream-a/NEWSLETTER-APPROVAL-FLOW-PROPOSAL-v1-2026-10-18.md`; the Architect accepted its shape (ans_fea9a3f3). Order: (1) the hash-chained ledger and state machine against fakes, (2) the read-back reconcile against a fake until zeoconnect's operation exists, (3) the sender wiring. The `done_when` above now also carries the workflow clause. The older frontmatter comments were dropped by `zeo sow set`.

## Rev c: the real-run pre-build (2026-10-18)
The Architect ruled (zmsg ans_095c31d61683ffe6, 2026-10-18): pre-build the real-run wiring behind injected fakes with no live effects and no tokens; keep it as one local branch and open the PR only when records PR #883 is closed; approve measuring CPU time for the flaky gate timing test, with a mutation proving a slow path still fails. Branch `zeonewsroom/real-run-prebuild-20261018` at 6199d6d holds: (1) the gate timing test on `time.process_time()`; (2) `scripts/hubspot_issue_transport.py`, the real route: zeocore's paired-device session store (Keychain by default, injectable; the flow the Architect named in ans_220268cd, the same one zeofetch uses, for the rasahq application 'newsroom' with a draft-only grant), zeocore's transport with an injected client, a response hook that turns a 401 into `Unauthorized`, which the caller reports as the `unauthorized` outcome with no retry, an unpaired device being `unavailable` before any request, and `real_transport_factory` in the sender; (3) the waiver as an exception (Architect ruling ans_05f03348, after zeoconnect SOW-17 confirmed that ZEOconnect serves no waiver record): there is NO default waiver and the normal path is a dt-proofreader proof; a waiver is valid only when it names an operator decision record for that issue, pinned in code by org path, sha256 and the exact request sha256 and verified by hash (`scripts/hubspot_waiver_records.py`); the issue record carries 'not proofread by dt-proofreader' plus the record id; without a pinned record there is no draft; (4) the council's P3s from #56 (waiver approval id in outcome entries, a main-level waiver test with filled pins, three sender mutants). Mutations: transport 13/0 survived, caller 72/0, sender 97/0, waiver records 19/0; `make verify` exit 0. Evidence: `evidence/zeonewsroom/ZEONEWSROOM-SOW-56/prebuild/` with a SHA256SUMS (logs start with `head: <sha>` where the tool allows).
Contracts cited, not copied: zeoconnect `contract/broker-contract-v1.md` line 283 (Bearer scheme) and line 403 (invoke body), zeoconnect `contract/broker-contract-v1.md` lines 273-278 (the pairing flow), zeocore `zeo_core/integrations/hosted/transport.py` and `pairing.py` (invoke, refresh and save, redirect refusal, the secure store).
Named debt (Architect rulings ans_1c955077 and arch-fence-via-zeocreator-060, 2026-10-18): the expected-binding fence is not wired. It needs zeocore v0.15.0 or later, and `zeocreator==0.5.4` pins zeocore 0.11.0 (`uv lock` fails on 0.24.1). Interim guards: the pinned connector revision and the owner's preview. Trigger: the operator tags zeocreator 0.6.0 (requires zeocore==0.18.0); then pin `zeocreator==0.6.0` and wire the fence. Also not built: the real pin values (the decision record for the issue, its sha256, the records root) and the rasahq ids (after the operator's rasahq registration step); the pairing and owner approval at /device are the operator's steps. Nothing here touched a credential or the network.

## Rev b: what changed (2026-10-18)
The operator decided that the newsroom's identity is its ZEOconnect app token, not a dedicated OS user (Architect decision DECISION-newsroom-identity-is-zeoconnect-app-v1, sha256 2ca74344...). Rev a's route B (root registration, service uid/gid, K1 GID, release.json, hardened entry) is dropped, and the council's approval of the old caller (b0da25a8) does not carry over. The new caller is `scripts/hubspot_draft_app_caller.py` in PR #53: it takes `{"draft": EmailDraft}` validated by zeo_core's model, requires a proof digest or the ruling's waiver "not proofread by dt-proofreader" (in every outcome), pins the connector revision and the approval origin, and believes a confirmed result only when the submitted digest equals the local wire digest. Council rounds zc-dn53-5f99-v1, zc-dn53-5ef0-v1, zc-dn53-76c0-v1 (CHANGES) and zc-dn53-23ee-v1 (APPROVE, source only). Evidence under `projects/zeonewsroom/evidence/zeonewsroom/ZEONEWSROOM-SOW-56/` with a `SHA256SUMS` (rev b logs at head 23ee62fe; each starts with `head: <sha>`). The rev a logs at 0785f238 are kept as history.

## Rev a (history)

## What exists
- `scripts/hubspot_draft_caller.py` (sha256 01c957568612c2e6ae2f715f50bee13b3c01dd8d173b419837228782ce2a4549), tests (94) and a mutation script (73 mutants). Standard library only. It takes no authority from argv or the environment: a root-owned registration (fixed path, 0440, dedicated group) names the organisation, connection, a fixed occurrence, the private request file and its sha256, the allowed audience lists, the pinned interpreter and the approval origin. It runs one `invoke hubspot.newsletter.create_draft`, never sends or schedules, and prints typed bounded fields only.
- Reviews so far: zeo-rt R1 to R5 (v2), zeo-rt R6 to R9 and the council's P1-1 to P1-3 (verdict zc-zn-caller-b725-src-v1, CHANGES REQUIRED at b72545f9); v3 incorporates all of them.

## Corrections to my own earlier claims
- The first version projected receipt fields (draft_id, email_id) that the Broker does not emit; the Broker returns the confirmed draft in a top-level `result` (remote_id, delivery_state draft, publication_authorization not_authorized, bare-hex digests). v3 follows that map.

## Not done and not claimed
No live run, no install, no PR. The registration group constant is unset on purpose (the caller refuses to run until the packet sets it). The interpreter closure and the root readback are zeo-rt's packet; zeo-rt now specifies a fixed hardened client entry instead of python -m, which v4 will adopt.
