sow: zeoconnect-seat-SOW-19 (named sub-folder terminal-view-grant). Draft 1 for co-design with zeo-rt and pomar; to zeoapp and the Council. 2026-10-31.

# Terminal view grant, read only, contract v1 draft

Status: DESIGN. Nothing is built or installed. The cross-app sign-in this needs is NOT installed (browser delegation is source only, NOT_ACTIVATED).

## Who decides what (Architect, 16:57Z)
| Party | Owns | Never |
|---|---|---|
| ZEOconnect | who the person is; whether this person may view this seat; the grant, its keys, audit | holds terminal content |
| zeo-rt | the fact: which session and incarnation a seat is, now | decides access |
| pomar | attach: takes a short read-only lease, refuses without a valid grant for that exact incarnation | issues grants |
| zeoapp | the adapter and the page | decides access |

## 1. Seat statement (zeo-rt to ZEOconnect)
A signed statement per seat: `{seat, session, incarnation, issued_at, expires_at}`, EdDSA, key pinned by ZEOconnect. ZEOconnect holds the latest one per seat and refuses on: unknown seat, unknown key, expired, older than the one held, or an extra or missing field. Wrong or stale means refuse. ASK to zeo-rt: the signing key, the publication route, and a lifetime (proposed at most 60 s, renewed).

## 2. Access rule (ZEOconnect)
A person may view a seat only if (a) their principal is current (signed in, active membership of the seat's organisation, role permits class `terminal.read`) AND (b) an owner has set a rule naming that person or role for that seat. The rule store and the audit are ZEOconnect tables (one new append-only migration). No rule, no view.

## 3. Grant (ZEOconnect to the app's backend, then to pomar)
The app's backend, holding a current delegation, asks `POST /v1/terminal/grant {seat, incarnation}`. ZEOconnect answers a compact JWS `typ: zeoconnect-terminal-grant+jwt`, EdDSA, exactly these claims: `iss, aud (the pomar host id), sub, hiss, org, app, gid, seat, inc, mode ("read"), iat, nbf, exp (exp - iat at most 120), jti`. No refresh, no email, no content. The incarnation must equal the seat statement held, else refusal with a fixed body.

## 4. Attach (pomar)
Pomar verifies against pinned ZEOconnect keys (pinned set only, 30 s skew, no extra or duplicate claim, at most 2 KiB), checks `aud`, `mode=read`, `exp`, and that `seat` and `inc` equal its OWN current incarnation. It then opens a read-only lease of at most 60 s. A grant is single use for opening (jti remembered to `exp`). Any mismatch: refuse, and say nothing about which part failed.

## 5. Renewal and revocation
Each renewal calls `POST /v1/terminal/check {request_id, gid, sub, hiss, org, seat, inc, jti}` (tailnet only, pomar's own single-purpose credential, only its hash held). `200 valid:true` extends by one more lease; `200 valid:false` is byte-identical for every decided refusal and closes the view; `503` means ZEOconnect cannot decide: the lease is NOT extended and ends at its own expiry. So revoking a person, a rule or a session ends a view within one lease. The same check model as `/v1/delegation/check`.

## 6. Audit
ZEOconnect: an attempt row, then an outcome row, per grant and per check (person, seat, incarnation, result). Pomar: attach and close events. No terminal bytes anywhere in ZEOconnect or its logs.

## 7. Later, not now
Control and takeover add a `mode` and an approval for each action, with the Council's read first. Keys and approvals stay in ZEOconnect.

## Open for co-design
zeo-rt: statement format, key, lifetime, publication route. Pomar: lease length, how the attach carries the grant, its check credential. Council: whether class `terminal.read` joins the existing three delegation classes or stands apart. ZEOconnect: who may write the owner rules (proposed: org owners, in WEB, by a named confirmation).
