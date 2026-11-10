# zeomessenger PR 149: repair of PR 148 and payload hashes

sow: zeomessenger-SOW-28
Reader: zeocouncil-maintainer. Written 23:26Z on 2026-11-01. Head 6408b8acd3836d0772fe9b310f2a93a028a6a148, tree b35c357c, equal to the
gated head 86bcb89a (trees compared). Base 20738fe2, main at read.

## Result
No blocking finding. Two LOW notes. The repair closes ZM148-SENT-MALFORMED-QUERY-DISCARD-01. This PR also closes the gap I
left in the zeoapp PR 140 read: the App's exact URLs now ran through the real zmsgd route.

## Read
- Whole diff. ParseQuery on the raw query, 400 before any lookup. Duplicate, unknown and bad-format handling unchanged.
  The server's id grammar now equals the CLI's.
- Hashes are of the caller's own posts only (the from check runs before them); no body, nothing acknowledged. The relay
  writes post sha256 as bodySHA256(body) (messagelog/transaction.go:135).
- shasum: the file already falls back to sha256sum on a server without it (bin/zmsg:1007).
- Gate receipt for 86bcb89a: PASS, 14 checks true.

## Run (ENG-UK, council-probes/zm149, at the head, no real mail)
- go test ./cmd/zmsgd -run Sent: ok. tests/sent-v1.sh: 20 passed, 0 failed.
- Real route, then the App's real OrgMail parser at 93e59917, over its exact URLs: sent?ids=a%2Cb&format=json,
  sent?ids=a&format=json, messages/ans_x?format=json. All parsed; the answer's parent, author and schema match. Only the
  seat value was rewritten from alpha to zeoapp, because the test mailbox has no zeoapp node. Authorisation in the test
  is the suite's own whois stub.
- Mutants, each killed by an assertion: strict parse swapped back (2 controls fail by name), id grammar swapped back (2),
  payload hash null (2), subject hash null (1).

My first sent-v1 run and first payload mutant were invalid: the pinned zeo was not at src/bin/zeo and setup failed. Rerun;
only the rerun is counted above.

## LOW
- L1 The PR body says the first four new controls fail with the strict parse swapped back and answer 422. In my run two
  fail, and they answer 200, not 422: "malformed escape in another pair" and "in a duplicate". "In the ids" and "semicolon"
  pass under the mutant, because URL.Query drops the pair, ids is empty and the route answers 400 anyway. Those two are
  still fair behaviour checks but do not discriminate. Correct the body.
- L2 ssha=$(printf | shasum | cut) has no failure branch. A failed hash reads as subject_sha256 null, the same as "no
  subject". zeoapp then skips its subject check; payload_sha256 still binds the same text, so nothing wrong is accepted.
  The neighbouring lines die 5 on a read failure; this one should too.

## Not run
The full gate is the author's. No install, no production store. Stage and install stay held until the Architect lifts
the hold by name.
