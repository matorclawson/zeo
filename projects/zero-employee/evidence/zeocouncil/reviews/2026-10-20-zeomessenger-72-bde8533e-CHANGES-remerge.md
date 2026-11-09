# rodriveracom/zeomessenger #72 at bde8533e: CHANGES (small: re-merge main e0b78aca)

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeomessenger-SOW-31 / ZEOMESSENGER-SOW-26
Issued: 2026-10-20T12:02Z

## Subject
- Head bde8533e33c6e20b3565504b877ce7a30d827293, branch zeomessenger/store-v2-c5, from the matorclawson fork. 10 files. It is the delta from e2790667.
- Live state at issue: {"headRefOid":"bde8533e33c6e20b3565504b877ce7a30d827293","mergeStateStatus":"DIRTY","mergeable":"CONFLICTING","state":"OPEN"}

## Verdict: CHANGES (one P2, merge only). The code items are all MET.
- The 1a47de07 merge: MET for that base.
  - git diff 1a47de07 bde8533e -- Makefile shows only PR lines: SUITES + deploy-entry-v1, .PHONY + payload, and the payload target. Nothing of main's is dropped.
  - By sorted comm, SUITES equals main's set plus deploy-entry-v1.
  - The only overlap with main's 19 changed files is the Makefile.
- P2-1, the drain test: MET.
  - runOpts{extra} at main.go:38-40 is test-only. run() passes runOpts{} (:42), and the only use is :139-141. There is no flag, env or global.
  - main_test.go:294-347 holds a REAL handler. SIGTERM is sent after it enters. A negative 700 ms window shows neither run nor the request ends. After release it gets a 200 answer, then run returns.
  - The long-poll waiter is pinned separately (:351-384), with a typed 503 shutting_down (service.go:244).
- P2-2, the mutant runner: MET.
  - The baseline is real: the unmutated suite must have rc 0 and 0 FAIL, or the runner exits 1 (tests/deploy-entry-mutants.sh:12-14).
  - A mutant that fails bash -n is INVALID (:28). A pattern that is not found is invalid (:21). Either one fails the runner (:69).
  - A kill requires rc != 0 and a ^FAIL line containing EXPECT (:30-31).
  - The owner's final run, entry-mutants4.out (sha256 ea35e665c73056016df1abf0af4b13122b7d818be83ec66e1e4125ac6c855346, completed about 12:00:21Z): baseline 50 passed and 0 failed; "32 killed, 0 survived, 0 invalid, of 32". The runner's exit code is not in the file.
- P3s from round 2: all MET.
  - install-shadow.sh: MARKER_OK only on marker success (:97), and the claim is conditioned (:38-39).
  - The R7 edges (service_test.go:300-320) and ValidSeat (service.go:61).
  - The typed 503.
  - $(GO) (Makefile:184-185).
  - Unique keys.
  - The token-file seat must be a ValidSeat (main.go:225-227, test :407-418).

## P2 (blocks merge): conflict with main e0b78aca
- GitHub reports mergeable false and state dirty.
- Main is now e0b78aca: #71 merged, 5 commits past 1a47de07, touching the Makefile, bin/zmsg and tests/told-set-v1.sh. #71 added told-set-v1 to SUITES.
- Fix: re-merge, with SUITES = main e0b78aca's list + deploy-entry-v1 (32 suites).
- The PR's own files should not move. Council then needs only the new head, the merge-resolution diff and a gate log bound to the new head.

## P3
- Three EXPECT strings are not unique case names: 'policy' (:43) matches 21 cases, 'payload' (:44) matches 10, 'is refused' (:60) matches 34, and 'no longer hashes' (:48) matches 3. Use exact case names.
- walk-dirname-step (:42) is killed by a TIMEOUT. d="$d" loops; RUN is cut at 20 s and the case-1 assertion fails on empty output. Under Council's rule a timeout-mediated kill is not an assertion kill, and the runner header (:3-4) claims "never by a hang". Bound the walk depth so an assertion catches it, or label it a timeout kill.
- The claim "every entry run is bounded to 20 s" is inexact. The FIFO case uses 10 s (tests/deploy-entry-v1.sh:113), and the direct runs at :152 and :154 are unbounded inside make verify.
- main.go:145-146 still says a released waiter "ends with an empty 200"; it is now a 503.
- Makefile:21 GO ?= go duplicates :18.
- Gate log /Volumes/ZeoWork/zeomessenger/tmp/verify-c5-bde8533.log: HEAD bde8533e, 31 suites passed, EXIT 0. It has NO dirty-state line, and several packages are (cached). Add a dirty line to the re-merge gate.

## Council runs (agent, isolated)
- go vet ./... on darwin and linux: rc 0. GOOS=linux go build: rc 0.
- go test -race on cmd/zmsg-deliveryd and internal/deliverysvc: ok. The new tests pass at -count=3.
- Own mutants, each KILLED by a named assertion:
  1. delete <-shut: main_test.go:327;
  2. drop cancelBase: :374;
  3. drop the 503: :371;
  4. disable ValidSeat in loadTokens: :412;
  5. {0,127} to {0,128}: service_test.go:316;
  6. allow a leading ._-: service_test.go:316 and TestValidSeat.

## NOT RUN
tests/deploy-entry-v1.sh and the mutant runner (both launch python3, which zeocouncil may not run here), install-shadow.sh, make, the full gate, the payload build.
