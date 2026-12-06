# Integrated operator workspace

Zeo should be the place where Rod spends his day steering organisations, reviewing their work, allocating resources and intervening. This plan adopts the [5 October council direction](https://github.com/rodriveracom/org-zeroemployeeorg/issues/765#issuecomment-5997109358). The immediate trial uses the existing Zeo shell to connect decisions, controlling, review, discussion, checks, execution and personal planning. It is a design trial with saved source and explicitly synthetic examples; it is not connected acceptance or a usable live terminal.

## The operating day

| Workflow | Entry and next decisions | Context that must survive returning |
| --- | --- | --- |
| Morning control | Cockpit shows material portfolio exceptions and inbox items. Open the responsible project, inspect its objective, owner, remaining work, budget variance or blocker, then continue, redirect, reprioritise, investigate or stop through the authorised path. | Organisation, project, exception and source observation; a drafted direction stays attached to its work. |
| Review and merge | From the waiting change, read its purpose and diff, navigate discussion comments, inspect the exact-head CI run and artifacts, then review a merge decision. Actual merge remains a separately authenticated operator act. | Change/head, diff file and position, search, selected contribution, collapse choices, selection and scroll. |
| Investigate execution | From a failed check or stalled item, inspect the same run, environment and execution, then its agent session and explicit intervention controls. | Run, durable execution identity and attachment generation; Back or reconnect must not silently select another execution. |
| Plan and follow through | Move between project work, the board, personal next actions and decisions through shared references. | Canonical work identity; a personal task is a reminder, not another organisational work item or an acceptance receipt. |

The sidebar remains the existing Zeo sidebar. Cockpit owns exceptions; Today and the other planning views own personal scheduling. Projects provide objective, responsible work and controlling context. Threads own contributions; records, changes, diffs and CI are reached in context. Sessions are reached from their work/run/environment, not presented as decorative terminal panes on every screen.

Long related reading opens in the main detail area. Back returns to the underlying discussion. Open beside is available for comparison. Sheets remain for short inspections and decisions. The trial keeps the underlying Threads view mounted while related reading covers the detail area; actual selection/scroll/focus restoration is still awaiting GUI qualification.

## Recovered controlling concepts

The old sibling `sow-lint` checkout is absent at its historical AIPEMedia1 location. The old Python implementation was recovered read-only from `zero-employee` history at `ebb1100c0e7bdf5b4e7e9e4454eb083009a68ee2`, before source retirement. Its `core.py` SHA256 is `288a99069f4dd9fd255b463d2f9c745d951aa3cb6f9c3a90aca5ef4262f2ff81`. The retained Go implementation was inspected at the extraction checkout `df65a6c714497e45f1b7b7ed8f25824173de0caa`. This identifies inspected source, not a fresh execution or a claim about every later Runtime revision.

| Concept recovered | Existing source and records | Product interpretation and limits |
| --- | --- | --- |
| Planned versus actual work | Python `soll_ist` and Go `internal/corpus/analytics.go:SollIst` compare a predecessor's `next_three_acts` with successor text. RULING-202 §1. | Show the plan, result and variance reason together. The word-match classifier is a heuristic, not verified completion or a numerical budget variance. |
| Variance reasons | `abweichung`: SCOPE-CHANGED, ESTIMATE-WRONG, BLOCKED-EXTERNAL, DISCOVERED-WORK. RULING-202 §2 and actual prepared ZEOAPP SOW45. | Make explanation visible when scope/estimate changes. A variance is not automatically poor performance. |
| Remaining work | Python `restaufwand` and Go `Remaining` report FALLING, FLAT, RISING, SINGLE-POINT or UNDECLARED across declarations. RULING-202 §3. | Show what remains and its trend. Units belong to the stream; do not sum unrelated declarations or convert them to percent complete or money. |
| Completion and responsibility | `done_when`, stream/project identity, ledger claims with commit/check, statuses and `next_three_acts`. Existing records and OperatorRecordsStore. | A result must link to its evidence and acceptance; activity or an alive process does not prove progress. |
| Materiality | RULING-202 §5 calls for suppression of immaterial variance. | Ledger must supply a meaningful threshold/basis. Do not silently invent a universal financial or token threshold. |
| Corpus token estimates | Python `kosten`; Go `internal/corpus/cost.go` estimates artifact and fixed text, with derived input-rate USD. | Label artifact estimate and derived price. It omits actual session consumption and is not an invoice or allowance. |
| Session usage | Go `internal/tooling/cost.go:ParseUsage/SessionCost` separates input, output, cache reads and writes, models and logged/derived USD. | Treat authenticated measured usage, logged cost and rate-derived estimates as distinct facts with coverage and source time. Do not ingest private raw conversations as app fixtures. |
| Cost classification | TAX, WASTE and INVESTMENT in RULING-202, with amendment A1 correcting cold/warm-cache assumptions. | The objective is sufficient investment and less waste. The old report tags SELF-CORRECTION as RETRACTED; Ledger must distinguish useful correction from the work it retracts before the UI calls anything waste. |

Allocated budgets, actual vendor charges, subscription allowance, forecast to completion, authority to redirect resources, and durable execution/model/account relationships were not established by this inspection. The existing Money store supplies financial-domain projections; it is not evidence that an agent cost-centre model already exists. These fields read **Unavailable**, not zero. Existing `restaufwand: 4` in SOW45 is a declaration, not an actual monetary budget.

## Trial behaviour

`design/discussion-browser` compiles the actual OperatorShell, native Threads, shared rich Markdown and existing planning store. Its source copy contains 20 real flat comments from discussion #768, 69,142 characters, plus cited guidance/change. A separately labelled 500-comment synthetic source has explicit synthetic reply parents. Real flat source is never turned into invented Reddit reply trees.

Collapsed comments expose author, time, unread/updated status, an opening excerpt or matching passage, and real reply counts. The title, comment search and Latest stay above the list. Search shows the selected match’s position (Match 1 of N), or the match count before one is selected. Previous/Next match remain immediately beneath the search field. Latest comment names its destination; Collapse all/Expand all live in View options. Source details are accessible, without treating claimed seat identity as verified execution authority.

The contextual pages show all four operating workflows. Diff and failed-CI examples are explicitly illustrative. Saved agent output and shell navigation are explicitly noninteractive. A merge preview records only a local simulated decision. No remote action, credential, deployment, signing or Runtime admission is introduced. Trial workspaces, writing, outbox and source stores use fresh private paths; existing practice data is not reset.

## Delivery milestones

Each stage has a concrete endpoint. A design trial does not close later stages. Owner answers are inputs to a stage, not an open-ended architecture hold.

| Stage | Delivered behaviour | Evidence that closes the stage |
| --- | --- | --- |
| 1 Integrated experience and Threads repair | Actual shell placement; all four workflows; typed search, result selection, collapses, rich related reading, diff/CI/session drill-down and Back. | Exact native gate; actual assessed controls on both real and labelled scale sources; code-explained window captures; Rod's guided and unaided verdict. No omitted primary path counted as a pass. |
| 2 Connected review and CI reading | One real project/change/discussion/record journey, exact diff and required run results/logs/artifacts, freshness and retained copies. | Agreed existing owner route or concrete RT-owned minimal implementation; real source/head hashes; interrupted, changed, unavailable and wrong-scope cases; actual source-backed UI trial. |
| 3 Operator review and merge | A real eligible change can be reviewed and merged through Rod's authorised credential path. | Recheck exact head/rules/checks immediately before the act; fresh per-act Touch ID/passkey confirmation under the charter; recorded exact commit and result; uncertain outcome reconciles the same operation. No seat/script merge path. Rod performs the acceptance act. |
| 4 Operational controlling | Organisation → project/cost centre → work → execution links connect objectives, responsibility, allocations, measured consumption, forecast, result and corrective decision. | Ledger-backed example and materiality basis; RT/Pomar-backed consumption/identity; coverage, observation time and unknowns; currency/period comparability; no subscription allocation shown as marginal charge; Rod makes a source-supported corrective decision. |
| 5 Live session observation | A failed/stalled item opens its actual agent output in the existing console renderer, with explicit live/stale/disconnected/ended state. | RT/Pomar durable execution and attachment association, grant/expiry/revoke and reconnect fixtures; resizing/restoration preserves identity; detach does not stop execution; source-backed failure investigation with Rod. |
| 6 Usable ordinary shells and managed intervention | Rod can use an actual interactive shell in a named authorised environment, and separately intervene in an agent session through explicit controls. | Ordinary shell: real PTY input/output, commands, resize, interrupt, exit and reconnect on an authorised test account. Managed input: explicit owner/grant/expiry, attribution and revocation, no background injection. Preserve wrong/ended generation refusals; Rod uses both workflows. A terminal illustration cannot satisfy either endpoint. |

Stages 5 and 6 have a separate delivery thread and acceptance tests, and are reviewed alongside stage 2 rather than forgotten until all financial data exists. The existing `app/ZEOPlayground/OperatorConsole.swift` and ConsoleRenderer are the presentation substrate; their same-user Unix socket checks do not prove human authority or make observation into input. No new terminal dependency is proposed.

These are independent deliveries. ZEOAPP owns the next connected review/CI reading journey with RT's supported read route; ZEOAPP owns actionable exception presentation with Ledger's work/variance example; ZEOAPP owns an ordinary local PTY trial in the authorised build account, while RT/Pomar own managed execution/attachment semantics. Financial gaps do not block either shell work or useful controlling; managed input does not block an ordinary PTY. Retraction describes the disposition of earlier work. Correction effort and its reason are separate dimensions, and self-correction is not waste by default.

The authority for stage 3's per-act confirmation is the verified ZEOAPP-SOW-01 charter §6: Touch ID or a passkey for that one act. This is explicit operator confirmation under scoped authority, not a default repeated account login. No such authority is created by this trial.

## First source-backed controlling decision

The [6 October council finding](https://github.com/rodriveracom/org-zeroemployeeorg/issues/765#issuecomment-6024657386) requires an actual escalation condition: why this work needs Rod’s decision rather than correction within its owner’s existing authority. A rise in remaining steps is a variance to explain, not sufficient reason to create an operator exception.

The first real case must connect the intended outcome and acceptance condition to an attributed change and observation time, the actual responsible seat, and a specific scope, priority, resource or authority boundary that the owner cannot resolve. Show the requested decision, the owner-supported alternatives and consequences of deferring it, with material unknowns explicit. ZEOAPP owns presentation and links; Ledger and the responsible work owner supply those facts. Do not invent urgency, a deadline, quantified impact or an escalation boundary to fill the screen. Unknown financial fields need not prevent a supported scope or priority decision. A routine defect stays with its authorized owner unless an actual escalation condition exists.

The saved presentation-review example remains a design trial, not that source-backed controlling delivery. Its four-to-six remaining-work example establishes neither materiality nor a need for operator intervention. Preserve its simulation label while obtaining a real case with two concrete paths and understood consequences. No further general visual revision is required by the council; current scrolling, Rod’s assessment, connected review/CI and ordinary PTY delivery proceed independently.

## Concrete owner contributions

ZEOAPP owns the product synthesis, source adapters and view behaviour. These are proposed minimum relationships and semantics, **not a new agreed Runtime endpoint or contract**.

| Owner | First contribution for the selected workflows |
| --- | --- |
| Ledger | One organisation/project/work/stream/decision/record chain with objective, responsible seat and acceptance authority. Explain remaining-work units and whether budget/forecast/materiality data exists; explicitly name unavailable fields. Decide how correction and retracted work map to cost classification. |
| RT | Name or provide one supported authorised read route for exact change/head, discussion/comment revisions, referenced record, diff and CI run/log/artifact identities. Give source observation/freshness/errors and a retained-copy example. Bind an operator-only mutation/receipt route for the later merge stage; no app forge credential or invented endpoint. |
| Pomar and RT | Bind the selected CI run to its environment and durable execution/agent identity where that association actually exists. Give a bounded observation attachment example, then concrete ordinary-PTY and managed-input milestones with wrong-generation, expiry, reconnect and ended behaviour. |
| ZEOAPP | Present these facts in one navigable experience, keep Back reliable, preserve task/decision/work distinctions, label simulations and unknowns, and publish actual interaction evidence with limitations. |

The next council review should begin with the operating-day experience and Rod's decisions, then the controlling findings and staged delivery. Native/model, GUI, usability, connected delivery and publication are separate verdicts. Existing repository merge, signing, deployment and runtime-admission restrictions remain in force.
