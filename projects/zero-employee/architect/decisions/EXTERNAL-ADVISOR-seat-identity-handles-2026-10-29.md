**Created:** 2026-10-29 · **Status:** `ACTIVE` (external advice, pasted by the operator)

# External advisor: seat identity, handles, aliases and wake bindings

Pasted by the operator in chat at about 2026-10-29T02:05Z with: "operator here, indeed, the external advisor had already rules on this ... you and zeomessenger-maintainer must absorb these learnings and implement". Kept verbatim below as data.

Earlier records it refers to, found by the Architect at 02:08Z: threads/stabilization/DECISION-naming-identity-v1-2026-10-18.md ("Stable ids and historical references stay. Aliases are introduced, and routing is updated deliberately"; typed registry owned by zeo-rt-seats; aliases in mail routing owned by zeomessenger) and DECISION-naming-identity-v3-2026-10-19.md (zeomessenger: mailbox rename with aliases, due 2026-10-19 12:00Z; the session registry records name, old id, host, repo and role and refuses a mismatched session name). The 23 Oct clarification was not found.

---

**You remember correctly. The earlier discussion already established stable seat IDs, editable names, and Runtime's registry as the authority.** I recovered references to that agreement from 19 October and its clarification on 23 October. I have not recovered the original commit-pinned decision, so the Architect should locate and link that record rather than present this as a new architecture.

The proposed correction is broadly right, but **"give everything the same name" is a usability convention, not the mechanism that guarantees correct delivery.** The underlying fix is one authoritative identity record and explicit bindings to mailboxes and actors.

**What established messengers do**

| System | Relevant practice | Lesson for ZEO |
|---|---|---|
| Slack | Stores users by opaque IDs within a workspace; explicitly warns against using display names as identifiers | Store references by organisation and seat ID |
| Telegram | Uses peer IDs as database keys; names and usernames are separate, updateable fields | Resolve a name to an ID, then retain the ID |
| Signal | Changing or deleting a username does not disrupt existing conversations | Renaming must not alter mailbox history or delivery |
| Matrix | Resolves room aliases to room IDs | Human-readable addresses are directory entries, not storage identity |

These distinctions are documented by the services themselves. [Slack Developer Docs](https://docs.slack.dev/reference/objects/user-object/?utm_source=chatgpt.com)

For ZEO, I recommend the following.

**1. Preserve one permanent identity per seat**

Use the existing registry's stable identifier if one already exists. Allocate an opaque ID only where it is missing. Do not start another numbering scheme merely because the Architect could not find the decision.

A seat record should separate these concepts:

| Field | Meaning | Changes when… |
|---|---|---|
| `org_id`, `seat_id` | Permanent organisational identity | Never through a rename or actor replacement |
| `canonical_handle` | Unique readable address, such as `zeoerp-maintainer` | An authorised rename occurs |
| `display_name` | Friendly label, such as "ZEO ERP Maintainer" | Presentation changes |
| Aliases | Explicit alternative addresses | Compatibility mappings are added or retired |
| Lifecycle status | Active, suspended or retired | The seat's organisational status changes |
| Actor assignment | Current authorised actor and assignment version | Runtime replaces or moves the actor |

**The mailbox belongs to the seat ID.** For the current one-mailbox-per-seat model, there is no need to invent an additional mailbox identity just to repeat the seat identity.

Repository, role, host, harness, provider account and filesystem path are attributes or relationships. None should determine the seat ID.

**2. Standardise the visible handle, without coupling unrelated objects**

Your request for consistent names is sensible:

- Seat directory: `zeoerp-maintainer`
- Mail address: `zeoerp-maintainer`
- Primary tmux session label: `zeoerp-maintainer`
- Operator dashboard: the same handle

Generate these labels from the registry rather than maintaining separate handwritten lists.

However, the Architect expanded your instruction to **branch names**. That is unnecessary: branches identify work, and one seat can have many branches. They may include the handle for readability, but should not have to equal it.

Likewise, multiple actor sessions cannot always have exactly the same terminal name. Use the canonical handle as the visible base, with an actor suffix when needed. Routing must still use the registered actor/session identity.

A rename should update directory metadata and visible labels. **It should not move messages, change permissions, create another seat or rewrite historical message IDs.**

**3. Fix wake routing through verified assignments**

The `zeoconnect-tools` incident is more serious than inconsistent naming: its wake route targeted an actor belonging to `zeoconnect-ui`.

The correct relationship is:

> Seat ID → current authorised actor assignment → host, harness and exact session endpoint.

Before delivering a wake, Runtime should verify that the endpoint belongs to that assignment. A mismatch should produce a clear operational fault, while mail remains safely queued for the intended seat.

Keep the existing refusal: **the waker was right not to deliver to the wrong actor.** Correct the registration; do not weaken the check.

Actor replacement must invalidate the predecessor's authority. A generation number helps only when services enforce it against an authenticated assignment. A terminal name, `ZMAIL_INSTANCE` or self-reported seat ID is not proof of authority.

Also distinguish these states in the dashboard:

- Seat registered.
- Actor assigned.
- Actor reachable.
- Wake route verified.
- Notification delivered.
- Message read or acted upon.

A registered seat with no running actor is not necessarily an error. A seat requiring continuous operation but lacking a working wake route is.

**4. Treat the ERP duplicate as a reconciliation case**

The earlier ERP checkpoint already distinguished canonical mailbox `zeoerp` from the historical `zeoerp-maintainer` mailbox. Therefore, do not immediately convert both into aliases or delete the supposedly unused mailbox.

First verify:

1. Which registry identity owns each mailbox.
2. Whether either contains unique messages, pending requests or receipt state.
3. Which clients still address each name.
4. Whether both genuinely represent the same enduring seat.

If they do, preserve the records and reconcile them into one seat's mailbox, with an explicit migration mapping. Then make `zeoerp-maintainer` the canonical handle and retain `zeoerp` as a compatibility alias.

**An uncertain mapping must remain unresolved rather than being guessed from similar names.**

**5. Keep old aliases reserved**

I would change the Architect's proposal to remove aliases "once no mail has arrived for them for a while."

Silence does not prove an address is unused: old automation, delayed retries and historical links may use it later.

For this small organisation, retaining compatibility aliases is cheap. If an alias is eventually disabled, keep a tombstone explaining its retirement. **Do not silently reassign a historical seat address to another seat.** This is a deliberately stricter policy than consumer messengers need.

Resolve aliases at message acceptance, and persist the recipient's seat ID. A queued message must never change recipient because an alias changes later.

**6. Keep the existing ownership contract**

| Owner | Responsibility |
|---|---|
| Runtime / Runtime Seats | Authoritative seat registry, canonical handles, aliases, actor assignments and lifecycle |
| Messenger | Address resolution, mailbox ownership by seat ID, communication authorisation and durable delivery |
| Connect | Credential lifecycle referencing registered identities |
| Pomar | Isolated execution and the registered actor/session endpoint |
| Architect / ZeoApp | Present the registry's information and operational status |

Messenger can keep a versioned local projection of the directory for fast resolution. It must not become a second authority that independently creates seat identities. This also avoids making every mail request depend on a synchronous Runtime call.

**The implementation should be accepted on behaviour**

Before declaring the migration complete, demonstrate that:

- Renaming a seat preserves its inbox, pending requests, permissions and history.
- Old and new handles resolve to one seat and cannot be counted twice.
- Restarting or moving an actor preserves the seat but replaces its execution binding.
- The old actor cannot continue using a revoked assignment.
- A deliberately misbound wake route is rejected.
- Ambiguous names fail explicitly.
- Queued messages retain their original recipient through a rename.
- Every live actor and required wake route can be reconciled against the registry.

**My recommendation is to amend the October 29 direction: implement the already-agreed identity contract, standardise visible handles, and repair actor bindings.** Avoid a simultaneous rename of every repository, branch, path and historical record. The first useful outcome is a trustworthy directory in which `zeoerp` and `zeoerp-maintainer` resolve correctly—and `zeoconnect-tools` can only wake its own authorised actor.
