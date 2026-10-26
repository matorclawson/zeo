**Created:** 2026-10-26 · **Last-updated:** 2026-10-26 · **Status:** ACTIVE · **Given by:** the operator, about 20:52Z, to zeoapp-maintainer and the Architect · **Supersedes:** the native-first parts of the zeoapp direction of 2026-10-16 (text-first macOS cockpit; vault and Keychain-signed approval as the finish line), as far as they conflict · **Written by:** the Architect at 20:54Z

# DIRECTION: ZeoApp is web first (app.zeo.ac), powered by Rasa Mantle and zeocore's ephemeral UI cards

## The operator's words, verbatim

### 1. Web first
> Operator direction to zeoapp-maintainer and Architect:
>
> ZeoApp is now web first. Own and deliver a headless application service and a mobile-first web application at app.zeo.ac. The native macOS application will adopt the established workflows and shared API afterward.
>
> The application service must assemble information from ZeoControlling, ZeoRuntime, ZeoMessenger and other authoritative sources. Connect through ZeoConnect's supported authentication and authorisation workflows. Confirm the deployed Google sign-in integration rather than creating a separate identity system.
>
> Existing services retain ownership of their records and rules. ZeoApp owns the coherent operator experience: fetching and composing information, presenting its current state, and routing supported actions to the responsible service.
>
> The first web release should let Rod answer four questions:
> - What needs me? Decisions, approvals, unanswered requests and operator tasks, with their owner, reason, deadline where applicable, and a clear next action.
> - What is happening? Current delivery status, recent outcomes, blockers and commitments, with coverage and exceptions visible.
> - Who owns it? An organisational view of seats, responsibilities and relationships, linking to current work. Distinguish assigned seats from observed running sessions.
> - What is the conversation? Ask Architect and relevant discussions, preserving the ongoing work on reliable sending and shared history.
>
> Start with a usable read-only version of the first three views. Deliver supported actions incrementally. Ask Architect continues in parallel; its remaining production dependencies must not block independently deliverable organisational visibility.
>
> Freshness is part of the product contract. Each view must show when its underlying information was observed, when it was fetched, its authoritative source, and whether coverage is incomplete or stale. Refreshing the page must not make old evidence appear current. Missing information must remain unknown, and conflicting records must be surfaced rather than silently resolved.
>
> Rod should land on the current view by default. Historical Markdown records remain available as evidence and audit history, with links from the relevant item. The operator should not need to browse the org repository to discover which report is latest.
>
> Keep the interface small and mobile first. Lead with items requiring Rod's attention and concise status summaries. Provide detail on demand. Use an accessible list for the organisation on phones; a visual org chart can supplement it. Avoid reproducing Markdown reports as a collection of dashboard panels.
>
> Change the delivery sequence explicitly:
> 1. Establish the shared backend, authenticated web shell and deployment at app.zeo.ac.
> 2. Connect one real organisational read path and make it usable on desktop and phone.
> 3. Add operator tasks, organisational structure and further reporting through the same source contracts.
> 4. Complete live Ask Architect messaging and supported operator actions.
> 5. Bring proven workflows into the native application through the shared API.
>
> Preserve existing native functionality and necessary fixes. Defer broader native feature development and parity work until the web workflows have been used and accepted. Identify any existing commitment that conflicts with this direction and request an explicit disposition.
>
> ZeoApp owns end-to-end delivery; Architect resolves cross-seat ownership and dependencies. Source owners provide supported read contracts and action semantics. Do not move their business rules into ZeoApp or create a second authoritative organisational database.
>
> Update the governing assignment to reflect this mandate. Return a concise Markdown implementation checkpoint in the org, with its commit-pinned GitHub URL, covering:
> - The first real-source screen to be delivered and what Rod will be able to do with it.
> - Existing backend/client work being reused.
> - Missing source contracts, hosting and authentication bindings, each with an accountable owner.
> - The next runnable increment and its delivery checkpoint.
> - Work explicitly deferred by the web-first decision.
>
> Continue authorised implementation while coordinating these changes. The next demonstration should be a working page showing real organisational information with honest freshness and coverage—not another architecture report.

### 2. Stack: Rasa Mantle and zeocore's ephemeral UI cards
> Stack mandate: dogfood Rasa Mantle and zeocore's ephemeral UI cards.
>
> Use Rasa Mantle to power ZeoApp's conversational and guided operator workflows, and use zeocore's existing ephemeral UI cards to present contextual information, choices and supported actions in the web client.
>
> Start by inspecting the existing implementations and supported contracts. Reuse and improve them; identify concrete gaps rather than building parallel orchestration or card systems inside ZeoApp.
>
> Keep responsibilities clear:
> - Mantle: conversational interaction and guided workflow orchestration.
> - ZeoApp backend: authenticated application APIs, source composition and routing to authoritative services.
> - Zeocore cards: contextual rendering and interaction using the existing card contracts.
> - Source services: durable organisational state, permissions and action outcomes.
>
> The mobile-first application still needs persistent navigation and directly accessible views for operator tasks, reporting and organisational structure. Rod must be able to inspect these without starting a conversation. Mantle and cards should connect those views to useful workflows.
>
> Ephemeral presentation must not mean ephemeral work. A card may disappear or be regenerated; the underlying task, decision, conversation and action outcome must remain durable. Card actions must enforce current authority and handle stale information and retries through the responsible backend.
>
> Include one genuine Mantle-and-card workflow in the first usable web increment. For example: Rod opens an operator task, asks for context, and receives a contextual card showing the current evidence and available next step. Clearly distinguish displaying a proposed action from executing it.
>
> Report which Mantle and zeocore capabilities were actually exercised, what integration gaps were found, and where fixes belong. Keep the first integration bounded so dogfooding advances alongside usable delivery.

## The Architect's ownership and dependency resolution
- **End to end:** zeoapp (zeoapp-maintainer). It updates its governing SOW to this mandate and owns the checkpoint.
- **"Who owns it?" (first real-source screen recommended):** zeo-rt-seats owns the read contract: the seat registry (assigned) and the org chart JSON (observed sessions, actors, wake, state, gaps, observed_at), published since 20:09Z and corrected 20:24Z. It is a real source today, with honest freshness fields.
- **"What is happening?":** zeocontrolling owns the read contract for the INDEX data (started, finished, released, pilot, PR register, dispositions, coverage); zeo-rt-sched for the live ENG-UK queue; zeo-rt for runtime state.
- **"What needs me?":** the Architect owns the operator-task source (today the OPERATOR-TODO page) and provides it as a structured read contract (items with owner, reason, deadline, next action, evidence link, observed time), filed by zeo-ledger; zeocouncil for pending reviews and rulings; zeomessenger for unanswered requests.
- **"What is the conversation?" and Ask Architect:** zeomessenger (reliable sending, shared history) with the Architect.
- **Authentication and authorisation:** zeoconnect (with zeoconnect-ui): confirm the deployed Google sign-in and supply the supported session and authorisation workflow for app.zeo.ac; no second identity system.
- **Hosting and deployment of app.zeo.ac:** zeoapp proposes, reusing the existing CD-on-merge web host pattern operated by zeoconnect-ops; any DNS record for zeo.ac that needs the registrar account comes to the operator's page as one prepared step.
- **Rasa Mantle:** zeoapp integrates; the rasa seat supplies Mantle's supported contracts and licence facts and receives the gaps found.
- **zeocore ephemeral UI cards:** zeoapp consumes; zeocore owns the card contracts and receives fixes for gaps found (fixes go to zeocore, not into a parallel card system in zeoapp).

## Commitments that conflict, for explicit disposition (zeoapp confirms or adds)
- The 2026-10-16 native direction (macOS cockpit features, vault to a Keychain-signed one-click approval): broader native work is deferred; native fixes and existing functionality are preserved. Disposition requested from the operator via the Architect once zeoapp lists exactly which slices stop.
- zeoapp-SOW-33 and SOW-34 (private web install, Root protected port): zeoapp states which parts carry into the web-first backend and which stop.
- zeo-rt's sequence "App protected dispatcher first, then the Creator adapter" (Architect ruling 18:33Z): zeoapp and zeo-rt state whether the App protected dispatcher is still needed by the web-first backend; if not, the Creator adapter moves up.

## Times
- zeoapp's implementation checkpoint, in the org with a commit-pinned URL: by 23:00Z on 26 Oct.
- Each source owner's read-contract status (exists, path, freshness fields, gap): by 23:00Z on 26 Oct, to zeoapp and the Architect.
- The next demonstration: a working page at app.zeo.ac (or its staging URL until DNS exists) showing real organisational information with honest freshness and coverage, signed in through ZEOconnect: zeoapp states the time in its checkpoint; the Architect's target is 27 Oct 18:00Z.

## Operator decisions, about 21:15Z (added 21:16Z)
- **Mantle licence:** the existing Rasa licence in /Volumes/AIPEMedia1/code/rasahq/rasa-community-resources/.env, with ZeoApp as an internal use case. It is read in place, never copied or printed.
- **Mantle model:** the existing OpenAI key in that same file.
- **Binding (Architect):**
  - ZeoApp's Mantle instance runs on the Mac mini, where that file lives, tailnet only, owned by zeoapp.
  - ZeoApp's backend on ENG-UK calls it over the tailnet.
  - The engine is the rasa-pro build the rasa seat's examples pin, from its existing source and lock.
  - The rasa seat reviews the config before the first run.
- **Sign-in for the 27 Oct page (Architect, with council 378a/378b):**
  - Real organisational data, read-only, on the tailnet staging origin, behind a labelled pilot sign-in on fixtures. No delegation is activated.
  - The real identity-only sign-in follows as a ZEOconnect revision under the council's I-1 to I-5. Actions wait for B8 (dedicated accounts).
- **Tech stack:** the operator asked at 21:12Z for alignment between zeoapp, the council and the Architect. zeoapp proposes in its 23:00Z checkpoint, the council reviews by 27 Oct 08:00Z, and then the Architect decides.
