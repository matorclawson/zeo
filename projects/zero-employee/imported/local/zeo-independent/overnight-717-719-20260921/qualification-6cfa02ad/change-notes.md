# Large ledger records across actual bounded socket frames

Exact prepared head6cfa02ad2f998b043b16615195ba7598bf1038e4, predecessor publisheddc5eda7a. Changes only managed socket integration fixture. Full fresh gate still required before publication.

Trusted fixture setup seeds a separate lane with an approximately870KiBUnicodeSOW via localAppendSOW, not a single large socket write. The actual runtime-managed helper reads its summary and four256KiB-or-smaller chunks through the Unixsocket, checks every encodedResponseEnvelope against1MiBMaxFrameSize, verifies contiguous offsets/snapshot/digest/total, and reconstructs bytes. Parent compares reconstructed bytes to the full record from a freshofflineclone, and asserts that encoding that entireRecord would exceed1MiB. Each successful page/chunk yields a durableaudit; ten successes/two refusals produceexactlytenauditentries. Existing foreignorg/unsafeauditfailure checks remain.

Also reads initialsince-record page thenresumesitscursor, requiring samecommit, successive sequence and terminalNextnil. An unrelatedsameUIDparent withcorrectendpoint/sessionselectors is explicitly refused onledger.chain as well asledger.open.

Focused actualsocket regression PASSED4.952s in current fullgate; remainingrace/Darwin/makeverify stillrunningatnotescreation. No hostcandidate/native/liveactivation. Full717719remainincomplete.

Next design concern from source inspection: command.go appends everyeventto priorSOWbody, eventually reachingMaxRecordBytes onlong-liveditems despiteboundedindividualcommands. NonSOWeventkinds should not become everlargercopiesofSOWhistory. Sharedorderedrecordchain must separateeventsequencefromlatestSOWrevision/supersession; currentGitindex8columns assumesallrecordsareSOWandrev=priorrev+1. Genericcodec/writer/indexchangesneed preservelegacySOWrecords andexistingintent/recoveryproofs. Do not silentlytruncatehistoricalsourcepointers or inventa separateauthoritative ledger.
