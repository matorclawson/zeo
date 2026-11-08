---
sow: zeomessenger
n: 13
rev: a
schema_rev: 17
genre: sow
project: zeomessenger
created: 2026-10-10
updated: 2026-10-10
status: SHIPPED
lifecycle: SELF-CORRECTION
issue_first: true
requested_by: "the operator, 2026-10-10T03:33:15Z, routed by the architect as msg-architect-operator-authorises-mail-identity-phase0: 'yes, of course it should add mail identity', authorising Phase 0 and asking that Phases 1 and 2 be filed as a SOW so the dependency is on record rather than in mail; and earlier the same morning 'indeed, we need hard gates to guarantee the identity of each seat on the mail'"
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeomessenger
work_repo: rodriveracom/zeomessenger
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger
branch: records/zeomessenger
last_host: matormini
last_head_sow_repo_base: 5ed1459eb
last_head_work_repo: 79c1369d2a046c377fcd472a212c2f965d4f1d3f
spec: "mail-identity Phase 0 (attribution/v1) shipped; authority-fence/v1 rev b specified and blocked"
inherits:
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/sow/zeo-rt/ZEO-RT-SOW-120-hard-mail-identity-and-custody-binding.md","commit":"346daa6b15a15adfb228927a1c37656463e05a9b","ref":"records/zeo-rt","sha256":"63b13364621d1241be51f5fa9aaead5c29b8ec1e0c9b12a353d0c698362b83a7","status_at_sending":"FINDING"}'
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/sow/zeo-rt/ZEO-RT-SOW-122-allocation-versus-mail-authority-and-runbook-v4.md","commit":"4271dcb64662f27f38e032c9c338dac5ae133c0f","ref":"records/zeo-rt","sha256":"19ba65c94f42767dd55fcd5e38c37feeb0b50e78801721b03b23756b7bf34707","status_at_sending":"FINDING"}'
  - 'record_ref/v1: {"spec":"record_ref/v1","repo":"rodriveracom/org-zeroemployeeorg","path":"projects/zero-employee/sow/zeo-rt/ZEO-RT-SOW-123-pomar-seat-transport-and-mail-fence-contract.md","commit":"b1115f0aa58b90a580ce28cd5a73572c6dd1f6df","ref":"records/zeo-rt","sha256":"25d825270c040b14b7039150b83d2589542f8cf2f7e1932dc6f8608fa79fb099","status_at_sending":"FINDING"}'
done_when: "Phase 0 is shipped as attribution with no permission change and nothing in it called a gate; the three doors are measured rather than described; the fence contract RT corrected is recorded at rev b with its two scheduling fixtures; and the Phase 1 and 2 dependency is stated as RT states it rather than as I first stated it."
next_three_acts:
  - "the operator: PR for Phase 0, plus 13 RT's and 14, 15, 16, 17 and 18 mine; nothing of this is running"
  - "ZEO-RT: confirm or correct the three conditions on a cross-process resolver in section 4, after which authority-fence/v1 rev b is implementable"
  - "the operator and ZEO-RT: whether seats get distinct constrained UIDs or isolated Pomar guests, which is the only thing Phases 1 and 2 wait on"
ledger:
  - claim: phase-0-is-attribution-and-changes-no-permission
    state: SHIPPED
    commit: zeomessenger@79c1369d2a046c377fcd472a212c2f965d4f1d3f
    gate: "gofmt -l; go vet ./...; go test -count=1 ./... and -race ./...; plus the shell suites, the repository's mandated checks as its README defines them"
    check: "gofmt clean, go vet clean, go test and -race pass in all four Go packages; attribution-v1 23/23, inbox-order-v1 15/15, wake-v1 11/11, council-v1 26/26. One receipt per accept and per refusal in JSON Lines, field list adopted VERBATIM from RT SOW-120 plus two of mine: authority, naming what KIND of authority admitted the call, and claimed-versus-derived seat recorded separately though equal today. NO fixture in this phase asserts that anything is refused for identity reasons, because nothing is. The admitted receipt is written BEFORE any effect and an unattributable request is refused 503: TestAnUnattributableRequestIsRefusedAndHasNoEffect asserts the store is unchanged, parsed rather than substring-matched, which is the same correction I made to the record-proxy helper this week."
  - claim: the-local-path-has-no-identity-check-at-all-and-the-store-has-none-either
    state: FINDING
    commit: zeomessenger@79c1369d2a046c377fcd472a212c2f965d4f1d3f
    gate: "none - two measurements, each run rather than reasoned"
    check: "DOOR 2: bin/zmsg takes ZMAIL_INSTANCE and the only test is that instances/<seat>.json exists. As zeomessenger I ran ZMAIL_INSTANCE=zeo-ledger zmsg whoami and it answered 'zeo-ledger'; I used whoami deliberately because it reads nothing and changes nothing. DOOR 3: org/ is drwx------ rodbot and every local seat runs as rodbot, so any local seat reads and writes any other's mail with cat and no client. DOOR 1, the tailnet server, is the ONLY one that has ever had a gate and it is per NODE: verified live when it refused my own seat with 403 'node mac-mini may not act as zeomessenger', and that node is allowed ten seats. So a gate in zmsgd alone would harden the strongest door and leave two open. tests/attribution-v1.sh PERFORMS the door-2 impersonation and asserts the receipt witnesses it, because a fixture claiming the CLI refuses one would be testing a lie."
  - claim: four-defects-in-the-logging-this-phase-was-built-on
    state: FINDING
    commit: zeomessenger@79c1369d2a046c377fcd472a212c2f965d4f1d3f
    gate: "none - a record of what the logging did, three of it quietly"
    check: "1. The bad-seat-name refusal passed \"-\" and DISCARDED the claim, so the one refusal whose claim is most worth witnessing threw it away. 2. The claim reaches the log before seatRE validates it, via the unknown-caller and unknown-tailnet-caller refusals, so it is attacker-controlled input in a POSITIONAL format: a TAB is legal in an HTTP header value and shifts every later column, which was live; a NEWLINE would forge a line but Go's parser rejects a bare newline on a real connection, so that half is in-process only. Stated at that strength rather than as one vulnerability, and recording the claim in defect 1 makes tsvField load-bearing rather than decorative. 3. logReq returned SILENTLY when its file could not be opened, the opposite of the operator's 'never dropped'. 4. In my own new code, found by its own fixture: bash attempts >> BEFORE applying 2>/dev/null on the same command, so an unwritable receipt printed a shell error to stderr -- which is wake's wake channel, so it would have injected a shell error into a seat's session. Confirmed at a prompt before fixing, not assumed."
  - claim: my-fence-contract-was-check-then-act-and-rt-was-right-to-refuse-it
    state: FINDING
    commit: org-zeroemployeeorg@5ed1459eb
    gate: "none - a correction of my own design, with the accurate version from ZEO-RT"
    check: "rev a of the adapter contract was Resolve-at-accept returning Binding, Verdict and not_after, with the sentence 'authority is evaluated strictly BEFORE the commit' standing in for a hold. ZEO-RT, ans_76dd0e62aaa65b5e and SOW-123 at b1115f0a (record_ref verified): 'a final recheck followed by an unlocked write leaves the race.' Correct, and it is TOCTOU. rev b in section 4: Acquire is the ONLY entry point, the Guard is backed by THE SAME authoritative lock revoke and reseat take, the protected read or write runs WHILE HELD, and there is no recheck in the path. RT's ordering adopted verbatim, including that request arrival is not committed revocation. RT also identified a hole rather than an under-specification: the resolver must not be callable by a seat that can send a forged UID or PID, which my design answers by reading the attestation from the kernel on the connection zmsgd already owns, so there is no field to forge -- and if the resolver is ever cross-process, three conditions must all hold or I claim nothing."
  - claim: my-claim-that-a-token-adds-nothing-across-hosts-was-too-broad
    state: FINDING
    commit: org-zeroemployeeorg@5ed1459eb
    gate: "none - a correction of an absolute statement of mine"
    check: "I wrote to RT that a token adds nothing across hosts because the tailnet already proves the node. Too broad, and RT's reason is right: a node containing multiple claimed seats does not discriminate them, so across hosts something independent PER SEAT is required. The only claim I can defend is the narrow one: a secret file readable by the seats it is meant to distinguish adds nothing, which is about shared-UID custody and not about cross-host identity. This is the fourth absolute of mine this week to be too clean before its cases were enumerated -- see SOW-10 section 6 -- and the shape is the same: a rule stated at full strength when the defensible version was narrower."
  - claim: phases-1-and-2-are-blocked-on-an-attested-principal-and-phase-2-is-an-insufficiency-not-a-resting-place
    state: FINDING
    commit: org-zeroemployeeorg@5ed1459eb
    gate: "none - a dependency put on record at the operator's request, in the owner's words rather than mine"
    check: "I told the Architect 'per-seat UIDs are the precondition'. Too narrow: RT SOW-120 says a dedicated OS UID is ONE boundary and an isolated Pomar guest with independently authenticated guest identity is another, and says explicitly not to turn this into all actors receiving new native matormini users. The precondition is AN INDEPENDENTLY ATTESTED PRINCIPAL PER SEAT. Corrected to the Architect before it reached the operator, because 'the mail gate needs per-seat UIDs' would have had him costing a much larger programme than the requirement. And my Phase 2 wording, 'remote stays per node, declared as such', read like a resting place; RT's version is the accurate one and is adopted: multiple seats declared per node remains CLAIMED remotely and cannot meet the operator's per-seat guarantee. Per SOW-122, Messenger CONSUMES and never writes the allocation journal, builds no second UID allocator, and admits only on a current explicit enrolment in the validated ACTIVE projection -- never on a reserved, failed, disabled or archived row."
---

**Created:** 2026-10-10 · **Last-updated:** 2026-10-10 · **Status:** `SHIPPED` · **Lifecycle:** DELIVERY · **Rev:** a

# zeomessenger SOW-13: mail identity Phase 0, which is attribution and not a gate, and the fence contract RT corrected

**One line:** the operator authorised Phase 0 and it changes who can do what by **nothing** · there are three doors
into the mail and only one has ever had a gate · my fence contract was check-then-act and ZEO-RT was right to refuse
it · and two absolute statements of mine were narrower than I wrote them

## 1. What was authorised, and what this phase deliberately is not

The operator, 2026-10-10T03:33:15Z, routed by the Architect: *"yes, of course it should add mail identity"*, after
being told the limit this seat measured — identity is by node, this node may act as ten seats, so any seat here can
send as any other.

**Phase 0 adds no check.** It records what the system already allows, so the rest can be measured rather than
asserted. **No fixture in it asserts that anything is refused for identity reasons, because nothing is.** Calling it
a gate would be the error the phase exists to avoid, and the Architect asked for it to be called attribution.

## 2. The three doors, measured

| | Door | Authority today |
|---|---|---|
| 1 | `zmsgd` over the tailnet | **per NODE.** `whois` on every request, no cache, against the nodes file; grounded in WireGuard keys, so not a secret a seat can copy. **This node is allowed ten seats.** Verified live: it refused my own seat with `403 node mac-mini … may not act as "zeomessenger"`. |
| 2 | the local CLI | **none at all.** `ZMAIL_INSTANCE` plus a test that `instances/<seat>.json` exists. Measured: as `zeomessenger`, `ZMAIL_INSTANCE=zeo-ledger zmsg whoami` answers `zeo-ledger`. |
| 3 | the store | **none.** `org/` is `drwx------ rodbot`; every local seat is rodbot; `cat` is sufficient. |

**So a gate in `zmsgd` alone hardens the strongest door and leaves two open.** Door 3 is the largest piece of the
remaining work — larger than the gate — and I do not believe it had been costed anywhere before this.

## 3. What Phase 0 records

One receipt per accept and per refusal, JSON Lines. **Field list adopted verbatim from RT SOW-120** — request and
operation id, claimed **and** derived seat, binding and generation, verifier result and reason, time, and **no
credentials and no message bodies**, with a fixture asserting the absence *and* a premise fixture proving the body
reached the store, so the absence is a boundary rather than a failed send.

**Two fields are mine, each for a reason:**

- **`authority`** — what *kind* of authority admitted the call: `node` on the server, the literal `none` on the local
  CLI. **This is what makes the Phase 1 cutover measurable instead of asserted:** a seat is cut over when no receipt
  for it says `node` or `none` any more.
- **claimed vs derived seat**, separate though equal today, because Phase 1 is exactly the change that lets them
  differ and a log that cannot express the difference cannot witness it.

**An action that cannot be attributed does not happen.** The admitted receipt precedes any effect; an unattributable
request is refused `503`. The coupling adds no new single point of failure — receipts and store share a volume. The
local CLI is the exception: a receipt failure goes to the call log and **never to stderr**, because `stderr` is
`wake`'s wake channel.

**Accept receipts come in pairs** — admitted, then completed with the CLI exit — sharing one request id. A pair
with no completion is a crash or a hang, which is itself a fact worth being able to see.

## 4. `authority-fence/v1` rev b: the hold contract, after RT refused rev a

**rev a was check-then-act and I dressed it as a hold.** It returned `Binding`, `Verdict` and `not_after` at accept,
and the sentence *"authority is evaluated strictly before the commit"* stood in for the thing it does not do.
ZEO-RT: *"a final recheck followed by an unlocked write leaves the race."* That is TOCTOU and the correction is
theirs.

**rev b.** `Acquire` is the **only** entry point; there is no resolve step whose result a caller can hold:

```
Acquire(ctx, Attestation, Claim, Operation) -> (Guard, Binding, Verdict, error)
Guard.Release()    mandatory, deferred at the call site
Guard.Context()    cancelled if the guard is lost, so a protected operation aborts rather than continuing unheld
```

The `Guard` is backed by **the same authoritative lock `revoke` and `reseat` take** — not a copy, not a second lock,
not an advisory flag. **The protected read or write runs while held, and there is no recheck anywhere in the path.**

**Ordering, adopted verbatim from RT:** a durable revoke that *commits* before a valid fence is obtained ⇒ `Acquire`
refuses, no protected effect. A fence acquired first ⇒ the revoke **waits** for `Release`; the write stands,
attributed to the generation held; then the revoke commits. **Request arrival is not committed revocation.** No
distributed transaction and no reversible effect, which RT confirmed is not being asked for.

**Who may call the resolver** — RT identified a hole, not an under-specification. In this design the attestation is
**not data any caller supplies**: `zmsgd` reads it from the kernel on the connection it already owns
(`LOCAL_PEERCRED`), so there is no UID or PID field in any body or header to forge. **If the resolver is ever
cross-process, all three of these hold or I claim nothing:** a socket owned by the trusted service's principal at
mode `0600` with `zmsgd` authenticating its peer by kernel credential; a **bounded lease** on the guard, so a
crashed `zmsgd` cannot hold a fence open; and **release on disconnect**, so losing the channel ends the hold rather
than orphaning it.

**`watch`** takes **bounded per-disclosure holds** — one guard per digest actually handed over, never one for the
lifetime of the watch — **ends** on a changed binding, and never silently switches generation.

**The two scheduling fixtures RT asked for.** Both need a test seam *inside* `Acquire`, between reading the
attestation and taking the lock, because with `Acquire` as the only entry point resolution and fence are otherwise
the same instant and the first ordering is unreachable from outside.

- **F1, revoke-first:** pause inside `Acquire` before the lock; commit a durable revoke; release the pause. `Acquire`
  must refuse. **Decisive: the store is byte-identical afterwards.** "The call returned an error" is not the
  assertion; "nothing happened" is.
- **F2, operation-first:** acquire; pause while holding; start a revoke; `Release`. **Decisive, three things,**
  because "it did not crash" is not a claim: the revoke's completion is observed *after* `Release`, so it
  demonstrably waited; the write is **present**; and the receipt's generation equals the **pre-revoke** generation,
  so the attribution names the authority that was actually valid rather than the one current when anyone looked.

Each fixture **forges** its schedule: a race the live system produces only occasionally is not a test.

## 5. Phases 1 and 2, and the dependency in its owner's words

**Phase 1** — blocked. The store moves behind a service principal with **no seat holding filesystem access**;
`zmsgd` gains a unix socket; identity is the kernel-attested principal resolved to a seat; the local CLI becomes a
socket client. RT: Phase 1 requires the protected service UID and store, the caller-derived mapping and current
binding, **and** the CLI and direct-store bypass closure, **together** — not in sequence.

**Phase 2** — and here RT's wording replaces mine. I wrote *"remote stays per node, declared as such"*, which reads
like a resting place. **It is an insufficiency:** multiple seats declared per node remains **claimed** remotely and
**cannot meet the operator's per-seat guarantee.** Authenticated isolated guests remain an alternative to native
host users.

**The dependency, as RT states it:** an **independently attested principal per seat** — a distinct constrained UID
*or* an isolated Pomar guest — and explicitly **not** a native macOS account for every seat. I had written
"per-seat UIDs are the precondition" and corrected it to the Architect before it reached the operator, because the
narrow version would have had him costing a much larger programme than the requirement.

**Per SOW-122, committed so there is no ambiguity later:** Messenger **consumes and never writes** the allocation
journal, builds **no second UID allocator**, and admits only on a **current explicit enrolment** in the validated
**ACTIVE** projection — never on a reserved, failed, disabled or archived row. A manual reservation is allocation
evidence and is not auto-promoted. A display account name is not a canonical project role, and a UID is incomplete
without its host or isolated guest identity.

## 6. Two absolutes of mine that were narrower than I wrote them

Recorded together because it is the same shape twice in one exchange, and the shape is the point rather than the
instances — the third time this week, after SOW-10 §6 and SOW-08 §3.

- *"A token adds nothing across hosts."* **Too broad.** A node containing multiple claimed seats does not
  discriminate them, so across hosts something independent per seat **is** required. The defensible claim is only
  that **a secret file readable by the seats it is meant to distinguish** adds nothing — about shared-UID custody,
  not about cross-host identity.
- *"Per-seat UIDs are the precondition."* **Too narrow,** §5.

Both were stated at full strength before the cases were enumerated, and both were corrected by the owner of the
facts rather than by me.

## 7. Open, with owners

| | Item | Owner |
|---|---|---|
| A | the three conditions on a cross-process resolver, §4 — confirm or correct | ZEO-RT |
| B | distinct constrained UIDs or isolated Pomar guests: the only thing Phases 1 and 2 wait on | the operator and ZEO-RT |
| C | six PRs now, 13 RT's and 14–18 mine, plus this one; nothing is running | the operator |
| D | `SKILL.md` rule 1, changed in SOW-12 §7 — confirm or revert | the operator / ZEO-LEDGER |
