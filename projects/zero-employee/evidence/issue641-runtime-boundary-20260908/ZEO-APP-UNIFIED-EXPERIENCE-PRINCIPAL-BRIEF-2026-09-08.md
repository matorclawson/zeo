# Zeo: one experience from spoken intent to completed work

FROM: Operator, with design synthesis prepared by ChatGPT  
TO: Principal (ZEO App)  
DATE: 2026-09-08  
TYPE: Product direction and implementation-planning brief  
STATUS: Operator-requested handoff; to be reconciled into the project's controlling records by Principal. This file has not been posted to the repository and does not claim implementation acceptance.  
SUBJECT: Unify capture, development control, prepared work, human capacity, and progress inspection

## 1. The commission

Design one native Zeo experience in which Rod can express intent, let the organization prepare and execute work, inspect its progress, and shape the results during the time he has available.

The work already underway provides complementary capabilities: local meeting capture and voice input gather requirements; the native console brings development observation and, as qualified, control into Zeo; prepared workspaces bring the resulting work back for human judgment. These capabilities must belong to one continuous work journey. Adding separate meeting, voice, terminal, task, and calendar products behind a common sidebar will not satisfy this brief.

The governing product promise is:

**Zeo prepares work around the operator's agreed availability, brings forward what merits their involvement, and presents the smallest complete workspace needed for that engagement. The operator can inspect and redirect work at any time. Their absence is a planned operating condition.**

This is a unifying direction for existing work, not an instruction to stop the current recovery and reliability increments or expand every subsystem at once.

## 2. Existing decisions and evidence boundaries

This brief draws on the Operator's current discussion and recalled project records. It is not a fresh source review. Principal must reconcile it against the current checkout, controlling SOWs, and accepted findings before claiming a shipped capability.

| Area | Preserve | Evidence boundary |
| --- | --- | --- |
| Native application | Pure native macOS Swift/SwiftUI and the existing monorepo direction | No React, Electron, or interactive WKWebView substitution for the native runtime |
| Runtime boundary | ZEO Go owns durable state, authority, surface compilation, and effects; Swift renders through the versioned protocol | A generated or stale surface cannot invent permission or completion |
| Ephemeral doctrine | Voice-first input, artifact-first output, temporary interaction over durable work | Closing a surface must not erase evidence, decisions, or unfinished work |
| Capture | Existing local meeting recording, notes, speech-input and recovery work; recording is an action and voice is application-wide input | Separate Voice/Meeting feasibility areas are not a settled final information architecture |
| First journey | Existing meeting-to-submitted-change proof and contextual permissions/accessibility obligations | This brief does not certify capture reliability or supersede that sequence by implication |
| Console | Current native observation/recovery work, runtime admission, provenance and expiry boundaries | Latest recalled Rev 7/draft PR94 reports reliability corrections and local gates. It is not evidence here of complete interactive parity or daily-use acceptance |
| Terminal relationship | Operator describes a tmux/iTerm wrapper direction; preserve external terminal recovery until parity | Verified tmux observation must not be relabelled as verified iTerm embedding or general terminal control |
| Identity | User-facing app and presence are Zeo; ordinary copy says “Zeo is working on it.” | “Zeo App,” seats, and Mator are not ordinary user-facing identity |

Granola and Wispr Flow are interaction references supplied by the Operator. Wispr Flow's public site describes speech becoming edited text in the active application; this is relevant to input convenience, not evidence of Zeo's implementation or a requirement to clone the product. [Wispr Flow](https://wisprflow.ai/). Local processing remains Zeo's stated direction; do not infer it from a competitor comparison.

## 3. What the Operator has clarified

Rod organizes his life around a calendar, but does not want to administer a productivity system. Sunsama's philosophy appealed to him; its UI did not. His stated difficulties were too many lanes and sources, unreliable personal estimates, confusing distinctions between tasks and appointments, work rolling forward or becoming hard to find, and arbitrary splitting into free calendar fragments.

Zeo must absorb that organizational burden. Rod should not create a forty-five-minute “reply to email” task and then manage its scheduling. Zeo should prepare or perform the correspondence within its authority and present the consequential drafts or exceptions. Accounting should arrive prepared with specific discrepancies and evidence. Human review should narrow as reliable verification and explicit delegation permit; checking every output forever is not the destination.

Human capacity includes time, attention, context, rest, and the ability to absorb results. Separate ventures share the same person. An empty calendar interval is not automatically available work capacity. Direction-setting, teaching, creative exploration, and relationships remain legitimate human work; Zeo must not reduce Rod to an approval station.

## 4. The unifying object is durable work

Preserve one work identity from the originating meeting or spoken instruction through clarification, authorized execution, inspection, review, and outcome. Associate captures, artifacts, assignments, sessions, decisions, and receipts with that work rather than forcing the operator to reconnect them manually.

The existing lifecycle remains controlling: Signal → Understanding → Proposal → Authority → Effect → Receipt. The new temporal layer governs preparation and presentation around this lifecycle; a calendar event is not authority to execute.

| Moment | Operator experience | Continuity required |
| --- | --- | --- |
| Express intent | Speak, record a meeting, type, or annotate existing work | Keep the original evidence and distinguish verbatim material from interpretation |
| Establish understanding | Correct the intended result and consequential ambiguities | A discussed possibility is not automatically a committed task or approved effect |
| Delegate | See the proposed result, bounds, and necessary trade-offs | Bind authority to the actual work and effect scope |
| Prepare and execute | Leave Zeo to work within those bounds | Retain assignment, artifact, dependency, and execution evidence |
| Inspect | Open the commitment, then the actor or console if needed | Reach the same work without rebriefing another tool |
| Shape and decide | Use an artifact-specific workspace when ready and available | Bind edits and decisions to the reviewed version; changed material must not inherit stale approval |
| Complete or hold | Understand what happened and what remains | Keep durable outcomes, explicit holds, and a resumable stopping point |

Capture is an entrance to this journey, not a compulsory entrance. Existing development work can enter through its current assignment. A review can begin directly from a prepared artifact.

## 5. One stable frame, temporary working surfaces

The native shell provides dependable orientation, capture/invoke access, return to active work, discovery of prior work, progress inspection, and pause/control. These are capabilities, not a requirement for seven tabs or a permanent sidebar.

Voice input follows the current context. Recording has an unmistakable active state and accessible stop control. Neither should require a visit to a separate voice-management area in order to express an ordinary instruction. Preserve source timestamps that seek the relevant meeting evidence. Dictating text must not implicitly send a message or execute a terminal command.

The active work determines the main surface: a meeting with notes and source evidence; a lesson with playback and editable examples; an accounting exception beside its supporting document; a development change with review evidence and an expandable native console. Use stable interaction conventions and reusable native components. Ephemeral software does not require arbitrary new navigation or untrusted generated executable UI.

Surfaces may retire after the need is resolved, while the work remains recoverable. Do not replace the active surface unexpectedly, steal focus at a scheduled time, discard edits, or make missed review material inaccessible. Application restart must restore a meaningful place to continue.

For Rod, console inspection must be readily accessible and may remain open while he deliberately works there. Ephemeral does not impose a time limit on an expert workspace. Lucy or David should encounter an appropriate business artifact without having to learn seats, providers, or terminal topology.

## 6. Time governs readiness and presentation

Zeo understands the working day and proposes a feasible plan. Rod provides availability, protected time, priorities, and corrections. He should not have to author every task, estimate, or placement. The calendar can be consulted and edited without occupying the main screen all day.

Separate external appointments and protected time from proposed flexible sessions. Preserve that distinction underneath plain-language UI. Proposing a plan must not silently move external commitments or create shared calendar events.

For work requiring human engagement, retain its purpose, readiness conditions, estimated engagement range, dependencies, agreed window, and fallback if unready or unattended. These can be internal fields; do not expose them as a form Rod must complete.

Before commissioning work that will require Rod, assess whether human demand fits the agreed capacity across ventures. Batch related questions, resolve routine questions within authority, remove low-value proposals, and limit unfinished work. A useful bounded preparation buffer is allowed; deterministic generation at exactly the human consumption rate is neither possible nor required.

Protect coherent sessions. Split only at a meaningful boundary with saved context. Learn estimates from observed sessions, show uncertainty when it affects a commitment, and never treat lack of input as proof that Rod has finished thinking.

Ordinary reviews become salient in agreed windows; they remain accessible on demand beforehand and afterward. Assess readiness early enough to release or renegotiate a session. Missing a session results in an explicit hold or revised plan, never silent rollover, disappearance, or approval by absence.

Shutdown states what may continue, what is held, and when Rod is next needed. Any exceptional interruption must follow an explicit policy. Routine backlog is not an emergency. If no new decision can be obtained, continue only authorized work or hold safely.

“Today” is earned only when it helps the operator act or rest: propose the day, resume current work, reveal a consequential conflict, or explain the next engagement. No work needing attention is a valid quiet state.

## 7. Progress without compulsory monitoring

Provide an on-demand overview of commitments and their credible position. Opening it should answer what has advanced, what remains, whether timing has changed, and whether the operator is needed. It may contain a compact list or table; avoiding dashboards is a behavioral requirement, not a ban on useful visual structure.

Do not make permanent metric tiles, agent chatter, message counts, or process activity the primary experience. Inspection must not require a chat question. From a commitment, open the relevant actor and then its actual working context and evidence.

Each actor's inspection should establish responsibility, last completed result, current observed activity, remaining acceptance conditions, blockers, next checkpoint, and observation freshness. Bind the visible identity to runtime admission rather than a model's self-description. Keep process alive, terminal activity, provider turn, and accepted work distinct.

| Evidence available | Honest progress expression |
| --- | --- |
| Measurable execution | “840 of 1,200 frames rendered”; a qualified ETA if supported |
| Explicit completion conditions | “Implementation complete; two findings remain; verification has not run” |
| Investigation | “Failure reproduced; cause unconfirmed; next checkpoint at 14:20” |
| Observation unavailable | “Last observed at 14:02; current activity unknown” |

A working animation and self-reported “nearly done” do not establish progress. Unexpected delay should be connected to the affected commitment and review time, not merely announced as actor activity.

## 8. First coherent proof

Build on the existing meeting-to-submitted-change journey. Do not begin by building a general calendar product or replacing the entire application shell.

Demonstrate one continuous scenario:

1. Rod captures a real development discussion or dictates a requirement in Zeo. Recording, processing, saved evidence, and failure states are honest.
2. Zeo prepares the intended change with traceable meeting evidence. Rod corrects the material interpretation and provides the authority actually required.
3. The work proceeds through an admitted development assignment. Rod can inspect progress and its native console without leaving the work context. If control is not yet qualified, show the honest read-only boundary and identify the remaining control increment.
4. Rod's agreed review window governs preparation. At review time the actual change and evidence are ready, or the failure-to-prepare disposition is explicit.
5. Rod reviews and polishes through the appropriate surface. Submission occurs only through the existing authorized boundary and produces an observed receipt.
6. The active surface retires, history remains discoverable, and shutdown explains what continues and what waits.

Then reuse the same lifecycle and temporal behavior for one Prof Rod editorial session. A different artifact should produce a different workspace without introducing another task-management system. Broader media, correspondence, and accounting are subsequent consumers, not mandatory first-slice integrations.

## 9. Acceptance observations

| Scenario | Required observation |
| --- | --- |
| More connected sources | Preparation improves without requiring another source lane in ordinary work |
| Meeting produces several suggestions | Proposals remain distinguishable from commitments and authorized effects |
| Two ventures request the same capacity | One explicit trade-off; no double-booked human availability |
| Forty-five minutes of coherent work meets a thirty-minute gap | Renegotiate or choose a meaningful bounded scope; no random fifteen-minute fragment |
| Preparation misses its window | Advance notice where possible, explicit hold/replan, retained work |
| Rod ignores or leaves a review | No implicit approval; exact work and stopping point remain available |
| Artifact changes after review | Earlier approval cannot silently authorize different material |
| Console observation expires or disconnects | Honest stale/unknown state and established recovery behavior |
| Native input is enabled | Lost, duplicated, or misrouted input remains a release blocker |
| Rod opens progress early | Immediate inspection is available without notifying him repeatedly afterward |
| App restarts during unfinished work | Durable state and context restore without fabricated completion |
| Shutdown arrives with outstanding work | Authorized continuation or explicit holds; exceptions follow agreed policy |
| Rod has nothing requiring attention | Quiet, useful state with optional inspection; no manufactured engagement |

Measure completed and accepted outcomes, time spent orienting and administering, unplanned interruptions, preparation readiness, unresolved human demand, and whether shutdown was respected. Separate observed values from estimates. Do not optimize raw decisions per hour, calendar occupancy, or actor utilization. Any previously discussed four-hour-weekly aspiration remains a target to demonstrate, not a present product claim.

## 10. Requested Principal response and integration

Use current project authority and append-only governance where applicable. Record which existing decisions this direction extends, which UI assumptions it replaces, and any specific contradiction needing Operator judgment. Do not manufacture a new approval round for settled principles or treat this brief as permission to bypass implementation reviews.

Return a concise reconciliation with:

- Current capabilities mapped to this journey: implemented, locally demonstrated, accepted, and still missing.
- A concrete native screen sequence showing capture, prepared work, progress/actor inspection, review, and shutdown, with no separate product silos.
- The minimum next implementation increment on top of current work and its runtime/app ownership boundaries.
- Evidence from the end-to-end development journey, followed by the editorial reuse case when supported.
- Actual experience questions for Rod: orientation, ability to find unfinished work, coherence of sessions, and whether the app reduces administration.

Keep the implementation handoff self-contained in one flat Markdown file, including any necessary evidence and current limitations. Do not claim source, runtime, perceptual, or working-day acceptance on the basis of a mockup or this brief alone.

The desired result is one Zeo relationship: Rod expresses intent, the organization works, and the right material is ready when his involvement matters—with inspection and control always within reach.
