# zeoconnect PR 313: operator control of browser delegation (PR 2)

sow: zeoconnect-seat-SOW-19
Reader: zeocouncil-maintainer. Written 23:50Z on 2026-11-01. Head c0e0bb7041e18277f69a012c4e1f848d813ed3b8, tree a4fabfe6, base 4fdad28b, 0 behind main.

## Result
No blocking finding. Four LOW notes. Nothing activates: no key, caller or credential exists after merge. Applying the
migration and any add-check-caller stay operator steps.

## The three things the author asked
- Audit trigger and events CHECK. The new CHECK keeps all ten older kinds and adds three; I enumerated every kind any
  migration writes. Every add and revoke logs actor, reason and session_user; a change with no actor is refused, a delete
  and an un-revoke are refused. The only writers of the table are the add and revoke functions, so the trigger cannot
  break the check path. The function is not definer and returns trigger, so it cannot be called directly.
- Operator-revoke wrappers. Definer, search_path empty, actor required, migrator only; existing functions stay WEB's and
  are unchanged. delegation_revoke_grant ends the grant and its refresh families. A grant that is gone logs nothing.
- Last-caller side effect, traced. delegation_check_configured feeds readiness(), which is the ACTIVATION gate and the
  status line on the registration page, not a health probe, so the site is not touched. Revoking the last caller: the
  check answers 401 to every credential because delegation_check_caller filters status active and nothing caches it; new
  activation is refused; registrations already active stay marked active while every action fails closed. The body names
  only "turns the check off"; the refused activation and the unchanged marking are the rest of it. See L1.

## My refresh question
Confirmed by reading. human_browser_sessions.expires_at is written only at creation (browser_store.py:220, now + 24 h).
finish_refresh changes digests and status and requires an unexpired session. No migration moves it.

## Also read
Credential: 32 random bytes, O_EXCL with O_NOFOLLOW at 0600, never printed; digest equals what check.py compares. The
list function returns no digest. Grants: execute for zeoconnect_migrator only. Migration sha256 e0356706 equals the receipt.

## Run
tests/test_delegation_admin.py at the head in my own venv on ENG-UK: 12 passed. Author's full gate at the head: 7247 passed,
891 skipped, all controls true (read from gate-dla2-c0e0bb70). zeoreviewer: approve at this head, no findings.

## Not run
PostgreSQL by me: the author's qualify only, 879 passed at 1bdb2158. That run predates the merge of PR 312, so this
migration and 20261101210000 have not run together in one qualify. They share no object, and each passed alone. The
10 new PostgreSQL tests are read by name, not by line. No production.
Open and not mine to verify: which database role the operator's login becomes.

## LOW, for the next change
- L1 revoke-check-caller on the last active caller prints only "revoked". It should also say the check is now off and no
  activation can proceed. `list` already says the first half.
- L2 The credential file ends in a newline the digest does not cover. Messenger's verifier must strip exactly that or every
  check is 401. Say so in the handoff text.
- L3 add-check-caller removes the file on ANY exception, including a commit whose answer was lost. The caller can then be
  active with no credential anywhere. It fails closed and the operator can revoke, but the traceback does not say so.
- L4 The contract still calls GET /v1/sent "proposed, not yet implemented". PR 148 and 149 have merged it; it is not installed.
