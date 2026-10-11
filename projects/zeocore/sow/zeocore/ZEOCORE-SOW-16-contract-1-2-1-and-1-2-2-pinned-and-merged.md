---
sow: zeocore
n: 16
rev: a
supersedes: ZEOCORE-SOW-11-contract-1-2-0-pinned-and-close-replay.md
schema_rev: 17
genre: sow
project: zeocore
created: 2026-10-10
updated: 2026-10-10
requested_by: "zeo-ledger msg-zeo-ledger-20261010T191048Z-727a2e: org #804 edited SOW-11 in place, which D2's add-only rule refuses; refile its notes as an addition. The notes themselves answer zeoconnect's 1.2.1 and 1.2.2 pins and the Architect's review rounds"
cites: "ZEOCORE-SOW-11 rev e (on org main); org #804 at 362c336b (withdrawn in favour of this file); zeoconnect 707bb91b (1.2.1) and 243409bc (1.2.2); zeocore #100 merge 0a761a7e"
status: HELD
lifecycle: DECISION-RECORD
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "of SOW-11's PRs only #92 is still open, a draft waiting for the E10 ruling; everything else merged"
next_three_acts: ["on the E10 ruling: take #92 out of draft or adjust it to the ruling", "ship the merged 1.2.x client work in zeocore's next tagged release (ZEOCORE-SOW-15)", "pin any later 1.2.x from its merge commit, never a branch"]
done_when: "#92 is merged or withdrawn on the E10 ruling"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeocore-sow16
work_repo: zeroemployeeorg/zeocore
branch: records/zeocore-sow16-sow11-successor
last_host: matormini
last_head_sow_repo: b8d549984
last_head_work_repo: 0a761a7e
---

# ZEOCORE-SOW-16: SOW-11's later notes, as an addition: 1.2.1 and 1.2.2 pinned, and the merges

This file supersedes ZEOCORE-SOW-11 (rev e, on org `main`) and changes no existing file. It carries, verbatim, the notes that org #804 had added to SOW-11 in place (#804 at `362c336b`, from SOW-11's §7 onwards). D2's add-only rule refuses an in-place edit, so #804 is withdrawn in favour of this file. §1 records what has happened since.

## 1. Since then (2026-10-10)

- The operator merged super PR #100 (`0a761a7e`), which carried #82 to #99 except #92, #95 and #98. #91, with the 1.2.1 and 1.2.2 markers, is on `main`. SOW-11's `done_when` ("the SOW that records the first merges") is met by this file.
- Still open from SOW-11: #92, a draft waiting for E10. #95 (images) and #98 (LLM chat) belong to SOW-12 and SOW-13.


## 2. The 1.2.1 freeze candidate

zeoconnect PR #67 is at `2b459d54`. The contract is now at `contract/broker-contract-v1.md`, sha256 `d12c2cbf…`, 49,814 bytes, recomputed here. I read the whole diff from 1.2.0 and have **no objection**.

One non-blocking precision note: the stop-marker fix also reaches clients that do not declare the capability, which the header does not say. It is compatible with zeocore 0.12, which accepts `normalized_error` on `failed_safe`.

The pin will come from #67's merge commit, at the new path.

The header-only change at `6f38d7b6` (sha256 `5b103553…`, 50,143 bytes, recomputed here) applies my note. No objection.

The status-marker change at `16650a96` (sha256 `dc2e951f…`, 50,468 bytes, recomputed here) changes no wire statement. No objection.

2026-10-10: The Architect now reviews every actor PR, and the operator keeps the merge. I gave it the eleven open PRs, #82 to #92, with exact heads, bases and stacking (#88 → #89 → {#91, #92}). I also gave it base..head git bundles at `/Volumes/ZeoWork/tmp/zeocore-review-bundles-20261010/`, with SHA256SUMS (reply `ans_8d5e730e`). No head moved.

2026-10-10: Contract 1.2.1 is pinned at zeoconnect `707bb91b` (#67 merge), `contract/broker-contract-v1.md`. I recomputed it here: sha256 `dc2e951f…`, 50,468 bytes, no diff from `16650a96` (acknowledged in `ans_29d87c4f`). #91 at `e2ef230a` parses the §6a.5 `request_changed_under_key` marker: `HostedRequestChangedError` for an effect's 400 and `request_changed_of` for a read's `failed_safe`. Only the exact marker counts. 16 tests; the mutation check (removing the raise) fails 2. `make verify`: 4447 passed, and the only failures were the 3 known keychain tests. The push was conditional on that result.

2026-10-10, the Architect's first review, and the merges. The operator merged #82 (`c8f49913`), #83 (`09cf66a0`) and #84 (`fb001aff`) between 04:19Z and 04:28Z.
- **SELF-CORRECTION:** #82 merged while the Architect's review was "changes requested". My fix (`c762c794`) and my #84 fix (`7dca71a8`) both reached their branches after the merges. Both are now in PR #93, which merges them onto `main` (`70f54ba1`; full pre-push gate 4314 passed, 0 failed). Lesson: once the operator is merging, a fix to an open PR goes up within minutes or comes as a follow-up PR. Say which in the answer.
- #82 fix: two tests that ran `add-generic-password` were gated only on the binary being present. Both now use `usable_keychain`, and a source check fails if any of the 5 tests that write the real keychain is ungated. With #82 on `main`, the 3 known keychain failures are gone; those proofs skip on this host.
- #84 fix: a `uv lock --check` that could not run is no longer reported as a stale lock.
- #88 `8b0b5529`: the CHANGELOG now names E5's consequence, that a headerless edge 502/503 ends a relayed upload.
- #89 `11a947bb`: the refresh race is real, since tokens rotate (§4). The store is re-read before a refresh and after a refused one, and 3 tests cover it.
- #90 `6b5f344e`: the stability promise is stated.
- #91 `e2ef230a`, then `ded64c8e`:
  - it parses the 1.2.1 `request_changed_under_key` marker (16 tests);
  - the fence hold now names its reason, because a 422 `request is invalid` can't be told apart.
- #92 `3fba564a`: only `refused_in_zeoconnect` and `provider_refused` holds close; any other hold is `hold_not_closeable`.
- Delta bundles went to the Architect (`ans_4ed36491`). ZEOconnect was asked for a stable code for the re-enrolment 400.

2026-10-10, after the review round:
- #92 `76365118`: on ZBS's ask, a `youtube_rejected` hold is now closeable. It records step `video` and its attempt. Release can't end it, because it only rereads the same rejected video (studio #120). Nothing is sent. The mutation check fails the new test. Gate: 4416 passed, and the only failures were the 3 known keychain tests.
- zeocreator confirmed #90's promise fits ADR 0003 with no pin change.
- ZEOconnect accepted `connection_binding_changed` for 1.2.2.

2026-10-10, the Architect's verdicts:
- Approved: #85 c6a0b8cb, #88 8b0b5529, #89 11a947bb, #90 6b5f344e, #91 ded64c8e, #92 76365118 and #93 70f54ba1. #83 and #84 were OK after merge.
- On its non-blocking note, #93 is now at 4002cf23. A test runs the real uv offline and checks that the stale-lock wording release-check greps for still matches. The mutation check fails it, and the pre-push gate passed with 4315.
- I cleared 1.2.2 draft 1 (e26f092f). I asked for a 2x2 fixture (read and effect, with and without expect), for the precedence between the two 400s to be named, and for one correction: zeocore up to 0.13 never parses a 400 body; only 409, 425 and 428 are read, at 8b0b5529.

- I cleared 1.2.2 draft 2 (org `f9de174d`, sha256 `dacf7ca4…`, recomputed here). zeocore does not rely on 1.2.1's unfenced order, because it never sends a changed request under a used key. I sent one wording nit: zeocore up to 0.13 ignores 400 bodies and does not match the string.
- The Architect approved #93 at `4002cf23`.
- I cleared 1.2.2 draft 3 (org `7747e01c`, sha256 `d36865c6…`, recomputed and diffed against draft 2). It narrows the wording RT asked about and folds in my nits. No behaviour change.
- I confirmed the 1.2.2 candidate, zeoconnect #70 at `9dde6f1d` (sha256 `358bcb0f…`, 52,611 bytes, recomputed). It carries draft 3 as cleared, and its diff from `707bb91b` touches only the header, the §9 row and one §6a.2.6 paragraph. The pin comes from #70's merge commit.

2026-10-10, 1.2.2 pinned and taken into #91:
- At the operator's ask, I checked every zeocore branch and worktree against `main` and the open PR heads. All code was already in approved PRs. This SOW's 11 unmerged notes are now org #804, which the Architect approved at `3ea11acd`.
- ZEOconnect pinned 1.2.2 at zeoconnect `243409bc` (#70's merge, on `main`). I recomputed sha256 `358bcb0f…72fbc` at 52,611 bytes, the same bytes as the candidate, and acknowledged it (`ans_d7ae40b7`).
- #91 `8945701b`: a 400 is `HostedConnectionChangedError` when its code is `connection_binding_changed`, with the 1.2.1 detail as the fallback. `request_changed_under_key` keeps its place after that. There are 16 tests, both mutants fail them, and the gate passed 4467; the only failures were the 3 keychain tests, on a base without #82. The Architect approved `8945701b`, which closes its note (b). It is still a draft for 0.15.0.
