# zeocore PR 100 r2 and PR 101 r2: Architect re-review

**Created:** 2026-10-10 · **Status:** APPROVED · **Author:** the Architect

## PR 100 at 10e02633: approved, then merged by the operator at 18:54:15Z (merge 0a761a7e)
- The update is one merge of main 5b44d074 (PR 102) into the approved f7b0b1dc.
- The delta from f7b0b1dc, excluding CHANGELOG.md, is the same as PR 102's own diff: identical sha1 of the +/- lines, 3694a2dc.
- The CHANGELOG delta is PR 102's one bullet, additions only. Zero lines removed against main.
- git merge-tree against main is clean.

## PR 101: approved at 72f198fc (reviewed at 4d838e90; the new head has the same tree, 2b6b3c4c, with main 0a761a7e merged in)
P1 fix 1afaaf13:
- MergeNotSentError is raised only when the token mint fails, or on httpx ConnectError or ConnectTimeout.
- The pass journals not-sent, and FileJournal releases the intent, both on append and on replay.
- The default client has follow_redirects False, trust_env False and no retries. So a connect error proves the merge request was never sent.

Tests and mutations:
- tests/test_merger, uv run --locked: 96 passed.
- Mutation 1, journal release removed: 1 failed.
- Mutation 2, ConnectError no longer counted as not-sent: 1 failed.
- The fixtures do catch both.

Non-blocking:
- An injected http_client is not checked. A caller that passes a client with follow_redirects True, or a retrying transport, could raise ConnectError after a first request was sent. Suggest asserting `http_client.follow_redirects is False` in `__init__`, or saying so in the docstring. This is for a later PR, not this one.
- Classic-protection fail-closed note: present in the adapter docstring and in docs/integrations/github.md.

## PR 101 r3 at 7aecdcc3: approved (supersedes the 72f198fc approval)
Two commits since 72f198fc:
- 9b1bed6d moves the pass parity to ZEO-LEDGER's parity-pass-v3.json:
  - sha256 3b69bceb…, byte-equal to org 44d67dfe projects/zero-employee/evidence/zeo-ledger/merger-parity-v1/parity-pass-v3.json;
  - contracts SHA256SUMS: 6 OK;
  - 11 cases, including "merge call not sent" and "after a not-sent call, a later pass calls again".
- 7aecdcc3 merges 72f198fc, with no conflicts.

Tests:
- tests/test_merger: 97 passed.
- With FileJournal's not-sent release removed: 1 failed.

Non-blocking: the dropped zeocore-local test also asserted two things v3 does not carry:
- the "a later pass may retry" reason text;
- that a third pass after the merge makes no call.

Worth adding to ZEO-LEDGER's next parity version.
