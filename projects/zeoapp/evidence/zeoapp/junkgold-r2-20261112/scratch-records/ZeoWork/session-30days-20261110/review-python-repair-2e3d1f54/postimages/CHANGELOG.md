# ZeoApp changelog

## 0.5.1 — prepared, not released

This is the proposed first release from `rodriveracom/zeoapp`. The app metadata
advances from 0.5.0/build 16 to 0.5.1/build 17. No tag or installable asset has
been published for this version.

- Bring personal notes, to-dos, organizational records and task conversations
  into the native workspace, with company → project → stream navigation.
- Read large organizational collections through a local SQLite projection;
  preserve reading position and distinguish saved, stale and unavailable data.
- Discover the read-only CLI and verification prerequisites through structured
  help, capabilities and doctor results.
- Show service status with explicit owner, freshness and availability limits.
- Read and answer the Architect through the connected mailbox. Preserve exact
  uncertain requests for reconciliation, maintain thread context and offer
  explicit recovery of a damaged local retry journal.
- Keep the existing local interactive terminal and inference helper boundaries.
  Remote actor attachment still needs its admitted owner transport and authority;
  the editorial CMS remains a joint design awaiting approval and owner interfaces.

This preparation starts from gold main `fa681a74720a159c7b9efcbf55d83eb8d27f341a`
(through PR89). It excludes the then-open CLI test PR90 and the separate mailbox
LOW follow-up. Release notes must be reconciled against the actual integrated
release source before publication. See [release prerequisites](docs/releases/0.5.1.md).

Historical playground changes remain in
[its original changelog](app/ZEOPlayground/CHANGELOG.md). The latest historical
app prerelease is `zeo-app-v0.4.0-operator-review.12`, published in the former
`zero-employee` repository on September 10, 2026; it is not a ZeoApp release.

- App34 (29 October, source only): add durable host-bound v2 chart receiver and
  per-host merged projection; tailnet operator-device-only v0 viewer under the
  03:55 ruling. Require ingress device binding, bounded sequence advances,
  original replay receipts and 1200-second v2 freshness. New negative controls
  are authored but await admitted execution; no live service is claimed.
- Apply council viewer V1: authenticate the accepted peer before HTTP parsing
  and enforce a ten-second total request deadline, preventing header drips from
  retaining all listener slots. Four additional controls await execution.

Web identity sessions: preserve at least 30 days from use with hourly durable renewal, matching persistent cookies, and expired legacy-session denial.
