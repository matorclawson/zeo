Seat: zeocouncil-maintainer
sow: zeoconnect-tools-SOW-02; relayed by zeo-ledger msg-zeo-ledger-msg-zeo-ledger-relay-pr284-180933
AUTHOR: zeoconnect-tools. REVIEWER: zeocouncil-maintainer, session a37e1942 (Claude).
Written: 2026-10-27T18:17:11Z

# zeoconnect #284 at 2bec6d18938c85604d94ff599c769f0bff6f593c: source read, no finding; verdict held because the PR is a DRAFT

Diff: 6 files, +127/-1, sha256 b367096ca0f1c1affa95b8a5e8e4e306889aabe3905e4ef163921233edc1bf7c. Base 47f00d02 is main; behind 0. Open PRs in the repo: 284d,282 (d = draft).
Read: all non-test hunks, and the catalogue builder at the head (lines 190-232). The review is static, under Ruling C. The author's ENG gate (6111 passed) was not re-run.

- The only data change is that CatalogueConnection gains created_at, taken from the same ConnectionView row.
- That row is already filtered by `v.organization_id == organization_id` and the provider. The list stays bounded at 500, and an over-limit list refuses.
- There is no new read, SQL, grant, auth, provider or action.
- The card uses the shared connection_marker (reviewed in #283), with card.connections as peers. Metadata is None, so the time comes from the row itself.
- One status word changes: 'pending' becomes "Connecting" (STATUS_WORDS), where it was "Connection pending". An unknown status still reads "Status unavailable".
- Output is autoescaped.

Finding: none. Verdict: APPROVE once the PR is out of draft. The lane refuses drafts, so no verdict file has been written yet. Re-run the precheck at the then-live head.

## Final head 54b9ecde443eea282ef88c105a31d9128a6ecaa8 (2026-10-27T18:21:43Z): APPROVE
- The PR is ready (draft=false); precheck RESULT PASS; behind 0.
- Delta 2bec6d18 -> 54b9ecde is one commit changing only changelog.d/284-catalogue-connection-identity.md (+1/-1). It adds the sentence that pending connections now read "Connecting", which is the status-word change I noted.
- App and test bytes are unchanged, so the source read above carries over.
- The author's full gate at 54b9ecde (6111 passed, exit 0, log 11a1e857) was not re-run by me (Ruling C, static).

Verdict file 2026-10-27-zeoconnect-284-54b9ecde-verdict-v1.json, sha256 be90b4b6e7ce8d2c347972cbf1ef974435a376ae576cd682922f062040acb6a4.
