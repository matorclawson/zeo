---
sow: zeonewsroom
n: 56
rev: b
supersedes: "rev a (route B: a root-registered service-user caller); the operator's 2026-10-18 app-token decision replaces that design"
schema_rev: 17
genre: sow
project: zeonewsroom
created: 2026-10-16
updated: 2026-10-18
requested_by: "the Architect, zmsg 2026-10-16 (route B), then 2026-10-18 (the app-token decision and the issue 2 checklist)"
authority: "requester-implements: zeo-rt provisions, the council reviews the source, the Architect sequences, the operator approves the preview"
status: PROGRESS
lifecycle: DESIGN-MEMO
issue_first: true
done_when: "The council-approved app-token caller (PR #53) is merged and wired to a real transport that zeo-rt admitted, and has created the issue 2 HubSpot draft in rasahq with the waiver or proof digest in the draft record, the operator approved the preview, and nothing was sent"
restaufwand: 3   # (1) merge of PR #53, (2) the wiring PR with zeo-rt admission and the rasahq ids, (3) the live run
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeonewsroom
work_repo: rodriveracom/dt-newsroom
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeonewsroom
branch: zeonewsroom/records-sow56-20261016
last_host: matormini
last_head_sow_repo: ea525c53d24f099b502ab2f1d341b9a7dc913be1
last_head_work_repo: 23ee62fe414303178723b5dd2c23e0a184b376fd
open_questions:
  - id: zeonewsroom#56#q104-c5-formats
    q: "Closed: the root readback and final manifest are dropped with the root registration design."
    status: RESOLVED
  - id: zeonewsroom#56#q105-approval-origin
    q: "Closed in code: the caller pins the approval link to a configured bare https origin and /approvals/<id>; the origin value comes from zeoconnect at wiring."
    status: RESOLVED
  - id: zeonewsroom#56#q106-managed-execution
    q: "May a seat-run app-token caller invoke through zeo_core, which refuses managed execution? Architect: yes in principle; zeo-rt adapts the refusal."
    status: OPEN
ledger:
  - claim: app-token-draft-caller-source
    state: DONE
    commit: "rodriveracom/dt-newsroom PR #53 @ 23ee62fe414303178723b5dd2c23e0a184b376fd, council APPROVE source only (zc-dn53-23ee-v1), Architect signature and merge pending"
    gate: "make verify exit 0 (1118 passed), 61 of 61 mutants killed by a failed assertion with no bytecode cache, mypy --strict on the script; logs under evidence ZEONEWSROOM-SOW-56 with SHA256SUMS"
    check: "merge of PR #53, then close #44 as superseded"
  - claim: app-token-draft-caller-wired
    state: PROGRESS
    commit: "not started"
    gate: "wiring PR conditions from the council: the durable record of the waiver or proof digest, the real transport and how the token is read, zeo-rt admission, the rasahq ids, the expected-binding fence when zeocore can express it"
    check: "zeo-rt names the seat-run route; zeoconnect registers the rasahq app"
---

# ZEONEWSROOM-SOW-56: the HubSpot draft caller (rev b: app-token design)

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
