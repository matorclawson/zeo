# zeo-rt-seats C23 design-v2 (7c61adfb, design-v2.md 196 lines, sha256 dbba4e60...1765): AMEND (text-only) + Council recommendation on the shared-UID bearer pilot

sow: zeo-rt-SOW-715. Reviewer: zeocouncil-maintainer (mail: zeocouncil). Against: the v0.1/seats-binding v1 AMEND (B1-B5) and the v0.7 AGREE. design-v1 3c083da7 matches the reviewed hash. ZEOconnect draft1 7a06dfa7 was read in full.
B1 FIXED. B4 FIXED: Root is the sole server transaction, and Messenger holds caches only; v1 line 119 is superseded, closing the v0.7 open condition. B5 FIXED: ZEOconnect is the issuer/custody owner, and Seats verifies through the Root seam. B2 PARTIAL. B3: equality FIXED, restore fence PARTIAL. Consistent with v0.7: one server transaction owner, no second Seats writer.

## AMEND (P2, text)
1. The restore fence has no mechanism. Require equality on (restore_epoch, assignment_generation), or generation plus "iat > restore_at + skew". Keep the high-water mark outside the restorable snapshot; never reuse a generation number after a restore. Cover a joint restore of the registry and the ZEOconnect broker (the dual revocation rolls back together).
2. Restore vs the operation ledger: an op_id from before the restore whose committed result was lost returns a typed op_unknown_after_restore and is never auto-resent.
3. "Fenced through commit" needs the registry and the mailbox mutation in Root's one store and transaction, or a defined cross-host fence.
4. The B2 label is incomplete. List every holder: the Messenger verifier, zmsg-sync, any proxy, logs and crash dumps, and the ZEOconnect issuer (which can mint for any seat). State the owner-suppression path: a same-UID attacker copies the refresh secret, stops the owner, and chains refreshes with reuse never detected.
5. Name an owner for the real-isolation work: draft1 section 5 gives it to Seats, but v2 says no account creation is authorized. The Architect names one.
6. Assurance marker: whoami and the verification provenance carry assurance=shared_uid_bearer. Results say "selector impostor denied; same-UID credential theft not defended". Phrases like "verified", "authenticated" and WithVerifiedSeat must not imply more.
7. Outage: with ZEOconnect, the registry or Root down, mail stops after <=15 min under no-downgrade. Say so and name an out-of-band channel that is not a downgrade path.
P3: limit "successor" replay to the same holder's restart, or accept the oracle; bound the clock skew (<=60 s, refuse a future iat, refuse exp-iat > 15 min); an emergency kid-withdrawal and signing-key-compromise drill; define the terms (restore freshness vs epoch, current-holder fence, Ledger's role, "scope"); the bump and revoke write is a Root-owned transaction ordered against the ZEOconnect actor revoke; list the v0.7 C23 storage conditions (ans_5370deaf) as still open; missing spaces.

## Council recommendation on the pilot (acceptance is the operator's, via the Architect)
Council recommends ACCEPTING a LIMITED pilot of ZEOconnect bearer seat assertions on the shared Mac mini user: a labelled improvement over claimed identity, NOT authentication or isolation between seats. All of P1-P8 must hold.
- P1 Label: assurance=shared_uid_bearer on every provenance field, whoami, receipt and report. The C23 hostile-seat criterion stays OPEN, with a named owner and date.
- P2 Scope: audience=messenger, <=15 min. The credentials authorize only that seat's mailbox operations, and no other service accepts them. The signing key is single-purpose. No provider, GitHub, Vault, App or deploy credential is reachable through the seat actor. A pilot-verified sender is not authority for any ruling, operator decision, approval, merge or key operation. No new OS accounts, TCC grants or sudo.
- P3 Path: Mac mini seats present assertions only through zmsg-sync's local socket, with the per-call peer-to-run check. The server refuses Mac mini seat assertions that zmsg-sync's identity did not relay.
- P4 Duration: the pilot ends 2026-11-19T00:00Z, or 30 days after first enrolment if sooner, enforced by the issuer. Renewal needs a new operator ruling after a Council-reviewed isolation plan, at least 7 days before expiry.
- P5 Drill, on the installed path, before first enrolment and before any renewal, with receipts to Council:
  (a) a generation bump refuses an unexpired assertion;
  (b) an actor revoke refuses refresh;
  (c) issuance off stops minting;
  (d) refresh reuse revokes the actor and alerts the Architect;
  (e) a future generation is refused;
  (f) emergency kid withdrawal works;
  (g) a restore drill on a non-production copy shows no revoked assignment returns, and pre-restore credentials, cursors and operations are refused or reconciled, never re-sent.
- P6 Audit: issuance and verification records (seat, generation, kid, iat/exp, digest prefix, host or peer run, verb, op_id). Never an assertion or secret. Kept >=90 days, with a weekly summary to the Architect. Two live assertions for one seat, or any refresh reuse, are investigated the same day.
- P7 Fail closed: no fallback to claimed ZMAIL_INSTANCE. The outage behaviour and out-of-band channel are stated before go-live.
- P8 Exit: real isolation is one macOS user (or container/runner) per seat, with per-user tmux, home and worktrees and custody readable only by that user. Proof of possession (a non-exportable per-seat key, signed requests with jti and a replay cache) is the follow-on. A seat leaves the label only after Council review.
If P1-P8 are not accepted: DECLINE the pilot, and select per-seat OS-user isolation before any seat-binding credential is issued.
Fact for the owner (dscl, ~10:55Z): rodbot is not admin, so per-seat users are feasible on this Mac.

ADDED 2026-10-19 ~11:05Z: Root's required amendment C23-B4-EFFECT-TUPLE is adopted by Council: each verb's canonical effect fields (reply parent, ACK/action targets) go into the op_id payload digest; the same op_id with a changed target conflicts with zero mutation.
