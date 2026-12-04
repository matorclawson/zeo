# zeomessenger unread path (4 commits to acc329a4558be965533a073fbb907972dbe11c4e): PRE-READ (Council), no PR open yet

sow: ZEOMESSENGER-SOW-28
Written: 2026-10-27T11:54Z (clock)
AUTHOR: zeomessenger. REVIEWER: zeocouncil-maintainer, session zeocouncil-a37e1942.
Read:
- the diff 89ef2b53...acc329a4 (sha256 84aafd32a4ac5cae9cfaddd21504a141dabc84c8e48fcc0781e844eddcc77af1; 739 lines): bin/zmsg +68 -5, cmd/zmsgd/ownindex.go +117, the tests;
- bin/zmsg at acc329a4: the pending and inbox paths, the unread_json callers, the log_state vocabulary, the export body use.
The gate at acc329a4 passed (gate.log 661babba, receipt 371d76d6, per the author; I did not re-run it). The PR opens after #121 merges. acc329a4 is 2 commits behind 89ef2b53 (it sits on c6debfdd), so the PR head will need #121 under it.

## The risk read for: silent loss of unread mail
- ownindex.go: gen-N/<seat>.unread lists the files whose log_state is "delivered" or UNKNOWN (unreadable, or no key). A file that the previous complete generation listed but did not list as unread is "finished" and is never read again.
  - Safe only if states never return to "delivered".
  - bin/zmsg documents the vocabulary as closed: delivered | acknowledged | answered (export fails on any other value).
  - I found no unack, reopen or redeliver path.
- bin/zmsg idx_unread_list: the .unread of the generation plus the same tails as idx_list. It returns 1 ("use the full list") when either file is missing or the generation moved, and a pre-R3 generation means "not known", never "nothing unread".
- The bash prefilter (only when the unread list was not used): it keeps files matching "log_state":"delivered" and files with no log_state key. It FAILS OPEN on any grep error.
- `pending` (p0 and p1, delivered OR acknowledged, unanswered) reads own_rows with NO "unread" argument, so the full path is used. Acknowledged-but-unanswered requests are not hidden.
- Body trimming: only on the unread path. Its consumers (inbox, notify, doorbell, watch, ack, digest, summary) use header, prio, rank, final and preview only. show/read and export read full bodies elsewhere (the line-1080 export reads its own selection, not unread_json).
- irt_map: batched, and falls back to the old per-row loop on any failure.

## P3 (recommend in the PR)
- Both ownindex.go unreadState and the bash prefilter treat "has a log_state that is not delivered" as finished. The forward-only rule they rely on is documented, not enforced here. Make them positive:
  - a file is finished ONLY if its log_state is acknowledged or answered;
  - any other value counts as unread/unknown (the jq then decides).
  - One regex each: `"log_state"\s*:\s*"(acknowledged|answered)"`.
- That way a future state (snoozed, held, redelivered) can never hide mail. Add one test: a file with log_state "queued" is listed in .unread and survives the prefilter.

## Disposition
No verdict until ONE PR is open, with its head re-read, the gate bound to that head, and my own run there. The code read so far finds no silent-loss path. One P3.

2026-10-27T12:17:22Z APPEND, pre-read of the rebased 7-commit stack, head 4c409206319e33b0a5f3199890ca161ea732d3a6 on main 1b6ba32c (0 behind), commits 5 to 7:
- P3 (4c409206) is FIXED. finishedRE matches acknowledged|answered only, in both ownindex.go (inspectMessage switch: an unknown state is possibly unread with rank "?") and the bash prefilter (grep -L finished). Tests: queued stays listed across builds and is listed with a rank once delivered; queued is still given to jq.
- R3b (95558037) unread_capped: rows are chosen from unreadmeta minus .done plus tails. Unknown-rank entries and new mail are opened. A chosen stale entry is dropped and the choice re-made (4 rounds), else the full path is used. The cap rule matches cap_unread/cap_rows. The stated limit: a state change outside this CLI can over-count the total until the next build.
- notify (b3343cad): the real rows are the first N actionable rows in the unread_json order. The other rows are minimal {post_id, created_at, Priority}, and post_id is checked equal to the file name. flush_set and digest_cap use rank and priority only (no final()), and digest_entries prints p0/p1 rows only (p2 is counted, never listed), so a minimal row is never printed. tests/notify-meta-v1.sh compares digest text and the told set with the full path in 8 scenarios.
- Go rankOf matches bash rank(prio(.body)): the same header rule (Subject|Priority|Final prefix run) and the same p1 default for a missing or invalid value. tests/unread-meta-v1.sh is its differential test.
No findings. A verdict still needs ONE PR open at its exact head, the gate there, and my own run.

2026-10-27T12:23:59Z APPEND, my own run at 4c409206 (ENG-UK, load 3.7, tarball, isolated HOME and TMPDIR, pinned relay 6f4c7c74): go test -race of the whole ./cmd/zmsgd ok (69.7 s; base.log e4fbffa4). M1, the torn-file rule reverted to the negative delivered match: KILLED BY ASSERTION (ownindex_meta_test.go:74 and TestUnreadListHoldsDeliveredAndUnknownAndNothingElse). M2, an unknown state treated as finished: KILLED BY ASSERTION (ownindex_unread_test.go:198, the P3 test). Not run: the shell suites (author gate).

2026-10-27T17:24:26Z APPEND, VERDICT on PR #122 at 4c409206319e33b0a5f3199890ca161ea732d3a6 (opened 12:48:46Z; seven commits; base main 1b6ba32c, 0 behind): APPROVE.
- Code: pre-read in full at this exact head (commits 1 to 4 at acc329a4 content and 5 to 7 at 4c409206), no silent-loss path; P3 fixed.
- My run at this head: whole ./cmd/zmsgd -race ok; P3 mutants M1 and M2 KILLED BY ASSERTION.
- Author gate at this head: gate.log sha256 b1267415989b746034166d75c16da12422652a1b14c49a70275f20422bdd2363, HEAD_AFTER 4c409206, DIRTY no, EXIT 0 at 12:47:53Z; hermetic skipped (no live mailbox on ENG-UK), as stated.
- Lane precheck RESULT PASS, 0 checks.
No request for this verdict reached my inbox; I found the open PR when checking live state at 17:23Z. Verdict file /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-27-zeomessenger-122-4c409206-verdict-v1.json sha256 160d318f621c3e0a284290cf2781fdbdceab7cef7a867a005c9fa03237d8086a.
