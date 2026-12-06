# Meeting-derived document changes

<!-- DOC-DATE: 2026-09-06 · LAST-REVIEWED: 2026-09-06 · (Rev 1) -->

Status: `RUNTIME_KERNEL_IMPLEMENTED · APP_SURFACE_AND_BROWSER_AUTH_PENDING`

This path carries one confirmed meeting action into an explicitly reviewed documentation
change. It creates a pull request; it never merges or publishes it.

## Runtime sequence

1. `meeting.action.decide` confirms the meeting action through the current Operator binding.
2. `meeting.document-change.propose` records an immutable proposal. The record contains opaque
   meeting/action identifiers and evidence digests, never transcript prose or participant names.
3. The runtime stores the exact baseline and proposed bytes as private immutable material.
   `meeting.document-change.get` reconstructs that material after an app or runtime restart; it
   never sends it to GitHub as meeting metadata.
4. The app presents observed evidence separately from the proposed bytes and consequence.
5. `meeting.document-change.authorize` rechecks target and proposed-content bytes. A moving base
   is recorded but does not invalidate unchanged reviewed bytes. A changed target or reconciled
   result requires a new preview.
6. Voice submission requires the consequence to be read back and explicitly confirmed. Text has
   the same authority boundary. Recognition alone cannot authorize submission.
7. `meeting.document-change.submit` persists effect intent, prepares one deterministic branch and
   commit, records the submission boundary, opens one pull request, and persists its receipt.
8. After an uncertain provider response, retries observe only. They never repeat the PR creation
   request automatically.

A requested revision supersedes the proposal and receives new proposal, preview, authorization,
effect, and idempotency identities. A retry retains all of those identities.

## Credential and provider boundary

Production submission reads non-secret GitHub App configuration from:

`<runtime-root>/profiles/github-document-change.json`

The profile is accepted only when it names exactly one repository and exactly `contents: write`
plus `pull_requests: write`. The private key remains in macOS Keychain; the short-lived
installation token remains in memory for one transaction.

The runtime-initiated browser/device authentication experience commissioned for the app has not
landed yet. Existing GitHub App/Keychain custody is usable by the runtime kernel, but it is not a
substitute for that first-run interaction. Do not report the first proof complete until browser
authentication and the native review surface are behaviorally demonstrated.

## Proof commands

```bash
go test ./internal/meetings ./internal/delivery ./internal/service
make verify-go
```

The provider test exercises one branch creation, one content commit, one pull-request creation,
and an idempotent replay. The lost-response test proves a provider-created PR is reconciled without
a second submission. These are instruments; the live GitHub PR and human review remain the verdict.
