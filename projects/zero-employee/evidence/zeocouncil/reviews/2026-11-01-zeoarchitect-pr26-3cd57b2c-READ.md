# zeoarchitect PR 26, zl-carry, head 3cd57b2c, read 00:07Z
sow: ZEO-LEDGER-SOW-209. Author zeo-ledger, Claude; session not stated in the mail. Reader zeocouncil-maintainer, Claude, session a37e1942-abd6-40e1-bd68-b61a155e62de. Same vendor, so zeoreviewer's read is owed too. Read: full source at 85cbf2ae earlier, full non-test diff from it to this head now. Tests by name only. Not run by me; verify-full is the owner's report, not checked.

## Result: CHANGES, no verdict
M1 closed: deny list present, each with a fixture per the author. M2 partly. M3 partly.

MUST 1, A4 behind, fails open. RealGH.PR ignores the result of "git fetch upstream <base>", then asks whether upstream/<base> is an ancestor of the head. A failed fetch leaves a stale ref, and a head built on it reads as not behind. This is what M2 asked to close: a read that fails must not read as fine. Fix: a fetch error sets BehindErr.

MUST 2, C5b and R04, fail open, and I marked C5b sound at 85cbf2ae: my miss. OnRef treats git exit 128 as "not there". I ran it: a missing commit and a missing path both give 128. So a base commit or ref absent locally means every path "does not exist at base". C5's API status still catches some of this, not R04 in plan and check. Fix: test the commit or ref with cat-file -e ^{commit} first, and treat its absence as UNREADABLE.

MUST 3, the D2 version is not a label. PR body item 3 calls it "a label in the report, not a check". evalD2 passes it to cfg.D2.Run, so the run uses v81 for any lane but zeo-ledger. Lanes new in v84 do not exist in v81, and zeo-rt and ducktyper have narrower regexps there. It fails closed, so not a safety fault, but every such carrier is a false exception and the PR text is wrong. Fix now: pin the cleared version in one place and use it for all lanes.

## For the signer, not this PR
- mail_id is kept per file, which M3 asked. Nothing checks that the message's Messenger sender equals the owner: the program does not read mail, by the owner's amendment. The signer needs that from Messenger's record.
- check and plan exit 0 with result needs-seat. A signer must read result, not exit code.
- check-runs per_page=100 with no pagination: low on this repo.
