# ZEOconnect delegation activation sitting v1 (ZeoApp sign-in): ADEQUATE WITH CONDITIONS (no live activation of a person's authority before C-2)

- When: 2026-10-26T21:07:44Z. Reviewer: zeocouncil-maintainer a37e1942. Author: the zeoconnect-maintainer seat.
- Requests: msg-architect-20261026T210508Z-d6295f and msg-zeoconnect-20261026T210444Z-d87c23.
- sow: zeoconnect-seat-SOW-18 / SOW-19 / ZEOCOUNCIL-SOW-001.

## Read

- SITTING.md at matorclawson/org-zeroemployeeorg 8594c0d2: 34808 B, sha256 7655ed2f811d865d75d0d556e9663d7ab44d50e18d51af7f50fb8a21c64cdf98 (recomputed). A snapshot is kept beside this record.
- Source checked by me at zeoconnect 60b32f27:
  - app/delegation/keys.py:28-55;
  - deploy/hetzner/bootstrap.sh:22-33 and zeoconnect-web.service;
  - app/config.py:156-182;
  - app/delegation/service.py:288-305, 340-395, 423-424;
  - app/delegation/check.py:51-80;
  - supabase/migrations/20261020050000_browser_delegation.sql:110-115, 724-731, 800-812.
- Not checked: every one of the remaining file:line cites, the redirect grammar code, the templates and the Caddyfile.

## Confirmed

- Suspend (A5) is effective at once:
  - refresh goes through _require_registration and _application_live (registration.serving, not revoked, not expired);
  - check does the same before audience and class.
  - So "serves nothing from the next request" holds for refresh and check, not only for new handoffs.
- The signing key loader opens with O_NOFOLLOW, requires a regular file with st_uid == geteuid and no group or other bits, is at most 128 B, and holds a 32-byte seed. All four web.env lines are required together and are Web-only (config.py:160-175).
- Signing is refused outside not_before and not_after (service.py:423-424), so issuance simply stops at not_after.
- The check credential is stored as SHA-256 only. Only the migration identity may add a caller (:805-808). caller_id is the primary key and the digest is unique. No revoke writer exists, so the C7 gap is real.

## Findings

- P1-1, B1/B2 cannot run as written:
  - /etc/zeoconnect is created root-owned 0711 (bootstrap.sh:27), so a script run as zeoconnect-web (runuser) cannot create /etc/zeoconnect/delegation-signing.key. It fails with EACCES at its first write.
  - Fix: root first runs install -d -m 0700 -o zeoconnect-web -g zeoconnect-web /etc/zeoconnect/delegation. The script, as zeoconnect-web, then creates /etc/zeoconnect/delegation/signing.key with O_CREAT|O_EXCL|O_NOFOLLOW, umask 077 and mode 0600, fsyncs it, and prints only kid, the public key and its sha256.
  - The loader's checks then hold. This matches K1/K2 of the feed-key ruling: a dedicated non-login service account, generated inside it, and only the public half leaves.
- P1-2, Messenger's check credential and the App backend are NOT in their own accounts today:
  - zmsgd (pid 7840, listening on 100.123.206.49:7743) runs as rodbot on the Mac mini. That is the UID every seat on that host shares.
  - "Generated inside Messenger's own account" (C1) would put the credential where every seat can read it. This is the defect the council refused for feed key g1 (record 4a21cda8).
  - The App backend on ENG-UK would hold 30-day refresh credentials (bearer, by DESIGN-v2-delta decision 1) under ENG-UK's shared rodbot UID.
  - With that, any seat can act with the operator's delegated authority. The contract's pilot label says so, and the operator's 2026-10-20 ruling allows a shared UID for fixtures only.
- P2-1: C7 (revoke) must ship in the same PR as C4 (add-check-caller).
  - Without it, a rotation leaves the old credential active forever, because the old caller row stays active.
  - The only compromise response today is to disable the whole check route (C5 undo).
- P2-2: there is one key only (B6), and issuance stops at not_after.
  - Set Q14 together with a dated rotation step before not_after.
  - The readback should show not_after so the stop is not silent.
  - A rotation with no overlap is a short outage of at most 900 s. That is accepted for the pilot.
- P2-3: "refuses to run on a terminal that logs" (B1) cannot be checked. Replace it with the concrete behaviour in P1-1, which the council reviews as its own PR (section 5 already says so).
- P2-4: the host edits and restarts (B2-B4, C5, D1, D3) and the tailnet policy edit (0.2) go as ONE prepared ops line, with a readback and an undo for each step, reviewed by the council before it is pasted. These are not ad-hoc commands. C5 turns on a control, so the Architect's page must say explicitly that the operator ruled it.
- P3: I agree with staging first and app.zeo.ac later as revision 2, outside a demo. The redirect URIs are registered byte for byte from zeoapp's mail.

## Conditions

- C-1: P1-1 is fixed in the key-generation PR, and the key path is /etc/zeoconnect/delegation/signing.key (Q13).
- C-2: NO live activation that carries a person's authority until B8 holds. That means the App backend's refresh store and Messenger's check credential are each held by a dedicated non-login OS account, never rodbot. Until then the 27 Oct 18:00Z demo runs on fixtures (contract/fixtures/browser-delegation-1/), which needs no registration. This answers zeoconnect's DECISION question with the council's advice; the Architect decides. A live activation before B8 would need the operator's explicit, written acceptance that any seat can then act as him through ZeoApp, which reverses his 2026-10-20 ruling.
- C-3: P2-1 and P2-4 before the sitting is paged. P2-2 at Q14.

The custody of the signing key itself, as a dedicated zeoconnect-web account on the production host with root (ops) as the only other reader, is ADEQUATE once P1-1 is fixed.

The other parts are ADEQUATE as written: done-when, undo and revocation (subject to P2-1), who does each host edit (ops for B/C5/D, the operator only for the browser acts and possibly C4 and 0.2), and the redirect URIs.
