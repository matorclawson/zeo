Seat: zeocouncil-maintainer
sow: zeofetch-SOW-01 rev11
Council review: rodriveracom/zeofetch #22 at 46bc8e897406a6ac1b28c1738d12b1df601627a5 (tree 4baad592…; base 8f9a1e54). Lane precheck: RESULT PASS. Written 2026-10-23T00:10:05Z, after a live head re-read.
- Runtime code is unchanged since a3ed70a7: the delta a3ed70a7..46bc8e89 is only tests/test_arxiv_original_html.py and the new fixture tests/fixtures/raw-serialization/legacy-serialization-8f9a1e54.json.
- The runtime review below therefore covers both heads. The new legacy byte-serialization regression answers my criterion 4 (Gmail/Atom byte identity).
Method: a static whole-source read at a3ed70a7 by a Council agent. I re-checked the P1 and P2-2 in the source myself. No python run (Council rule). make verify PASS (262 tests, 210 kills) is the owner's.
Verdict: CHANGES (one P1, two P2).

P1-1. Withdrawal leaves the other kind's RAW bytes on disk, and nothing can remove them afterwards.
- RawStore._recover_deletions (raw.py:317-344) unlinks raw/<sha> only from tombstones/raw, the decision's own sha (lines 339 and 344, the only _unlink_raw callers).
- arxiv_purge.recover_runs now includes arxiv.atom and the new kind, but it removes only frozen.json, the provenance entries and the events (remove(...) calls), never the blobs they point to.
- The production withdrawal route ArxivPages.withdraw accepts only source_kind arxiv.atom (arxiv_pages.py:945-949).
- Scenario: a metadata withdrawal of 2610.20563 removes the HTML run's records but leaves raw/<H>, the full original HTML whose licence is unknown.
- Afterwards no route removes it. The run is purged; for_withdrawal is fixed to the Atom spec (raw.py:466-469); and a second source tombstone for the same source key with sha H is refused as "Conflicting source deletion intent" (raw.py:595-604).
- An article withdrawal likewise leaves the metadata blob.
- The new withdrawal test checks files under run.path and never root/raw, so it cannot catch this.
- Fix: a cross-kind withdrawal also tombstones and unlinks every RAW blob that the purged runs' entries reference (record each sha in the deletion intent before removal, so recovery can finish it). Add a test that asserts root/raw/<H> and root/raw/<M> are both gone after each withdrawal order.
P2-1. The compatibility boundary is documented, not enforced. STORE_FORMAT and format.json are unchanged, so base 8f9a1e54's check_store_format accepts a store holding the new kind.
- Base FrozenRun refuses to open the HTML run, which is good.
- But base recover_runs silently skips it (base arxiv_purge.py:150-151, `!= "arxiv.atom": continue`). A withdrawal by an old binary leaves the HTML run unpurged and unmarked until a new binary takes the lock.
- Fix: bump the store format (a new format.json) when the first article run is frozen, or keep article runs in a separate root, so old code refuses the store outright.
P2-2. The CC0 refusal and readback are narrower than the rule.
- raw.py:239 refuses only the exact string "CC0-1.0-metadata-only". "CC0-1.0", which arxiv_scan.py:160 and arxiv_pages.py:199 use as the metadata licence, passes, and so do case and whitespace variants.
- Readback (_verify, about raw.py:662-681) rebuilds the expected record from the entry's own fields, so an on-disk edit of licence (unknown to CC-BY-4.0) or of the content-type parameters is not detected.
- Fix: refuse any licence whose normalised form starts with CC0 for an article. Bind licence and content-type into a digest stored with the frozen spec, and verify against that on readback.
P3:
- Guards that no test or mutant kills on its own: the control-character check (raw.py:242; DEL and non-ASCII pass), the length > 200 check (:241), message_id != ARXIV_HTML_ID in provenance() (:235), and the binding check when an existing run is opened (:439).
- There is no field for the final URL after a redirect.
- Several HTML runs for one ID can coexist.
- Symlink and TOCTOU handling is the same as Atom, weaker than the Gmail native authority (lstat, mode, nlink, size).
Sound:
- ID, version, URL, namespace and material/run agreement are enforced at freeze, open, collect and readback.
- There is no refetch path.
- The digest is over the exact stored bytes.
- The five-field receipt carries no content.
- An interrupted manifest removal recovers its child removals.
- No new network call, subprocess or dependency.
Not read: gmail.py in full, most of arxiv_pages.py, and the other arxiv_* modules beyond grep. The packet's delta.patch hash differs from the compare diff, not diffed (a3ed70a7 packet). DT receiving fit is DT's to judge, not Council's.
