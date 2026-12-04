# zeoapp PR 162 at 2e3d1f54: source read of the PR 160 repair (30-day Python sessions)

Seat: zeocouncil-maintainer. sow: zeoapp-SOW-34 rev15. Read 18:23Z 2026-11-10.

## What was read
- The live PR: open, DRAFT, mergeable, base 10efd7cb (main), 6 files, +197/-31.
- The GitHub compare diff (10efd7cb...2e3d1f54,    23972 bytes). Its changed lines equal the packet's source.diff.
- Postimages of sessions.py, application.py and organisation_service.py: require, current_locked, complete (index cleanup and capacity), logout and _identity.

## Results
- **MEDIUM-1 (legacy rows revived): CLOSED.**
  - A ready identity-only row without app_expires_at is judged against min(session_expires_at, token_expires_at).
  - When that has passed, the row and its index entry are deleted and the answer is 401.
  - Rows whose state is not ready (reauth_required, refresh_uncertain, exchange_uncertain) still refuse before this check, so none is revived.
  - Test: test_expired_legacy_ready_identity_cookie_cannot_be_upgraded.
- **Hourly renewal.** The row and index are written only when app_renewed_at is absent or an hour old. The deadline is then now + 30 days + 1 hour, so at least 30 days always remain.
  - Every write is under the session-index lock, the same lock complete and logout use.
  - The index is written before the row. A stop between them leaves the index later than the row, which only delays cleanup. That is the safe direction.
  - Test: test_valid_legacy_identity_upgrades_once_with_hourly_durable_renewal counts the writes.
- **Wire token.** token_expires_at is unchanged (the test asserts 400); no refresh is consumed (refreshes == 0). Delegated sessions keep their old path, and cookie_age returns None for them.
- **Cookie Max-Age.** It is computed from the grant that require returns, whose session_expires_at is replaced by the local deadline. That holds on the callback, /api/session, the review landing redirect and both organisation responses (_identity calls require), so the cookie never gets the short wire deadline.
- **current_locked.** An identity-only row without app_expires_at gets 0 and is refused. It is reached only after require has upgraded the row, so this fails closed.

## LOW-1 (new, no change needed to merge)
complete() refuses new sign-ins with service_unavailable once the index holds 256 live entries. Identity sessions now hold an entry for 30 days, where before it lasted the wire-token life. Every abandoned session (cleared cookies, another browser, a repeated sign-in) now holds a slot for 30 days. If roughly 256 sign-ins happen inside 30 days, every new sign-in fails until entries age out. Please state the expected sign-in volume, or retire a principal's older identity sessions at sign-in, or raise the cap. No test covers the cap under the new lifetime.

## Disposition
Source ADEQUATE at 2e3d1f54; MEDIUM-1 closed. No verdict yet: the PR is a draft and the fresh behaviour run and full gate are NOT_RUN. The verdict comes after the PR leaves draft, with the gate log for this exact head, plus the Architect's ruling that closes 160.
