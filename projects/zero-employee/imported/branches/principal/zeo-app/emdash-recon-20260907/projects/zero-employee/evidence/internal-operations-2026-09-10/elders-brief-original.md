# Zeo: internal operations within one native experience

**TO:** Principal (zeo-app)  
**PREPARED FOR:** Rod, Operator  
**DATE:** 2026-09-10  
**VERSION:** 1.0  
**TYPE:** Product, interaction, architecture-boundary, implementation and acceptance brief  
**STATUS:** Operator-requested handoff for integration into controlling project records. This document is a specification, not evidence of implementation, acceptance, deployment, or permission to send financial communications or move money.  
**SUBJECT:** Integrate business operations, money, expense preparation and accountant collaboration into the existing Zeo experience without creating a separate finance application.

**Reading route:** Sections 0–2 establish the commission and first-trial boundary; 3–4 specify durable records and truth; 5–12 specify the integrated native experience; 13–15 assign ownership and sequence; 16–19 define measured acceptance; 20 defines the Principal's return packet. Read all requirements before implementation. Later-stage requirements must not enlarge the first trial.

## 0. How to execute this brief

This is the complete handoff. Implement the requirements below through the existing project process. Do not require Rod to repeat the design discussion, choose between previously settled principles, or administer a new planning system.

**MUST** is an acceptance requirement. **MUST NOT** is a prohibited implementation or behavior. A **later-stage requirement** defines compatibility and the gate for that stage; it does not expand the first implementation. A **trial target** is a proposed measured threshold for this brief, not an already observed result. Illustrative names, transactions and amounts are synthetic unless explicitly described otherwise.

Each numbered subsection is a requirement address. Each `AT-` identifier is an executable or observable acceptance scenario. Principal must map implementation evidence to these addresses and identify any unsatisfied requirement. Passing code tests does not establish human usability; a mockup does not establish working financial behavior.

Where this brief specifies an outcome but not a class, table or function name, preserve the repository's existing equivalent. Do not introduce duplicate abstractions merely to match the prose. Where an existing abstraction cannot preserve a required distinction, extend it explicitly and document the migration.

This brief does not authorize a rewrite of the shell or runtime, a new general ledger, new live financial integrations, an external message, or a production payment. It specifies the work to prepare and implement through existing authority and review. Changes that are already authorized under the project's standing commission should proceed under that authority; do not manufacture another approval round.

### 0.1 The outcome

**Rod can run the content business through Zeo, including the work needed to prepare its financial records and complete the accountant's review, without manually reconstructing the business history.**

The first proof is one real entity and one real month. The long-term design must also accommodate Cosmovitral's publishing and commercial operations and Milpapel's orders and fulfilment. Those ventures are validation cases for the shared model, not instructions to build all their workflows now.

### 0.2 The core decisions are closed

1. Zeo owns operational continuity: intent, agreements, work, obligations, evidence, decisions and follow-through.
2. A designated external accounting system remains the authoritative books for each legal entity.
3. Runtime receipts, external financial evidence and accounting entries remain distinct.
4. Orders, invoices, obligations and ongoing relationships have durable identities independent of the work packets that act on them.
5. Money appears within relevant work and has a predictable inspection destination within the organization.
6. Ordinary bookkeeping uncertainties are prepared and grouped into bounded review sessions.
7. The operator supplies missing business facts and consequential judgments. Zeo carries the collection, matching, preparation and follow-up burden within its authority.
8. Inspection tables and batch correction are permitted. Mandatory manual spreadsheet maintenance is not the operating model.
9. Material uncertainty and freshness remain visible at the point of use.
10. The opening Money composition has at most five headline measures and three grouped attention items.
11. Effort is measured across the whole month, including work outside Zeo; close-session time is a separate subtotal.
12. Native quality and operational correctness are both release gates.

## 1. Continuity with the existing Zeo commission

### 1.1 Source basis and limits

The controlling product foundation used here is **ZEO-APP-UNIFIED-EXPERIENCE-PRINCIPAL-BRIEF-2026-09-08.md**, read in full. Its requirements are restated below so this file can stand alone. The current-result and acceptance material at the beginning of **ZEO-APP-EMDASH-SINGLE-FILE-REVIEW-2026-09-08-Rev-8.md** was consulted for the console evidence boundary; its full embedded source corpus was not audited for this brief. The current finance discussion supplies the additional decisions in section 0.2.

No current repository checkout or running macOS build was inspected while preparing this document. Historical implementation reports must not be promoted to present acceptance. Principal must inspect the current checkout and controlling records before attaching a capability status to any feature.

### 1.2 Inherited requirements

| Existing direction | Required financial extension | Forbidden divergence |
| --- | --- | --- |
| Pure native macOS Swift/SwiftUI shell | Reuse native navigation, typography, controls, document inspection and accessibility | React, Electron or an interactive web application embedded as the financial runtime UI |
| Go owns durable state, authority, surface compilation and effects | Financial preparation and authority operate through the same runtime boundary | Swift independently calculating authoritative business state or inventing approvals |
| Versioned runtime-to-app protocol | Add compatible typed content and actions to that protocol | A private finance API that bypasses the established authority path |
| Voice-first input, artifact-first output, temporary interaction over durable work | Dictated expense facts open prepared records; reviews retire while history persists | A second finance chatbot or generated executable interface |
| Signal → Understanding → Proposal → Authority → Effect → Receipt | Preserve that lifecycle for prepared financial actions | Treating a meeting mention, calendar date or model suggestion as authority |
| Availability governs preparation and presentation | Financial reviews share human capacity with teaching, creative and development work | A separate finance calendar, availability budget or source lane |
| On-demand progress and control | Show preparation completeness, blockers, freshness and the relevant work context | A permanent agent-activity dashboard or inferred completion from terminal activity |
| Existing identity centre | Reuse connected identities and explicit account scope | A second OAuth/account directory for finance |
| Expert console within project context | Preserve Rod's route to the existing verified actor and console | Requiring terminal use to finish bookkeeping or cloning a finance terminal |
| Honest console qualification | Retain current read/write, admission, freshness and recovery boundaries | Claiming iTerm embedding, input parity or daily-use acceptance from old tmux observations |
| Zeo is the sole app identity | Use “Zeo” and ordinary business language | Introducing another assistant identity or showing runtime governance vocabulary in ordinary business screens |

### 1.3 Reconcile navigation before adding it

“Today,” “Attention,” “Organization,” and “Money” below describe specific product functions. They do not imply that every historical sidebar label is already implemented or accepted.

Principal MUST inventory current routes and their status. Use the following deterministic rules:

1. If the accepted shell has an organization detail route, add Money as a local view within that route.
2. If an accepted equivalent has a different title, reuse that route and record the mapping. Do not duplicate the destination.
3. If organization detail is not implemented, introduce the minimum durable organization detail route as part of the real one-entity journey. Reach it from existing context selection and search. Do not create an empty organization dashboard or several speculative sidebar entries.
4. If Today/Attention is implemented, financial review items join its existing queue and scheduling behavior.
5. If it is not, the first financial review uses the existing prepared-work entry point and remains accessible from Money. Building a general Today product is not a prerequisite.
6. Keep the current accepted initial application destination. Finance does not make Money the application's default home.
7. Do not move existing Meetings, project or console routes solely to accommodate this increment.

A missing shared capability is a bounded dependency to implement or record, not a reason to create a second shell.

## 2. Exact delivery scope

### 2.1 First real trial: one entity, one month

The first trial MUST include:

- One verified legal entity and the ventures that actually belong to it.
- One selected calendar month and explicit entity reporting time zone.
- The complete declared set of bank/payment accounts needed for that month's trial, or an explicitly partial trial that cannot claim full-month completeness.
- Statement import before live bank feeds. Start with the actual accountant/client export format selected in the readiness step; generic support for every bank format is not required.
- Receipt/invoice file import through existing capture and document handling, including drag-and-drop or file selection.
- Extraction proposals with source evidence, transaction matching, duplicate handling, partial-match handling and evidence gaps.
- Business-context assignment to an entity, venture and optional existing work/order/relationship as applicable.
- A bounded owner review that resumes after interruption.
- A stable Money view and detailed record inspection.
- A versioned accountant package and a recorded handoff through an already authorized channel or an explicit user-controlled file export.
- Accountant questions and corrections returning to the same records.
- A clear distinction between preparation, handoff, review and external period closure.
- Whole-month operator effort measurement and close-session subtotal.
- Restart, source-gap, stale-data and re-import acceptance tests.

Existing email capture or invoice imports may be reused if already qualified. New email integrations, OCR engines or bank-feed vendors are not implicit dependencies. If image extraction is unavailable, offer a small correction surface for the affected document and record the real manual effort; do not silently claim automated extraction.

### 2.2 Outside the first trial

The first trial MUST NOT include payment initiation, autonomous customer reminders, accounting-system writeback, tax filing, automatic legal tax treatment, new Mexican invoicing integration, payroll, inventory accounting, cross-company consolidation, a tax engine, a chart-of-accounts editor, or an independently editable general ledger.

Do not expose disabled feature catalogues for these capabilities. Later-stage design requirements in this brief reserve appropriate relationships and authority boundaries; they do not require empty screens or speculative services.

### 2.3 Readiness inputs: facts to obtain, not guess

Principal must prepare a short readiness record from available project/business records. Ask Rod only for material facts that cannot be established; combine missing facts into one focused request after doing the available work.

| Fact | Required resolution | If unresolved |
| --- | --- | --- |
| Legal entity | Stable ID and verified display/legal name | Synthetic UI development may continue; no real financial trial under an invented entity |
| Venture membership | Explicit relationship to entity, including effective dates where needed | Keep venture assignment unresolved; never create a new legal entity from a brand name |
| Accounts and month | Declared account list, ownership, currency, reporting time zone and period | Label coverage partial and block full-month completeness |
| Authoritative books | Actual accounting system or accountant's identified ledger and reference scheme | Permit preparation, but do not claim ledger synchronization or reviewed books |
| Accountant intake | Required files, columns, document naming/linking, transmission method | Build the agreed adapter only after the intake format is known |
| Correction return | Supported import format or attributable accountant response capture | Do not claim the round trip complete |
| Review availability | Existing availability/shift policy and chosen review window | Reviews remain available on demand; no invented meeting or external calendar invitation |
| Existing authority | Permitted reads, local preparation and any established handoff permission | Prepare/export locally; do not infer permission to contact the accountant |
| Evidence retention | Applicable existing policy and access scope | Preserve imported originals; do not add deletion or expiry behavior by guesswork |

These facts are prerequisites for the affected real operations, not reasons to stop reversible design and fixture work.

## 3. Domain model and ownership

### 3.1 One operator, distinct organizations and entities

The model MUST distinguish:

- **Operator:** the human sharing time and attention across ventures.
- **Organization/workspace:** the governed operational scope in Zeo.
- **Legal entity:** the owner of bank accounts, obligations and authoritative books.
- **Venture/brand:** a business activity that may share a legal entity with other ventures.
- **Work/project/order:** durable business context within that scope.

Use existing equivalent entities where they are valid. Do not assume DuckTyper, Prof Rod, Zero Employee, Cosmovitral and Milpapel are five legal entities. Do not infer Mexican legal incorporation merely from a `.mx` domain.

Each financial source account MUST have a verified owner. The owner of an imported bank movement is derived from that account, not from an LLM's inference about the merchant. A purchase attributed to a different venture does not transfer ownership of the underlying bank movement. A possible payment on behalf of another entity becomes an explicitly unresolved relationship for accountant treatment.

An operator-wide view may group information across ventures, but cannot label a sum of several entities' money as freely interchangeable cash. Cross-currency totals require an explicit conversion basis; stage one presents separate currency totals.

### 3.2 Required durable records

These are logical contracts, not an instruction to create exactly this many database tables.

| Record | Purpose and minimum retained information |
| --- | --- |
| Business relationship | Customer/supplier/accountant identity; organization scope; verified external identifiers; applicable agreements |
| Business object | Stable work/order/subscription/agreement identity; owner; links to captures, obligations and execution work |
| Obligation | Who owes whom; entity; source agreement/document; amount and currency; due-date basis; status; disputed amount if any |
| Source account | Owner; institution/provider; stable account reference; currency; connection/import mode; declared coverage |
| Import batch | Source file hash/reference; account; mapping version; import time; statement period; parser version; rows and issues; control balances if supplied |
| Financial observation | Source-native transaction ID where available; account; amount/currency; pending/booked/reversed state; source dates; original description; import provenance |
| Evidence document | Original bytes/reference and hash; MIME type; source; captured time; extracted fields and versions; document type; access scope |
| Association/allocation | Links between observations, obligations, evidence and business context; allocated amounts; proposal/accepted state; actor and reason |
| Accounting mirror | External ledger identity; external entry/document ID; source version or observation fingerprint; observed time; read-only accounting facts; link to evidence/work |
| Correction | Target and expected version; changed fields; prior values; proposed source/reason; acceptance identity; resulting version and downstream invalidations |
| Review session | Durable selected scope; grouped questions; current item; saved answers; unresolved holds; availability link; effort measurement |
| Period preparation | Entity/period/account coverage; preparation status; exceptions; package versions; handoff and accountant-review evidence |
| Runtime work and receipts | Existing admitted assignment, authorized action, attempts, results and independently observed effects linked to the business records |

An order survives the completion, failure, replacement or retirement of any packet acting on it. A subscription exists without a fabricated monthly project. A meeting remains source evidence; its interpretation is a separate revision. A quote, invoice, payment and credit note retain distinct identities and links.

### 3.3 Four kinds of truth

| Record class | What it can establish | What it cannot establish by itself |
| --- | --- | --- |
| Agreement/obligation | Promised consideration, delivery and amount owed | That payment was initiated, settled or correctly posted |
| Runtime receipt | What Zeo attempted and observed at an execution boundary | Settlement, revenue recognition, tax treatment or accountant acceptance |
| External financial evidence | What the bank/provider/supplier reported, with status and observation time | All business purpose or authoritative accounting classification |
| Accounting entry | How the designated books represent the transaction | That every operational promise was fulfilled or source evidence is complete |

No single green “Done” state may collapse these distinctions. A task called “pay supplier” being complete is insufficient evidence of settlement.

### 3.4 Ledger boundary

Zeo MUST NOT maintain independent authoritative books. The designated accounting system owns posted accounting entries and accounting corrections. Zeo owns linked operational records, original evidence, proposals and observed mirrors.

In later stages Zeo may prepare proposed entries or submit explicitly authorized changes through the designated accounting system. Authorship does not confer ledger authority. A submitted proposal remains a proposal until external status establishes otherwise. Stage one performs no accounting writes.

Where there is no API, an accountant-supplied extract or attributable response may establish an observed accounting state. Preserve its source, date, coverage and limitations. Do not label a manual extract “live sync.” Missing entries in an incomplete extract are not proof of deletion.

An accountant's correction to business context may be applied as a Zeo correction with provenance. A correction to the books is represented as an external result or pending request to that external authority. Never silently edit the accounting mirror to make it match a preferred operational view.

### 3.5 Deterministic monetary requirements

1. Persist money using exact decimal or integer minor-unit representations with explicit currency precision. Binary floating-point MUST NOT own financial totals.
2. Preserve original amount, currency and sign. Do not infer debit/credit sign from UI color.
3. Preserve source-native timestamps/dates; retain date-only semantics where the source provides only a date. Do not invent midnight UTC and shift the transaction into a different day.
4. Store amount allocation explicitly. Accepted allocations may not exceed the available source amount or target outstanding amount without an explicit supported overpayment/credit relationship.
5. Pending observations are excluded from settled balances. Pending-to-booked transitions must not duplicate a movement. A posted bank record proves a booking at that source, not universal finality at every counterparty.
6. Own-account transfers are movements between accounts, excluded from income/expense totals. Unmatched possible transfers remain unresolved.
7. Refunds/reversals are linked movements; do not erase the original purchase.
8. Repeated imports are idempotent when identity is established. Identical-looking legitimate transactions must not be discarded just because merchant/date/amount match.
9. Shared venture cost allocation is management context, not an intercompany journal entry.
10. LLM output may propose extraction, matching or interpretation. Deterministic validation enforces types, arithmetic, ownership, authority, transitions and completeness.

## 4. State, provenance and change rules

### 4.1 Separate status dimensions

Use independent dimensions, not one combinatorial “transaction status” field:

| Dimension | Required states or equivalent distinctions |
| --- | --- |
| Source observation | Pending; booked; reversed; source status unknown |
| Evidence | Missing; candidate found; linked; insufficient; not required under an attributable rule |
| Business context | Unassigned; proposed; accepted; disputed/superseded |
| Matching | Unmatched; candidate; partial; matched; ambiguous |
| Execution | Not proposed; proposed; authorized; submitted; confirmed effect; failed; outcome uncertain |
| Accounting | Not observed; proposed externally; observed posted; correction requested; corrected externally; source stale |
| Period | Collecting; needs information; ready for handoff; handed off; accountant reviewing; accountant reviewed; reopened |

Display only the distinctions relevant to the current question. Retain the others for inspection and validation.

“Accountant reviewed” requires explicit attributable evidence for the package/period version and no unresolved change invalidating that review. It does not assert statutory filing or ledger period closure. External period closure is a separate sourced fact; Zeo has no “close authoritative ledger” action in stage one.

### 4.2 Evidence identity and revision

Preserve original uploaded bytes. Extracted text, resized previews, OCR corrections and model interpretations are separate derivatives. Linking a document never replaces its original. Retain extraction model/parser version where applicable.

Every accepted mutation records actor, time, previous and resulting version, reason/source and scope. A saved review session references record versions. A changed amount, payee, entity, bank detail, document or action scope invalidates affected approvals. Navigation changes and visual formatting alone do not invalidate business approval.

A late document or accountant correction after handoff creates a new preparation/package version. Keep the earlier handoff immutable. Show the delta and which review status is no longer current. Never rewrite a package that has already been sent.

### 4.3 Uncertainty

Represent “unknown,” “missing,” “disputed,” and “not applicable” explicitly. None is zero. A model's confidence score alone cannot turn a proposal into accepted accounting treatment or payment authority.

Stale observations remain inspectable with their timestamps. If a current headline cannot be supported, replace its value with the relevant state. Do not hide a material limitation in a tooltip or document drawer.

## 5. Native information architecture

### 5.1 Surface contract

| Surface | Entry and role | Required continuity | Exit behavior |
| --- | --- | --- | --- |
| Existing capture | Invoke, dictate, drop a file, select a file or reuse qualified inbox capture | Current organization/work context plus original source | Save a draft or prepared record; no implicit send/payment |
| Existing work detail | Open a project, order, agreement or recurring relationship | Contextual money summary linked to the same financial records | Back returns to previous selection and scroll |
| Organization → Money | Open from existing organization context or global search | Entity/venture scope, coverage, period and stable record inspection | Does not change app-wide default destination |
| Prepared review | Open from Money or existing Today/Attention function | Same review-session model, availability and saved answers as other prepared work | Save progress; unresolved work remains available |
| Evidence inspector | Select a document/observation link | Original document and related business context | Close inspector without losing the underlying review |
| Period preparation | Open the month within Money | Account coverage, questions, package versions and accountant review | Return to the same month after handoff/restart |
| Progress/console | Existing inspect route from the active work | Same runtime assignment/verified actor where available | Existing detach/reattach rules; no financial side effect |

### 5.2 Stable routes and shared state

Each durable business record, review session and period has a stable internal route. UI strings may change; record identity may not. Opening a transaction from search, an order or Money resolves to the same record/version, not three copied entries.

Scope MUST always be visible when it affects interpretation: organization/entity at the destination level, venture when filtering within it, and currency beside relevant amounts. Switching organization while an unsaved correction is open offers Save draft, Discard changes, or Stay. Already persisted answers need no redundant confirmation.

Contextual capture uses the selected scope as a proposal, not authority to override account ownership. Shared identities and documents use existing scoped references; financial records may not expose another entity's documents merely because Rod can access both.

### 5.3 UI titles and language

Use these ordinary titles where an equivalent accepted title does not already exist: **Money**, **Review**, **Transactions**, **Documents**, **Subscriptions**, **Month**. These are local views or record types, not a mandate for six top-level tabs.

Use context-specific actions: “Import statement,” “Add document,” “Review 3 questions,” “Save assignment,” “Prepare package,” “Export package,” “Record accountant response,” “View source.” Avoid a generic “Approve” where the object of approval is unclear.

Technical action vocabulary such as `External action proposed` remains in the runtime contract/inspectable audit. The ordinary decision surface says exactly what will happen: “Send September's package to [verified accountant]” or, in a later stage, “Pay [supplier] [amount].” One authority object powers both; do not build a separate financial approval system.

Do not expose WorkPacket IDs, admission IDs, provider internals, journal codes or connection credentials in the ordinary flow. Expert inspection may show technical provenance where useful. Expert console access remains available in its established project context.

## 6. Money opening composition and visual contract

### 6.1 What the opening must answer

On opening Money, Rod must be able to determine whose money he is viewing, how current and complete the evidence is, whether he is needed, and where to inspect further. It must not require a chat prompt, an onboarding tour, hover-only explanation or knowledge of bookkeeping terminology.

### 6.2 Fixed initial information budget

The opening Money composition consists of:

1. A context header with entity/venture scope, period where relevant, and an account-coverage/as-of label.
2. **Zero to five headline measures.** Display only qualified capabilities; stage one does not build five fake tiles to fill the allowance.
3. **Zero to three grouped attention items.** These are compact actionable summaries, not three additional dashboards.
4. A single counted “View all [N] questions” link when additional groups/items exist, with urgent count explicitly named when applicable.
5. Compact routes into detailed inspection and the current month's preparation.

The cap applies to the Money opening composition. It does not cap transaction rows inside a selected inspection view, the contents of a review session, or the whole application's general work overview. Do not hide additional metric grids just below the opening fold; the same opening route must respect the budget throughout.

Freshness and material uncertainty are attached to the affected measure. Their presence is mandatory and cannot be waived to satisfy the visual cap. Use concise meaningful status, not shrinking typography. Detailed assumptions appear on inspection.

### 6.3 First-trial opening

Stage one may show a confirmed historical cash snapshot only if the imported control balances and coverage support it. Label it “Cash at [statement end date]” with the account scope. Do not call it “Cash now.” If there is no supported balance, omit the measure and show the preparation view with the missing-source status. Missing cash data is not an empty £0 balance.

Show current month's preparation as a compact work status, for example: “September records · 2 questions need you · bank records through 30 September.” This is sourced preparation state, not a forecast or a declaration that the books are closed.

Use compact grouped attention, such as “September records — 2 questions” and “Accountant response — 1 question.” Do not list every transaction needing a document on the opening screen.

### 6.4 Later qualified measures

The initial five-measure trial composition, once the necessary capabilities exist, is:

| Measure | Meaning | Required visible qualifier | Details on inspection |
| --- | --- | --- | --- |
| Cash | Observed booked account balances in declared scope | As-of time/date and any missing account | Account balances, exclusions and pending movements |
| Expected in · next 30 days | Outstanding expected receipts within the window | “Expected”; material disputed/uncertain portion | Invoices, due dates, assumptions, credits and partial payments |
| Committed out · next 30 days | Known unpaid obligations within the window | Coverage/incomplete commitments where material | Bills, renewals, commitments and unresolved amounts |
| Tax reserve | Actual designated cash or a clearly labeled management earmark | “Held separately” or “Earmarked”; never implied tax liability | Basis, latest reviewed estimate if separately available, overlapping earmarks |
| Cash forecast · 30 days | A deterministic scenario using supported opening cash and dated movements | “Forecast”; material missing assumptions | 30/90-day scenarios, timing assumptions and included movements |

Do not ship the later composition until each displayed value has a defined calculation and evidence coverage. The 90-day forecast is available on inspection, not a sixth headline. An unsupported measure is omitted if the capability is absent, or replaced by its explanatory unavailable state if the user already relies on that capability.

Never label cash minus selected expenses “profit” or “safe to spend.” Never subtract an earmark twice from a cash forecast. Expected receipts and obligations must be deduplicated against settled movements and one another. A past-due invoice is visible as overdue; do not silently move its contractual due date to tomorrow to populate the forecast.

### 6.5 Attention prioritization and overflow

Each underlying question has one owner, affected scope, required decision, consequence, actionable-by time when supported, readiness and state. Group first by shared decision context: same period/entity and same business question or accountant request. A group may batch several similar transactions; the detail enumerates them before a batch edit.

Order groups by: existing authorized urgency policy; latest time for a useful human decision; readiness; then age. Missing dates do not imply an emergency. If no urgency policy exists, routine finance questions must not generate exceptional notifications.

Urgent items use the first available group slot. If urgent items exceed the visible budget, aggregate them into a clearly counted urgent group and show the earliest actionable time. Never leave an urgent item only behind a generic “more” link. Inspection of the group reveals the complete list.

Resolving an item updates the count. The active row does not jump away while Rod is reading or editing; apply reordering on explicit advance or return. The last item resolves to a quiet state with access to history, not a congratulatory interruption or new suggested task.

## 7. Prepared financial review: exact interaction

### 7.1 Entry and preparation

The review is a temporary native workspace over durable questions. Before requesting Rod's time, Zeo searches within already authorized sources, validates candidate evidence, groups related uncertainties and identifies the exact missing fact. “Please reconcile your transactions” is not an acceptable prepared question.

Entry shows scope, number of decisions, why they are needed, and an estimated engagement range only when there is a defensible basis. Initially use “3 questions” without an invented duration. Later estimates derive from observed comparable sessions with uncertainty retained.

The workspace has one main question, adjacent or expandable evidence, relevant business context, a precise action and a clear save/hold route. Reuse the existing prepared-artifact layout; do not create a finance wizard with a new navigation grammar.

### 7.2 Assignment example

For a £120 Adobe charge whose account ownership is known but venture assignment is uncertain:

1. Display date, merchant, £120, the owning entity and linked invoice/source statement.
2. Ask “Which activity was this for?” with actual eligible ventures and “Split” and “Leave unresolved.” Do not offer ventures from an unrelated entity as a simple ownership reassignment.
3. If the selected work context proposes a venture, show it as a proposed value with its reason.
4. “Save assignment” changes management/business context only. It does not post accounting entries or infer tax deductibility.
5. “Split” requires exact amounts or percentages that sum correctly; show the resulting amounts before save.
6. A possible cross-entity purchase is routed to an explicit accountant question; preserve the source account owner.
7. After save, provide a reversible correction path and advance only through the established review interaction. Do not secretly create a merchant-wide rule.

### 7.3 Evidence-gap example

For a £48 purchase without a receipt:

1. Show the booked bank observation and exact missing evidence.
2. Present existing search results or “No matching document found in [authorized scope]” with the last search time.
3. Allow Add document, Record explanation, or Leave unresolved. An explanation is not relabeled a merchant receipt.
4. A “Request receipt” action, if later supported, prepares an exact external message and recipient under normal authority. It is not sent merely because evidence is missing.
5. “Not required” may be used only with an attributable accountant decision or valid scoped policy; it retains that basis.

### 7.4 Batch correction

Support selecting multiple prepared records and assigning the same business context or applying a verified rule. Before saving, display record count, entity scope, changes and exclusions. Mixed-entity ownership changes are prohibited. Mixed currencies remain explicit even when the change is nonmonetary.

Do not hide per-record failures. Persist successful independent changes with results and retain failed items, or use a genuinely atomic supported operation. The UI must state which behavior applies. Reopening the review must never repeat already committed changes as new work.

### 7.5 Pause, defer and resume

Closing a review saves committed answers and the current draft according to the existing unsaved-change convention. It does not accept remaining proposals. Resume returns to the same question, evidence selection and scope unless a source revision requires revalidation; then show the exact changed fact.

“Leave unresolved” requires no fabricated answer. Record a reason when the reason changes follow-up, such as Waiting for accountant or Need to find document. Defer affects presentation time, not invoice due date or underlying obligation. A missed review remains on demand and is explicitly held/replanned under the shared calendar policy; it never silently rolls forward forever.

### 7.6 Learning without hidden authority

Rules are explicit records with entity/account/merchant or other supported scope, action, basis, version and owner. A one-off answer does not create a rule. Offer a separate understandable “Use this assignment for future matching charges” control when evidence supports that rule, default off in stage one.

Rules may fill business-context proposals or accepted routine assignments under existing authority. They may not infer payment authority, legal tax treatment or another entity's ownership. A change of merchant identity, account, currency or relevant pattern invalidates applicability rather than forcing a match. Correction history is preserved; a bad rule can be disabled and affected records reviewed.

## 8. Capture and import workflows

### 8.1 Statement import

1. Rod selects the file through existing native file handling.
2. Zeo identifies a supported format and proposes the mapped account. If identity is ambiguous, ask for account confirmation before accepting rows.
3. Show account owner, currency, statement coverage, row count, any control balances and mapping ambiguities.
4. Unknown date format, sign convention or account ownership blocks affected financial acceptance. Do not guess that `03/04` is March 4 or April 3.
5. Preserve the original file and mapping/parser version.
6. Validate every row. A rejected row remains in the import report with source position and reason; a skipped row cannot disappear from completeness accounting.
7. Commit the batch with restart-safe progress and idempotent identity. A crash must not leave the UI claiming the whole import succeeded when only part is durable.
8. Report imported, already known, ambiguous and rejected counts. Repeated sources update provenance without double-counting established identities.
9. Check supplied opening/closing balance controls. A discrepancy is visible and blocks a claim of complete coverage for that account/period.

When a bank export has no stable transaction identifiers, a fingerprint may identify candidates but is not sufficient by itself to delete duplicate-looking transactions. Preserve batch/row provenance and expose ambiguous overlap for bounded review.

### 8.2 Document capture

Support dropped or selected originals using existing document services. Capture file name, hash, source and scope. Recognize byte-identical duplicates; allow multiple observation links to one document where appropriate. Different documents with the same amount are not duplicates by default.

Extraction preserves field-level source location where available. A material ambiguous total, currency, entity or date becomes a question. A receipt photograph may create a candidate purchase record before a bank observation exists; later matching connects it without creating a second expense.

### 8.3 Dictation and meeting input

“I just paid forty pounds for cables” creates a proposed expense fact with capture provenance and unresolved date/account/currency details as needed. The selected context helps preparation. It is not proof of bank settlement and does not initiate a payment.

If dictation says “forty” and the linked receipt says £48, retain both and ask for the discrepancy rather than silently rewriting the source. A meeting commitment to purchase creates a proposed obligation/work item, not a booked expense.

Use existing application-wide input and recording behavior. Do not require entry into a finance recording mode, add a new voice engine or alter microphone/system-audio qualification. Keep active recording indicators and accessible stop controls unchanged.

### 8.4 Matching and reconciliation

Candidate matching may use verified identifiers, amount/currency, dates, merchant and document references. Record the matching basis. Exact identifier matches and already authorized scoped rules may complete routine linking; ambiguous candidates remain proposals.

Support one payment covering several invoices, one invoice paid by several payments, payment-provider fees, refunds, and credits as distinct relationships. Do not force a one-transaction/one-document data model. Where a compound case is not implemented in the first adapter, retain it unresolved with full evidence and include it in the accountant package; do not fabricate an allocation to pass the trial.

Reconciliation has several explicit scopes: source rows imported completely; bank movements matched to evidence/obligations; operational context reviewed; external accounting results reconciled. “Reconciled” in UI must name the relevant scope or use a more concrete statement.

## 9. Month preparation and accountant round trip

### 9.1 Period workspace

The Month view is a durable work detail with readiness and evidence, not a new dashboard. It includes declared account coverage, outstanding owner questions, accountant questions, source discrepancies, package versions and accountant-review evidence. Opening it must explain what prevents readiness and who can resolve it.

Internal completeness partitions every imported source row into represented, established duplicate, explicitly excluded with reason, or rejected/unresolved. No row may be unaccounted for. “Excluded” means out of the agreed preparation scope; it does not mean deleted from financial history.

### 9.2 State transitions

| Transition | Required condition | Must not imply |
| --- | --- | --- |
| Collecting → Needs information | Known missing source, evidence, context or discrepancy | Rod must personally resolve every gap |
| Needs information → Ready for handoff | Agreed coverage established; all rows accounted for; unresolved exceptions explicitly acceptable in the accountant's intake contract | Books are correct or filed |
| Ready for handoff → Handed off | Exact package version transmitted or a manual handoff explicitly recorded with attributable evidence; local export alone is insufficient | Accountant acknowledged receipt or completed review |
| Handed off → Accountant reviewing | Attributable acknowledgement or response establishes that state | Review completed |
| Accountant reviewing → Accountant reviewed | Explicit review of the relevant version/scope; accepted returned corrections incorporated; no invalidating unresolved changes | Tax return filed or external ledger period locked |
| Any later state → Reopened | New material evidence/correction changes reviewed content | Earlier evidence or handoff erased |

Local export alone is displayed as “Exported”; the internal handoff record retains `exported`, `sent`, and `receipt/acknowledgement observed` separately. Use “Handed off” in ordinary UI only once the chosen process has evidence of actual handoff. Principal must preserve this distinction even if the runtime reuses a broader workflow stage.

### 9.3 Package content

The first package MUST be usable without installing Zeo or opening its private internal routes. Agree the format with the actual accountant first. At minimum retain:

- Cover/readme: entity, month, time zone, declared accounts, currencies, source coverage, preparation date and package version.
- Machine-readable transaction schedule with stable Zeo references, source references, original amounts/currencies/dates, business assignments and explicit status.
- Original supporting documents, with portable relative references and a document index.
- Allocation/matching schedule for splits, partial payments, refunds and transfers when relevant.
- Questions and exceptions: exact record, missing fact, proposed interpretation if any, evidence links, responsible party and current state.
- Source/import controls and explicit excluded/rejected records with reasons.
- Correction-return instructions and stable record references.
- A manifest of included files and hashes so a later package can be distinguished from the reviewed version.

Do not export live credentials, unrelated meetings, unrelated entities' records, private runtime logs or console histories. Include only the business evidence required for the agreed handoff.

CSV exports must preserve values and prevent spreadsheet formula execution from untrusted text fields. Keep raw source text in original evidence; document any export escaping. Files must not depend on expiring local `file://` links or live Zeo sessions.

### 9.4 Handoff authority

Preparing and exporting a package is a local operation. Sending it to an accountant is an external action with a verified recipient, declared entity scope and exact package version. Reuse existing permissions if they explicitly cover that send; otherwise prepare the exact action for the operator's decision. Do not infer permission from this brief's existence.

Bind approval to recipient, channel, attachments/package hash and material message content. A new package version or changed recipient invalidates the old send approval. A timeout after submission is an uncertain outcome; inspect external evidence before retrying. Never replay a possibly completed send as though it had definitely failed.

### 9.5 Questions and returned corrections

1. Ingest the accountant's supported return file or let Rod attach the attributable response through existing capture.
2. Identify entity, period, package version and referenced record. An unmapped correction remains a visible exception.
3. Preserve the original response and its identity/time. A manually entered paraphrase is labeled as such; it is not an external ledger observation.
4. Distinguish a question, proposed correction, accepted external accounting result and review acknowledgement.
5. Zeo first searches existing authorized evidence for the answer; ask Rod only when his fact/judgment is still required.
6. Apply accepted operational corrections using version checks and retained history. Import accounting results into the mirror with their external identifiers/source.
7. If the correction targets an old version, show the mismatch. Do not overwrite a newer accepted fact silently.
8. Recalculate affected management totals and readiness deterministically. Reopen affected preparation/review states where necessary.
9. Future rules require explicit scope/acceptance. An accountant correcting this month does not automatically authorize a global rule.
10. Close the question only when the response/result is attributable and linked. Exporting an answer is not proof that the accountant accepted it.

The first trial is incomplete until this round trip is observed. A beautiful package alone is insufficient.

## 10. Calendar, availability and attention

### 10.1 Shared human capacity

Financial reviews use the same availability and preparation model as development and editorial reviews. One person has one capacity budget across ventures. Existing appointments and protected time remain authoritative calendar constraints; empty space is not automatically available work time.

Preparation may run within authority while Rod is absent. Ordinary questions become salient in an agreed window and stay available on demand. Do not generate a notification for each extracted receipt, matched transaction or actor status change.

### 10.2 Dates are not appointments

Maintain distinct fields for financial due date, latest useful decision time, proposed review session and external calendar event. A bill due on Friday is not automatically a Friday meeting. A review deferred to Monday does not move the bill's due date.

Use the existing date/agenda treatment for dated obligations. No permanent finance lane, second calendar, automatic shared event creation, or fragmentation of a coherent review into arbitrary gaps. If the accepted calendar cannot yet display obligations distinctly, provide their dates in Money and prepared work until the shared component is extended.

### 10.3 Preparation and missed sessions

If a review is not ready, report that before its window when possible: what is missing, what Zeo can continue, and whether to hold or use a meaningful prepared subset. Do not invite Rod into an empty waiting room.

If Rod misses a review, preserve the work and record an explicit hold/replan. Do not assume approval, keep rolling it forward invisibly, or split it into fragments to fill the next day. Shutdown shows which authorized preparation continues, what waits, and the next actual need for Rod.

### 10.4 Action deadlines and interruptions

Routine finance does not gain special interruption privileges. Only existing explicitly authorized exceptional-interruption policy can interrupt protected time. Show impending consequences in on-demand inspection even where notification is not authorized. If no human decision arrives, hold the action or continue within prior authority; do not manufacture permission from urgency.

## 11. Progress, offline behavior and recovery

### 11.1 Progress language

Use measurable preparation outcomes: “80 of 96 documents matched,” “2 business questions remain,” “Package exported; accountant review not yet observed.” Separate account coverage, document matching and accountant review. A single 100% bar must not suggest all three are complete.

For investigation use evidence-based state: “Two possible matches; no allocation accepted.” For unavailable observation use “Last checked [time]; current status unknown.” Agent activity or a running animation is not evidence of business completion.

Rod can inspect the work and, where already qualified, its existing actor/console route. The financial user journey remains complete without that console. Do not create a second execution registry or allow a model's self-described identity to determine the visible actor.

### 11.2 Three separate availability facts

Show the facts appropriate to the surface:

- Runtime availability: whether local work can currently execute.
- Source availability: whether an external account can currently be refreshed.
- Data coverage/freshness: what the latest durable observation actually covers.

“Connected” does not mean the latest data is complete. “Offline” does not make already stored evidence disappear. A statement through 30 September remains a valid historical statement when the network is down, but it is not a current bank balance on 10 October.

### 11.3 Persistence and failure

Previously stored records and documents remain inspectable without network access. If the runtime is unavailable, the app may show an approved local read-only projection with its version/time; it cannot become a second writable authority. Unsaved local draft handling must be explicit.

Restart restores entity scope, selected period/record and resumable review. Uncommitted effects never appear complete. A failed import shows durable progress and affected rows. Unknown external outcomes trigger observation/reconciliation, not automatic effect replay.

Documents needed for the trial must survive routine restarts and the project's supported backup/restore path. Retain existing encryption, custody and access controls. Secrets stay within the established identity/connector boundary; do not add tokens to finance records, logs, exports or UI-generated prompts.

## 12. Native quality and seamlessness gates

### 12.1 Component reuse

Principal MUST produce a reuse map naming the actual existing components for navigation frame, context switcher, capture, evidence inspection, prepared review, decisions, status/freshness, search, history and console access. Mark a gap explicitly if an equivalent does not exist.

Financial surfaces must reuse the shell's typography scale, spacing tokens, selection behavior, focus ring, keyboard conventions, system appearance and accessibility semantics. New components are permitted only for a missing interaction requirement and must become reusable shell components where applicable.

Do not add a finance-specific font, accent palette, mascot, ribbon toolbar, onboarding carousel or miniature sidebar inside the main content. Charts are optional later inspection tools, not mandatory opening decoration.

### 12.2 Focus and continuity

No scheduled event or completed background job steals focus or replaces the active surface. After save, the selected record and evidence remain stable until the operator advances. Navigation back restores filter, selection and scroll position. Closing an inspector retains the main review. Resolved temporary reviews retire through the existing convention, while history remains searchable.

Native tables may support selection, sorting, search, keyboard navigation and efficient batch edits. Every sortable financial column has a defined sort basis. Display truncation cannot conceal currency, negative sign, amount, owning entity or material status; reveal full document/merchant titles accessibly.

### 12.3 Accessibility and input

All first-trial tasks must be completable by keyboard without dictation. Voice is an additional input path, not an accessibility requirement. Use logical focus order, labeled controls, visible focus, semantic table rows and accessible document alternatives where extraction exists.

Do not rely solely on red/green, motion, hover or sound. Respect system Reduce Motion, contrast and light/dark appearance. Evidence zoom and text selection remain available. Do not shrink text to fit the screen budget. Long entity names, translated merchant names, negative amounts and large amounts must remain legible.

### 12.4 Trial performance and visual evidence

The following are new trial targets to measure on the actual supported Mac/build and document with hardware, build and dataset. They are not claims about current performance:

- At 1,000 stored transactions and 200 documents, opening a local cached Money/record view has p95 usable-content latency at most 500 ms over 20 warm navigations.
- Local first-trial filter/search over that dataset returns usable results within 1 second at p95 over 20 representative queries.
- Parsing/import/OCR never blocks ordinary navigation, stop/pause, recording controls or the UI event loop. Long operations display persisted progress and explicit failure/cancellation state.
- At a 1280×800 logical-point window and the current supported minimum window size, verify the opening cap, meaningful labels and accessible inspection without overlapping controls or concealed material status. Record actual dimensions; do not assert a new supported minimum if the existing app has a different one.

If a measured target fails, report the actual value and the concrete remaining risk. Do not weaken targets or claim acceptance silently. Product usability still requires Rod's observed trial; automated accessibility-tree assertions alone do not establish visual clarity.

## 13. Cross-component ownership and contract

| Component/owner | Responsibility in this increment | Must not own |
| --- | --- | --- |
| zeo-app Principal | Integrated native journey, rendering, accessibility, draft interaction, context continuity, UI evidence and end-to-end acceptance coordination | Independent ledger, financial authority engine, connector custody |
| ZEO Go/runtime owner | Durable business relationships and workflow state in the accepted domain location; validation; authority; versioned surfaces/actions; receipts and recovery | Model-invented settlement or UI-only completion |
| Zeocore capability owner, where already applicable | Typed reusable import/extraction/provider capability contracts following existing ownership | A second orchestrator or ad hoc shadow financial database |
| Zeoconnect owner, where already applicable | Managed identity/custody/provider reads and later authorized external effects under established contracts | Business-context inference becoming authorization |
| External accountant/ledger | Authoritative accounting treatment, posted entry corrections and attributable review | Requiring Rod to reconstruct operational evidence manually as the default |

Principal coordinates these seams through existing project records. This table does not assert the current code location of business entities or require relocating accepted code into a new service. Inspect and map the actual implementation before assigning changes.

### 13.1 Runtime surface/action fields

Extend the existing protocol with equivalent typed fields for:

- Stable subject ID/type and owner/scope.
- Schema version and subject revision.
- Observation time, source coverage and availability status.
- Display values with semantic money/date/status types.
- Evidence references and access scope.
- Action type, exact parameters, expected subject revision and authority requirement.
- Idempotency/correlation identifier for mutation/effect attempts.
- Result distinction: draft saved, local change committed, external action submitted, external effect observed, failed or uncertain.

The app must not execute free-form model text as code, a payment request, a connector call or a terminal command. Unknown protocol/action types render a safe unsupported state and retain work. Do not change accepted console or capture protocol behavior to add financial content.

### 13.2 Integration evidence

For each new capability record: actual owning package; schema/version; input/output contract; authority path; persistence location; failure semantics; current test/evidence; first stage using it. A proposed integration is not “available” because a provider has an API.

No vendor is selected by this brief for bank feeds, payment initiation or Mexican invoicing. Selection belongs to the later stage based on the actual entity, account coverage, permissions, operational fit and supported contract.

## 14. Later-stage commercial continuity

These requirements prevent stage-one dead ends. Build the records/relationships required by the first real trial; implement later workflows only when their stage is opened.

### 14.1 Content/media engagement

Preserve agreement → deliverables → acceptance → invoices → payments as linked records. A workshop, sponsorship or commission may have several deliverables, deposit/final invoices, credits and partial payments. Payment settlement, customer delivery acceptance and external accounting status remain separate.

Contextual work detail may show collected amount, known direct costs, remaining commitments and unresolved adjustments. Label these precisely. Do not present collected cash as recognized revenue or direct contribution as overall business profit.

### 14.2 Cosmovitral

Editorial stories and advertiser agreements are distinct durable objects. Commercial delivery evidence may link to a published placement. Advertiser authority over agreed placement/material does not become editorial authority over a story.

A recurring subscription or advertising contract is an ongoing relationship with dated obligations and linked execution work, not a copied monthly project. The revenue model must be established from actual business decisions; do not invent subscriptions or ad sales because they appeared as examples.

### 14.3 Milpapel

The order is the stable customer-facing and operational identity. Its lifecycle must accommodate specifications, price/quote version, customer proof approval, deposit/final billing, supplier acceptance, production, delivery and issue resolution. A reprint belongs to the original commercial history, with its own work and cost records.

The order may have multiple customer payments and supplier costs. Customer collection and supplier payment may occur on different dates. Payment fees, delivery, discounts, refunds and rework must be representable. Establish whether the business is seller/principal or intermediary before defining accounting treatment; the app must not infer that from fulfilment being outsourced.

Expected order contribution uses the current agreed net sales basis less known expected direct costs. Actual direct contribution uses completed/observed direct amounts with credits/refunds and explicitly stated cost coverage. Excluded overhead and unresolved tax treatment remain identifiable. Neither metric is labeled net profit. Missing supplier costs mean contribution unavailable or incomplete, not a zero-cost order.

### 14.4 Mexican invoicing boundary

A later Mexican invoicing adapter must use the designated qualified external invoicing service and applicable verified business configuration. This document is not a tax specification and does not assert that storing a stamped XML is the full workflow.

Before release that adapter must define required customer/entity inputs, validation, submission, authoritative document identity/status, originals, rejection, corrections/cancellations and any related documents required for the selected workflow. Verify current jurisdiction/provider requirements at implementation time. Do not create tax values or select treatment from model inference alone.

The invoice is a durable legal/business record linked to the order. Its XML/PDF and provider observations are typed evidence, distinct from a runtime execution receipt. A provider timeout cannot be treated as proof that no invoice was issued.

### 14.5 Financial actions and accounting writeback

Before enabling any payment, customer reminder or accounting write, demonstrate its authority path and outcome recovery independently. Approval binds entity, counterparty, amount/currency, destination, source account, supporting record version and action scope as applicable.

An approved bill is not a standing mandate for future bills. A supplier bank-detail change invalidates affected payment approval. Calendar placement does not approve execution. API submission success is not final settlement/posted state. Observe the relevant external result, preserve partial/uncertain outcomes and use safe idempotency/reconciliation before retries.

## 15. Delivery sequence and stage gates

### Stage 0 — Reconcile and prepare

Produce the current-route/component map, capability status, first-trial readiness record, actual accountant intake/return contract and a small implementation sequence. Preserve current capture/console reliability gates. A source conflict is reported with exact controlling record and proposed reconciliation; do not reopen settled design preferences.

**Exit:** clear ownership and known prerequisites; no invented real entity, ledger or integration. Synthetic work may proceed while external facts are collected.

### Stage 1 — Native synthetic journey

Implement the smallest continuous route: import → inspect matched records → review grouped questions → prepare period package → ingest attributable correction → revisit the same record. Use the fixtures in section 17. Include restart and material-source-change behavior. Render through the actual native shell and actual versioned runtime contract.

**Exit:** relevant correctness, navigation, cap, accessibility and recovery scenarios pass; actual-window evidence exists. Mockups may precede implementation but cannot pass this stage alone.

### Stage 2 — One real month

Use the declared real entity/accounts, the agreed accountant format and authorized handoff. Record all operator effort and outside work. Complete one attributable question/correction round trip. Preserve unresolved items honestly; do not convert missing work to accepted status to finish.

**Exit:** first-month functional acceptance and a credible effort baseline. This is not yet proof of falling effort over three months.

### Stage 3 — Three-month effort and quality trial

Repeat with comparable scope, measuring volume, effort, outside work, accountant burden and remaining exceptions. Make specific preparation/interaction corrections based on observed friction. Retain the opening-screen cap unless a documented trial finding justifies a concrete exception.

**Exit:** evidence supports reduced administrative burden without weaker completeness or shifted work. Failure to improve remains a reported product finding, not a reason to hide the metric.

### Stage 4 — One commercial lifecycle

Prove one actual content/media engagement through agreement, delivery, invoicing, collection and reconciliation, reusing the same objects/reviews. Add appropriate controlled external actions only through their qualified gates.

**Exit:** no manual reconstruction of agreement/delivery/payment history; partial payment and correction behavior observed.

### Stage 5 — Forecasting and additional venture workflows

Add verified commitments, dated cash scenarios and appropriate contextual measures. Prove a Milpapel order including supplier commitment and rework; prove the actual Cosmovitral commercial workflow if selected. Bank feeds, accounting writeback and Mexican invoicing are separately qualified integrations within this expansion.

Do not block a useful first trial on Stage 5. Do not deploy Stage 5 effects under Stage 2 authority.

## 16. Effort, quality and experience measurement

### 16.1 Primary measurement

Record **total active operator minutes spent maintaining the financial record throughout the month**, not only at closing. Include capture, finding evidence, explaining context, correcting Zeo, reviewing, accountant correspondence, export/upload, recovery and work performed in another app. Count minutes once even if they serve multiple categories.

Keep separate subtotals for the final close/review sessions and setup/learning. Setup time remains visible; do not delete it from the total. For cross-month work attribute the active time to the financial period it serves and retain the actual activity date. Separate genuine business decisions, such as whether to buy equipment, from bookkeeping administration; report them without using their exclusion to hide administrative tasks.

### 16.2 Collection method

Reuse existing engagement measurement if qualified. Otherwise use an explicit lightweight session timer: start when Rod starts a review, pause/stop on his action, and ask for a duration correction at session end. Do not infer active work from a foreground window or idle threshold alone. If observation is interrupted, mark the interval estimated/unknown and ask for one bounded correction.

Provide a single quick entry for outside-Zeo minutes and purpose. No screenshots, keystroke logging or intrusive activity surveillance are required. Measure the effort of recording effort and keep that visible. An unrecorded interval is missing measurement, not zero minutes.

### 16.3 Monthly report

| Metric | Definition/use |
| --- | --- |
| Total operator administration minutes | Primary whole-month absolute measure, including outside work |
| Close-session minutes | Subtotal attributable to final preparation/review, not a substitute for the primary metric |
| Setup/learning minutes | Visible subtotal explaining first-month onboarding |
| Minutes per 100 unique movements | Volume context; exclude established duplicate imports from denominator |
| Complexity context | Account count, currencies, splits, missing documents and accountant corrections; no invented weighted score |
| Interruptions | Unplanned finance interruptions; distinguish grouped review sessions from individual questions |
| Preparation readiness | Review sessions ready by agreed time; record missed preparation and reason |
| Evidence/control quality | Missing sources, unresolved rows, incorrect matches, corrections, package rejection/rework |
| Accountant effort | Accountant-reported time where available; otherwise unknown, with visible rework/question counts |
| Measurement coverage | Recorded/estimated/unknown intervals and known outside work |

Report absolute and normalized effort together. A larger month may legitimately use more total minutes; a quieter month may create a misleading apparent improvement. Do not claim normalization establishes equal complexity.

### 16.4 Three-month disposition

Month one establishes the baseline. Expect administration effort to fall across the first three comparable months. Functional acceptance can pass after month one; burden-reduction acceptance cannot be declared until the three-month evidence exists.

To claim burden reduction, month three must show lower comparable effort than month one, with an explanation of the month-two trajectory and no deterioration in completeness, unresolved backlog or accountant rework. A temporary non-monotonic increase must be explained using observed workload/setup facts; do not fabricate a smooth decline. If scope changes too much for comparison, report the result as inconclusive and identify the comparable subset.

No numerical percentage reduction was agreed in the discussion; do not invent one as an Operator promise. Record the observed reduction. Three months provides an initial signal, not a universal marketing claim.

### 16.5 Experience observations

During the native trial, ask Rod to locate a disputed expense, find a subscription, explain a balance, resume an interrupted review and inspect the accountant's correction without prompting where to click. Record success, misnavigation, time spent orienting and any outside workaround.

The principal's evidence must answer: did Rod know which entity he was in; did he understand why Zeo needed him; could he find prior evidence after a surface retired; did the review feel prepared; did he have to maintain another task list; did the opening remain calm under realistic missing data?

Do not optimize approval count, agent utilization, app-open time or calendar occupancy. The operating goal includes Rod being able to leave the app confidently.

## 17. Deterministic acceptance fixtures

All fixture names and amounts below are synthetic and must never be inserted into real production books or sent to a real accountant. Use them to prove arithmetic, identity, rendering and failure behavior.

### 17.1 Fixture A — One month, two accounts, one entity

Entity: **Example Media Ltd**. Currency: GBP. Period: September 2026. Reporting zone: Europe/London. Accounts: Current and Reserve. Opening balances: Current £1,000; Reserve £0. Both accounts belong to the same entity. Ventures: Studio and Teaching, both within that entity.

| Source row | Account | Booked movement | Linked evidence/context |
| --- | --- | ---: | --- |
| A-01 | Current | −£48.00 | Cables; receipt missing; owner/business purpose known |
| A-02 | Current | −£120.00 | Adobe invoice supplied twice as identical bytes; venture assignment unresolved |
| A-03 | Current | −£80.00 | Printing purchase with receipt |
| A-04 | Current | −£2.00 | Bank fee; statement evidence; accountant treatment question |
| A-05 | Current | +£500.00 | One customer payment allocated to two external invoices: £300 and £200 |
| A-06 | Current | +£40.00 | Partial refund linked to A-03 |
| A-07 | Current | −£200.00 | Transfer to Reserve, paired with A-08 |
| A-08 | Reserve | +£200.00 | Transfer from Current, paired with A-07 |

Required results:

- Current closing balance £1,090; Reserve closing balance £200; combined historical cash £1,290.
- Eight distinct source movements remain represented. Re-importing identical statements adds zero distinct movements.
- Own-account transfers add zero income and zero expense. They are still visible as movements.
- Customer collections £500; two invoice allocations total exactly £500 and leave both supported balances at zero.
- Gross non-transfer debits £250; purchase refund £40; net non-transfer outflow £210. These are cash-flow descriptions, not tax calculations or a claim of recognized profit.
- One original Adobe evidence document, two capture/import provenance references if both were supplied; one £120 movement, not two expenses.
- Two owner questions grouped for the period: missing cable evidence and Adobe venture assignment. One accountant-treatment question remains separately attributable. The bank statement can be linked as fee evidence without inventing a merchant receipt.
- The Reserve account is labeled a tax reserve only if an explicit fixture configuration designates it; a bank account name alone is insufficient to infer tax purpose or liability.
- No tax amount, forecast or “safe to spend” figure is inferred.

### 17.2 Fixture B — Incomplete and ambiguous source

Add two legitimate same-day £25 charges from the same merchant with distinct source IDs, a pending £60 charge later booked under a provider-linked identity, a malformed date row, an overlapping ID-less statement export, and an account whose declared statement is missing.

Required: preserve both £25 transactions; represent the pending/booked lifecycle once when identity is established; retain malformed/ambiguous rows as unresolved; mark account coverage incomplete; prevent current/full cash and complete-period claims. Do not silently drop a row to make control balances agree.

### 17.3 Fixture C — Version and authority

Prepare package V1, record its export, then receive an attributable accountant correction changing A-02's accepted allocation from Studio to Teaching. Build V2 with a delta and retain V1. Attempt to submit an old correction against the superseded version. Simulate runtime failure during import and an uncertain external send in a nonproduction fixture.

Required: version conflict is explicit; prior handoff unchanged; affected totals/context recomputed; no duplicate mutation on resume; no automatic replay of the uncertain send. The correction does not create an intercompany transfer or accounting write.

### 17.4 Fixture D — Native load and uncertainty

Use 1,000 transactions, 200 documents, long entity names, multiple currencies presented separately, negative values, 12 unresolved questions grouped into more than three contexts, and at least four urgent fixture questions under a test-only urgency policy. Include a stale source, unknown forecast and an unavailable runtime.

Required: opening cap holds; urgent count is explicit; missing truth is visible; no extra top-level lanes; selected records do not jump during editing; stored evidence remains inspectable under the supported offline boundary. Synthetic urgency must not send real notifications.

## 18. Acceptance matrix

The evidence method is part of the requirement. Automate deterministic invariants and failure recovery where meaningful. Use actual native interaction for UI claims. Do not add tests that merely restate implementation details while missing the business behavior.

| ID | Scenario | Required outcome | Evidence |
| --- | --- | --- | --- |
| AT-01 | Current-shell integration | Actual route/component map; no duplicate finance shell | Source mapping + native walkthrough |
| AT-02 | Contextual expense entry | Same record from capture, work, Money and search | Runtime IDs + native interaction |
| AT-03 | Entity ownership | Venture assignment cannot change source-account owner | Contract test + review UI |
| AT-04 | Brand/entity distinction | Two ventures share one configured entity without duplicate books | Fixture and persistence inspection |
| AT-05 | Exact money | Fixture A balances and cash-flow descriptions match exactly | Deterministic calculation test |
| AT-06 | Re-import | Identical established import creates no duplicate movements | Restart/import integration test |
| AT-07 | Duplicate-looking genuine rows | Distinct source IDs preserve both movements | Fixture B test |
| AT-08 | ID-less overlap | Ambiguous rows remain reviewable; no silent deletion | Import integration test |
| AT-09 | Malformed row | Row count/control coverage includes rejection | Parser/report test |
| AT-10 | Ambiguous date/sign | Financial acceptance blocks until mapping resolved | Import UI + validation |
| AT-11 | Pending → booked | One established movement lifecycle; no double counting | State transition test |
| AT-12 | Own-account transfer | Both movements retained; no income/expense inflation | Fixture A test |
| AT-13 | Refund | Original purchase retained; linked refund visible | Fixture A + native inspection |
| AT-14 | Split payment | £500 allocated to £300/£200 without losing identity | Allocation test |
| AT-15 | Over-allocation | Invalid allocation rejected with reason | Negative contract test |
| AT-16 | Document duplicate | One original document; capture provenance retained | Storage/import test |
| AT-17 | Dictated expense | Proposed fact only; no bank settlement/payment invented | Capture-to-record test |
| AT-18 | OCR/source disagreement | Material field conflict shown; originals preserved | Fixture + native review |
| AT-19 | Evidence absent | Missing/not-required/explanation remain distinct | State/UI test |
| AT-20 | One-off assignment | No hidden merchant-wide rule created | Mutation/rule inspection |
| AT-21 | Scoped rule correction | Disable rule and identify affected records | Rule/revision test |
| AT-22 | Batch correction | Exact selected count/scope; results retained per contract | Native interaction + persistence |
| AT-23 | Review interruption | Same unresolved question/context resumes | Kill/restart native test |
| AT-24 | Source revision during review | Version mismatch revalidates affected answer | Concurrent revision test |
| AT-25 | Closing review | No implicit acceptance of unanswered proposals | Persistence/authority test |
| AT-26 | Opening cap | At most five measures/three groups across opening route | Actual-window captures + inspection |
| AT-27 | Urgent overflow | Earliest relevant time and urgent count remain visible | Fixture D native test |
| AT-28 | No supported cash | No £0/current-cash invention; precise source gap | Incomplete-source UI |
| AT-29 | Historical statement | Historical as-of label; not current cash | Date fixture + native view |
| AT-30 | Unknown forecast | Unavailable state replaces unsupported number | Later-stage calculation/UI test |
| AT-31 | Multi-currency | Separate amounts; no unexplained converted sum | Fixture + formatting test |
| AT-32 | Tax reserve | Earmark/held cash distinct from tax liability | Configuration + UI test |
| AT-33 | Complete row accounting | Every source row has explicit disposition | Import/period invariant |
| AT-34 | Package portability | Accountant can open files/links without Zeo | Extract package in clean environment |
| AT-35 | Export safety | Untrusted text cannot execute spreadsheet formulas | Export fixture inspection |
| AT-36 | Export vs handoff | Local export does not claim receipt/review | Workflow state test |
| AT-37 | Accountant correction | Returned change maps to same durable record | Real trial evidence + fixture C |
| AT-38 | Stale correction | Old-version correction cannot overwrite newer fact | Version conflict test |
| AT-39 | Late evidence | New package version/delta; original handoff retained | Fixture C test |
| AT-40 | Reviewed vs filed | Accountant review does not imply filing/ledger closure | State/copy inspection |
| AT-41 | Recipient/package binding | Changed recipient/package invalidates send approval | Authority contract test before sends |
| AT-42 | Uncertain effect | No automatic resend/payment replay | Fault-injection fixture |
| AT-43 | Stage-one write boundary | No reachable payment/accounting-write action | Capability/authority inspection |
| AT-44 | Shared availability | Finance/editorial conflict uses existing shared capacity; if scheduling is unavailable, reviews remain on demand and create no bookings | Native scenario + route/authority inspection |
| AT-45 | Due date vs session | Deferring review leaves contractual due date intact | Date/workflow test |
| AT-46 | Missed session | Work held/replanned, discoverable, unapproved | Native scenario |
| AT-47 | Preparation not ready | Missing evidence explained; no empty session | Native scenario |
| AT-48 | Background completion | No focus theft or unsolicited surface replacement | Actual-window interaction |
| AT-49 | Navigation return | Selection/filter/scroll/evidence preserved | Native interaction |
| AT-50 | Runtime/network outage | Stored evidence inspectable; writes/status honest | Fault/recovery native test |
| AT-51 | Import crash | Durable progress resumes without loss/duplication | Process interruption test |
| AT-52 | Access scope | Other entity's evidence absent from scoped package/view | Authorization/export test |
| AT-53 | Secrets | No credentials in package/log fixture/output | Focused output inspection |
| AT-54 | Keyboard completion | Entire first-trial journey without voice/mouse dependence | Native keyboard walkthrough |
| AT-55 | Accessibility | Labels/focus/status usable; no color-only truth | Accessibility + human inspection |
| AT-56 | Native visual quality | Long labels/amounts/status fit supported dimensions | Light/dark actual-window evidence |
| AT-57 | Local responsiveness | Section 12.4 targets measured and reported | Timings with build/hardware/dataset |
| AT-58 | Effort completeness | Outside work and unknown measurement retained | Trial measurement audit |
| AT-59 | No burden shifting | Accountant rework/effort and backlog reported | Attributable feedback + counts |
| AT-60 | Three-month outcome | Comparable effort reduction or honest failure/inconclusive result | Monthly reports |
| AT-61 | Order identity | Later work/reprint retains original order history | Stage 4/5 contract and workflow test |
| AT-62 | Commercial distinctions | Invoice/payment/delivery/accounting states remain separate | Stage 4 end-to-end evidence |
| AT-63 | Console continuity | Existing console route/identity/recovery preserved | Existing qualified regression gate |
| AT-64 | Capture continuity | Recording/stop/dictation semantics preserved | Existing qualified regression gate |

### 18.1 Exact acceptance timing

| Gate | Required disposition |
| --- | --- |
| Stage 1 synthetic implementation | AT-01 through AT-29, AT-31, AT-33 through AT-36, AT-38 through AT-40, AT-43 through AT-57, AT-63 and AT-64 pass for the implemented scope. AT-37 also passes with a synthetic attributable return; that does not replace the real Stage 2 round trip. |
| Stage 2 real month | Stage 1 results remain valid on the released build; AT-37 passes with real attributable accountant evidence; AT-58 and AT-59 report complete measurements or explicit unknowns. Unknown accountant minutes are permitted; missing operator/outside-work coverage prevents claiming a complete effort baseline. |
| Stage 3 burden reduction | AT-60 is assessed using three months. The month-one release must not claim this gate passed early. |
| Any enabled external send | AT-41 and AT-42 pass before the send capability is used. If the trial is local export/manual handoff only, record those external-effect scenarios as capability-gated; inspect that no send action is reachable. Reuse existing uncertain-effect contracts rather than building a speculative messaging service. |
| Any tax-reserve display | AT-32 passes before that measure is shown. Stage one may omit the measure entirely. |
| Any forecast display | AT-30 passes before that measure is shown. Stage one omits forecasting; no forecast engine is required merely to render the omission. |
| Stage 4 commercial workflow | AT-61 and AT-62 pass for the selected engagement; extend AT-61 to Milpapel order/reprint behavior before claiming Stage 5 fulfilment support. |

AT-63 and AT-64 mean preserving and rerunning the existing qualified regression gates affected by the change. They do not certify historically unaccepted console writes or recording capabilities. A pre-existing held gate remains held with its original scope; this increment must not worsen it or claim it passed. If a required inherited capability is unavailable, name the affected journey and its limitation explicitly.

Never mark a missing required capability “not applicable” because it has not been implemented. Conditional cases above are permitted only when the gated capability is genuinely absent and unreachable in the claimed release.

## 19. Automatic failure conditions

Reject the increment at its claimed scope if any of the following occurs:

- The app reports a payment settled from a runtime submission receipt alone.
- A source row, unresolved question or missed review disappears without a retained disposition.
- A duplicate import duplicates money, or a duplicate heuristic deletes a legitimate movement.
- A brand assignment silently changes legal ownership or creates an accounting transfer.
- A financial amount uses unsupported source coverage, missing values as zero or unexplained currency conversion.
- The app claims books reviewed/closed/filed from package export or preparation completion.
- An accountant correction overwrites history, applies to the wrong version or fails to return to the original work context.
- The first trial requires Rod to maintain a second task system or routinely reconstruct evidence in another tool.
- The opening hides material uncertainty, exceeds its agreed budget, or buries urgent items behind an unqualified overflow link.
- Financial work creates its own source lanes, calendar, assistant identity, authority system or compulsory dashboard.
- A scheduled review steals focus, a missed session approves work, or unknown external outcome triggers replay.
- Money becomes inaccessible merely because its temporary approval surface closed.
- A new financial integration weakens existing capture, console, identity, custody or recovery qualification.
- Effort falls only because records are incomplete, questions are deferred beyond measurement or work is shifted to the accountant.
- Principal claims native usability, real-month operation or three-month improvement solely from code tests, screenshots, a mockup or a synthetic demonstration.

## 20. Principal's required return packet

Return one self-contained flat Markdown packet that includes the following, in this order. Keep large evidence appendices after the reviewable core. Do not require Rod to assemble a chain of repository links to understand the disposition.

1. **Disposition:** exact stage completed, stage still open and concrete next increment.
2. **Current-state reconciliation:** repository/commit/build, controlling records, existing route names, component reuse map, actual runtime/app ownership, and status classified as proposed/source-present/locally demonstrated/accepted. Do not collapse these labels.
3. **Requirements map:** section and AT identifiers → implementation location → evidence → pass/fail/held/later-stage with reason.
4. **Native journey:** actual screen sequence for capture/import, work detail, Money, prepared review, period package and returned correction, including back/resume and missing-data states.
5. **Data and authority contracts:** logical record mapping, version semantics, import identity, monetary calculations, external ledger boundary and any changed protocol.
6. **First-trial readiness:** verified entity/accounts/month, accountant format/return mechanism and remaining factual dependencies. Redact credentials and unnecessary personal data.
7. **Validation:** commands actually run, results, build/platform/dataset, focused failure injections and native visual/accessibility evidence. Preserve genuine failures and their dispositions.
8. **Operator experience evidence:** observed tasks, minutes, interruptions, misnavigation and outside work; distinguish synthetic sessions from real work.
9. **Accountant round trip:** package version/hash, handoff status, attributable questions/corrections, resulting revisions and unresolved scope, with sensitive data appropriately scoped.
10. **Remaining limits:** exact unsupported cases and their safe behavior, without claiming whole-product completion.

Use the project's existing review/merge/publication process. This brief does not replace those gates and does not itself send anything to the principal, accountant or any other party.

## 21. Final implementation direction

Build the smallest complete financial service inside the established Zeo journey: collect evidence, prepare the record, ask bounded questions, hand off an attributable package, receive corrections and preserve the resulting history.

Keep the legal/business objects durable, authority explicit, external results independently observed, and the operator's interaction brief and recoverable. Money belongs to the same work, same calendar capacity, same evidence, same decisions, same identity and same native shell. Every new screen and service must justify itself by completing that continuous journey.

The acceptance question is concrete: **Can Rod finish the month with a record his accountant can review, recover every material fact, and spend less time carrying the preparation burden—while using the same Zeo experience he already uses for meetings, projects and development?**
