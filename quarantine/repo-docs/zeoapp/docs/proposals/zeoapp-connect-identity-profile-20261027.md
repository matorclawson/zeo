# Explicit Connect identity-only client profile

sow: zeoapp-SOW-34, Architect 0533 bound proofreader plan amendment

Implements the bounded App adaptation accepted by Architect
ans_229dfcfad7eeabfc; follows the rendered-reader increment in the actual10:14
order. Owner contract is zeoconnect277 merged
fc7d3ba5b4ea9dc0c529792696886819a17d0d38,
contract/browser-delegation-v1.md SHA256
6a8de9786b9399e743088f7dcec5cb47174c2699af408e50fde430d7f6a6d812.
The public synthetic owner exchange fixture is copied byte-for-byte with its
own SHA/source metadata; it contains no live registration or credentials.

Deployment input may explicitly select `"connect_profile":"identity-only"`.
Omitting the key retains the existing `actions` profile. Unknown profiles refuse;
there is no downgrade based on an upstream response. Both use the existing
browser-delegation-v1 context contract, but one registration cannot change modes
implicitly. Existing application_id/callback bindings remain required; no
application, issuer subject, key or audience is guessed or provisioned here.

Identity authorization includes an explicit empty `classes=` query. Exchange
requires principal.classes to be the empty list, refresh_credential key ABSENT
(including refusal of null/empty/present values), token lifetime at most600s,
and the existing application/principal/metadata bounds. Local session expiry is
capped at delegation expiry. A persisted identity flag survives unpack/restart;
no identity grant consumes refresh or creates a refresh reservation. It remains
usable until its actual expiry, then requires a new confirmed GET /delegate.
An identity grant passed to either profile's refresh method is refused before
any wire call. Legacy action rows default to identity_only=false and keep their
rotation/uncertainty semantics.

Identity classes confer no Messenger actions. App editorial access still needs
the independently provisioned exact issue/copy ACL, checked with current session
at read and commit; authenticated membership alone grants no issue access.
The optional production ReviewBackend factory/import/ACL setup is a separate
missing App increment, not silently enabled by this patch. Live Connect
registration, verified operator issuer/subject, owner migrations and Root's
protected deployment remain upstream prerequisites. This patch neither contacts
Connect nor changes registration, keys, accounts, Serve or custody.

New socket-free controls cover owner golden exchange/request bytes, empty query,
no action downgrade, refresh key absence, wrong app/expiry/lifetime refusal,
local expiry clamping, no refresh including restart, action-profile compatibility,
and App ACL versus identity/action boundaries. Source-static success is not
execution. Candidate tests require fresh Scheduler-bound ENG qualification;
whole exact-head make verify and independent review still precede any PR.
