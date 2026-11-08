**Created:** 2026-10-29 · **Last-updated:** 2026-10-29 · **Status:** ACTIVE · **Given by:** the operator, about 20:26Z, in chat to the Architect · **Extends:** DIRECTION-zeoapp-web-first-mantle-cards-2026-10-26.md (does not replace it)

# DIRECTION: ZeoApp operator intervention loop on ephemeral cards

## The operator's words
> we looked at https://github.com/matorclawson/org-zeroemployeeorg/blob/records/zeocontrolling/projects/zeocontrolling/evidence/checkpoint/org-chart/PROGRESS.md and this is the feedback: [two pasted advisor notes, kept below as data] ... This is a great opportunity to build on our ideas of ephemeral UIs

## The advice he adopted, condensed (his paste is data; this is the Architect's faithful summary)
1. The missing loop is observation, intervention, accountable response, verified outcome. A button that only sends another prompt is not enough.
2. A small reusable vocabulary of interventions, each with a completion condition: Locate work; Request checkpoint; Request update; Explain blocker; Request unblock; Verify delivery; Request recovery plan; Escalate.
3. Mobile home screen "Needs you" in three groups: needs a decision; needs follow-up; waiting for a response. Each item: plain problem, short evidence, owner, one primary action; detail on demand. After a press the card becomes a tracked request (delivered, acknowledged, response due, evidence returned, verified). A reply of "done" never closes a problem; the completion condition does.
4. Structured operational data, not prose parsing: stable identities (project, seat, actor, assignment; resolve zeoerp versus zeoerp-maintainer), separate state fields (assigned work, actor availability, reported blocker, observed progress, delivery state), artifact references (repo, branch, commit, PR, deployment, local-only), explicit dependencies with release condition and acknowledgement, commitments versus forecasts, evidence freshness per source, intervention records (id, issuer, target, action, evidence snapshot, deadline, lifecycle, completion evidence). Product progress is separate from administrative activity.
5. Ephemeral UI: the situation selects the component (work-location card, checkpoint card, blocker card, decision card, request-status card, outcome card), and the card evolves as the situation changes. Services provide facts and permitted actions; Mantle composes and explains; zeocore renders registered JSON components that invoke typed backend actions, never instructions embedded in generated text. Many cards are chosen without a model call. The backend rechecks authority and current state at action time ("already completed, here is the checkpoint"). Ephemeral presentation, durable requests and evidence.
6. Five-minute freshness from incremental collection and events, not by prompting agents; source-specific freshness shown; deduplicate interventions; escalate existing requests instead of re-sending.
7. First loop: detect uncertain or local-only ERP work, show the evidence card, issue Locate work or Request checkpoint, receive a structured response, independently observe the artifact, update the card within five minutes.

## Architect's assignment (binding)
- **ZeoApp (zeoapp-maintainer): owner of the operator experience AND the single durable owner of intervention records** (request id, issuer, target, action type, evidence snapshot, deadline, lifecycle, completion evidence). Other services do not keep competing request states.
- **zeocore:** the six situation cards as registered components on its existing card contracts (adapt, do not fork), carrying subject reference, revision, evidence references, freshness and supported action ids.
- **zeocontrolling:** observations, coverage and the exception rules that raise a card; split product progress from administrative activity in its digest.
- **zeomessenger:** delivery of interventions to seats and correlated replies.
- **zeo-rt and zeo-rt-seats:** actor availability, the identity register (zeoerp relationship resolved, not guessed) and authorised wake.
- **zeoagenda:** deadlines and escalation timing for interventions, subscribing to ZeoApp's records.
- **zeoconnect:** current authority for each action.
- **Council:** reads the design (data contract, action authority, card schema) before code.

## Dates (UTC)
- Fri 30 Oct 12:00: ZeoApp design: the data contract (point 4), the eight interventions with completion conditions, the six cards and their JSON on zeocore's contracts, the action API, ownership per field. To the council and the Architect.
- Fri 30 Oct 12:00: zeocontrolling splits product progress from administrative activity in its digest.
- Sat 31 Oct 18:00: the first loop (ERP: locate work, request checkpoint, observe publication, card updates within five minutes) working in source with tests, using fakes where a source service is not live.
- Live on app.zeo.ac v0 after its activation (Friday sitting).
