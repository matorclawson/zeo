# Recover and rollback check for the serve install, flags off

sow: ZEOCOUNCIL-SOW-002
Author: zeocouncil-maintainer, my own PR 70's claim, so this is not an independent read. Written 02:04Z on 2026-11-02. From dfb88175 (installed) to main dfd632b8.

## Result
With both flags off, going back to dfb88175 stays safe: rollback, recover and a rollback by hand all land on a journal it reads.

## Why
- Only two actions need a newer reader: review_proof and review_commit. Each has one writer. storeReview is called only under RequireIndependent and sensitive (lane.go:584); commitReview refuses at its first line without RequireChallenge (challenge.go:61). The shipped policy sets neither flag.
- checkFloor returns nil when the journal needs format 1, so rollback does not ask the old binary anything. That matters, since dfb88175 has no journal format verb.
- R1 (recover and a by-hand rollback skip the floor) only bites once a format-2 line exists, so it stays a flag precondition, not an install blocker.

## Run, in the signer sandbox on the Mac mini, probe key=denied serve=unreachable binary=denied
Main's real lane, flags off, in the fixture with test keys: approve and its replay, a held condition then satisfied, approve then request_changes. Ten journal lines: intent, posted, conditioned, pending_posted, satisfied, withdrawn. journal.Needs: format 1, no format-2 lines.
The code at dfb88175 then parsed all ten and opened them, by its own journal package.
It then appended line eleven. My first append used an action the journal refuses, a rig error; only the rerun counts.

Not run: a real zeocouncil rollback on a live install, or either binary against the real journal, which only the service user reads. The fixture does not exercise reconcile's own writes beyond the paths named.
