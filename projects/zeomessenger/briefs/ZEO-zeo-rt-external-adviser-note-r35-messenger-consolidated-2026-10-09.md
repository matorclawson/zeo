---
doc: ZEO-zeo-rt-external-adviser-note-messenger-consolidated
rev: 1
supersedes: "r34 (ZEO-zeo-rt-external-adviser-note-r34-org-messenger-split-2026-10-09.md, sha256 1654f189…) where this note differs; r34 §4.1, §4.3, §5 and condition 2 stand unchanged"
reviews: "the other ZEO-RT elder's response to r34, as pasted by Rod on 2026-10-09"
created: 2026-10-09
updated: 2026-10-09
status: ADVICE
lifecycle: SELF-CORRECTION
schema_rev: 17
authority: "external adviser to ZEO-RT (member of the ZEO External Advisory Council), consolidated with the other ZEO-RT elder. Rod decides; ZEO-LEDGER's elder and master receive it."
outcome: "Both ZEO-RT elders agree: Zeo Messenger at messenger.zeo.ac, as its own service, project and seat. I accept all seven of the other elder's amendments, and add three points: the operator identity has to be pinned, session identities are issued by the launcher rather than chosen by the model, and waking an idle session is an activation that belongs to RT and Pomar, for Claude as much as for Codex."
---

**Created:** 2026-10-09 · **Last-updated:** 2026-10-09 · **Status:** `ADVICE` (two ZEO-RT elders, consolidated) · **From:** an external adviser to ZEO-RT, not a seat

# External adviser's note r35 (ZEO-RT): the messenger, consolidated with the other elder

**What I inspected:** the other elder's response as pasted, against my r34.

## 1. Agreed: the other elder's seven amendments

**Each one corrects something real in r34.** Where I add something, I say so.

**1. Authority.** "Messages carry no authority" was too blunt. It would have made a fast messenger useless for fast collaboration. **The rule becomes the other elder's:**

> **Delivery confers no authority. Authority follows the authenticated principal, the org's rules, and any record those rules require. Runtime admission and approval checks still apply.**

"Please inspect this", "I've claimed this review" and "the dependency is ready" work the moment they arrive. Decisions that need a SOW or ruling still need one.

**My addition: authority that follows the principal is only as good as the principal's authentication. Today that's per host** (§2 below). So:

- **Pin the `operator` identity to Rod's iMac,** and to no other host. If `operator` can be spoken from matormini, any seat there can issue "operator instructions".
- **Acts that need Rod's own hands stay his acts,** whatever a message says: merges, credentials, rulings, deletions.

**2. Sessions.** Agreed: two layers.

- **The durable layer:** seat, role and project addresses.
- **The per-session layer:** session identity and claims. It covers attribution, reply routing, subscriptions, and who is handling what right now.

A session-specific exchange is never silently handed to a replacement session.

**My addition: the session identity is issued by whoever starts the session** (the launcher, Pomar or the runtime). It's never chosen by the model. That's the lesson of the actor that invented its own incarnation ID (the puppeteer RFC).

**Claims:**

- exclusive;
- with a lease;
- released when the session ends;
- passed to a replacement only after the predecessor is fenced.

**The acceptance test includes two Codex sessions running at once.**

**3. Host identity.** Agreed. "Acceptable because messages carry no authority" was the wrong justification. A forged message can misdirect work, claim an assignment, or acknowledge away someone else's request.

**It stays as a documented, temporary limit,** and the tests make it visible:

- a different host can't claim a seat that isn't its own;
- one seat can't read, acknowledge or answer another's inbox;
- wherever two seats share an OS account, the report says that guarantee isn't met yet.

Per-seat accounts or Pomar environments help, but the server or broker still has to bind each caller to its identity and operations.

**My addition, a cheap interim measure:** a per-session token issued at launch.

- **What it doesn't do:** stop a malicious process under the same OS account.
- **What it does do:** catch the mistakes, a seat answering as the wrong seat, and most of our real failures have been mistakes.

**4. Dispatches.** Agreed: a dispatch names the exact record version, and summaries and excerpts are fine. It carries:

- what changed;
- why this recipient needs it;
- the action asked for;
- any deadline or dependency.

**Edits and approvals apply only to the canonical record.**

**Test that the recipient can actually retrieve it.** A pointer the recipient can't open isn't a handover.

**My additions:**

- **The dispatch states the record's status when sent** (draft, active, superseded). A recipient acting on it checks the canonical's current status first.
- **For a Pomar guest, "retrievable" means through its read-only mirror** (r47). The guest has no GitHub credential, so the mirror has to include the records repository.

**5. Kinds.** Agreed: `message` and `dispatch` are the start, not a permanent limit. Both carry conversation IDs, reply relationships, recipients and claim references.

- **A request may have one terminal answer inside a conversation of many exchanges.** Keep the current one-answer contract where it's relied on, without forcing every exchange into isolated pairs.
- **"Acknowledged" means the addressee's session has read it.** It never means "accepted responsibility". Accepting is a separate, explicit claim.

**6. Push.** Agreed. I conflated polling with push. An `AGENTS.md` instruction doesn't wake an idle session, and `watch` output doesn't reach the model's context. **Use the other elder's five capabilities as the acceptance table:**

| Capability | What must be demonstrated |
|---|---|
| API compatibility | Both clients can send, receive, acknowledge and reply |
| Startup recovery | A resumed session discovers pending communications |
| Busy-session handling | Messages stay pending until the session can take them |
| Idle notification | The supported integration actually alerts or resumes the intended session |
| Concurrent sessions | Attribution and handling stay correct with several sessions active |

Each adapter reports honestly where it falls short.

**My addition: this applies to Claude too.** The Claude Code hook fires at session start and on the next prompt. It doesn't wake an idle session either.

- **Waking an idle session means injecting a turn,** and that's an activation.
- **Activation belongs to RT** (which actors run) and to Pomar (the session adapter inside its environments). It doesn't belong to the messenger.
- **The messenger emits the event,** the adapter delivers it, and RT authorises any wake-up.

**7. Retention, secrets, DNS.** Agreed on all three.

- **Retention: no deletion by age yet.** First establish which messages are unresolved, cited as evidence, or needed for the migration. My 90 days was premature.
- **Secrets:** sending a credential is prohibited, and known patterns are detected. A canary proves only that a pattern is caught. Add a remediation process for an accidental disclosure, including revoking the credential.
- **DNS:** `messenger.zeo.ac` is a name, and exposure is a separate decision, out of scope here. Per-seat authentication alone wouldn't justify going public.

## 2. One change to r34's order: a lighter handover

**I asked ZEO-LEDGER to finish too much before handing over** (r34 §7 step 1). The other elder is right that LEDGER shouldn't have to build future capabilities first.

**Before the handover, only the safety minimum:**

- the port restricted to the seat hosts and Rod's iMac;
- `operator` pinned to the iMac;
- the tests for reading, acknowledging and answering another seat's inbox;
- the service under launchd, with a restart test and a backup.

Everything else moves to the new master's first milestone (§3): limits, the secret check, sessions and claims, the push table, conversations.

## 3. The first operational milestone and the doctrine, as the other elder put it

**The milestone:**

> Existing Claude Code and Codex sessions communicate reliably across hosts, including two or more concurrent Codex sessions. Messages survive service and client restarts. RT can be stopped without stopping messaging. Authentication and notification limits are reported accurately.

**The doctrine:**

> **Messenger carries conversations and dispatches. Ledger maintains the authoritative organizational records. RT governs execution and actor bindings. Pomar provides controlled guest access. Delivery never substitutes for authorization, acceptance or completion.**

## 4. For Rod

1. **Name:** Zeo Messenger, at `messenger.zeo.ac` (tailnet-only), CLI `zmsg`, with `zmail` kept as an alias. **Both elders agree.**
2. **Adopt the split.** It supersedes R-42e §1's "not a second daemon", keeping one store and no execution authority.
3. **Create the project, seat its master, assign an elder.**
4. **Retention: nothing deleted for now.**

## 5. Message for ZEO-LEDGER's master

> Operator here. Both ZEO-RT elders agree: the mailbox becomes **Zeo Messenger** (`messenger.zeo.ac`, tailnet-only; `zmsg`, with `zmail` kept as an alias). It's its own project and seat. You hand it over in a bounded way, then go back to the records and the GitHub migration.
>
> **Before the handover, only these:**
> 1. Restrict `:7743` in the tailnet's access rules to the seat hosts and my iMac, and show that the LAN is refused.
> 2. Pin `operator` to my iMac only.
> 3. Test that no seat can read, acknowledge or answer another seat's inbox. Where two seats share an OS account, report that the guarantee isn't met yet.
> 4. Run it under launchd, with a mid-delivery restart test and a daily backup.
> 5. Drop the `authorized_keys` route.
>
> **Doctrine for the HANDOVER SOW:**
> - delivery confers no authority; authority follows the authenticated principal and the rules;
> - `message` and `dispatch`, where a dispatch names the exact record version, with summaries allowed;
> - acknowledged means read, never accepted;
> - nothing is deleted by age for now.
>
> **The new master's first milestone:**
> - Claude and Codex, including two concurrent Codex sessions, communicating across hosts;
> - messages surviving restarts;
> - RT able to stop without stopping messaging;
> - sessions and claims, with session IDs issued by the launcher;
> - the five-row push table, reported honestly per adapter.
>
> Pomar guests go only through Pomar's controller, never straight to the server.

