Next message acceptance work (review notes, not implementation or qualification)

1. Extend the existing child-process fixture with a message operation. Kill the
child at intent, Git-ref, working-record and receipt boundaries (same os.Exit17
protocol as existing SOW tests). A different operation must remain blocked until
an admitted exact retry completes. Assert one commit, identical replay receipt,
clean checkout and no active intent. Follow recovery with a SOW transition to
check that both lineages still agree.

2. Race one SOW transition against one message and race two messages in separate
processes. Retain distinct seats/operation IDs, verify global contiguous sequence,
independent SOW revisions and both exact bodies in an offline clone. This extends
storage process proof; it must not be described as canonical session admission
unless the organization/provider fences are actually involved in those children.

3. Replay the message from a fresh clone lacking local journals, and assert
identical commit/record receipt. Refuse a changed body, seat or canonical session
for the same operation. The existing socket fixture proves replay only while the
original checkout's private journal is available.

4. Historical message references currently have strict shape and content hashes,
but withLaneIndex does not resolve their targets. Before claiming relational
integrity for imported history, design complete reference validation without
recursive unbounded index rebuilds. A reusable disk index or bounded graph walk
must refuse missing/foreign targets and cycles without silently truncating. A
reference locator never confers read or execution authority. Exact offline replay
also needs that check; calling validatePreparedRecord blindly against current HEAD
would incorrectly validate an old SOW against the newest SOW revision.

5. Update docs/work-ledger-runtime.md for seven write verbs, message EVENT schema
extension versus unchanged SOW schema17, separate SOW lineage, four-record actual
socket fixture and precise reference-validation limits. Current published docs
still describe the preceding six-verb checkpoint; PR/evidence notes describe the
new message implementation and limits.

6. Ruling request/ruling codecs must reuse existing corpus shapes and relations,
not assume all non-message records are SOW snapshots. latestSOW and index lineage
currently use kind!='message', which must become an explicit SOW-kind predicate
before introducing another non-SOW kind. Preserve old serialized envelopes.
