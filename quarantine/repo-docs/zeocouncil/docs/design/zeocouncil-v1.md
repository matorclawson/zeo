# zeocouncil: the council as a persistent institution inside ZEO (Architect recommendation v1)

**Created:** 2026-10-11 · **Status:** RECOMMENDATION, for the operator's ruling · **Author:** the Architect (runtime seat)

**The operator, 2026-10-11:** "we had ask zeomessenger to prepare mailboxes for the council, we will have our council hear inside, just like you, the council needs an implementation of its own, zeocouncil." He pasted an elder's proposal. Its core is: "a persistent institution whose advisers run in temporary sessions ... summon a council around a question, with context drawn from the affected projects ... one consultation per decision".

## Earlier records this keeps
- **The council advises; it does not command.** The council, org #729, 2026-10-01: "Vacant seats do not transfer their authority to the council. We remain external advisers." A council recommendation is not an operator decision. Hosting the elders inside Pomar must not change that, and the elder says the same.
- **Today's relay**, `zmsg council` (summon, pack, status, send, intake, deliver; the operator, 2026-10-09):
  - each seat packs a zip;
  - zeo-ledger Taildrops the round to the operator's iMac;
  - the operator uploads it to each elder's chat and carries the answers back.

  It stays as the fallback until the first in-ZEO consultation is proven. zeocouncil retires the operator's carrying.
- **The two-instance pattern** from zeoarchitect: a development seat builds the tool from a checkout; the runtime uses only an installed, signed release.

## What zeocouncil is
A factory product: Go, one CLI, an append-only journal (hash-chained JSON lines; this recommendation first proposed SQLite), a signed release with `self install|check|apply|rollback`, as zeoarchitect has. **It is not a seat with authority.** It runs consultations and keeps their record. Its unit is **one consultation per decision**.

| Situation | Scope |
|---|---|
| A seat's consequential question inside its project | Project consultation |
| Two projects disagree (e.g. Pomar and Runtime on session responsibility) | Joint consultation over both |
| A structural question (e.g. the factory and studio split) | Organization consultation |
| Routine progress or status | No council; the seats handle it |
| A drift check | Periodic strategic review, from the organization briefing |

## The consultation lifecycle (journal states)
1. **OPENED.** The operator, the Architect or an authorized seat states:
   - the question, and why it needs the council;
   - the affected projects;
   - **who decides**;
   - the options and constraints known so far.
2. **PACKET_FROZEN.** A dated evidence packet:
   - the messages, records, artifacts and disagreements it relies on, each as a pinned reference (record_ref with repo@sha:path, zmsg id, PR at head);
   - the time window it covers.

   The packet is the starting point, not the limit.
3. **ADVISERS_SUMMONED.** zeo-rt binds each assigned elder identity to a temporary session, launched in Pomar with:
   - the three context layers (below);
   - read access to the organization records;
   - a Messenger mailbox for clarification requests.

   For a major decision, **two independent advisers**: both get the same facts, constraints and binding decisions, and neither sees the other's answer.
4. **ADVICE_RETURNED.** Each adviser's advice is attributed, with:
   - the elder identity, **the model and session that produced it**, and the packet digest;
   - its evidence, assumptions, open questions and disagreements.
5. **CHALLENGED** (optional, one bounded round). The advisers exchange findings. Substantive disagreement is preserved, never averaged away.
6. **DISPOSED.** The named decision-maker adopts, declines, defers or escalates, **in their own words**. zeocouncil never writes "the council decided".
7. **CLOSED.** The consultation is archived to the records through zeo-ledger, and the workers are released. Continuity lives in the record, not in a kept-alive process.

A consultation may stay open across several exchanges before it closes.

## Context: three layers, each dated and sourced
| Layer | Contents | Maintained by |
|---|---|---|
| Organization briefing | Goals, structure, authority boundaries, priorities, operator preferences, **the rationale of standing decisions** | The Architect |
| Project briefing | Purpose, state, decisions with their why, dependencies, open issues, failed approaches | Each project's seat |
| Consultation packet | The question, options, constraints, original evidence, changes since the last review, the requested outcome | Whoever opens the consultation, frozen by zeocouncil |

Rules:
- A briefing never outranks live evidence. "All PRs merged" in a summary loses to the repository.
- Earlier council advice is labelled as advice. It is never mixed in with adopted decisions.
- For a deliberately fresh review, earlier advice may be withheld in the first round and revealed afterwards. Binding decisions and facts are never withheld.

## Who does what
| Component | Responsibility |
|---|---|
| zeocouncil | The consultation journal, packets, briefing checks, the lifecycle, and the CLI |
| The Architect | Frames and coordinates consultations; keeps the organization briefing |
| zeomessenger | Delivers questions, clarifications and advice; the council mailboxes (already requested) |
| zeo-rt | Binds elder identities to sessions and runs them |
| Pomar | Isolated execution for each adviser session; read-only mounts of the records |
| zeo-ledger | Archives consultations and dispositions to the records |
| zeoapp | Lets the operator read evidence, compare advice and record a decision |

## Independence and must-NOTs
- No adviser session can push, merge, approve, deploy or write into any repo except zeocouncil's own records path through zeo-ledger.
- An adviser reads records; it can't act on any seat's systems.
- Each elder has its own identity, separate from the model and the session. Under the identity ruling, its key is in its own Mac user and the App is owned by rodriveracom.
- Advice records name the model that produced them. The elder proposes `gpt-6-astra`, but its availability in our Codex account and Pomar adapter must be checked, not assumed. A model choice does not carry over any chat's memory; ZEO supplies the continuity.

## First proof (the definition of done for v1)
One real consultation, completed inside ZEO:
1. a question opened by a seat;
2. a frozen packet;
3. one adviser session in Pomar that reads the original records and asks one clarification through Messenger;
4. attributed advice;
5. the decision-maker's recorded disposition;
6. an archived record.

The operator carries no text between applications. Then a second adviser is added for major decisions.

## Seats
- **zeocouncil**, the development seat: builds the tool from a checkout, outside Pomar, with PRs reviewed by zeo-rt and the Architect. Its charter is drafted next.
- **The elders**: identities, not permanent sessions, each with a stable assignment to projects for continuity.

## Operator acts needed
1. Create the repo. Done 2026-10-11: the operator created `rodriveracom/zeocouncil`, forked to `matorclawson/zeocouncil`.
2. Start the zeocouncil development seat with the block the Architect provides once the repo exists.
