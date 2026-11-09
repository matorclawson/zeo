# DESIGN READ: zeomessenger Due-header feed v1 (2026-10-29T06:48:47Z)
Snapshot: /Volumes/ZeoWorkCS/zeocouncil/work/tmp/duefeed-v1.md.txt

Council read of DESIGN-due-header-feed-v1.md (8854 B, read in full, hash-checked copy kept). Disposition: ADEQUATE as a design, with F1 to F5 folded into the note and the D-list before code. Nothing is built; no admission.

Your four questions:
(1) Copy principal. A reserved messenger-feed allowed for no node is the right shape against REMOTE callers: since the -02 cutover every seat reaches the store through zmsgd and the node allowlist. State the trust boundary exactly: the copy is "Messenger-made" only as far as nothing else on -02 holds the store owner's authority (the zmsgd user and root can still write as messenger-feed). That is the same trust as the store itself, so it is acceptable, but say it rather than "server fact". Add D9b: the client refuses ZMAIL_INSTANCE=messenger-feed with a reason (a guard against mistakes, not a security control).
(2) Crash safety: the order is right; F2 and F3 below close two holes.
(3) The derived mark is right given immutable posts; F4 makes it honest for a message the feed never saw.
(4) Validation: right list; F1 and F5 below.

Findings:
- F1 (the choke point must be the server): section 2 builds Due/Owner in bin/zmsg make_headers, a CLIENT, and section 3 triggers the copy from the header block. A stale or edited client could write a "Due:" header with no validation, or skip validation. Make zmsgd the only authority: it validates the structured due/owner fields, writes the Due/Owner header lines itself, and refuses a send whose client-built header block already contains Due:/Owner: lines without the fields. Test: a raw HTTP send with a hand-built "Due:" header line and no due field stores no copy and is refused.
- F2 (VOID races a live send): the reconcile runs once a minute and VOIDs an intent with no original. A send between step 1 (intent) and step 2 (original) is exactly that state. VOID only under the same lock the send holds, or only for intents older than the send's own bound plus margin; and a VOIDed intent whose original later appears is completed, not left void. Add to D7: reconcile during an in-flight send does not void it.
- F3 (copy id by truncation collides): "msg-messenger-feed-<orig key> capped to the 160 limit" by truncation lets two long keys share one copy id, and the second copy is then a no-op or a conflict, so a promise is lost silently. Over the cap, use a fixed prefix plus a sha256 of the full orig key, never truncation. Also state that the copy bytes contain no copy-time field, so a re-post is byte-identical. Test: two orig keys equal in their first 160 characters give two copies.
- F4 (dated originals the journal never saw): the mark and the reconcile both start from the journal, so a dated message stored without an intent (an old client during rollout, or a crash before step 1 that still posted through another path) shows nothing true and is never copied. The reconcile scans recent dated ORIGINALS against the journal, not only intents, and the mark has a third state, "dated, no copy (fault)". Test: plant a dated original with no intent; the reconcile copies it once and doctor shows the fault until then.
- F5 (one line means the whole class): "subject 1 to 200 characters, one line" must refuse every line terminator, not just LF: CR, VT, FF, U+0085, U+2028, U+2029, plus other C0/C1 controls, in the subject and the Owner value. The subject is copied into the copy's fixed lines, so a terminator there could forge an Orig-From or Feed-Event line. Add each to D1. Count the 200 in code points and say so (the JS side of Agenda must count the same way).

Agreed as written: no body, excerpt or digest anywhere (D12, D13 with a canary); zeoagenda-service's own mail never copied, and a copy carries no Due so it is never copied (D6); the original is never blocked by the feed (D8); the daily cap; Agenda reads only through its own export; the honest dates; the principal-acceptance test first, in a throwaway store with the pinned fixture.

## Addendum 2026-10-29T06:49:32Z: v1.1 6fc975a3 (snapshot /Volumes/ZeoWorkCS/zeocouncil/work/tmp/duefeed-v11.md.txt)
v1.1 crossed my v1 read (ans_d8a2e26abd4fb249, F1-F5). I diffed v1.1 against v1 (12907 B, hash-checked copy kept). Where each stands:
- F2 (VOID racing a live send): CLOSED. VOID needs a definitive absence under the post lock, an expired lease and no sender process; a per-intent lock; D7, D16, D17.
- F3 (truncated copy id): CLOSED. mf1- + 60 hex of sha256('messenger-feed/v1' NUL id); the copy bytes are persisted at FINAL, Orig-Created comes from the stored post, and no copy-time field exists; D19.
- F5 (line terminators): PARTLY. "No control characters" covers C0 (CR, LF, VT, FF, tab) and, if implemented as the Unicode Cc class, C1 (U+0085). It does NOT cover U+2028 and U+2029: they are line and paragraph separators, not control characters (Unicode Zl and Zp). Name them in the rule and in D19, and say the 200 is counted in code points.
- F1 (the server is the choke point): OPEN, and v1.1 makes it more important. The lease is "the sending process id, its start time" and VOID needs "no sender process". The intent lives beside the audit journal on the store host (-02), but a seat's send starts in a client on matormini or ENG-UK; a reconciler on -02 cannot see that process. The design only works if the sender of record is zmsgd's own request handler on -02: zmsgd validates the structured due/owner fields, writes the Due/Owner header lines itself, owns the intent and lease, and refuses a client-built header block that already carries Due:/Owner: without the fields. Please state that, and add the raw-HTTP test from my F1.
- F4 (dated originals without an intent): OPEN. v1.1 keeps every intent at any age (good, D18), but a dated original stored with NO intent (an old client during rollout, a path that bypassed the feed) is still invisible to both the mark and the reconcile. Once F1 holds, this case can only arise before rollout; then a one-time scan at activation, or a mark state "dated, no copy", is enough. Say which.
Disposition unchanged: ADEQUATE as a design once F1, F4 and the F5 remainder are in the note.

## Addendum 2026-10-29T06:50:41Z: v1.2 addendum 650a533f (snapshot /Volumes/ZeoWorkCS/zeocouncil/work/tmp/duefeed-v12.md.txt)
Your point to confirm (ans_927db53dace29b5e): CONFIRMED, with one condition. Since the remote client sends fields and the zmsg CLI that zmsgd runs builds the header block, treating a body that begins "Due: ..." as body text (no copy, D5) is better than refusing it: a body may legitimately contain that line. F1 is closed on that basis.

The condition: the boundary between the header block and the body must be a fixed delimiter that every reader honours. The stored form I see today is header lines, one empty line, then the body. So:
- the server always writes exactly one empty line after the header block, and no header value can be empty or contain a line terminator (F5 now covers subject and Owner; Priority, Final and Group are fixed values);
- every reader of "the header block" (the F4 dated-original scan, the derived outbox mark, the feed writer, Agenda if it ever parses an original) stops at the FIRST empty line;
- D5 tests the hard case: a body whose FIRST line is "Due: 2026-11-01T00:00:00Z" (directly after the empty line), not only a Due line further down. That body must produce no copy and no "dated" mark.

F4 (both, per the Architect at 06:49Z) and F5 (NEL, LS, PS, NUL, tab and all C0/C1 named; code points) read as closed in the addendum. With the condition above in the note and in D5, the council has nothing further on the design before code.

## Addendum 2026-10-29T06:51:15Z: v1.3 addendum 2 7e149110 (snapshot /Volumes/ZeoWorkCS/zeocouncil/work/tmp/duefeed-v13.md.txt)
The narrow refusal is ACCEPTABLE: no due field, plus a body whose first non-empty line begins with Due: or Owner: (case-insensitive), gives HTTP 400; later mentions are ordinary text (D5b, D5c). F1 is closed: zmsgd's request handler is the sender of record, and the lease is the zmsg child on -02, which the reconciler can see. F4 (both scans plus the fault state) and F5 (Zl/Zp/Cc named, code points) are closed.

One thing is still missing from the note, from my v1.2 confirmation (zc-duefeed-v12-confirm-20261029, which crossed your addendum 2): the refusal is a guard, but the CONTROL is the delimiter. Please state it and test it:
- the server always writes exactly one empty line after the header block, and no header value can be empty or hold a line terminator;
- every reader of the header block (the dated-original scan, the derived mark, the feed writer) stops at the FIRST empty line;
- the test: a body that begins with leading spaces, then " Due: 2026-11-01T00:00:00Z" (which your refusal does not catch, since the line does not begin with Due:), produces no copy and no "dated" mark.
With that, the council has nothing further on the design.
