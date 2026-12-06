# Work columns and transient search: actual attended frames

These ten unmodified screenshots are from owned diagnostic window **4498**, PID **65636**, on **ENG-UK-0006 as zeobuild**, 7 October 2026 at 13:20–13:21 UTC. Rod confirmed attendance and foreground availability before launch. Executed UI/model source is **c6aaa02fcd72c3e9fab2451ebebe99dc4947563e**; subsequent documentation commits do not change its executable inputs. All imported 25,061 source files, complete compiled apps and diagnostic inputs matched their preserved hashes before and after the run. No private assessment writing, logs or databases were copied.

This is the typography/background/search correction following [the earlier f7659f9 company gallery](../company-columns-20261007/README.md). The older frames remain evidence of the presentation Rod rejected. This run exercised native events in its own window and confirms the displayed search destination. Physical pointer delivery, smooth scrolling, complete release GUI, live Runtime and Rod’s usability verdict are separate. The initial company navigation and search opening used existing shell notifications; toolbar-click/shortcut delivery was not exercised by this diagnostic.

## Company, project and stream navigation

![Company and project navigation](company-projects.png)

**OperatorShell.swift** owns the persistent gray primary navigation, toolbar and offline control. Company rows under Running change workspace context; the search magnifier opens a temporary sheet. Planning destinations are distinct from personal lists. **OperatorCompany.swift** owns the company title, Projects and Streams columns and To-dos / Conversations / Records segmented control. Project and stream rows are selectable navigation; folder icons and labels do not create or start work. These work columns now use the content canvas rather than the gray sidebar background. There are no permanent search boxes in these columns.

The conversation pane can retain a previously selected source until a new row is chosen; this frame is company-wide and has not yet selected zeoapp. **OperatorThreads.swift** owns ticket subjects, source contribution outline and reader. Ticket titles and previews are saved source content. Counts, gray context, dates and saved issue state are information, not editable controls or current execution status. Blue links and bordered controls perform navigation. The offline footer states this is a saved copy with no live connection.

![Project selected, with stream column](company-streams.png)

![Stream-selected conversations](company-scoped-conversations.png)

The diagnostic selected the actual zeoapp project and stream rows with bounded native events in their identified columns. No old project-search field or simulated selection was used. The selected scope follows company → project → stream. Association comes from namespaced declared source metadata, not guessed titles. Only 12 of the dated 962 tickets have resolved associations; 950 remain unassigned and reachable in company-wide reading.

![Scoped Records](company-scoped-records.png)

**OperatorRecords.swift** owns the selectable flat document list and read-only original reader. SOW badges describe declared kind; they are not clickable commands, adoption or live authority. Info exposes provenance; Reload rereads the saved source. Record rows narrow the source reader. Current sorting is title ascending, so earlier SOW numbers appear first. Latest-first versus chain order and grouping identical kinds remain design questions. The empty-reader wording now points to selecting a document or using global search.

## Contribution list, reader and return

![Wide source discussion](real768-wide.png)

![Compact contribution list](real768-narrow-list.png)

![Compact selected reader](real768-narrow-reader.png)

![Back to the selected contribution list](real768-narrow-return.png)

**OperatorThreads.swift** uses shared text roles from **OperatorDesignRoles.swift / OperatorDocument.swift**: 14 pt metadata, 16 pt body/control, 18 pt section and 22 pt title. The same roles apply to core work views; this is not a completed audit of every specialist/legacy screen or setting. At compact width the outline occupies the whole reading pane. Native row selection opened the reader, and Back to contributions returned to the selected row. This checks a contribution anchor, not exact selected text or pixel offset.

Blue selected rows identify what is being read. Day headings, author and time are secondary information; Newest first and the contribution-kind menu change ordering/filtering. Untyped comments have no repeated Discussion badge. Older/Newer are visible reader navigation controls. Source opens the original contribution. **OperatorReadingSummary.swift** is a separately labeled local reading aid: its button generates a description and supported takeaways. The screenshots show its pre-generation state, not generated output or a direction sent to an Architect.

The source-derived reader heading still repeats a long opening also present in the original body. That is a retained presentation question, not hidden by these frames. The summary panel showed both ready and setup-required states during navigation; this run did not qualify generation or stable capability readiness after returning to reading. Earlier exact-source inference evidence remains separate.

## One temporary global search and its actual destination

![Temporary workspace search](global-search.png)

**OperatorSearch.swift** owns this sheet. Its field is editable; Done dismisses it; each result row is a button. The upper text is a bounded saved-source excerpt; the gray lower text identifies its conversation and organization. The diagnostic opened the sheet through the existing search notification, entered the complete phrase **storytelling weaknesses** in the focused native field editor, then clicked the visible pipeline result with a native event. It did not exercise the toolbar or ⇧⌘F shortcut physically.

**OperatorReadingDatabase.swift** provides SQLite FTS for saved contribution/record text, including unopened pages. Names, personal to-dos and declared record context are also searchable. Results name exact namespaced identities; opening a contribution requests its page/anchor and clears obsolete reading constraints. The result preview still exposes source Markdown emphasis markers (`**`), an appearance detail to refine. No query sends work or creates a stream.

![Search result opens the matching contribution](global-search-destination.png)

**OperatorShell.swift / OperatorThreads.swift** close the temporary sheet and load the actual matching #768 contribution. The matching opening is visible in both the selected outline and the reader. This run therefore verifies displayed result selection and destination, while cross-organization collision, unopened-page, literal-query, replacement/withdrawal and bounded-excerpt behavior have independent native tests on the same source.

## Close diagnostic and remaining acceptance

A separate fresh diagnostic process **65545** closed only its own two newly created windows, survived event-loop/autorelease cleanup and terminated with **exit 0**. Its window entry used the same production UI/model sources and `isReleasedWhenClosed = false`, following the existing native prototype’s ARC ownership convention. This is evidence supporting the remedy for the earlier normal/capture EXC_BAD_ACCESS reports, not a normal-app operator-close verdict. No older app or another stream was stopped. Mock data and ad hoc signing are not established causes of the earlier crashes.

The normal c6aaa02 trial has a separate private assessment root and identity. Rod still needs to judge typography, surfaces, search discoverability and normal close behavior. The legacy synthetic full-browser runner still needs its old search route adapted before a full release GUI claim. Live enrollment, actual to-do → canonical stream creation and terminal/session binding remain distinct owner-supported work.
