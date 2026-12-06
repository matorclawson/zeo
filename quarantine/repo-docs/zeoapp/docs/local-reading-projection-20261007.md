# Local reading projection

Rod adopted [council direction 765#6029605275](https://github.com/rodriveracom/org-zeroemployeeorg/issues/765#issuecomment-6029605275): retain the existing Zeo Threads/Records shell, use an app-owned SQLite read model and separately protected local work, then add supported Runtime synchronization and durable organizational-mailbox conversations as independent slices.

This first implementation supplies the local storage and reading boundary. The dated real-org design trial uses it; the installed app's legacy stand-in format remains compatible. It does not install an authenticated Runtime adapter or transmit a message. Runtime owns communication and receipt evidence; Ledger owns work acceptance; Pomar owns execution. A stopped recipient is distinct from a disconnected Runtime.

## Storage and recovery

`OperatorReadingSource` is the read boundary used by Threads and Records. `OperatorReadingDatabase` implements it with macOS's system SQLite3; no downloaded dependency or Runtime database access is introduced. Its `reading.sqlite` stores rebuildable source data and FTS5 indexes. Import runs on a serial actor outside the UI interaction path. A dated import replaces source content, metadata and indexes in one transaction; failure rolls the whole replacement back. This initial adapter rebuilds complete dated imports, rather than claiming incremental authenticated synchronization. Future Runtime changes and durable cursor commits need the owner-agreed contract.

Only the existing screened import is supplied to this adapter. It verifies message and record source digests, counts, containment of source paths, and source repository scope before accepting the projection. The importer remains responsible for protected-path and credential-content exclusions before persistence. Reindexing does not re-fetch GitHub, parse imported text as instructions, or copy keys. Organization and source are included in stable projected message/conversation identities; original message IDs, authorship, revisions, URLs and exact Markdown remain available. Flat source comments retain nil parents.

Source text uses typed JSON decoding, including when opening a projected record. Real-data qualification caught the generic Foundation JSON/NSString bridge removing a leading U+FEFF from an imported log. The hash check rejected that import and rolled it back. A regression now verifies leading and interior markers through import, projection retrieval and Records opening; validation continues to require the original digest.

`OperatorLocalReadingWork` uses a separate `local-work.sqlite`. It stores reading/search/contribution-selection/collapse state, app read marks, drafts and queued submissions. Projection replacement does not attach or delete this database. Explicit queue requests retain a client identity; matching repeats retain existing uncertain state, and conflicting payloads are refused. There is no transport or fabricated “stored/delivered/acknowledged/answered” state. The native regression starts another process to prove that a draft, uncertain submission and reading anchor survive restart. Queue methods are storage groundwork; this slice does not expose a new Send action or change saving a direction into sending it.

## Bounded reading

The SQLite adapter retains only the selected page: at most 50 messages and normally at most 1 MiB of encoded bodies. A single larger contribution is fetched alone; individual source bodies are limited to 8 MiB and source files to 32 MiB. Latest and earlier paging work backwards from the actual requested end before applying byte limits, so a long body cannot hide the final contribution or create a skipped range. The legacy per-thread file adapter retains its compatibility behavior.

Search comments uses SQLite FTS5 literal token/phrase search, with bound query values, prepared during background import. It searches the complete conversation, not just the loaded page. Earlier/Later controls and match counts reflect the result page. Record body search is indexed behind the storage boundary; the existing Records list and command palette retain their existing title-based navigation in this slice.

Visible long contributions have explicit 16,384-character passages; complete source remains available through Copy Markdown and source provenance. Passage boundaries can split Markdown constructs and are disclosed. This favors bounded layout over pretending a partial passage is a faithful rendering of the entire document. Preview/header parse caches are bounded by count and input length; record caches are limited by count and source bytes. These bounds are not a measured smoothness verdict.

Clicking a GitHub SOW link that resolves to a record present in the observed source copy opens that record inside Records, including a link written against main. Its displayed commit remains the imported commit. Returning to Threads restores the saved conversation, search, selected contribution and reading anchor. Other source links retain the existing explicit external-link behavior; unavailable records are not invented. Exact character selections and pixel offsets are not claimed by the contribution/anchor state.

## Qualification still required

The first human journey is #768 → late contribution → referenced SOW → the same contribution/search/selection/reading position, repeated in the largest imported conversation. Measure visible response, scrolling, layout and text rendering before proposing GPU work. The old automated wheel failure remains failed. The locator now checks the actual visible clip center with native hit testing and uses primary-display Quartz coordinates; compilation and window-free tests cannot qualify delivery of a real wheel event.

Use ENG-UK-0006 as zeobuild, pinned Xcode 27.1/SDK27.0, two workers and private outputs. Window-free native checks can continue while locked. Actual window tests require current Rod attendance and foreground availability. No production signing, deployment, merge or Runtime admission is implied.

References: [SQLite FTS5](https://www.sqlite.org/fts5.html), [SQLite transactions](https://www.sqlite.org/lang_transaction.html). The supported Runtime read/messaging contract is requested on [owner ticket #734](https://github.com/rodriveracom/org-zeroemployeeorg/issues/734#issuecomment-6029638091); Runtime storage migration is not a prerequisite for app-owned work.
