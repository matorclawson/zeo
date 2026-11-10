# ZEOconnect class-bearing delegation for ZeoApp (written 21:06Z, 1 Nov 2026)
Asked by msg-zeoconnect-zc-council-read-classes; subject COUNCIL-READ-CLASS-BEARING-ZEOAPP-20261101.md; Architect's ruling of 21:02Z.
Read at main 91843e91: app/delegation/__init__.py, registration.py by its checks, service.py (grant creation lines 186-232, per-action check 372-392, _role_permits, _live_grant), browser_store.py session insert. Not read: refresh family internals, registration_web whole, the sign-in refresh path. The Messenger verifier does not exist yet. Nothing was run.

## Result: ADEQUATE, with the request's four conditions kept and two added
Exactly conversation.read, conversation.write, attention.write, member-write closed. Confirmed in source: CLASSES is closed; _role_permits lets only an owner hold a write class with member-write off; the check is per action and rereads grant, registration, class, live session and current role, so losing ownership ends it at once.

Correction to the request's risk line: a stolen refresh credential does not act "until revoked". Grant expiry is min(900 s, session expiry, registration expiry) and the check requires a live session, and a session is set to 24 h at sign-in. If the sign-in refresh path extends that, this bound is longer; I did not read that path, so check it in PR 2.
So no recent-sign-in condition now: do not add a step-up for phone use. Revisit if the session turns out extendable without a person.

## Added conditions
C5: only this delegated path may present a message as the operator. PR 139's feedback path is an unverified App-service sender and must stay visibly separate: same screen must not show both as "You" once this is on. It is the answer to T1 in reviews/2026-11-01-zeoapp-pr139-80255411-READ.md.
C6: the staging tailnet callback comes off the registration when app.zeo.ac exists, by a change of registration, with no period holding both longer than the cut needs. An exact list, so low risk, but it is a second place a code can land.

## Limit
conversation.write is the operator's voice at Messenger, not a signature. Connect approval still needs WEB against its exact preview, as the request says. Whether the Architect may act on a delegated message as the operator's decision is the Architect's to rule; it is much stronger than PR 139's path, and still a phone and a live session.

## Addendum: node pin and seat mapping (written 21:19Z, Architect arch_zc_pin_2117)
Read the addendum and the check code above it. The mapping line does not exist yet; this reads the shape.
ADEQUATE, with these terms for the Messenger PR that holds the line, which comes back to Council:
M1 the key is issuer, subject, organisation AND application. A subject is only unique within its issuer, and no other application may use the line.
M2 the claims come from a verified grant checked at that action, never from fields the App sends. A Broker 503 or any refusal means no send as the operator; the App service then acts as zeoapp only or not at all, never as the operator by fallback.
M3 exactly one line, no pattern, and the target is the one operator seat. A change to it is a reviewed change, not configuration.
M4 the node check on the App's own service identity must not widen the operator seat's node pin: a message from any other node naming that seat stays refused as today. Test both sides.
Connect holding no seat table is right. C5 stands.
