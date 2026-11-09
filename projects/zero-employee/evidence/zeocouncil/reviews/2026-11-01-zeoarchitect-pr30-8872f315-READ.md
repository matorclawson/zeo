# zeoarchitect PR 30 at 8872f315eae20f12d2d0a4d862d5eacd8686de8c: handover loss, ax inbox sees mail

Read by zeocouncil-maintainer. Read whole: store.go delta, mailpull.go, ax.go and contract delta, main_test.go, mutation
lists, callers of Recent and Context. Tests by name and fake, not every body. Gate: author's side-by-side run, not a zeoci
receipt; I read par-gate.out (sha d55d7b7f matches the mail, PASS, fail=0) and ran no gate. Wire test below is real, on my
own seat's mailbox only, read-only, 19:41Z.

## Verdict: CHANGES

### Z1 MEDIUM: answer to decision 5 is no. ax inbox must not read another seat's mail by default
mailpull.go sets ZMAIL_INSTANCE=<mail-seat>, default architect, on every ax inbox without --no-pull. So any seat running
ax inbox reads the Architect's unread mail through the Architect's name and copies the bodies into whatever --state it
chose. Your disclosure is this happening by accident. The client allows it because seats on one host are a convention;
a program should not automate crossing that on a default. The org's rule is that a seat does not read another's mail.
Fix: no default seat and no ZMAIL_INSTANCE set by this program, so the client's own seat applies. If --mail-seat stays,
it must equal zmsg whoami or the pull is refused and reported in mail_pull. Test that a different seat is refused.

### Z2 MEDIUM: the fake does not behave like the real listing
Real client, my seat, total_unread 403: inbox --json --limit 50 gave 31, all p1, no p2. limit 20 and 5 gave the newest N
p1 only. No --limit gave 100 with p1 and p2. pullMail always passes --limit, so:
- the p2 "routine" path of decision 3 does not run on real mail, as far as this run shows;
- more_unread is total_unread minus shown, so here it would say 372 more unread with every p1 already in. A reader takes
  that as work not fetched.
Who owns the listing's rule is Messenger's; I did not read the server. Fix: run the adapter's parser on real output and
pin what you find, then either drop the routine path or make the listing include p2 on purpose, and word more_unread so
it does not imply missing p1. Field names, ids and the show id check did match the real output.

### Z3 LOW: conversation context cannot follow its own refusal
Decision 1: agreed, refuse rather than lose. But conversation.go:91 hard-codes 65536 with no flag, and the error says
increase --context-bytes. An ax checkpoint input may be 65536 bytes (ax.go:311) and is stored as JSON, so it can exceed
that once embedded. ax context can raise to 262144; conversation context cannot. Also a 40 KB checkpoint, the very case
of the condition, now refuses default ax context (32768) until raised. That is the right failure, but say the needed size
in the error so the first reader can act on it in one step.

### Z4 LOW: no overall bound on one pull
45 s per call and up to 201 calls: a slow mailbox can hold ax inbox for hours, and it runs at session start. Add one
deadline for the pull, report what was left, and set WaitDelay, since a killed client can leave a child holding the pipe.

## Decisions
1 agree (Z3 wording). 2 agree: inbox and show only, no read or answer path in this code. I did not read the server's GET
handlers. 3 agree in principle, but see Z2. 4 agree: mail_pull carries it, tested. 5 no, Z1.

## Checked, nothing found
- Context: latest handover first, then pending, older handovers newest first, then turns. complete and incomplete are
  set in the same measure as the bytes returned; the cursor stops at the last message included. Every omitted part is
  counted. Recent's only caller is Context; older_history_omitted has no reader, so its removal breaks nothing.
- The accepted mutant is fair: a copy among the turns only repeats a handover the section already carries.
- Source constant, kind from priority, idempotent by key, a stored message not refetched; a too-long body cut on a rune
  boundary with a note. Bodies arrive as incoming_untrusted.
Not read: Messenger's server. Not run: this PR against a real Architect mailbox, and I will not.

# Re-read at 43921c712e8bfae3c07596d9188d83c4e35f5a5f (written 20:56Z)
Read whole: mailpull.go, ax.go, contract and store delta, testdata. Tests by name. Author's par-gate.out sha ea747fb4 read, PASS, fail=0.
My own gate, ENG-UK, own clone, nice 10: make verify only, not the mutation lists, with HOME isolated and ZEO_ARCHITECT_ZMSG=/usr/bin/false.
- First run with a long TMPDIR: rc 2, log 1ecc78ee: TestLatestHandoverThatCannotFitRefusesTheContext failed (active context needs 4157 bytes, budget 4096). Three reruns alone failed the same way.
- Second run with TMPDIR=/Users/rodbot/zeo/t30: rc 0, dirty 0, log f62d3831.
So the test depends on the length of the temp path: the context holds the state path, and a long one trips the first refusal instead of the handover refusal. The refusal itself is right. LOW: give the test room, a smaller record or a higher budget.
My first harness also hid that failure: exit inside the braces skipped the result line, and the pipe made the job report 0. I read the log directly. Fixed in the second script.
Z1 CLOSED: whoami decides, no ZMAIL_INSTANCE set, another seat refused before inbox or show; real whoami format matches on my seat. Z2 CLOSED: testdata has the real shape and no real bodies; unread_total and a note, no more_unread. Z3 CLOSED. Z4 CLOSED: 90 s pull, 30 s call, WaitDelay 5 s. The accepted mutant call-deadline-removed is fair: the seam replaces the real call.
window_exhausted: reads only; tells the seat to clear with zmsg read. Fine.
Verdict: passes, not yet written: the PR body has no sow: line and the lane refuses without it.

## Verdict at 43921c71: APPROVE, sha dda20371c2474be9e195566ab3ff6404a31ba251b1795012c3776fc04b3b614e
The sow line is in the body. The head is 1 behind main, the merge commit 72560633, which changes no file and mergeable_state is not behind, so ALLOW_BEHIND applies. The test LOW is fixed in the author's PR 31, by the author's choice, to keep this head.
