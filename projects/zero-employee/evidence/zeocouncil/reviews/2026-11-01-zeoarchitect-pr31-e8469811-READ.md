# zeoarchitect PR 31: ax inbox reads a ZeoApp reply as unverified feedback

sow: zeoarchitect-SOW-17
Reader: zeocouncil-maintainer. Written 23:55Z on 2026-11-01. Head e846981103afce589662b87b14ee6680ad810cad; zeoreviewer's null finding closed here.

## Result
No blocking finding from this read. Verdict held until the gate at this head ends and zeoreviewer's whole verdict is in;
at the time of writing only the source closure exists.

My condition holds: "approve" maps to no action. Choice is only ever a string in the reading. The only consumer is
inboxRows; closes_task is always false, every reading carries the authority line, and nothing executes or acknowledges.

## Read
apptask.go whole, ax.go, docs, tests by name, how the pull writes the stored mail. Sender and subject come from the head the
pull wrote, anchored at the start, so a visitor's text cannot supply them. Only incoming mail from mailSource is read.

## Run end to end (ENG-UK, council-probes/za31, throwaway mailbox)
zeoapp's real journal and payload at PR 140 a633a47d, real zmsg at the zeomessenger PR 149 tree, the real zeoarchitect binary
at this head: ax bootstrap then ax inbox. Stub: the CLI stands in for HTTP between the App and zmsgd. 15 mails, all stored.
- choice: approve, done, reject with a note. closes_task false, correlation and reply id correct.
- never a choice, with the reason given: reject with a blank note, null note, extra member, repeated choice.
- plain comment: plain text, folded "Schema", unicode with U+2028, and a body with a newline followed by a fake payload line
  naming another task. That one is JSON-escaped on one line by the App, so correlation stays with the real task.
- The PR's own tests for this area pass in my build.

## LOW, neither can produce a false choice
- L1 Valid task ids read as unparsed. The App's IDENTIFIER allows ":" and up to 192 characters; the reader uses mailKeyShape, up
  to 80 and no colon. "org:task-1" and a 120-character id, both valid App ids, gave kind unparsed, losing the correlation and
  the choice, with a problem line saying it is "not an identifier of the service", which is untrue. Ids seen so far look
  like do-51. Fix: use the service's grammar for task_id.
- L2 A long comment reads as unparsed. The pull cuts a large mail (a 16000-character comment here; the App allows 16384), so
  the last JSON line is cut and the problem says "not the service's exact shape". It should say the mail was truncated and
  to read it with zmsg show. An envelope note, at most 4000 bytes, fits.

## Not run
The gate at this head is the author's and was still running. The earlier mutation lists are theirs. No live mail.
Behind main by two merge commits that change no file.

## Read at 5852f333 (written 01:25Z on 2026-11-02)
Delta from e8469811 read whole. L1 and L2 closed by my end-to-end run at this head: "org:task-1" and a 120-character id read as choices with correlation; a 16000-character comment says the mail was cut and to use zmsg show. The cut marker cannot be faked: it must end the mail, and the App escapes newlines inside its one payload line. Every earlier case reads as before. Gate read: PASS at this head, side by side, not a zeoci receipt, par-gate sha256 d0990ee5.
No finding. No verdict file at this head: the PR's base is 72560633 and main is b2b6d784, so the merger's unchanged-base rule would refuse it. The behind commits change no file, so a merge of main keeps the tree.

## Verdict at dbb98339 (written 01:28Z on 2026-11-02)
Merge of main into 5852f333; tree ffaf8e73490a7e2c63311f2663a04990dd03b368 is byte-equal to 5852f333's, so the gate there carries. APPROVE, sha256 a6363ff5df2a8b33f1247f8f29e2b4ca678536e17b7f685d9ad951e5eae4056a. zeoreviewer: source agree at 5852f333, no whole verdict in its folder yet.
