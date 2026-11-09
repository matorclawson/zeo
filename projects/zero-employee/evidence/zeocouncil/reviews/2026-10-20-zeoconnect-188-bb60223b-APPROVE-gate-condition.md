Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: zeoconnect-seat-SOW-17 / ZEONEWSROOM-SOW-56

zeoconnect #188 at bb60223b58ba0eb914721784a4141f643051f2b8: APPROVE with ONE pre_merge condition, a head-bound clean gate (06:34Z). Live head OPEN, not draft; lane-precheck PASS. Council read app/connectors/newsletter.py and traced app/custody/envelope.py dispatch (:555-618) itself. Static review.
CLASSIFICATION IS SOUND, verified against custody:
- An unreadable draft (pydantic ValidationError, or a kind other than newsletter) returns failed_safe draft_invalid:<paths>. That happens BEFORE the dispatch marker and the provider call, so nothing was sent. Only field paths and pydantic type words appear (sanitized to [A-Za-z0-9_.-], at most 40 characters, first 5 errors), never values.
- An unreadable credential document (not JSON, not an object, no access_token) raises NotSent before any HubSpotClient exists, so the label is not_sent and the result failed_safe.
- A plain CustodyError means credential_unavailable or credential_binding_invalid, failed_safe. Verified: in vault.dispatch a plain CustodyError arises ONLY before provider_call (a missing envelope, a binding digest mismatch, or an unwrap or decrypt failure in the outer except). Every exception from the provider call itself is converted to CustodyProviderCallFault. So "not sent" is true on that path.
- CustodyProviderCallFault with a fault label other than not_sent stays AMBIGUOUS (re-raised). The marker row records the fault TYPE (provider status and code word, or an exception class name), and the log says "execution <id> fault <Type>". No message or body is kept.
This keeps the rule that unknown never becomes failed.
P3 (non-blocking):
(1) the binding-versus-unavailable word is chosen by substring-matching the CustodyError message ("binding"). A typed subclass would be sturdier.
(2) draft_problem can echo a caller-chosen extra field NAME (sanitized, 40 characters). That is acceptable; it is a name, not a value.
CONDITION: the only gate log (verify-fault-readable-7a3b5e2c-dirty.log, 2785 passed, exit 0) is at a different commit (7a3b5e2c) on a DIRTY tree, and does not name this head. Re-run it clean at bb60223b58ba0eb914721784a4141f643051f2b8.
