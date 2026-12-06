# Project workspace walkthrough v1

Zeo is the native workspace for understanding, directing and inspecting the organisation’s work. This proposal adopts [the operator-brought council direction of October 4](https://github.com/rodriveracom/org-zeroemployeeorg/issues/765#issuecomment-5980883150). It starts with one connected reading journey, while the existing authoring layout stays steady for Rod’s assessment.

The concrete question is: **Can Rod reach the discussion, guidance, evidence or execution relevant to a work item, and return without reconstructing the context?**

## One representative journey

The native design app under [design/workspace-walkthrough](../design/workspace-walkthrough/) uses real [DuckTyper change281](https://github.com/rodriveracom/ducktyper/pull/281), its explicitly cited [discussion768](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768), and the [12:40 review guidance](https://github.com/rodriveracom/org-zeroemployeeorg/issues/768#issuecomment-5980021216). The JSON snapshot contains the exact source head, observation time and excerpt source URLs. GitHub was read on the authorised development seat; the app holds no forge credential and makes no automatic network request.

```mermaid
flowchart LR
  W[DuckTyper work] --> D[Discussion 768]
  D --> R[Review guidance]
  R --> C[Change 281 and evidence]
  C -. explicitly simulated .-> S[Session presentation]
  S --> W
```

Change281 explicitly cites the discussion and guidance. An adopted governing record and the actual associated managed-session identifier have **not** been verified. The document presentation therefore says “review guidance” and “Adoption has not been verified.” Reading the explicit reference does not require a governing adoption. The session is an optional, visibly simulated destination, without a host, workspace, active owner, attachment or input grant. These gaps are contract work; they must not be filled by guessing from issue numbers, file names, account names or live PIDs.

The walkthrough is separate from the normal app. It cannot create tasks, post comments, approve, merge, run a shell, acquire input ownership or terminate execution. Opening its original-source link is an explicit user action. Its native read-only text views share selection, typography and search; Back/Forward preserve each view’s actual selected range and scroll position in local presentation state. A two-tab/two-pane terminal example preserves its layout on return. It is a design prototype, not a claim of production navigation restoration or connected acceptance.

## Shared navigation and presentations

A project is the stable context. A work item can relate to a discussion, record, change or session through an explicit source-backed edge. It remains its original kind: an issue is not silently converted to a task; merging a proposal does not mark work accepted. The operator’s authored to-dos remain a distinct system.

| Presentation | What Rod sees | Context retained |
| --- | --- | --- |
| Document | Sections, references, source revision; existing writing/rendering tools in the production slice | Reading position, selected passage, original source identity |
| Discussion | Current sourced overview, chronological or explicitly nested replies, attribution and unread state | Selected message, collapsed branches, reading position and project |
| Change | Purpose, current review questions, preview/diff, files, commits, source head, checks and review history | Work identity, selected file/hunk and evidence source |
| Session | Host, workspace, execution identity, observation/input state, tabs, splits, search and scrollback | Identified session attachments and pane layout; ended sessions remain visibly ended |

Use one content column and compact contextual controls. Open related material beside the current item only when comparison helps; default to one main presentation and at most one transient comparison pane. Back returns through the actual navigation history. Global search eventually addresses stable identities across projects; the prototype’s “Find in this work” is explicitly scoped to its small snapshot, not a fleet-wide search claim.

A discussion overview links to the source of each decision/open question. Generated summaries must be labelled, timed and traceable; they cannot confer authority. Flat GitHub comments stay chronological. A quoted URL may form a reference edge, but becomes a reply parent only when the source explicitly establishes that relationship. Missing, orphaned or cyclic parent relationships must not silently hide comments.

Local Git observations and GitHub observations have independent timestamps. A dirty worktree is a local finding, with observed owner and uncertain ownership clearly stated; it is never inferred from the author of a commit. A proposal’s source head, local branch, checks, required reviews, operator acceptance and merge are separate facts. Unavailable data is not an empty list or a successful check.

## Concise contract list

These are proposed seams to agree with their owners, **not new admitted Runtime methods**. Existing pinned [runtime interface](../contracts/runtime-interface-v1.json) remains unchanged.

| Seam / owner | Minimum data | Failure or authority boundary | First consumer |
| --- | --- | --- | --- |
| Identity and relationships / ZEO-LEDGER, source owners | Project, source namespace/kind/stable ID, revision or hash, URL/path; typed relationship plus source evidence | No identity from title matching; source absence/unavailable distinct; adoption and supersession only on authoritative owner facts | Work → discussion → record → change |
| Records / ZEO-LEDGER | Canonical record ID/revision/hash, chain, adoption/supersession facts, exact relationship provenance | Rendering a summary/advice does not adopt it; missing canonical relationship visible | Governing-record link, historical revision reading |
| Read observations / ZEO-RT and forge/local observers | Source-specific observation time, state/revision, availability/error, actor/host/workspace ownership evidence where available | App gets bounded data through authorised read interfaces, no GitHub credential; local/remote freshness independent | Change purpose, files/diff, evidence/checks, local workspace status |
| Managed sessions / ZEO-RT and Pomar | Durable execution/session and attachment IDs, host/workspace, lifecycle/generation, observation capability, input owner/grant, reconnection and expiry semantics | Presentation detach ≠ execution stop; stale or ended attachment never silently opens a replacement; visible output ≠ input ownership | Observe associated session, restore tabs/splits |
| Local presentation / ZEOAPP | History entries, source revision, selected range, reading anchor/scroll fallback, message/file IDs, pane layout | Changed revision remaps or invalidates a bookmark visibly; no process ownership from layout restoration | Back/Forward and local restoration |
| Ordinary local shells / ZEOAPP | Explicit shell/host/workspace, PTY lifetime and process group, sizing, local input, tabs/splits/search/scrollback | Usable without org actor; close pane detaches by default, stopping is explicit; no implicit privilege/account migration | Later separately implemented local terminal |
| Writes / existing Runtime/organisational authorities | Exact source head, action kind, authority/capability and required confirmation; durable result/operation identity | Review, acceptance, merge and runtime admission stay distinct; uncertain result reconciled rather than blindly retried | Deliberately later; absent from first reading slice |

Owner questions to resolve:

1. ZEO-LEDGER: supply one canonical record/revision/hash and an evidenced reference example; return “adoption unknown” where appropriate. Distinguish reference, adoption and supersession without requiring a governing adoption that may not exist.
2. ZEO-RT: name the existing authorised read mechanism for project/work/discussion/guidance/change relationships, with revision, observation time, freshness/error and retained-copy semantics. It need not be a newly created Runtime endpoint. No managed-session relationship is a prerequisite for this reading increment.
3. ZEO-RT and Pomar, separately: agree observation identity/attachment/generation, observation capability, expiry/revocation, reconnect and ended-execution behaviour. Presentation detach must not stop execution. Full input ownership remains a later capability.

No new Runtime endpoint, daemon, credential identity or record authority is installed by this prototype. Requests and owner responses belong on the public coordination record, with agreed interfaces filed by their owners before production adoption.

## Terminal engine evaluation

The app already pins SwiftTerm to `5d14406844143538cd8f8851d2d8a67c1fe443e5` through [ConsoleRenderer](../app/ConsoleRenderer/Package.swift). Its [pinned upstream documentation](https://github.com/migueldeicaza/SwiftTerm/blob/5d14406844143538cd8f8851d2d8a67c1fe443e5/README.md) describes an AppKit terminal view, a local PTY-backed view, selection and search. This makes the existing engine the first candidate to evaluate; no dependency update or new engine is proposed here.

The existing `ConsoleScreen` wrapper deliberately displays read-only snapshots, suppresses terminal-originated effects and input, and does not create fictitious scrollback by accumulating repaint snapshots. The prototype reuses that wrapper for labelled example output. It does not establish a streamed terminal, PTY lifecycle, true session scrollback or interactive input capability.

Before ordinary-shell adoption, test a separate explicit PTY adapter on the authorised account: Unicode/selection/search, true stream sequence and resize, child lifetime across pane detach, restored/ended sessions, paste/clipboard/link effects, and disconnect/reconnect. Before managed input, resolve the owners’ capability/generation contracts. Tabs, splits and keyboard focus remain Zeo presentation, independent of engine choice. Full iTerm2 parity is outside the first slice.

## Implementation sequence

1. The Requests/Notes summary corrections are merged. A subsequent attended actual Transcript click reproduced a constraint-update crash; [draft52](https://github.com/rodriveracom/zeoapp/pull/52) bounds both notes and transcript viewports without broader authoring changes. Focused actual Send/to-do/Back/Transcript/library-reopen/unchanged-writing passed at aaf4674; full window-free make verify passed on that exact head04:26:37–04:36:03UTC. Full release GUI and Rod comfort remain separate.
2. Review this native representative walkthrough. Check that the same DuckTyper context and source identities survive work → discussion → guidance → change → session example → work. Select a passage and scroll before navigating; verify Back/Forward restore them. Review the visible unknown/adoption/session boundaries. This is a design trial, not connected qualification.
3. Deliver **connected reading independently of managed observation**. Agree the existing authorised read mechanism and a minimal source-backed reference example. Implement the read-only identity/relationship adapter and common navigation against that mechanism, with source-specific revision, observation time, availability and dated retained copies. A canonical governing adoption may be unknown; do not make discovering it or a session contract a prerequisite for reading cited guidance. The existing thread/record stores currently read stand-ins; their presence does not establish a supported connected discussion/change reader. Do not invent a Runtime method or put a forge credential in the app.
4. Qualify the actual connected reading journey, including long discussion/document, selection/scroll/history, changed revision, unavailable source and broken references. Rod should be able to explain the work, its purpose, support and any requested decision. Flat comments stay chronological; the current GitHub source supplies no expandable reply branches.
5. Separately agree and implement **managed observation** for one explicitly linked execution: durable identity and attachment, observation capability, expiry/revocation, disconnect/reconnect and ended-execution behaviour. Do not silently substitute another execution. Full managed-input ownership is a later capability and is not required by this observation increment.
6. Add ordinary local shells as a separate planned increment, without requiring an organisational actor or managed-input grant. Write operations remain deliberate later work under existing authority/confirmation rules.

## Build and verification

Native commands run only on ENG-UK-0006 as `zeobuild`, pinned Xcode27.1/SDK27.0. The design build script compiles against an explicitly supplied, already qualified Renderer directory. No dependency resolution or heavy engine build occurs in that script. It checks source/Renderer identities, runs the navigation/data tests without creating NSApplication, packages an ad-hoc app with the exact Renderer dylib, and retains hashes. `--verify-navigation` does not open windows; normal app launch does.

The GUI review must occur in an agreed attended unlocked session. Do not renew keep-awake, change login/TCC/lock settings, assume live session ownership, or reset the existing human practice app. No screenshot or perceptual pass is implied by compilation. Full `verify-gui`/faithful-key-hover release qualification and connected acceptance remain separate from prototype and authoring tests.

## October 5 council refinement and long reading preparation

Rod adopted [the council's October 5 assessment](https://github.com/rodriveracom/org-zeroemployeeorg/issues/765#issuecomment-5987519968). It is an architectural assessment of the brief, explicitly not a source/window inspection or visual verdict. Connected reading and managed observation are now independent increments. The source snapshot contains all 17 chronological comments returned from discussion768 (about 62,000 characters) and the complete cited guidance (about 6,000 characters), not three short excerpts. Each reading node has its own observation time: the newer full discussion/guidance read does not freshen the earlier work/change snapshot. It remains an exported dated source copy; no live app transport has been added.

Source identity, revision, original link and reference evidence are available in a compact **Source details** inspector. The reading surface carries the dated-copy notice and short explanations where needed. The main path returns from change/evidence to work; an optional simulated terminal in the sidebar does not block it.

Bookmarks bind both the source revision and the rendered content digest. PR51 originally reset changed text; the structured contribution trial below supersedes that behavior by preserving reliable contribution/section orientation and clearing the unsafe selection. A retained unavailable copy preserves its original observation time and can retain a same-revision bookmark. Broken reference destinations remain unavailable while the full discussion still loads; the navigation model never resolves them to a fabricated item. Model tests check these cases. The later attended structured contribution probe exercises actual native view callbacks and collapse/expand controls; this flat source supplies no reply tree.

The [annotated eight-state gallery](evidence/structured-reading-20261005/README.md) now supplies actual long-reading/source-relationship/Back/update/unavailable-copy captures. The focused reading probe passed at1549b45 on ENG-UK-0006/zeobuild around04:36:58UTC. It exposed and corrected a native text-view origin bug that model checks missed. Human comfort, connected delivery, index/outline-menu interaction and full release GUI qualification remain pending. No additional authoring layout changes are part of this increment.


## Structured contribution trial — October 5

The [latest adopted council response](https://github.com/rodriveracom/org-zeroemployeeorg/issues/765#issuecomment-5987814616) replaces the single discussion text block with chronological contributions. Each has its actual author, time, permalink and collapse control. A searchable contribution index and an outline of headings in the selected contribution make long comments navigable; the flat source supplies no parent threads.

Back binds the source identity, revision and rendered digest. Unchanged text restores actual selection and scroll. Updated text clears the unsafe selection and returns to the same stable contribution and uniquely identified heading, with “Updated since your last visit”; if a heading cannot be reliably matched it returns to the beginning of that contribution. Duplicate headings are usable in the outline but are not restoration anchors. The update and unavailable-reference examples are visibly labelled local simulations; they neither alter the source snapshot nor claim a live transport.

`--verify-reading-ui <fresh-output-directory>` is an explicit attended native-window probe. It exercises rendered reference/change/Back and collapse/expand controls, native selection and scroll callbacks, changed-source orientation and retained unavailable guidance. The deep contribution is seeded as fixture preparation; this does not establish contribution-index or outline-menu interaction. Publishable images come from the owned active/key window server capture, while cached bitmaps only locate controls. Compilation, this focused probe, human comfort, connected acceptance and full release GUI qualification remain distinct.
