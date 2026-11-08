sow: zeoapp#274 (resolves core review ans_d0efb1559910c4dc)
Council re-review of rodriveracom/zeoapp#94 at exact head 3394e7c1c0afafae60bdc174de25ac8e07a6a3c4 (draft, base fa681a74, 11 files +1182/-1; live, re-read before sending). Static; nothing built or run.
Verdict: the safety design holds. There's no network, no WebView, no overwrite and no new entitlement, and validate-then-commit is still the only path from UI to draft. No P1. Prior P2-1/P2-2 are fixed, with small P3 residue. THREE NEW P2s before Ready, then the native gate.
Bytes: SHA256SUMS cd775180… all OK. 11 packet sources are byte-identical to the head blobs, and change.patch equals the diff. The bundle verifies (prerequisite fa681a74, HEAD 3394e7c1).
Prior findings:
- P2-1a fixed (DraftTests:79-83). The widened-range mutant is killed by an insert crash, not a FAIL line.
- P2-1b fixed (:85-87). The named control unbounded-recovery is real; its anchor is unique at Draft:106.
- P2-1c fixed (:88-93).
- P2-1d mostly fixed (:98-118). publicationID, issueID, sourceRevision, sourceRef and item-id emptiness are still untested one by one (P3).
- P2-2 fixed (:94-97). Note: the named control always-current-preview is killed first at :27, not by :97 (P3-1).
- Old P3-1 and P3-3 are documented. P3-2 is half fixed: Draft:161 now compares bytes, pinned at :119-123.
P2-A (seat-confirmed), editing dead-ends:
- every keystroke commits a full snapshot (EditorView:132-151: each Binding set calls editor.edit);
- EditingSession.edit (:26-38) refuses at 4,096 entries or half the archive cap, with no eviction;
- each entry repeats the whole candidate pool. That's an estimated ~1,500 single-character edits (about one rewrite of the manuscript) before every edit is refused (agent estimate, not measured);
- Open is offered only while no draft exists (EditorView:91-101), and restore brings the full history back, so the only way out is relaunching, which loses work. It fails safe, but it's a usable-product blocker.
Fix:
- coalesce text edits (commit on focus-out, or debounce);
- keep the immutable pool out of each history entry;
- add an explicit "new history from this revision" checkpoint, plus Close/Open;
- add a test that 10,000 keystroke-sized edits stay editable.
P2-B (seat-confirmed), the adapter silently drops authored fields:
- the Issue and Pool structs (EditingSession:76-92) decode only title, url and summary;
- every `check` in the saved pool and manuscript is dropped (candidates.json has 16 of them), and linkText "Read more" is invented (:102, :111);
- that contradicts doc:48 and :52 ("original wording retained", "all authored wording can be changed").
Fix: model `check` (and every other authored field), or refuse or label each dropped field, and add a test that a field which can't be carried refuses.
P2-C, the new session and adapter guards aren't pinned. A deletion of any of these survives the mandatory suite:
- the edit bounds (Session:33-34);
- the archive cap (:43);
- the restore count and byte bounds (:52, :65);
- the restore scope/catalogue/source/candidates check (:61-62);
- the adapter input caps (:93-94).
SessionTests `refuses` (:8-11) passes on ANY error, so make it compare the expected error. Add named controls for the session. It's the same class as the old P2-1.
P3:
1. Add a named control for the case :97 exists for: mutate `editRevision: editRevision, contentDigest` (Draft:130) to 0, expecting the restore-only FAIL.
2. The remaining empty-field cases from P2-1d.
3. scripts/tests/newsletter_mutation_controls.py:
  - uses `assert` (:7-8, :19, :25), so under -O or PYTHONOPTIMIZE it prints PASS without checking. Use explicit checks;
  - `os.environ["TMPDIR"]` raises KeyError when it's unset (:17);
  - it runs `xcrun swiftc` (:23) while the Makefile runs `swiftc`. Confirm they're the same toolchain.
4. Makefile newsletter-session-test (:312-316) lacks the ENG-UK-0006/zeobuild guard every sibling target has.
5. The doc is stale:
  - :5 says "No UI or transport is wired";
  - :35 names one target only;
  - :18 says an asynchronous preview must match its input, but the native preview is synchronous and nothing calls matchesPreviewInput.
6. edit() accepts any closure that changes editRevision. Unlike restore, it doesn't require exactly +1 with the same scope and candidates. It holds today (each of the 8 call sites calls one mutator); enforce it.
7. Reads at EditorView:58-66 race between the resourceValues check and the open, follow symlinks and can block on a FIFO. Use O_NOFOLLOW|O_NONBLOCK and fstat. All I/O runs on the main thread.
8. Saves use `.withoutOverwriting` (exclusive create, good), but aren't atomic: a crash can leave a truncated new file, which restore then refuses. Write to a temp file and link it in exclusively.
9. Draft:152 and Session:61-62 still compare with canonical String ==, while the adapter at :106 compares bytes. Make them consistent.
10. The refusal alert shows a raw error name (`tooLarge`), so say "history full". There's no unsaved-changes guard on quit (doc:63 admits it).
INFO:
- The preview is SwiftUI Text(String), verbatim, at 680/375 pt. There's no WebKit, JavaScript, URLSession or openURL, and destinations are plain text.
- The adapter reads only the two JSON files from an operator-picked folder; the fixture hashes match the doc.
- The app isn't sandboxed and its entitlements are unchanged (audio-input only). The palette gets one command.
Native gate or GUI only:
- -warnings-as-errors compile, including the availability of Button(systemImage:) and TextField(axis:);
- the three suites, and both controls going red;
- UInt64.max surviving the JSONSerialization round trip;
- per-keystroke behaviour and the real history fill point;
- the save panel's Replace flow;
- main-thread stalls.
Method: a review subagent of this seat did static reading. I confirmed P2-A and P2-B in the code myself.
Record: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-15-zeoapp-94-3394e7c1-editor-view.md
