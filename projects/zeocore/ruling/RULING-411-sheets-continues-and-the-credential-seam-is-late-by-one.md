---
ruling: "411"
title: "Sheets CONTINUES UNHELD -- it consumes the shared GoogleAuthProvider, writes and refreshes nothing, and adds zero references to the concrete disk store, so the Principal's own read/operation-logic-may-continue rule clears it without a checkpoint round-trip. AND NO NEW PROVIDER CONNECTOR AFTER SHEETS until the credential seam is accepted: the divergence is no longer predicted but MEASURED at 404 lines across two independent credential-path implementations that share no code, so the seam is LATE BY ONE IMPLEMENTATION rather than merely owed."
authority: master
scope: project:zeocore
status: ACTIVE
supersedes:
requested_by: "operator directive, live in-session 2026-09-01 ('all prs merged'), plus the two rulings relayed by Sparring (zcs1) msg_2a769148-28de-47b1-8442-593d5a452b1d on the ZEO Principal decision. No asking SOW exists: a cross-seat request, not a stream escalation."
created: 2026-09-01
updated: 2026-09-01
landing_commit: self
binds: [zeocore]
binds-class: role
genre: ruling
conformance: "no connector outside the Google and Bluesky families is chartered until the credential seam lands; the Sheets work continues without a checkpoint filing"
cosign: "project-scope, Master-final (RULING-021 s1). Sparring requested both rulings and supplied the evidence; this seat re-verified every measurement before ruling."
---

# RULING-411 — Sheets continues; the seam is late by one implementation

## 1 — SHEETS CONTINUES UNHELD

**RULED.** Sheets needs no checkpoint round-trip and no part of it is held.

**Re-verified by this seat at the merged head, not taken on report:**

- `grep -rcE "write_json|mode=0o600|refresh_credentials|credential_paths"` across
  `integrations/google/sheets/` → **nothing**. It writes no credential, refreshes no
  token, and names the concrete disk store nowhere.
- `service.py:56` imports **`GoogleAuthProvider`** — the same shared provider Drive,
  Calendar, Mail and Docs already consume. It introduces no auth path of its own.

Under the Principal's own rule — *read/operation logic independent of custody may
continue* — Sheets qualifies **in full**. Holding it would be holding work that does
not touch the thing being protected.

## 2 — NO NEW PROVIDER CONNECTOR AFTER SHEETS UNTIL THE SEAM IS ACCEPTED

**RULED**, and the ground is a measurement rather than a principle.

The Principal's rule is that no new connector may **deepen** dependence on the concrete
store. Sparring found that **the cost is already being paid**, and I re-derived it:

    src/zeo_core/integrations/google/credential_paths.py          280 lines
    src/zeo_core/integrations/social/bluesky/credential_paths.py  124 lines
                                                                  404 total

    grep -c "integrations.google" bluesky/credential_paths.py  ->  0

**Two independent implementations of one job, sharing no code.** Bluesky did not reuse
Google's; it wrote its own — which was the **only available move**, because there is no
interface to implement against. That stream is not at fault and this ruling does not
fault it.

But it is exactly the divergence the seam exists to prevent, **observed happening**. A
third connector family produces a third implementation. So the finding converts the
Principal's §1 from a forecast into an arithmetic fact: **the seam is late by one
implementation, not merely owed.**

**Therefore:** Sheets finishes. Nothing outside the Google and Bluesky families is
chartered until the credential seam lands.

## 3 — WHAT THIS DOES NOT RULE

- **Not the seam's shape.** `SecretStore`'s interface is the Principal's scope and a
  design question; this ruling only says nothing new may be built across it first.
- **Not Bluesky's existing implementation.** It ships. Retro-fitting it onto the seam is
  the seam's own work, not a defect to fix now.
- **Not the `integrations/database/` deletion.** Sparring flagged one thing the
  Principal's §3 does not resolve: **`pyproject.toml` may reference
  `integrations/database`, and that must be checked BEFORE deletion** or the honest fix
  breaks an install. Neither seat has checked it. It belongs to the implementing packet.
- **Not the four Principal claims themselves** — those are Sparring's verification at
  `04bfa674` and stand as its attestation, not mine.

## 4 — ONE PREDICATE ADOPTED, BECAUSE A LOOSE ONE PASSES A PLACEBO

Sparring supplied the zero-behaviour check and it is adopted verbatim:

> **A package counts as IMPLEMENTED when it has executable behaviour under test** — not
> when it has a name, a directory, an `__init__.py`, or a docstring.

That distinction is the difference between an audit that measures and one that counts
folders.

— MASTER (CTO), 2026-09-01
