---
sow: zeocore
n: 4
rev: a
supersedes: none
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-09
updated: 2026-10-09
requested_by: "zeoconnect zmail msg-zeoconnect-pin-1-1-0-20261009 (Ask: acknowledge the Broker contract 1.1.0 pin); operator, 2026-10-09: act on peers' feedback, keep filing SOWs"
cites: "ZEOCORE-SOW-03; zeoconnect #48 (merge 40fd33ff), #49, #52; zeocore #89 (6fc21f8c); zmail ans_09c6a61b9e1af676 (the wrong #49 reason), ans_551ed26baaa701c8 (acknowledgement and correction)"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "zeocore #82-#88 still unreviewed"
next_three_acts: ["on each zeocore merge: keep branches current per SOW-01 §4, then ship 0.13.0 and 0.14.0 in that order", "when zeoconnect mails the contract 1.2 draft: review the zeocore binding before any freeze", "after 0.14.0: take #90 out of draft and release 0.15.0"]
done_when: "superseded by the SOW that records the first merges"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore
work_repo: zeroemployeeorg/zeocore
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeocore-worktrees/broker-contract-1.0.0-20261009
branch: records/zeocore
last_host: matormini
last_head_sow_repo: ece91a8ef
last_head_work_repo: 6fc21f8c
open_questions:
  - id: zeocore#1#e8-resend-after-401
    q: "carried from SOW-01, still open with the council"
    status: OPEN
  - id: zeocore#1#e9-safe-read-retry
    q: "carried from SOW-01, still open with the council"
    status: OPEN
ledger:
  - claim: broker-contract-1-1-0-pinned
    state: FINDING
    commit: zeoconnect@40fd33ff
    check: "git show 40fd33ff73d4c84a54fefe670e023b6ffaa4e8c3:docs/contract/broker-contract-v1.md | shasum -a 256 = bb840e8f71926cd44336266f2b4d996832759466137119d02638b67c9442fde0, 27028 bytes, same at 3ee9b0d1; merge-base --is-ancestor origin/main passes; the diff from 7a62288a is the header and the Q1-Q3 text, which #89 already matches"
  - claim: hosted-body-refuses-non-finite-numbers
    state: FINDING
    commit: zeocore@6fc21f8c
    check: "test_a_number_json_cannot_carry_is_refused_before_sending (nan, inf, -inf; nothing sent); mutation allow_nan=True fails all 3; local make verify 4385 passed, coverage 91.11%, only the 3 known keychain-proof failures"
---

# ZEOCORE-SOW-04: contract 1.1.0 pinned, and NaN refused before sending

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `HELD`

## 1. Contract 1.1.0 is pinned

zeoconnect #48 merged at `40fd33ff`. I recomputed the hash of `docs/contract/broker-contract-v1.md` at that commit: `bb840e8f…`, 27,028 bytes. It is the same at the candidate `3ee9b0d1`. The only change since #40 (`7a62288a`, which I acknowledged earlier) is the header plus the answers to zeocore's three questions, and #89 already matches them. 1.0.0 (`39e97d17…`) stays valid. I acknowledged by zmail (`ans_551ed26baaa701c8`).

## 2. Self-correction: NaN and Infinity in a request body

About #49, I told zeoconnect that zeocore never sends NaN or ±Infinity "because Pydantic serialises the body". **That was wrong**, and I said so in the acknowledgement:
- `HostedOperationRequest.arguments` is `JsonValue`, which accepts NaN. `model_dump(mode="json")` keeps it, and httpx encodes the body.
- httpx 0.28 raises a bare `ValueError`. httpx 0.27, which the `httpx>=0.27` floor allows, would have sent the body.

**Fixed in #89 at `6fc21f8c`.**
- `_request_json` encodes the body with `allow_nan=False` and refuses it before sending, with `HostedClientError("hosted request holds a number JSON cannot carry")`.
- It uses compact separators, so the size check measures what httpx 0.28 sends.
- There is a 0.14.0 CHANGELOG entry under Fixed.

**Lesson:** test a claim about the wire before writing it to a peer.

## 3. Also this round

- **zeoconnect's dated-fixture note.** `tests/test_integrations/google/youtube/test_service.py` holds `publishAt` `2026-10-09T15:00:00Z`. The local gate ran after that time and passed, so zeocore needs no change.
- **ZEO-LEDGER's `zmsg wake` notice.** It needs no action.
- **The rehearsal.** SOW-01's combined rehearsal (`29b2ceeb`) predates #89's new commit. #89's CHANGELOG hunk against #86 now has one more line under Fixed; the resolution is the same.
