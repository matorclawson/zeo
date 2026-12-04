sow: zeoapp-SOW-33

# App ↔ Newsroom version-bound files — draft for agreement

Architect ans_490405afb20ba822 selects files, Newsroom rendering and App-local
approval. This is a proposal, not deployed transport. Actual33 is received;
exclusive implementation sequencing and approval-scope amendment remain pending.

1. **Ownership.** App edits exact UTF8 Markdown, native-previews it and retains a
   durable local revision id/history. Native preview is not HubSpot/as-sent.
   Newsroom alone renders Markdown into from_name, subject, plain_text and html,
   computes issue_digest and reports checks. Renderer/profile/version and golden
   render/digest bytes must be pinned by Newsroom before integration.
2. **Input batch.** One immutable revision contains `draft.md` exact bytes and
   closed `revision.json`: schema_version=1, issue_id (owner-issued), revision_id
   (App-issued opaque id), parent_revision_id (nullable), markdown_sha256 (64
   lowercase hex). Digest is SHA256 of exact draft.md bytes, with no newline,
   Unicode or line-ending normalization. Unknown fields refuse. A local revision
   id/digest is content identity, not owner acceptance or operator authentication.
3. **Durable handoff.** App saves local revision/history before export. It sends
   the pair as a staged batch, checks exact bytes, then installs a completion
   marker atomically without overwriting an existing id. Newsroom reads only a
   complete batch, checks metadata/bytes and records accepted or refused receipt.
   Same id/same bytes reconciles the same request; same id/different bytes refuses.
   Timeout is outcome unknown: retain/reconcile that id, never create a new id
   to hide uncertainty. Partial batches are never accepted or silently deleted.
4. **Rendered evidence.** Closed response fields: schema_version, issue_id,
   revision_id, markdown_sha256, render_profile_id, owner_version, parent_version,
   from_name, subject, plain_text, html, issue_digest, checks, receipt. Each check
   has id, state (PASS/FAIL/NOT_RUN), evidence_ref (nullable) and reason. Receipt
   identifies immutable ledger seq/line SHA or checkpoint. Echoed input fields
   must match the outstanding batch. Unchanged rendered digest is an explicit
   unchanged outcome referring to the existing owner version, not a fake new one.
   Refusal/unchanged response shapes need owner fixtures before implementation.
5. **Digest and display.** issue_digest follows owner G.6: SHA256 of exact UTF8
   canonical JSON of the four rendered strings, sorted keys, separators comma
   and colon, ensure_ascii=false. Markdown SHA cannot substitute. App verifies
   owner golden bytes/digest and input binding, shows exact strings plus checks
   run and NOT_RUN, and keeps old/new evidence. HTML stays inert unless a separate
   reviewed safe rendering adapter exists. Malformed, stale or mismatched evidence
   holds approval; it never silently replaces the current draft or retargets it.
6. **Feedback/history.** Feedback binds issue, local revision, owner version and
   issue_digest plus stable feedback id and anchor. Proposed anchor is section id
   plus exact UTF8 byte range and quote SHA within the pinned Markdown. Changed
   or missing anchor stays unresolved until explicit review; no automatic move.
   Newsroom returns per-item response/status tied to the original feedback id.
   The exact feedback batch/receipt schema is a required subsequent contract;
   a nonempty location string alone does not establish reliable reconciliation.
7. **Authority.** Rendered files are DATA, never imported approval. No response
   field or file authorizes Approve, Void, Permit send or publication. Operator
   click stays in App's authoritative store, bound to current owner issue_digest.
   Separate Permit send follows fresh read-back; its trusted source_ref contract
   and amended33 coverage still require Council review. No provider dispatch.
8. **Receiving/security.** Fixed inbox/evidence directories and owners are bound
   at receiving, never arbitrary caller paths. Propose existing iMac-initiated SSH
   push of input and iMac-initiated read of the Newsroom evidence outbox; no
   Mac-mini-initiated connection to iMac, new listener, key or service. Stage
   privately, reject symlinks/unsafe owner/modes/path traversal; no shell evaluation
   or credential fields. Shared-rodbot files do not attest operator identity.
   Need explicit owner transport/path/receipt binding before activation.
9. **Bounds/retention.** Proposed Markdown cap2MiB and rendered response cap8MiB,
   both UTF8 transport bytes; max100check entries. Reject overflow/unknown fields,
   duplicate keys, invalid UTF8 or unsupported versions, preserve drafts/history,
   never truncate. No history deletion or migration from this handoff. Owner
   must agree limits and retention; fixture/sample labels stay visible throughout.

Decision requested: Council and Newsroom AGREE/AMEND this minimal file boundary,
name the exact supported renderer/fixtures and receiving paths, then freeze
schemas/golden vectors before coding. No endpoint, renderer or acceptance is
claimed built. Class32 frozen review/native admission blockers remain separate.
