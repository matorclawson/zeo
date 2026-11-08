---
sow: zeomessenger
n: 20
rev: e
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: DESIGN
lifecycle: DESIGN-MEMO
issue_first: true
requested_by: "the operator, 2026-10-10, verbatim: 'remember that we are a distributed system and we might be adding more hosts over time, it should not make a difference where an actor is running, as long as they are within tailscale, they should all be able to communicate with the full org'; and earlier the same day: 'we need through the runtime to have a mechanism tu nudge an actor to react ... we can't afford to have actors go stale or stop replying, but also, we can't have actors that are only busy replying messages and not getting work done'. Routed by the Architect (msg-architect-location-independence-zeomessenger, msg-architect-liveness-v1-zeomessenger); contract requirements from ZEO-RT (ans_7cf524c1a88d1e16); host facts from Pomar (msg-pomar-pomar-wake-host-metadata-20261010-v1)"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: 6939b7c2
last_head_work_repo: 9890de5e
restaufwand: 12
spec: "wake-observation/v1 and the network wake: wake, delivery, priority and heartbeat identical for every seat on every tailnet host, through zmsgd; a bounded durable wake/watch observation with explicit unavailability; and a submission-result contract that distinguishes provably-not-submitted from possibly-submitted. DESIGN ONLY - no installation, no restart, no live resume."
done_when: "the measured root cause of the ENG-UK silence is stated with the remediation ORDER that follows from it; codex-wake is redesigned as a host-local network client rather than a matormini service; the observation record and the submission-result contract are specified to ZEO-RT's requirements; the wake-coverage check reads both evidence sources; and every claim this design CANNOT make is named rather than implied."
next_three_acts:
  - "the operator: install the merged server and client on matormini. It is the gate on everything here - /v1/client still serves the pre-PR-18, pre-wake client, so no other host can obtain a client that can wake"
  - "Pomar: after that install, upgrade ENG-UK's client with the install verb and report the new sha256. Then and only then the hook, per seat, with an explicit ZMAIL_INSTANCE"
  - "ZEO-RT: review the observation and submission-result contract below. Live governed nudge stays unadmitted until the session binding, the submission result and the custody exist, which is their position and mine"
ledger:
  - claim: the-eng-uk-client-has-no-wake-verb-and-installing-the-hook-first-would-create-a-wake-loop
    state: FINDING
    commit: zeomessenger@9890de5e
    gate: "hashed every committed bin/zmsg-remote against Pomar's reported sha256; then RAN that version's wake verb and read its exit code"
    check: "Pomar reported ENG-UK's client as a regular file, 3,948 bytes, sha256 cef5b430a7f396973dc68d064771e15624036925dcf735feb9ad4428c03fb547. Hashing every committed version identifies it as c1b1078e, FIFTY-NINE COMMITS BEHIND main; main's client is 7,224 bytes. THAT VERSION HAS NO wake VERB AT ALL - its verbs are whoami, seats, version, inbox, show, read, ack, send, reply, watch, notify, and the file contains zero references to wake. So pomar-cc was not merely unwoken by configuration: the binary it runs cannot wake. AND INSTALLING THE HOOK ON IT WOULD BE WORSE THAN THE SILENCE: run, not reasoned about, that version given wake exits 2 with usage on stdout and STDERR EMPTY. In the Claude Code asyncRewake contract exit 2 MEANS WAKE THE SESSION with the reason read from stderr, so the hook would wake the session repeatedly with no content - a wake loop that would look at first like the fix working. The remediation order is therefore install the server and client on matormini, then upgrade ENG-UK's client, THEN configure the hook; any other order produces the loop."
  - claim: a-coverage-check-on-the-request-log-alone-reports-every-local-seat-as-never-woken
    state: FINDING
    commit: zeomessenger@9890de5e
    gate: "computed coverage over zmsgd-requests.tsv for all 16 registered seats, then over ~/.cache/zmsg/told-* , and compared"
    check: "Local seats run the CLI against the store directly and never touch zmsgd, so their wakes are invisible in zmsgd-requests.tsv - which logs only REST and MCP. Over the whole log exactly TWO seats ever called wake or watch: zeoapp once, 26 hours ago, and pomar ten times, 14 hours ago. A check built on that source alone would have reported TWELVE FALSE STALE SEATS, which is the false-alarm failure this programme has now hit three times in one day. Coverage is the UNION of wake/watch calls in the request log for remote seats and told-file mtimes for local ones. Measured union, bound 30 min: covered - architect, profrod, zeo-ledger, zeo-rt, zeoapp, zeoconnect, zeocore, zeomessenger, zeonewsroom; NO WAKE EVIDENCE AT ALL - ducktyper, operator, pomar-cc; STALE - pomar 835 min, rasa 45, zeocreator 45, zbs 33. Two things the Architect's report did not have: THE OPERATOR'S OWN SEAT HAS NO WAKE, and three matormini seats are past the bound WITH the hook installed, which is a different diagnosis from having no mechanism and must not be bundled with it."
  - claim: attention-v1s-bounds-are-notification-deferral-and-must-not-become-a-reply-sla-or-a-restart-deadline
    state: DESIGN
    commit: zeomessenger@9890de5e
    gate: "ZEO-RT's reading of the attention/v1 shape at the pin they verified independently, ans_7cf524c1a88d1e16"
    check: "RT: 'attention/v1 bounds NOTIFICATION deferral, not response completion. Existing 30m/4h knobs cannot silently become an adopted reply SLA or restart deadline.' They are right and I would not have caught it, because the knobs are mine and I am used to them meaning what I meant. BOUND_P1 is the longest a p1 may be WITHHELD from a seat - a promise to the SENDER - and says nothing about how long the recipient may take to act once told. The Architect's escalation ladder reads the same 1800 seconds as a RESPONSE deadline and 3600 as grounds to restart a session, which would silently promote a number I scaled BY ANALOGY from Horvitz - and documented as an analogy, not a measurement - into the organisation's reply SLA and its restart trigger. Consequence measured: a ladder restarting on twice the bound would have restarted rasa, zeocreator and zbs this afternoon for being idle between wakes. The response expectation must be a separate number the operator sets, longer than the delivery bound by construction, and escalation should fire first on EVIDENCE OF NON-DELIVERY, which is measurable today and is a broken mechanism rather than a slow seat."
  - claim: the-observation-contract-must-report-unavailability-rather-than-be-absent
    state: DESIGN
    commit: zeomessenger@9890de5e
    gate: "none - a design decision against ZEO-RT's requirement for a bounded durable wake/watch observation with provenance, and against the three false-alarm failures measured today"
    check: "wake-observation/v1, below. The field that makes it worth anything is OUTCOME, a closed set including an explicit unreachable and unknown, because an ABSENT observation is indistinguishable from a healthy quiet seat - which is exactly how pomar-cc went 4 hours unnoticed and how the hash chain's pre-chain lines nearly produced a false tamper. Each record carries PROVENANCE, server-observed or client-reported, because the two have different trust: the server's is derived from the tailnet node, the client's is asserted by a process on a host we may not own. No bodies and no credentials, message IDS only. Durable means appended on the authoritative side by zmsgd, with the client's local record kept only to explain gaps the server could not see."
  - claim: an-attempt-record-cannot-report-a-host-that-never-calls-and-freshness-is-not-failure
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "ZEO-RT L1, ans_01e4bcec39c42550, against the coverage table this seat published hours earlier"
    check: "RT: 'One record per ATTEMPT cannot report a host that never calls... A stale told-file/request timestamp on a quiet seat is not failed wake or actor death; an actual probe or declared heartbeat schedule is needed before interpreting freshness as failure.' Both halves land on work already done. The first is a hole in wake-observation/v1 as filed in rev a: the condition it most needs to surface - pomar-cc never calling - produces NO attempt and therefore NO record, so coverage must be computed against an ADMITTED EXPECTED HOST AND SEAT INVENTORY over a NAMED OBSERVATION WINDOW, with explicit UNOBSERVED or UNVERIFIABLE distinct from failure, the last positive observation and the FIRST gap observation retained across sweeps, and NO manufactured unreachable-attempt record where no probe occurred. The second is a correction to THIS SEAT'S OWN PUBLISHED TABLE: rasa 45 min, zeocreator 45 min and zbs 33 min were reported as STALE - THOSE THREE CLASSIFICATIONS ARE HEREBY SUPERSEDED AND MUST NOT BE READ AS VERDICTS; the correct verdict for each is UNOBSERVED-IN-WINDOW, which is not failure - because it was an inference I was not entitled to make - a told-file mtime records the last time wake had something to say, and a seat with no mail to be woken for is stale for the most ordinary reason there is. Had the Architect's ladder restarted on twice the bound using that table it would have restarted three merely quiet seats, which is the same false-alarm failure I had warned against in the sentence above the table. What survives as strong is the MECHANISM fact: ducktyper, the operator and pomar-cc have no wake evidence at all, and pomar-cc's client has no wake verb. Corrected to the Architect in msg-zeomessenger-20261010T181944Z-623d8b."
  - claim: a-stable-send-id-dedupes-a-mailbox-row-not-an-external-session-injection
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "ZEO-RT L2 and L3, ans_01e4bcec39c42550"
    check: "Rev a answered the submission-result requirement by reusing the send path's stable request id. RT: 'Stable send-id deduplicates mailbox storage, not external session wake/injection.' That is correct and the reuse was wrong in the case that matters: the authoritative side for a mailbox row is the store, but the authoritative side for a SESSION INJECTION is the provider or session, which has no such idempotency. So a lost response after a possible injection stays UNKNOWN unless a supported READ-ONLY original-operation receipt proves the effect; re-presenting an id must be explicit read-only RECONCILIATION and never re-dispatch because the mailbox happens to contain a row. L3 narrows the other half: PROVABLY NOT SUBMITTED means a verified original attempt refused BEFORE any possible handoff - network-unreachable or no-such-session on their own say nothing about an earlier connection, and rev a wrongly listed client-unreachable as proof. Four states stay separate and none implies the next: refused-before-handoff, handed-to-adapter, actor-read, useful-progress. handed-over is not a response, not ownership and not completion. Required before any actuator exists: controlled crashes just before and just after handoff and before receipt, and both orderings of authority withdrawal and reseat. V1 omits the actuator entirely, which RT explicitly permits."
  - claim: absence-of-evidence-is-not-no-mechanism-and-only-one-of-my-three-seats-qualified
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "ZEO-RT C1, ans_919c9bb75ab065bf; checked against the three seats I had classified"
    check: "RT: 'Absence of wake evidence alone is not no-mechanism; that requires positive owner/implementation evidence.' Applied to my own three: POMAR-CC QUALIFIES - I have positive implementation evidence, namely that the client it runs is c1b1078e and contains no wake verb, measured by hashing every committed version and then running that version. DUCKTYPER AND THE OPERATOR DO NOT - for them I have only ABSENCE, and their correct verdict is UNOBSERVED-IN-WINDOW pending positive evidence about the client each actually runs. That is the third time today my own table over-reached in the same direction, and it is the one that would have sent someone to fix a mechanism on two hosts without first checking what they run. The verdict set therefore gains UNVERIFIABLE, which FORBIDS a coverage verdict rather than being one: it is the answer when the admitted inventory is missing or unreadable, when a receipt interval is missing, corrupt or truncated, or when observer timing is unusable. And the coverage record binds to the EXACT admitted inventory REVISION and the named interval with strict types, so a verdict can never be read against an inventory it was not computed from."
  - claim: the-schema-comment-still-said-the-thing-the-paragraph-below-it-had-just-corrected
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "ZEO-RT, ans_9fc21d4e703e143c, the one literal correction withheld from whole-contract clearance"
    check: "Rev d replaced the ordering PARAGRAPH but left the JSONC COMMENT on received_at reading 'the RECEIVER s clock: the only clock ordering is derived from' - directly contradicting the corrected paragraph immediately below it. Same failure as rev b, where I added corrected ledger claims and left the superseded one in the frontmatter: I correct the prose and leave the artifact a reader actually copies. The comment now reads 'receiver wall-clock OBSERVATION; never an ordering key', and the ordering rule is stated ON THE seq FIELD ITSELF - append and seq order within the identified writer stream only, no total order across disconnected streams - so the normative rule now lives where the field is defined rather than only in a paragraph that a schema-copying reader may never read. That is the general lesson from three of these in one document: a correction that does not reach the part people copy has not been made."
  - claim: a-wall-clock-is-not-an-ordering-guarantee-and-i-reached-for-one-again
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "ZEO-RT C2, ans_919c9bb75ab065bf"
    check: "Rev c said ordering derives from received_at ONLY. RT: 'received_at comes from a receiver wall clock, so that is not a valid ordering guarantee. Two receipts can share a timestamp or the receiver clock can move backwards.' Correct, and this is the SAME MISTAKE IN THE SAME SUBSYSTEM AS norm9: export/v1 ordered by a created_at string and a message could be skipped forever because variable precision inverted the comparison. I fixed that by normalising the timestamp and have now reached for a timestamp as an ordering key again, one document later. ORDERING IS THE APPEND AND SEQUENCE ORDER WITHIN THE IDENTIFIED WRITER STREAM; wall-clock values are OBSERVATIONS, recorded and never used to order. Disconnected streams are explicitly NOT TOTALLY ORDERED, which is the honest consequence of host independence rather than a defect in it. A backwards or uncertain clock, or a missing scheduled probe, yields TIMING AND COVERAGE UNCERTAINTY - never actor failure and never an invented response expectation."
  - claim: reopen-must-not-assume-the-last-record-survived-the-crash
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "ZEO-RT C3, ans_919c9bb75ab065bf; and measured against the SHIPPED receipt chain, where it is a live finding recorded in SOW-18 rev e"
    check: "RT: reopening by re-reading the last line assumes that line survived completely. Required instead: EXCLUSIVE append and sequence ownership or equivalent serialisation; sequence identity PERSISTED across reopen rather than inferred; and defined behaviour for a torn, invalid or oversized last record and for an absent checkpoint - either refuse and hold with explicit unverifiable evidence, or a REVIEWED VALID-PREFIX RECOVERY that preserves the damaged suffix and cannot reuse a possibly-accepted attempt or sequence. No silent truncation, no repair, and no inferring that an effect did not happen. One implementation requirement I would have missed: ENFORCE THE RECORD BYTE LIMIT BEFORE ALLOCATING OR PARSING THE LINE, so an oversized record cannot make a reader allocate unboundedly - a cap checked after reading is not a cap. Eventual fixtures required: clock rollback and equal timestamps, unreadable coverage inventory or log interval, partial append and reopen, and concurrent sequence reservation. Implementation NOT_RUN. This one found a live issue in shipped code: SOW-18 rev e records that a torn final write makes the receipts file permanently unverifiable."
  - claim: the-observation-needs-enforced-bounds-correlation-and-a-truncation-outcome
    state: DESIGN
    commit: zeomessenger@8c0720c6
    gate: "ZEO-RT L4, ans_01e4bcec39c42550"
    check: "wake-observation/v1 gains, as requirements rather than suggestions: a schema version; a receipt or attempt identity or sequence for correlation; the OBSERVED INTERVAL and the controller's own time beside the receiver timestamp; a CAP on the handed-id count, on id bytes and on total record bytes, with an EXPLICIT truncation outcome rather than a silently shortened list; strict validation; and defined append and reopen semantics. No bodies and no transcripts, ever. Local told-file and request-log evidence keeps its WEAKER PROVENANCE permanently and is never promoted by being the only thing available. And the sentence worth keeping verbatim because it is the boundary of my whole subsystem: a single node allowlist entry grants NETWORK REACHABILITY, never Runtime seat authority - so the 403 I reported as the gate on location independence is a reachability gate, and clearing it would still leave the principal unsolved."
  - claim: the-first-version-observes-and-reports-and-must-not-claim-to-have-nudged-anything
    state: DESIGN
    commit: zeomessenger@9890de5e
    gate: "ZEO-RT, ans_7cf524c1a88d1e16: live governed nudge and recovery stay unadmitted until supported binding, result and custody exist"
    check: "wake identifies a seat by ZMAIL_INSTANCE, which is ASSERTED; authority is per NODE, not per seat; every seat on a host runs as the same macOS user (elders r35 1.3). So 'nudge pomar' nudges whatever session claims that name on an allowed node, and RT is explicit that they will not ask Messenger to invent the binding nor read a node allowlist as seat authority. Therefore version one OBSERVES and REPORTS with provenance and explicit unavailability, and does NOT nudge. The nudge is specified here so that it can be built the day the principal exists, and is deliberately not built before. Publishing a coverage report that says a seat is unreachable is useful and honest; claiming to have woken it is neither."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `DESIGN` · **Lifecycle:** DESIGN-MEMO · **Rev:** e

# zeomessenger SOW-20: wake that works the same on every host, and an observation that can say "I do not know"

**One line:** the ENG-UK silence was not a missing hook, it was a client **59 commits behind with no `wake` verb at
all** — and installing the hook first would have produced a **wake loop**, so the remediation order matters more than
the remediation.

## 1. The operator's principle, and what it makes of codex-wake

> remember that we are a distributed system and we might be adding more hosts over time, it should not make a
> difference where an actor is running, as long as they are within tailscale, they should all be able to communicate
> with the full org

So `codex-wake` as a **matormini launchd service** is a **defect**, not a gap. Three things make it host-bound:

1. it reads the store directly instead of speaking to `zmsgd`;
2. it enumerates seats from `deploy/codex-seats.json`, which lists four matormini seats and **not `pomar`** — so it
   could not have fired for `pomar` even on the right host;
3. it queues into a session it can see locally.

## 2. The measured root cause, and the order that follows

Pomar's client is `c1b1078e`, **59 commits behind main**, and **has no `wake` verb**. Given `wake` it exits **2 with
empty stderr** — and in the asyncRewake contract **exit 2 means wake the session**, reason read from stderr. So
configuring the hook first yields a session woken repeatedly with nothing to show.

**The order, and each step has a different owner:**

| # | Step | Owner |
|---|---|---|
| 1 | Install the merged server and client on matormini. **The gate:** `/v1/client` still serves the pre-`wake`, pre-PR-18 client | the operator |
| 2 | Upgrade ENG-UK's client **with the `install` verb, never `curl -o`**, report the new sha256 | Pomar |
| 3 | Configure the hook per seat with an **explicit `ZMAIL_INSTANCE`** — Pomar reports the shell does not set it, and without it `wake` exits 0 silently by design | Pomar |
| 4 | Coverage check proves it, per host, over the network path | me |

## 3. The network wake

**For Claude seats there is no new mechanism to build.** `wake` already exists in the remote client and already
speaks only to `zmsgd`. The fix is an upgraded client plus a hook that carries its own seat name.

**For Codex seats, `codex-wake` becomes a host-local network client:** it runs beside the seats on its own host,
speaks only to `zmsgd`, and takes its seat list and working directories from **its own host** rather than from a
central map. A seat map keyed by working directory stays, but it is **host-local** — and it must name the session it
owns and the ones it must **never** signal. Pomar has two `pomar` trees, a live continuation and a historical one,
and asked explicitly that the historical tree is never woken or relaunched. DuckTyper's path is not visible from
Pomar's socket, so that entry waits for its owner rather than being guessed.

## 4. `wake-observation/v1`

One record per wake or watch attempt. **No bodies, no credentials** — message ids only.

```jsonc
{ "spec": "wake-observation/v1",               // schema version; an unknown value is REFUSED, never ignored
  "seq": 8241,                                 // THE ORDER: append/seq within this identified writer stream only;
                                               // strictly increasing, a gap is reportable, no total order across
                                               // disconnected streams
  "attempt_id": "wo-7f3a1c-8241",              // correlation handle, unique per attempt
  "received_at": "...Z",                       // receiver wall-clock OBSERVATION; never an ordering key
  "observed_at": "...Z",                       // controller or client wall clock; observation only, never compared
  "observed_interval_s": 15,                   // the window this attempt covers, so absence has a span
  "seat": "pomar",                             // ASSERTED
  "node": "eng-uk-0006...", "node_stable_id": "...",   // DERIVED; server-observed only; node facts ONLY
  "operation": "wake" | "watch",
  "outcome": "handed-over" | "nothing-to-hand" | "timeout" | "refused"
           | "unreachable" | "unknown" | "truncated",  // closed set; unknown and truncated are real answers
  "handed_count": 57,                          // the TRUE count, never truncated
  "handed": ["msg-..."],                       // at most 32 ids, each at most 128 bytes
  "handed_truncated": true,                    // set when handed is shorter than handed_count
  "interruption_state": "idle" | "active" | "focus" | "unknown",   // ADVISORY, never progress
  "provenance": "server-observed" | "client-reported" }
```

**Bounds, chosen rather than left open** (RT's L4 asks the owner to pick them):

| Bound | Value | Why this value |
|---|---|---|
| ids per record | **32** | the coalescing depth is 5; 32 covers an ordinary backlog without letting one record grow unbounded |
| bytes per id | **128** | our longest ids run ~45 bytes, so this is generous and still a cap |
| bytes per record | **8192** | 32 × 128 plus the fixed fields; beyond it the record is `truncated`, never silently shortened |

`handed_count` is **never** truncated — only the list is. A reader must always be able to tell *57 messages, 32 ids
shown* from *32 messages*, which is the same discipline as the verifier naming the line it broke on.

**Clocks are observations, never the order.** Ordering is the **append and `seq` order within the identified writer
stream**. `received_at` and `observed_at` are recorded and **never used to order**: a wall clock can repeat a value
or move backwards, and **disconnected streams are not totally ordered** — the honest consequence of host
independence, not a defect in it. A backwards or uncertain clock, or a missing scheduled probe, yields **timing and
coverage uncertainty**, never actor failure.

This is `norm9` again. `export/v1` ordered by a `created_at` string and could skip a message forever because
variable precision inverted the comparison; I fixed it, and then reached for a timestamp as an ordering key one
document later.

**Append and reopen, which must not assume the last record survived.** One record per line, append-only, under
**exclusive append and sequence ownership**, with `seq` identity **persisted** across reopen rather than inferred
from the file. For a **torn, invalid or oversized last record, or an absent checkpoint**: either refuse and hold
with explicit `unverifiable`, or apply a **reviewed valid-prefix recovery** that preserves the damaged suffix and
cannot reuse a possibly-accepted `seq`. **No silent truncation, no repair, and never inferring that an effect did
not happen.** The byte limit is enforced **before** allocating or parsing the line — a cap checked after reading is
not a cap. Strict validation on read: unknown `spec`, unknown `outcome`, missing required field or exceeded bound is
**refused**, not coerced.

**The coverage record is a separate artifact** and carries the admitted expected inventory, the named window, and —
across repeated sweeps and reopens — the **last positive observation** and the **first** gap observation, so a gap
has a beginning instead of being rediscovered. It binds to the **exact admitted-inventory revision** and the named
interval, with strict types, so a verdict can never be read against an inventory it was not computed from.

Verdicts: `covered`, `unobserved-in-window`, `no-mechanism`, and **`unverifiable`** — which *forbids* a verdict
rather than being one, for a missing or unreadable inventory, a missing, corrupt or truncated interval, or unusable
observer timing. There is **no `stale`** verdict, deliberately: that word carried my own wrong inference.

**`no-mechanism` requires positive evidence**, not absence. Of the three seats I classified, only **`pomar-cc`**
qualifies — its client is `c1b1078e` and contains no `wake` verb, measured. **`ducktyper` and the operator are
`unobserved-in-window`**, pending evidence of what each actually runs. Absence of evidence is not evidence of
absence, and that was the third time today this table over-reached the same way.

**`outcome` is the field that makes it worth anything,** and `unreachable` and `unknown` are in the set on purpose.
An **absent** observation is indistinguishable from a healthy quiet seat — which is exactly how `pomar-cc` went four
hours unnoticed. Today, three of the four false-alarm failures measured in this programme were absence read as
health.

**Provenance is not decoration.** `server-observed` is derived from the tailnet node; `client-reported` is asserted
by a process on a host we may not own. RT gets the server-side record as authoritative and the client's only to
explain gaps the server could not see.

**And `server-observed` is authoritative ONLY over node and reception facts** — that this node connected, at this
time, and was served or refused. It confers **nothing** about the asserted seat or session: the seat is
`ZMAIL_INSTANCE`, which is claimed, and **a node allowlist entry grants network reachability, never seat authority**
(RT's words, kept verbatim because the field name invites the opposite reading).

## 5. The submission-result contract — narrowed by RT, and my first version was wrong

**Rev a reused the send path's stable request id, and that was the wrong instrument.** A stable id dedupes a
**mailbox row**; it says nothing about an external **session injection**, which has no such idempotency. RT:

> Stable send-id deduplicates mailbox storage, not external session wake/injection.

So:

- **provably not submitted** — and *only* this: a **verified original attempt refused BEFORE any possible handoff**.
  Rev a listed *client unreachable* here; that is wrong, because unreachable-now says nothing about an earlier
  connection.
- **unknown** — a lost response after a possible handoff stays unknown unless a **read-only original-operation
  receipt** proves the effect. Re-presenting an id is **read-only reconciliation**, never re-dispatch.
- **four states that never imply one another:** `refused-before-handoff`, `handed-to-adapter`, `actor-read`,
  `useful-progress`. **Handed over is not a response, not ownership and not completion.**

Before any actuator exists: controlled crashes **just before and just after handoff, and before receipt**, and both
orderings of authority withdrawal and reseat. **V1 omits the actuator entirely** — which RT explicitly permits.

## 5b. Coverage cannot be computed from attempts alone

The condition this design most needs to surface — `pomar-cc` **never calling** — produces no attempt and therefore
no record. So coverage is computed against an **admitted expected host-and-seat inventory** over a **named
observation window**, with `unobserved` / `unverifiable` kept **distinct from failure**, the last positive
observation and the **first** gap observation retained across sweeps, and **no manufactured unreachable record where
no probe occurred.**

And **freshness is not failure.** A told-file mtime records the last time `wake` had something to say; a seat with no
mail to be woken for is quiet for the most ordinary reason there is. I published a table calling three such seats
`STALE`, which was an inference I was not entitled to make, in the same message where I warned against exactly that.
What survives as strong is the **mechanism** fact: no wake evidence ever, or a client that cannot wake.



## 7. What this design does NOT claim

- **The bounds are notification deferral.** `BOUND_P1` is the longest a `p1` may be *withheld*. It is not a reply SLA
  and must not become a restart deadline — RT's correction, and they were right.
- **Focus and transcript activity are advisory,** never proof of useful progress.
- **There is no per-seat principal.** `ZMAIL_INSTANCE` is asserted, authority is per *node*, and every seat on a host
  runs as one macOS user. So **version one observes and reports; it does not nudge.** The nudge is specified so it can
  be built the day the principal exists, and deliberately not built before.
- **No recall and no rebind.** Messages are immutable; RT is explicit that withdrawal of Runtime's commission is
  Runtime's to enforce, and that a future cancellable obligation needs an additive owner-agreed contract rather than
  a synthetic answered state.
- **Nothing here is installed,** and no host of Pomar's is touched. Installs are the operator's action.
- **A node allowlist entry grants network reachability, never seat authority** (RT's words). So the 403 below is a
  *reachability* gate; clearing it would leave the principal exactly as unsolved as it is now.

## 8. One gate that is not mine

Location independence currently **cannot** hold, for a reason measured in the serving packet: the owner seat cannot
read its own inbox over REST from its own host — `GET /v1/version` as `zeomessenger` from mac-mini returns **403,
"node mac-mini… may not act as zeomessenger"**. Local seats work only because they bypass the network path and read
the store. So "every host behaves the same" requires `zmsgd-nodes.json` to allow each seat from each host it may run
on — and that file is the operator's and zeoconnect's. **A new host joining needs an entry there, or the pinned
client and the hook will install cleanly and still be refused.**
