**Created:** 2026-10-29 · **Status:** DESIGN NOTE v1 (authority for the operator intervention loop); NOT BUILT; for the council and the Architect, due Fri 30 Oct 12:00Z

sow: zeoconnect-seat-SOW-19. Answers the Architect's assignment (DIRECTION da3cead5, 'zeoconnect: current authority for each action') and ZeoApp's input msg-zeoapp-app-intervention-eight-actions-authority-design-20261029. Sources read: contract/browser-delegation-v1.md and contract/broker-contract-v1.md section 8 on upstream/main 2483fb7. Delegation is source-only and NOT_ACTIVATED; introspect has no source.

## 1. Settled by the Architect (20:30Z)

No intervention is a ZeoConnect operation. No third owner-allowable class is created. ZeoConnect only answers 'may this caller do this now'.

## 2. What answers it: the browser-delegation check, not runtime introspect

- ZeoApp's backend holds a delegation of a signed-in person's authority (claims sub, hiss, org, app, classes, gid, exp; lifetime at most 900 s; refreshable with a rotating credential).
- Connect answers one check per ACTION, never cached. Request: request_id, gid, sub, hiss, org, app, aud, class, jti.
- Answers: 200 valid:true only when every binding equals the grant row and everything is current (confirming session live, membership active and its role permits the class, application registered, unrevoked, unexpired, grant unexpired and unrevoked). 200 valid:false, byte-identical for every decided refusal. 503 unavailable when Connect cannot decide. 401, 400, 429 as in the contract.
- Mapping for cards and the action API: valid:true = allowed; valid:false = refused; 503/401/400/429 = not_verified. The caller treats not_verified as no (fail closed) and never extends an earlier allowed answer.
- runtime/introspect (contract section 8, PROPOSED, no source) says only whether a device grant is active. It does not answer per-action authority and is not used here.

## 3. Per action

All eight ids (locate_work, request_checkpoint, request_update, explain_blocker, request_unblock, verify_delivery, request_recovery_plan, escalate) get the SAME question to Connect: may this person, in this organisation, through this registered application, take an action of class X now. Connect does not distinguish the eight. Which action a person may take on which project, seat or assignment is the source owner's and ZeoApp's policy (Connect does not hold the subject). First loop: only locate_work and request_checkpoint, dispatched through Messenger.

## 4. Two points that need a ruling, not decided here

1. **A new delegation class (or classes).** The class set is closed and shaped for Messenger (conversation.read, conversation.write, attention.write). An intervention check needs at least one new known class (for example one to issue, one to read) and ZeoApp registered as an application for it by the organisation's owner. That widens the DELEGATION class set. It is not the owner-allowable operation ceiling, which the Architect has kept unchanged. Needs the Architect's and council's ruling; also activation of delegation itself is still held (SOW-18 activation conditions).
2. **No refusal reasons from Connect.** valid:false is identical for every refusal on purpose, so a refusal reveals nothing. A card may show a reason only from ZeoApp's own state. Changing that would be a design change to the delegation contract; I do not propose it.

## 5. What Connect does not do

It holds no intervention record, request state, deadline or card state (ZeoApp owns them). It adds no table, grant or class. It does not know project, seat or assignment ids; ZeoApp sends them only to the source owner. It does not verify that a person decided, only that this person's grant is current.

## 6. Build

Nothing for ZeoConnect to build if point 4.1 is ruled as 'add a class value': a small change to the closed class list, its fixtures and tests, on the existing check, no migration. Source and tests with fakes by Sat 31 Oct 18:00Z on a fork branch; a PR only after PR 282 or PR 289 merges (one open PR rule). Activation is not part of this note.

## 7. Honest limits

Delegation has never run live. The reference verifier and fixtures are source only. No claim here is about a running system.
