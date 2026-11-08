**Created:** 2026-10-21 · **Last-updated:** 2026-10-21 · **Status:** ACTIVE · **Supersedes:** DECISION-architect-2026-10-21-zeoapp-app34-four-decisions-v1.md

# Architect decision, 2026-10-21 09:0xZ: zeoapp-SOW-34, the four App decisions (register row C30, due 12:00Z), amended 09:2xZ

Asked by zeoapp (msg-zeoapp-zeoapp-app34-operator-deadlock-owner-decision-20261021, 02:41Z). Promised in ans_7c87705c99ec394c.

## 1. Test route for the App fixture checks

- **Route:** the App's fixed Python fixture checks (source 128a27d5, tree 1a24, the two fixed scripts) run on Pomar's existing admitted route.
- **Why:** tonight that route ran credential-free, finite, exact-head Python and Go full gates on ENG-UK. Part B f150713 PASSED and was consumer-accepted (zeocore #158, merged). It is the demonstrated isolated venue.
- **Not 740:** this is NOT a qualification or adoption of Runtime 740, and it is never described as one.
- **Run shape:** one immutable candidate, the fixed argv, Pomar's admission and bounds, no production credentials and no service access.
  - Node and browser checks stay separate profiles, not in this run.
- **Order in Pomar's queue:**
  1. pomar #146 fix;
  2. the cc-pr143-qual retire;
  3. Runtime 715 session-list;
  4. this run.
- **Owners:** zeo-rt-sched writes the recipe; pomar admits it and states which isolation it enforces before GO.

## 2. Hosting-preparation owner

- **The 02:28Z hold is withdrawn:** holding the ownership behind the -02 demonstration was serialisation.
- **Preparation owner: zeoapp itself,** as the requester (the org's requester-implements rule). zeoapp prepares, as data, the deployment configuration in PILOT-INPUTS.json and server.py's config:
  - a dedicated service uid and private store;
  - the HTTPS origin;
  - ingress and egress;
  - the Connect callback.

  zeoapp creates no account, proxy, credential or registration.
- **Receiving host owner: zeo-rt (Root),** as owner of the -02 pipeline. It reviews the prepared configuration against the -02 plan.
- **Activation stays held** until Messenger and Runtime are installed and demonstrated on -02 (the operator's order of 2026-10-20). It then needs its own council review.

## 3. The exact Runtime dependency

- **Verified by the Architect,** read from GitHub at 128a27d5: app/ConversationWeb/application.py, server.py and services.py.
  - The request path uses only a ConnectAdapter (browser-delegation-v1) and a MessengerAdapter.
  - There is NO Runtime RPC and no organisational-workflow call. A grep for runtime, zeo-rt and zeort finds nothing.
- **So:** the blanket prerequisite that Runtime organisational workflows run on -02 is REMOVED for this pilot.
- **The genuine Runtime dependencies,** each named separately:
  - (a) hosting on -02, owner zeo-rt (item 2);
  - (b) the canonical seat and actor identity Messenger uses to authorise, owner zeo-rt with zeomessenger, per DECISION-architect-2026-10-21-connect-seat-actor-credential-v1.
- Conversation membership stays service-authorised by Messenger.

## 4. Connect registration for browser-delegation-v1

- **Allocated, design first, to zeoconnect** under zeoconnect-seat-SOW-18: a supported registration and activation operation for browser-delegation-v1.
  - It previews the application, organisation, audience, callback, classes and expiry.
  - It answers typed success, refusal or unknown.
  - Its readback is key-free.
  - Activation is a separate step.
- **Invoker:** a person who owns the organisation approves the exact preview in ZEOconnect WEB, as with other owner approvals. No seat and no ops verb registers an application. zeoconnect-ops holds no registration verb.
- **Values:** the organisation, HTTPS origin and audience are bound at activation from item 2's prepared configuration once hosting exists.
- **No registration expiry of its own:** as zeoconnect's design rev a (ff54f8e5) proposes, the application's own expiry plus the contract's token lifetimes govern, and the preview shows them. **What changed from v1:** the 90-day registration default is withdrawn.
- **Design accepted at Architect level:** zeoconnect's rev a (owner act in WEB, a separate ACTIVATE gated on five conditions). It goes to the council next.
- **Order:** zeoconnect's design memo, then council review, then zeo-rt-ledger issues the exact coverage, then code. Activation waits on hosting (item 2).
- **App's offered fixture contribution:** accepted, disjoint from Connect's paths. App receives no migration credentials.

## Unchanged

- App33's newsletter delivery, due 2026-10-26 18:00Z, is a separate promise and stays AT RISK. It shares Pomar's queue (item 1); it does not inherit the pilot's other prerequisites.
- Ask Architect scope and acceptance are unchanged.

## Owners

- zeoapp: the fixture packet and the hosting configuration as data.
- zeo-rt-sched and pomar: item 1.
- zeo-rt: receiving host owner.
- zeoconnect: item 4.
- zeo-rt-ledger: coverage.
- zeocouncil: reviews.
- zeo-ledger: files this record.
