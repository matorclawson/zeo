# ZEO App Principal Briefing — The Operator Is the Constraint: Shifts, Production Plans, and One Unified Experience

**Created:** 2026-09-08 · **Last-updated:** 2026-09-08 · **Status:** `ACTIVE` · **Lifecycle:** `DECISION-RECORD`
**Filed by:** Claude (cowork session) on the Operator's instruction, from the Operator's 2026-09-08 direction · **Binds to:** Outcome-First briefing msg_7e2cd40d (product doctrine, still binding) · Design commission msg_095535a5 (native shell, ephemeral surfaces) · Console proposal closed at rev 3 msg_f05359d8 (issue 614) · **Does not reorder:** the meeting → README change → receipted PR proof (ada-2027 SOW-03 / operator-dogfood SOW-02); it re-binds it.

FROM: Operator
TO: Principal (ZEO App / ZEO Go)
CC: Master, Sparring
AUTHORITY: Operator — ZEO product, persona and interaction direction
MESSAGE TYPE: DECISION
MESSAGE ID: msg_4e4384aa-ba49-40f4-a0cd-c7f83fe0a8b8
CREATED AT: 2026-09-08T21:55:09Z
CORRELATION ID: corr_zeo-app-ephemeral-surfaces
CAUSATION ID: msg_095535a5
BOUND TO: Operator product discussions and decisions through 2026-09-08
SUBJECT: The operator's time is the organization's constraint. The ZEO App becomes one experience — a production plan scheduled against the operator's calendar — into which meeting capture, ephemeral decision surfaces and the operator console fold as intake, decision points and inspection.

## Outcome

The governing addition to product doctrine is adopted: **in a zero-employee organization the limiting factor is human time, and the ZEO App exists to maximize what the operator can decide and absorb per hour of attention, inside the hours the operator is actually available.** Software is unlimited and fast; the solopreneur is the bottleneck. The product therefore behaves like a factory with shifts and a production plan, where the operator's calendar is the clock and everything upstream is subordinated to it.

Three things have been built as separate fragments: a Granola/Wispr-style local meeting and dictation capture as the entry point for requirements; a read-only console over the operator's existing Claude/Codex tmux and iTerm seats (issue 614, Rev 7); and the runtime-compiled ephemeral decision surfaces of the Outcome-First doctrine. None of them is the product on its own, and presenting them as three destinations would be the dashboard the doctrine forbids wearing a sidebar. They are three points on one production line — intake, decision, inspection — and this briefing names the line.

The Outcome-First briefing said attention is scarce and treated it as a quantity. This briefing corrects that: **attention has a shape in time.** The operator is available at some hours, asleep at others, able to absorb a briefing at the start of a block and not in the middle of an edit. An organization that automates everything and then produces two hundred decision requests a day has not removed the bottleneck; it has buried it.

## 1. The constraint thesis

**1.1 The operator is the constraint; everything else is subordinated.** Decisions waiting on the operator are work-in-progress inventory. Overproducing them is waste. The organization's throughput is measured at the constraint: good decisions per operator-hour, not work packets started, not agents busy, not commits merged.

**1.2 Drum, buffer, rope.** The operator's decision windows are the drum: the beat the organization plans against. The buffer is work held at the point just before it needs the operator, fully prepared — facts resolved, recommendation formed, consequence stated — so that when the window arrives the queue is short and every item is ready. The rope is the rule that ZEO does not start work whose only result is a decision that will queue behind the operator faster than the calendar can absorb it. Preparation may run ahead; interruption may not.

**1.3 Rest is a design constraint, not a preference setting.** Sleep, recovery and the operator's non-ZEO life are hard boundaries on the production plan. A ZEO that keeps the operator awake to feed it has failed regardless of what it shipped. The night shift is where the ZEO works alone; it must produce nothing that wakes the operator, and it must arrive at the morning shift with the buffer ready and the queue short.

**1.4 The four-hour weekly relationship is a shift schedule.** Lucy's and David's target from the Outcome-First briefing (four hours a week, not four hours a day) is not a different product from the operator's daily use; it is the same production plan with one shift a week. Shift cadence is configuration. The product is identical.

## 2. What exists, and what each fragment becomes

**2.1 Meeting and dictation capture** (the Granola/Wispr-shaped entry point; local recording, local transcription, Zeo's voice in and out — settled, not re-litigated) becomes **intake into the production plan.** A meeting is a shift event. Its captured conversation follows the four meanings already ruled (Observation → Proposed understanding → Operator instruction → Authorized effect), and its outcome is not a note in a library but work packets placed onto the plan with a decision point scheduled into the operator's next available window. The meetings library is a record, reachable by asking; it is not the front door.

**2.2 The operator console** (tmux/iTerm seats, Rev 7 read-only observation, admissions under runtime root, writable input unreleased) becomes **inspection and recovery beneath "Show details"** in the Operator profile. It is never a sidebar destination. Mapping is not entitlement; unmapped panes stay invisible; every manual intervention through it remains receipted. Rev 7 work continues under issue 614's three-release plan and is re-bound to this briefing: its success metric is that the operator reaches for it less, not that it becomes comfortable.

**2.3 Ephemeral decision surfaces** (SurfaceSpec, the nine surface purposes, A0–A3) become **scheduled attention.** A surface's time-to-appear is a scheduling decision the runtime owns, not an interrupt fired the moment a state change occurs. `BRIEFING` is bound to shift boundaries. `MISSING_INFORMATION`, `ARTIFACT_REVIEW`, `COMPARISON`, `CONFIRMATION` are placed into the next decision window unless the attention policy classifies them as material exceptions. `EXCEPTION`, `BLOCKED_REPAIR` and `UNCERTAINTY` may cross a window boundary only under a stated policy that the operator can read in plain language, and never a rest boundary except for a named, pre-authorized class.

## 3. The shift model (binding doctrine)

**3.1 The production plan.** The runtime maintains a plan: which work is in flight, which decision points exist, when each is due, in which operator window it will be presented, and what the ZEO will do in the meantime. The plan is durable organizational state owned by ZEO Go, projected — never authored — on the operator's surface.

**3.2 ZEO writes the plan; the operator ratifies it.** The operator's shift opens with a proposed plan for that window: what needs deciding, in what order, with what recommendation, how long it should take, and what will happen to everything not reached. The operator ratifies in well under a minute, or corrects. **The operator never plans.** This is the precise failure of every planning tool the operator has tried to adopt: they require the human to drag tasks into timeboxes, estimate durations, and run the daily ritual by hand. That per-day manual cost is the same cost this organization already identified as what kills cadence. If a surface ever asks the operator to plan, it has failed.

**3.3 Corrections are the operator's authorship.** Moving a decision, deferring it, refusing it, changing its priority, saying "not today", saying "never ask me this again" — these are first-class operator instructions that the plan absorbs and the attention policy learns from as durable answers. The doctrine "never repeat durable answers" now has a mechanism.

**3.4 Shift boundaries are honest.** The shift opens with a briefing that is a plan, not a status report. The shift closes with a shutdown that means it: "Nothing needs you until tomorrow at nine." Between shifts the organization works, prepares, and holds. A shutdown that is later contradicted by an interruption outside a pre-authorized exception class is a defect with the same weight as a duplicate delivery.

**3.5 Multiple organizations, one calendar.** The operator runs several ventures (zeroemployee.org first, profrod.ai as second instance, DuckTyper and the family print shop following). Each is its own organization with its own plan; the operator has one calendar. The plan presented to the operator is the merged projection of every organization's decision points against that one calendar. Organizations do not each get a shift; the operator's window is the scarce thing, and organizations compete for it under policy the operator sets.

**3.6 The calendar is the operator's, not the machine's.** What appears on the operator's surface is a schedule of the operator's attention. What the organization is doing hour by hour stays invisible unless inspected. A calendar of the machine's activity is a dashboard in a calendar costume and is prohibited under 5.1 of the Outcome-First briefing.

## 4. The unified experience

One native shell, one default destination, one voice. The identity is Zeo (msg 2026-09-06; Mator does not appear in the app).

**4.1 Today is earned.** Today was deferred until earned; this briefing is what earns it. Today is the current shift's plan: the decision points in order, each carrying its recommendation and consequence, each opening its ephemeral surface at its turn and leaving when answered. It is not a list of tasks and not a feed. When the plan is empty, Today says so in one sentence and the app is quiet.

**4.2 Meetings feed Today.** A recorded meeting ends with Zeo's proposed understanding and the work it intends to schedule. The operator's only act is to confirm or correct the understanding; placement onto the plan is ZEO's. The first proof already commissioned — one real meeting decision → app/README.md documentation change → "Submit for review" → receipted GitHub PR — is unchanged in scope and becomes the first item that ever appears on a ratified plan.

**4.3 Summon is how the operator talks to the plan from anywhere.** The Wispr-style dictation and the ⌥Space summon are one capability: speak to Zeo about the plan, a meeting, a decision, or the business, get a transient answer or a reprioritization, and let the panel leave. The chat transcript is never a destination.

**4.4 Show details holds the machinery.** Console, receipts, evidence, seat state, worktrees and terminals live one level down, in the Operator profile only, reached deliberately. The consumer App Store profile has no terminal and no console.

**4.5 Two profiles, one product.** The Operator profile (tmux beneath the runtime; multi-organization; daily shifts) and the consumer profile (no tmux; one organization; David's Tuesday-at-four) differ in cadence configuration and in what Show details exposes. They do not differ in shell, in Today, in Zeo, or in the plan contract.

## 5. Forbidden shapes (additions to the Outcome-First list)

**5.1 OPERATOR_PLANNING_PROHIBITED.** No daily planning ritual performed by the operator, no manual timeboxing as the primary act, no duration estimation asked of the operator, no drag-a-task-into-a-slot interaction as the way the plan is made. Corrections to a proposed plan are permitted and expected; authorship is not.

**5.2 MACHINE_CALENDAR_PROHIBITED.** No calendar, timeline or Gantt of the organization's own activity as an operator-facing surface. Inspection of activity is Show details.

**5.3 CHAT_SHELL_PROHIBITED.** No persistent conversation transcript as the primary surface, no message list as the home, nothing that looks like a general-purpose assistant. Voice and dictation are inputs to the plan and to surfaces; the answer leaves.

**5.4 DESTINATION_PER_FRAGMENT_PROHIBITED.** Meetings, console and surfaces do not each get a top-level home. Meetings remain a record destination reachable by asking and by sidebar; console is Show details; surfaces appear in Today at their turn.

## 6. Acceptance contract additions

**6.1 Persona.** The operator can: open a shift and ratify the plan in under a minute without reading anything longer than a paragraph; know at any moment whether anything needs them before the next window; end a shift and trust the shutdown; be interrupted outside a window only by a class they authorized in plain language; correct a plan by voice; never be asked to estimate, timebox or sequence work by hand.

**6.2 Technical (executed, not described).** A plan compiles deterministically from organizational state plus calendar availability plus attention policy; the same inputs produce the same plan. A decision point placed in a window is presented in that window and not before. A state change during a rest boundary produces preparation and zero presentation unless it matches a pre-authorized exception class, and the fixture must prove the negative. A ratified plan that is later invalidated by state change re-projects with the change named ("This changed since you ratified the plan; please look again"). A durable "never ask me this" answer suppresses the question class on the next occurrence, proven by fixture. The merged multi-organization projection never presents two decision points in the same slot.

**6.3 Product metrics (the governing curve).** Decisions per operator-hour; decision-queue age at shift open; plan ratification time; corrections per ratified plan (falling); interruptions outside windows (falling toward zero); rest-boundary violations (zero, absolute); avoided-question rate; terminal escape rate (inherited from operator-dogfood, falling). Time in app remains not a success metric. Aggregate metrics only after ten ratified shifts, mirroring the ten-packet rule.

## 7. Sequence implications

This briefing does not reorder the commissioned proof. The order remains: auth checkpoint, change review, ruling/release request surfaces; the meeting → documentation change → receipted PR proof; console Rev 7 through its feasibility packet and controlled trial. What changes is the binding: each of those now names the shift-model element it enables, exactly as infrastructure packets must name the quote step they enable. Today is built when the first real plan can be ratified from a real meeting, not before; a Today with fixture rows is prohibited by the design critique already in force. The David print-shop fixture gains a second dimension: one week, one shift, one plan.

## 8. Principal decisions required

The representation of the production plan and decision points in ZEO Go as durable state · the attention policy as an encoded, operator-readable contract, including the exception classes that may cross a window and the classes that may cross a rest boundary · calendar authority: whether operator availability is read from the operator's own calendar (Google Workspace is the audience's default) or declared inside ZEO, and how a conflict between the two is resolved · the merge rule for multiple organizations onto one calendar · the plan projection as a SurfaceSpec purpose (new purpose, or `BRIEFING` extended) and its minimum component set · the meeting-to-plan intake contract: what a recording produces, what the operator confirms, and what ZEO places · the summon and dictation boundary between shell and runtime for plan corrections by voice · the shutdown contract and what "nothing needs you until" is allowed to promise · shift-cadence configuration across the Operator and consumer profiles · what Today renders at the first proof, and the test that proves it is not a task list.

## 9. Required Principal deliverables

An attention-constraint model naming the drum, buffer and rope in runtime terms · a production-plan contract · a plan projection specification bounded to the first proof · the meeting-to-plan intake contract · the attention and rest policy in plain language beside its encoding · a fixture set: one real operator day (multi-organization) and one David week (single shift), each executed · the metric definitions from 6.3 with their measurement points · a non-goals ledger stating explicitly that this is not a planner, not a calendar app, not a dashboard and not a chat.

## 10. Governing north star (amended order)

Ask in order: which real operator, Lucy or David outcome does this complete? does it reduce attention per completed outcome? does it respect the operator's windows and rest? does it require the operator to plan? (if yes, stop) · does a surface materially beat conversation? · can Go compile it without giving the renderer authority? · is the result familiar, printable, usable? · does the surface disappear when resolved? · are uncertainty and consequences understandable? · are we building the current journey or infrastructure for cases that have not arrived? If the last answer is the latter, stop.

*The intended experience: the operator opens the day, reads a plan Zeo wrote, says yes or moves two things, and spends the shift deciding only what only they can decide, each decision arriving prepared and leaving when answered. Between shifts the organization works and the operator lives. The factory runs three shifts; the operator works one.*

CURRENT STATE: Product doctrine adopted and binding. Console (issue 614) re-bound as Show-details inspection, three-release plan unchanged. Commissioned proof unchanged in scope, re-bound as the first plan item. Mechanism, plan contract, attention policy and Today's minimum surface require Principal disposition.
REQUIRED NEXT ACTION: Principal returns the ten decisions and eight deliverables as a bounded packet in the same shape as the Outcome-First architecture packet, then names, for each in-flight packet, the shift-model element it enables.
OPERATOR ACTION: None unless the Principal identifies a product, taste or calendar-authority decision unresolvable from stated direction.
ECHO: msg_4e4384aa-ba49-40f4-a0cd-c7f83fe0a8b8
