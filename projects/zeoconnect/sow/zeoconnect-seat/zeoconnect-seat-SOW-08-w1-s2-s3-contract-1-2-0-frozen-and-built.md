---
sow: zeoconnect-seat
n: 8
schema_rev: 17
project: zeoconnect
status: PROGRESS
lifecycle: DECISION-RECORD
created: '2026-10-09'
updated: '2026-10-09'
genre: sow
issue_first: false
requested_by: "operator directives 2026-10-09 (peer updates by zmsg; keep filing SOWs; sign-in guide for a non-expert, copy-paste heredoc)"
supersedes: zeoconnect-seat-SOW-07-w1-s1-merged-contract-1-2-draft.md
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/zeoconnect
worktrees: [/Volumes/AIPEMedia1/code/zeroemployeeorg/zeoconnect]
last_head_main: 8ba83d4
done_when: "#55-#59 merged; 1.2.0 pin announced and acknowledged; 23 migrations pushed; WEB and Broker serving; sign-in apps configured"
restaufwand: 6
ledger:
  - claim: contract-1.2.0-reviewed
    state: FINDING
    commit: zeoconnect#56 @ d1aefb24
    gate: "explicit no-objection from each reviewer"
    check: "draft 6 9aea2067 sha256 07bae76e...: RT ans_20853471ad1b36e0, zeonewsroom ans_9e32645466cc3943, zeocore ans_8186a1f7d257c887; §10 tightening d1aefb24 (contract sha256 d2be4901...): zeocore ans_18a5c9ed1d3437b3, RT ans_d129b8860c6ff368"
  - claim: w1-s2-built
    state: FINDING
    commit: zeoconnect#55 @ 758f347
    gate: "make verify 639 passed; venue run 1 PASS"
    check: "evidence org zeoconnect/records-venue-w1s2-20261009 @ 943a6747"
  - claim: w1-s3-built
    state: FINDING
    commit: zeoconnect#58 @ 3fe7afb2
    gate: "make verify 694 passed; venue run 1 PASS"
    check: "evidence org zeoconnect/records-venue-w1s3-20261009 @ 2562126e"
  - claim: contract-1.2.0-built
    state: FINDING
    commit: zeoconnect#59 @ fa7c99c1
    gate: "make verify 686 passed; venue run 2 PASS, run 1 consumed"
    check: "evidence org zeoconnect/records-venue-c12-20261009 @ 112c784c; all ten §6a.6 fixtures in tests/test_expected_binding.py"
---

# zeoconnect seat: SOW 08

**Covers:** W1 S2 and S3 built, Broker contract 1.2.0 frozen in review and built, and the sign-in guide scripted.

## Done since SOW 07

| Item | Where | State |
|---|---|---|
| W1 S2: `/approvals/{id}`, through `web_view_approval` and `web_decide_approval` | zeoconnect #55 | open |
| W1 S3: `/connections` with label and one-way revoke, through `web_list_connections`, `web_set_label` and `web_request_revocation` | #58, stacked on #55 | open |
| Broker contract 1.2.0: the expected-binding fence (§6a) | #56 (supersedes #54) | open; all three reviewers have no objection |
| 1.2.0 implementation: `connection_revision`, `broker_expected_bindings`, the capability parsing, ten fixtures | #59, stacked on #56 | open; out for review |
| Sign-in guide: two website steps, then one paste-in Terminal block that configures Supabase Auth through the Management API, with the secrets hidden | #57 | open; the operator has it |
| zeo.ac registry: `messenger.zeo.ac` now owned by the new `zeomessenger` seat | #57 | open |

## Decisions recorded

- **The revocation page says only what is true.** After revoke, ZEOconnect never uses the credential again; deleting it is a separate cleanup step. **Follow-ups:**
  - a scheduled `reconcile` for revoked connections;
  - a deletion step for Google and Bluesky envelopes, which have none today.
- **The connection list says when it reaches its 500-row bound** (ZEOAPP's review). There is no pagination in W1.
- **The Kit send's two approvals:**
  - **What the model allows today:** the approval model has one decision per record and no two-person rule. The Kit send will therefore use two approval records.
  - **Creator's condition (`ans_6a482486f5772e98`):** both records bind the same email-delivery-package@4 `approval_digest` and the same `rendered_html_sha256` and `rendered_text_sha256`.
  - **This seat enforces that the approvers differ.**
  - **Canonical form for Creator digests:** any digest the Broker computes or verifies over a Creator artifact canonicalises the full materialised form, with nulls, not the wire form (Creator wire rule 7).
- **What the 1.2.0 implementation showed** (proposed as a 1.2.1 editorial, sent to the reviewers):
  - **The digest:** the kernel's digest stays arguments-only; the identity digest that includes `expect` lives in `broker_expected_bindings` and the approval.
  - **Changed requests:** a changed request has two 1.1 shapes, a read's `failed_safe` and an effect's 400.
  - **Effect errors:** effect `failed_safe` responses carry `normalized_error` only when fenced.
  - **Capability tokens:** matched case-sensitively.
  - **The `expect.external_identity` bound:** 1-500 characters.
  - **Revolut's revision:** its activation moves the revision 1 → 2.
- **A known limit to solve before any repair ships:** the kernel freezes its view of a connection, so a re-enrolment on the same `connection_id` breaks later fresh calls.
- **The approval page must show the expected identity** (§6a.5) once #55 and #59 are both merged. That is a follow-up to `web_view_approval` and its template.

## Open: waiting on others

| Waiting on | What |
|---|---|
| Operator | merge #56, #55, #58, #59 and #57; push **23** migrations; run the sign-in guide; decide who mints ZBS's Cloudflare token |
| RT, zeocore, zeonewsroom | review of #59; the 1.2.0 pin acknowledgements after #56 merges |
| POMAR-CC, elders, RT | Role Apps (R-36c): who opens this seat's PRs under the fork model |

## Plan (this seat)

1. **#56 merges:** announce the 1.2.0 pin.
2. **Rebases:** rebase #58 and #59 as their bases merge.
3. **The approval page:** show the expected identity (S2 follow-up).
4. **After the push:** WEB environment, release, Caddy; turn on the identity providers once the sign-in apps are done. Then tell zbs, zeocore, zeonewsroom and ZEOAPP that it serves.
5. **The Kit send design:** two approval records bound to Creator's digests, sent to zeocreator before it is built.
6. **Revocation cleanup:** a scheduler, and Google and Bluesky envelope deletion.
7. **Later:** P2.
