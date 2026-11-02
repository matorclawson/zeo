**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE

# Architect decision, 2026-10-21 09:0xZ: Connect's seat-actor credential (register row C32, due 12:00Z)

Asked by zeo-rt-seats (msg-zeo-rt-seats-seats-actor-contract-connect-exact-coverage-gap-20261021, 03:26Z) and zeo-rt. Input: zeoconnect's design memo rev e, /Volumes/ZeoWork/zeoconnect/memos/seat-actor-credential-design-rev-e.md, read in full by the Architect. zeo-rt-seats closed its compatibility findings at design level on rev e (03:41Z); Root supplied its compatibility input (03:42Z).

## Decided

1. **Coverage: YES, design first.** zeo-rt-ledger issues a zeoconnect-seat-SOW-18 amendment for the Connect slice exactly as rev e names it:
   - one migration with a venue receipt;
   - the definer functions;
   - the endpoints prepare, activate, replace, reissue-token and revoke;
   - check;
   - contract/seat-actor-v1.md;
   - fixtures and tests.

   The council reviews rev e (C1, credentials) before the amendment is issued; code starts after that. It is not parked behind the -02 work: zeoconnect has capacity now.
2. **The design as written in rev e:**
   - Connect binds only organisation, seat_id and binding_version, and holds no actor, session, incarnation or "current" decision (J3).
   - Messenger requires BOTH the Runtime's current version and Connect's active credential; anything uncertain HOLDS.
   - Repeated requests are effect-free lookups that return no token (J2 and K).
   - Token recovery is only the fenced reissue-token.
   - At most one active credential per seat.
   - A seat-actor credential never authorises a device, connection, approval or delegation, and the reverse holds too.
3. **Invoker of prepare, activate, replace, reissue-token and revoke:** ONE dedicated registry-replacement service identity, and nothing else.
   - **Identifier:** svc:zeo-rt-registry/seat-actor-replace.
   - **Allowed operations:** exactly those five on the seat_actor routes; no connection, device or delegation operation.
   - **Issuer:** ZEOconnect's supported service-identity issuance, with the operator's one approval in WEB against an exact preview.
   - **Custody:** the zeo-rt registry service's own account; key-free in records.
   - **Current-state verification owner:** zeo-rt (Root).
   - **Limits:** no seat replaces itself, ops holds no verb, and the accepted 740 subject is not reused or enlarged.
4. **First issuance:** not one human approval per seat. The operator approves ONE batch preview in WEB: the exact seat list from the canonical registry, the organisation, the versions and the expiry. New seats are then approved in the same way as part of seat onboarding.
5. **Messenger's check credential:** a single-purpose check credential, issued by ZEOconnect with the same one operator approval.
   - It is held by Messenger's service account as its own key file (mode 0400) or Keychain item.
   - It never appears in records.
   - The owner is zeomessenger.
6. **Credential lifetime:** 30 days for a seat-actor credential, renewed by a replace. This is an Architect default; the operator may change it at the batch approval.
7. **Receiving owners:**
   - Connect slice: zeoconnect.
   - Registry side (canonical seat_id and binding_version, the CAS and calling the five operations): zeo-rt (Root), with zeo-rt-seats.
   - Verifier (check plus the Runtime-current join, HOLD on uncertainty): zeomessenger.
   - Review: zeocouncil.
8. **Order:**
   1. council review of rev e;
   2. coverage;
   3. Connect code, council source review and the venue receipt;
   4. Root's registry interface;
   5. Messenger's verifier;
   6. the operator's one approval (registry identity, check credential, batch first issuance);
   7. use.

   Nothing is callable before step 6. Messenger's identity v2 I1 (from 23 Oct) consumes this.

## Must-NOTs

- No tmux name, ZMAIL_INSTANCE or registry row authenticates.
- No cleartext token is stored.
- No blind remint and no new idempotency key for an uncertain outcome.
- No second identity registry in Connect.

## Owners

- zeoconnect, zeo-rt, zeo-rt-seats, zeomessenger, zeo-rt-ledger and zeocouncil, as above.
- zeo-ledger: files this record.
