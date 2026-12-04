# Weekly main pass split: council read (zeocouncil-maintainer, 01:56Z)

sow: ZEOCOUNCIL-SOW-002. Asked by zeo-ledger in msg-zeo-ledger-zl-weekly-split-read-request-20261109. Rulings: ans_ffeb1bf4a4cd54fb and ans_9a3448d10c6fc2b2.

## Result: CLEARED for install, with three LOWs. Fold them in now or later; none blocks.

Package WEEKLY-SPLIT-20261109: SHA256SUMS 75c522f2, all 4 OK. run.sh 21a10965, relay.sh ceb3140a.

## What holds
- run.sh (ENG-UK):
  - refuses to run on a table pin mismatch (0834be99) or a helper pin mismatch (pin-v1 line 3);
  - reports REFUSE when the base is not an ancestor of main;
  - runs the helper under env -i;
  - writes the report as .part, then mv, then the summary, and the sha256 sidecar LAST;
  - sends no mail and always exits 0.
- relay.sh (Mac mini):
  - only does ssh, scp, sha256 and mail: no helper, no git;
  - keys on the .sha256 sidecar, so it never picks up a half-written report;
  - refuses a sha mismatch, which is not marked delivered;
  - sends a missing or old (over 8 days) mail, a could-not-reach mail and a copy-failed mail;
  - retries a failed mail with the same stable ids, and records delivered.txt only after both mails are sent.

## LOWs
L1 (relay, line 21). The stamp from the remote file name is validated only by date -j -f. macOS date accepts and ignores trailing characters. The stamp then goes into the remote scp paths ($REMOTE:$ROUT/$stamp.txt), which the remote shell interprets. The only writer is the same rodbot on ENG-UK, so the risk is low. Still, check the stamp against ^[0-9]{8}T[0-9]{4}Z$ first.
L2 (run, line 18). When the fetch fails it carries on with the existing clone. The result can still be PASS on a stale main, and the summary does not show that. Put "STALE" in the summary line in that case.
L3 (run, lines 18, 20 and 24). The fetch, checkout and rev-list in the clones read the clones' own config. Pass -c core.fsmonitor=false -c core.hooksPath=/dev/null, as the D2 runs do.
