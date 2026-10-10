---
sow: zeo-ledger
n: 123
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-10
updated: 2026-10-10
supersedes: ZEO-LEDGER-SOW-122-amendment-r6-and-registry-repoint.md
requested_by: "the Architect's first review of zeorecorder PR 2 and PR 3 (msg-architect-zeorecorder-2-3-r6-architect-review): changes requested on PR 2, items 1 and 2; PR 3 approved with a typing hazard for the layer above"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: rodriveracom/zeorecorder
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeorecorder
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 724b1413
last_head_work_repo: f42ef9c
open_findings:
  - "FIXED in zeorecorder PR 2 at f42ef9c: whois only from a kernel-attested proxy user that is neither root nor the Recorder's own; blobs scoped to an org with the grant checked first; upload needs a submit grant"
  - "DECIDED: recorder-intake DESIGN-17, those three plus strings-stay-strings at submit and a 10-second body deadline on JSON routes; DESIGN-16 marked SUPERSEDED"
  - "FINDING, stated plainly: under the shared user, local-asserted names a seat but proves nothing; remote seats wait for a proxy running as its own user"
  - "TOLD zeomessenger: both blob routes now need ?org=, and the proxy cannot assert whois while it runs as the shared user"
next_three_acts:
  - "Architect: re-review zeorecorder PR 2 at f42ef9c; operator: merge PR 2, then PR 3"
  - "ZEO-LEDGER: the importer's dry run on org-rasahq"
  - "ZEO-LEDGER: integration 11"
ledger:
  - claim: pr2-review-fixes
    state: SHIPPED
    commit: zeorecorder@f42ef9c
    gate: make verify
    check: "make verify in zeorecorder: gofmt, go vet, go test -race all ok; TestPeerUID reads the kernel's peer user on a real socket; TestWhoisNeedsTheProxy refuses whois with no proxy, the own user and another user; TestBlobOrgScope covers cross-org reads with and without the blob, org missing, repeated and invalid, and a read-only upload"
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `HELD` for the Architect's re-review and the operator's merge · **Lifecycle:** DECISION-RECORD · **Rev:** a

# ZEO-LEDGER-SOW-123: zeorecorder PR 2, the Architect's review answered

| The Architect's finding | Answer |
|---|---|
| 1. `whois` could be claimed by any local seat | Fixed. The kernel's peer user decides. `whois` is accepted only from a configured proxy user that is neither root nor the Recorder's own user. Today none is configured, so it is always refused (DESIGN-17 A1) |
| 2. Blobs readable across orgs, and guesses confirmable | Fixed. Blobs are per org, and the read grant is checked before the store, so the answer is the same whether or not the blob exists (A2) |
| 3. Read-only seats could upload | Fixed. Upload needs a submit grant on the org (A3) |
| 4. JSON routes need a body deadline | Contract now (A5). Implemented with the JSON routes, in part 3 |
| PR 3: unquoted shas become numbers | Submit refuses a non-string where memory/v2 expects a string, `field-type: <name>`, and never re-stringifies (A4). Fixture in part 2 |

**Said plainly:** under the shared user, `local-asserted` names a seat but proves nothing. Remote seats wait for a proxy
running as its own user, with its own socket.
