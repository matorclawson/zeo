---
genre: principal-disposition
project: zero-employee
scope: "zeo-runtime organizational messaging; GitHub Issues transport adapter; org-chart communication-backend projection"
document_id: "ZEO-RUNTIME-GOVERNED-MESSAGE-GATEWAY-RECON-2026-09-02"
created: 2026-09-02
updated: 2026-09-02
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte reconciliation of the fleet envelope protocol, current issue transport, packaged Python relay, Go runtime frontier, org-chart projection and provider permission boundary."
org_base: fa3a9f9106eececbb1dc4fa7d385d0ba5866c503
work_repo_base: 78664a4f6f14753dc237246bc7128bd181199595
canonical_protocol: msg_01a053b0-1d8c-78a6-a2f0-55c97ef27b14
correlation: corr_zeo-runtime-governed-message-gateway
implementation: HELD_PENDING_SPARRING_AND_RUNTIME_SEQUENCE
---

# Principal recon and disposition — ZEO Runtime governed message gateway

**Created:** 2026-09-02 · **Last-updated:** 2026-09-02 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The Operator's diagnosis is correct and the requested direction is adopted:

> Organizational actors send and receive messages through ZEO Runtime. GitHub Issues is the
> first configured transport backend, not the organizational protocol and not a seat-facing
> API. The org chart exposes which communication backend is active and its observed health.

The current system does not enforce that boundary. It has three partially overlapping message
paths whose contracts disagree:

1. the canonical fleet envelope plus standalone linter in the org corpus;
2. the packaged Python `zeo envelope`, `zeo relay`, and `zeo seat-poll` surfaces;
3. direct `gh api` issue-comment reads and writes performed by actors and org tools.

The remedy is not another authoring reminder. ZEO needs one admission gate in front of every
organizational message, one provider-neutral transport port, and a narrow GitHub Issues adapter.
Actors must lose routine issue-comment write capability on the org repository; otherwise a CLI
wrapper is convention, not enforcement.

This document completes recon and fixes the target architecture. It does not start a code clock.
The runtime mutation still requires Sparring review and the sequence disposition in §13 because
the correct domain paths overlap the held RIM0/2D-II frontier.

## 1. Ground read

### 1.1 Exact heads

| Ground | Exact head | Observation |
| --- | --- | --- |
| org corpus | `fa3a9f9106eececbb1dc4fa7d385d0ba5866c503` | envelope doctrine, issue mailbox, org-chart and watchdog bootstrap tools |
| zero-employee remote main | `78664a4f6f14753dc237246bc7128bd181199595` | Python envelope/relay/poller exist; Go APP-V0 A+B exist; no Go organizational-message implementation |

The shared org checkout contained two untracked zeo-app visual briefs. This recon used an isolated
Principal worktree and did not touch those bytes.

### 1.2 Reproduced content digests

| Artifact | SHA-256 |
| --- | --- |
| `authoring/message-envelope-SKILL.md` | `200d5a840fffaffea7a2eef99b57acb56038abdf60b593e647220ac8e9eef590` |
| canonical protocol ruling | `8908698277705f95122ce9c92acc746f4732247c7cd6c58136716946952915b3` |
| org envelope linter | `866ab5e33b5cee4c9693e537e5fa28d29ea30de04d55af32c394e22a9b9d8bbe` |
| org seat poller | `d0efa916e20bcc63fa59a8bd03fb68ee016e1b3f5cc406ee1935ab917636bd07` |
| org-chart renderer | `dbacf215914b78f5fa3ccc8e4d1bf2038ae3c111018af9b65394127684c1f3cf` |
| packaged Python envelope at work head | `4e96ef3ea15fc813ff74f62bb3f8302bc31098615041b8ab9ba0d1bd696eabec` |
| packaged Python relay at work head | `f1140e9a89e6f9ead6c9230d35e46c6638f8936480c38d4214593fb56fe6cea1` |
| packaged relay schema at work head | `b3e8561e5d81401695d1c9b60ed56e348e67be8aa70504cd65cc0a6d028c96cb` |
| packaged seat poller at work head | `deb343eda5ee53ef80440160551159f83418c38b418cc76a7803de7e3aad701f` |

The targeted Python envelope, relay and poller files are byte-unchanged between local
`ec60ae0250f1253d69e17356f669ee90081ea74c` and remote main, so the focused test run applies to
the bound remote bytes: 26 tests passed. That green result proves the code behaves as tested; it
does not prove the behavior matches the later fleet protocol. Several tests positively encode
the mismatch described below.

## 2. Live-message census

A read-only provider census fetched all org-repository issue and PR comments created since
`2026-09-01T00:00:00Z`, selected the 376 comments whose first non-empty line is `FROM:`, and ran
the canonical org linter against each complete posted body.

```text
all comments fetched       388
FROM-led messages          376
canonical                  305
noncanonical                71
noncanonical rate        18.9%
```

The failures include missing IDs and subjects, invented types, commentary in type fields,
abbreviated binding SHAs, non-RFC3339 timestamps, unstable senders, missing ECHOs and missing
Operator-action declarations. The census is deliberately syntactic: it does not claim all 305
clean wrappers were semantically authorized, and it does not attempt to classify prose comments
that do not begin with `FROM:`. It establishes the narrower load-bearing fact that an optional
linter has not made the durable channel canonical.

## 3. Hard-byte defects

### D1 — the only send gate is outside the send path

The canonical linter generates and validates the nine message types, UUID-shaped IDs, timestamps,
full binding identifiers and ECHO. The packaged pre-commit hook invokes it only for staged files.
GitHub comments never pass through a Git commit, so this gate cannot stop a malformed live filing.

The hook's conscription predicate also requires both a leading `FROM:` and an existing
`MESSAGE ID:`. A file missing the very ID whose absence makes later correction impossible is not
recognized as a message by that hook. This is a reasonable anti-false-positive rule for arbitrary
repository files; it is not an admission rule for an explicit message command.

### D2 — the packaged relay is not the fleet message protocol

At the bound runtime head:

- `relay.py:new_message_id` emits `msg_` plus sixteen hex characters, not the canonical UUID form;
- `schemas/relay.py` permits six transport kinds (`review-request`, `review-verdict`, `follow-up`,
  `undeliverable`, `heartbeat`, `canary`) instead of the nine organizational message types;
- the schema addresses runtime instances rather than stable seats;
- `relay.send` stores an arbitrary body without canonical-envelope admission;
- an existing message ID returns the old message without comparing the new body.

The last behavior is explicitly asserted by `tests/test_relay.py`: a second send of `msg_fixed`
with different bytes returns the first body. Fleet doctrine requires same ID plus different bytes
to quarantine both. The test is green and the semantics are wrong for organizational messaging.

`zeo relay` remains useful as an ephemeral runtime-instance control carrier. It must not be
promoted into the organizational ledger by renaming its fields. It either carries an already
admitted organizational message verbatim, or it is renamed/documented as a `RuntimeSignal` whose
contents grant no organizational authority.

### D3 — polling is a GitHub client, not a ZEO inbox

Both `tools/seat-poll/seat-poll.sh` and packaged `src/zero_employee/seat_poll.py` execute `gh api`
directly. The packaged implementation hard-codes `rodriveracom/org-zeroemployeeorg`, surfaces
comments by string-matching seat names in their first sixteen lines, and does not validate,
deduplicate, quarantine or record consumption of the envelope it displays.

Consequences:

- transport acceptance is presented to an actor without admission state;
- the cursor can advance past a malformed message that never becomes correctable;
- a GitHub repository rename or replacement is a code change;
- there is no transport-independent inbox contract.

### D4 — the org chart claims enveloped input but folds raw lines

`roles/ORG-CHART.md` says org issue #182 is truth and instructs seats to hand-file an enveloped
`OCCUPANCY` comment. `render_orgchart.py` hard-codes that repository and issue, calls `gh api`,
then applies `REGISTRY-CLAIM` and `REGISTRY-RELEASE` regular expressions to every comment body.
Its fold does not call the envelope linter, require `MESSAGE TYPE: OCCUPANCY`, verify message
identity, or require an admitted sender binding.

Therefore a malformed or directly posted line can alter the generated occupancy view. Later Stage
A code labels these observations `LEGACY_UNLEASED`, which correctly prevents them becoming native
authority, but the human board still presents a row. This is the exact place where the chart must
learn the backend while refusing to confuse backend bytes with admitted organizational state.

### D5 — transport credentials remain in the actor path

As long as a seated actor process holds a general GitHub API credential that can write
org-repository issue comments, `zeo message` cannot force the route. Documentation can make the
preferred route cheap; it cannot prevent `gh api -X POST` or a raw HTTP call. Mechanical
enforcement requires issue-comment publication to move to a ZEO-controlled GitHub App or broker
boundary.

This does not remove Sparring's separate work-repository review identity. Provider review objects
are exact-head technical evidence, not organizational messages. The permission cut is scoped to
the org communication repository.

## 4. Doctrine reconciliation

The requested architecture is not a new direction. It is the mechanism promised by existing
bytes:

- the envelope protocol says humans stop filling forms when the native mailbox exists;
- Unit 2D-III already defines `OrganizationalMessage`, immutable bodies, admission, deduplication,
  recipient delivery state, inbox/consume commands and provider-independent identifiers;
- Unit 4 already owns registered endpoints and routing;
- Unit 7 already owns capability and credential isolation;
- the autonomous-delivery brief says GitHub comments are bootstrap transport until the native
  ledger cutover;
- the package map prohibits channel transport IDs from becoming message identity and keeps forge
  APIs behind capability ports.

One wording must change at cutover. “Issues are the mailbox” was correct bootstrap shorthand; it
is not the target model. The durable form is:

> ZEO is the mailbox. GitHub Issues is the active communication backend and provider projection.

During import, historical issue comments are preserved as provider observations. A previously
consumed decision is not retroactively erased merely because its wrapper was malformed. New
authority after the cutover, however, flows only from an admitted message record.

## 5. Target boundary

```text
seat / agent
    |
    |  zeo message draft|send|inbox|consume|watch
    v
ZEO Runtime message service
    |-- canonical parser and semantic admission
    |-- binding and authority validation
    |-- immutable body store and append-only message ledger
    |-- per-recipient delivery state and deduplication
    |-- communication-backend registry and route resolution
    |
    +--> MessageTransport port
            |
            +--> GitHubIssues adapter -- first backend
            +--> Fake adapter -------- acceptance tests
            +--> future adapters ----- no domain changes
```

The adapter knows repositories, issue numbers, comment IDs, App installation IDs, REST paths,
webhook GUIDs and rate limits. The domain does not.

## 6. Domain objects

### 6.1 `OrganizationalMessage`

Adopt the Unit 2D-III schema as the only organizational message object. Its controlled type is the
nine-type fleet vocabulary. Stable seat IDs are sender and recipients; runtime binding is verified
evidence, not identity. Body bytes are immutable and content-addressed. `created_at` is sender
observation; ledger `recorded_at` drives clocks.

The human text envelope becomes one codec for the structured object, not the object itself. CLI
users may author Markdown, but ZEO generates identity/time fields and refuses inconsistent input.

### 6.2 `CommunicationBackendBinding`

Add a provider-neutral registered configuration object:

```yaml
schema: zeo.communication-backend-binding/v1
binding_id: backend_<uuid>
organization_id: org_<uuid>
kind: github_issues
adapter_version: 1
scope: organization
route:
  repository_id: <provider numeric id>
  repository_name_observed: rodriveracom/org-zeroemployeeorg
  registry_issue_number: 182
writer_subject:
  kind: github_app_installation
  id: <non-secret installation id>
status: ACTIVE|DEGRADED|DISABLED
recorded_at: <runtime time>
config_digest: <sha256>
```

No token, key path or credential material appears in this object. Repository name is provider
observation; numeric provider ID prevents a rename being mistaken for a different backend.

Per-correlation issue routing is a projection owned by routing, not a field on
`OrganizationalMessage`. A message refers to a stable route key. The adapter resolves that key to
the current provider locator.

### 6.3 `TransportReceipt`

Provider evidence remains separate:

```yaml
message_id: msg_<uuid>
recipient_id: seat_<uuid>
backend_binding_id: backend_<uuid>
attempt_id: transport_attempt_<uuid>
request_body_sha256: <digest>
provider_locator: {repository_id: <id>, issue_number: <n>, comment_id: <id>}
provider_subject_id: <GitHub App bot subject>
observed_at: <runtime time>
outcome: ACCEPTED|REFUSED|AMBIGUOUS|RECONCILED
```

A comment ID is evidence that GitHub accepted bytes. It is never message identity and never alone
proves recipient consumption.

## 7. Runtime commands

```text
zeo message draft --type TYPE --from-seat SEAT --to-seat SEAT ... --output FILE
zeo message send --file FILE --route CORRELATION --format json
zeo message sync --backend BACKEND --format json
zeo message inbox --seat SEAT --after RECORD --format json
zeo message consume --message ID --seat SEAT --format json
zeo message watch --seat SEAT
zeo communication status --organization ORG --format json
```

`send` always performs full admission before any network effect. There is no `--skip-lint`,
`--raw-comment`, or provider URL argument. Success exits 0; governed refusal exits 2 with one
receipt; internal failure exits 1 with no partial authority claim.

`watch` replaces seat-facing `gh api` polling. Webhooks may accelerate sync, but polling and
reconciliation remain required because provider documentation says webhook deliveries may be
late or out of order and failed webhook deliveries are not automatically redelivered.

## 8. GitHub Issues adapter

The first adapter implements only the operations the message service needs:

```go
type MessageTransport interface {
    Publish(ctx context.Context, route Route, payload CanonicalPayload,
        key DeliveryKey) (TransportObservation, error)
    Scan(ctx context.Context, route Route, cursor Cursor) (ScanPage, error)
    Reconcile(ctx context.Context, route Route, key DeliveryKey,
        bodyDigest Digest) (TransportObservation, error)
}
```

The GitHub adapter:

1. receives canonical bytes and a ZEO idempotency key;
2. never accepts arbitrary REST paths or repository names from message bodies;
3. posts through the configured issue-comment endpoint;
4. verifies the returned body, comment locator and GitHub App subject;
5. on timeout or connection loss, enters `AMBIGUOUS` and scans the governed issue for the exact
   message ID plus byte digest before any retry;
6. treats same ID plus same bytes as duplicate delivery;
7. quarantines same ID plus different bytes;
8. imports direct/non-App comments as `EXTERNAL_UNADMITTED` observations, never authority;
9. respects pagination and rate-limit responses without dropping the durable cursor.

GitHub's current official REST documentation confirms that issue-comment creation supports GitHub
App installation tokens and requires repository `Issues: write` or `Pull requests: write`.
GitHub Apps start with no permissions and should receive the minimum required permission. Comment
creation triggers notifications and can hit secondary rate limits, so healthy heartbeat sweeps do
not emit comments and message publication is bounded.

Primary provider references, observed 2026-09-02:

- <https://docs.github.com/en/rest/issues/comments?apiVersion=2022-11-28>
- <https://docs.github.com/en/apps/creating-github-apps/registering-a-github-app/choosing-permissions-for-a-github-app>
- <https://docs.github.com/en/webhooks/testing-and-troubleshooting-webhooks/troubleshooting-webhooks>
- <https://docs.github.com/en/webhooks/testing-and-troubleshooting-webhooks/redelivering-webhooks>

## 9. Capability cutover

APP-V0 SOW-03 is explicit that the autonomous-delivery App has `Issues: NO ACCESS` and that any
permission expansion is a new packet plus an Operator approval event. This message program does
not silently reopen that floor. The default is a separate communication App installation identity
with only the communication permission; it is a capability mechanism, never a seat. Reusing or
expanding the delivery App requires a later explicit decision and is not assumed here.

The target credential shape is:

- the ZEO communication GitHub App installation has `Issues: write` only on the private org communication
  repository for the message adapter;
- the runtime service or capability broker holds the App key/token outside model context;
- seated actor processes receive no general GitHub API token capable of issue-comment creation;
- Git branch push and independent PR review remain separate narrow capabilities. Where GitHub's
  account or repository role cannot express the necessary split, the credential stays outside the
  actor process and the broker exposes exact push/review effects rather than a reusable token;
- provider UI access by an accountable human is an emergency/admin surface, not the agent path and
  not message authority unless the resulting bytes are admitted by ZEO;
- tokens, configuration directories and authorization headers never enter prompts, message
  bodies, receipts or logs.

Until the App capability is installed, a transitional adapter may invoke the existing authenticated
provider client behind the runtime boundary. That phase improves correctness and ergonomics but
must be labelled `BYPASS_STILL_POSSIBLE`; it is not enforcement. Full acceptance requires an
actual direct-post refusal under a seat credential and a successful runtime-mediated post under
the App credential.

## 10. Org-chart integration

The chart gains a communication block sourced from ZEO's backend projection:

```text
Communication backend: github_issues
Backend binding: backend_<id>
Provider repository: rodriveracom/org-zeroemployeeorg
Registry route: issue 182
Writer: governed GitHub App installation <non-secret id>
State: ACTIVE | DEGRADED | DISABLED | UNKNOWN
Last complete sync: <runtime timestamp>
Projection cutoff: <message-ledger record>
Authority: transport only; provider state grants nothing
```

Occupancy rows must derive from admitted occupancy events, not regular expressions over arbitrary
comment bodies. A legacy import may show an issue-backed observation, but labels it
`LEGACY_PROVIDER_RECORD`. Malformed, conflicting or non-App comments appear only in a quarantine
count and evidence drill-down. They never create, release or replace an occupant.

The org chart therefore “knows GitHub Issues is the backend” without hard-coding GitHub into the
occupancy model. Replacing the backend changes one binding and adapter; stable seat, message,
occupancy and correlation IDs survive.

## 11. Transitional doctrine change

After the first accepted runtime command, all five boot roles receive one canonical instruction:

> Send organizational traffic with `zeo message send`; read it with `zeo message inbox|watch`.
> Do not create or poll org issue comments with `gh`, `curl`, provider UI, or copied API calls.
> GitHub Issues is the configured backend shown by `zeo communication status`; it is not the
> message protocol. Diff-bound GitHub PR review remains a separate provider-evidence act.

`roles/ORG-CHART.md` changes from “the truth is issue #182” to “the admitted ZEO ledger is truth;
issue #182 is the active backend projection.” The renderer consumes a runtime export or API, not
GitHub directly. The current polling and raw-render scripts receive explicit retirement markers;
they are not silently left as rival paths.

## 12. Acceptance floor

1. malformed envelope refuses before any provider call;
2. missing message ID is generated for a draft or refused on imported bytes, never skipped;
3. every controlled type round-trips through text and structured codecs;
4. unknown or annotated type refuses;
5. abbreviated or phantom binding SHA refuses;
6. stable seat is resolved against an active binding before admission;
7. runtime instance ID cannot replace the sender seat;
8. same ID plus same digest is idempotent and creates one provider comment;
9. same ID plus different digest quarantines both records;
10. missing, cross-correlation or cyclic causation refuses;
11. correction names exactly one existing message and preserves both records;
12. provider 201 with wrong returned body, route or App subject refuses delivery credit;
13. lost POST response reconciles by ID and digest and never blind-retries;
14. two matching provider comments converge to one message and record duplicate transport;
15. webhook out-of-order delivery produces the same ledger as a complete paginated scan;
16. provider/auth/rate-limit failure leaves the cursor unchanged and reports degraded health;
17. direct seat-authored issue comment imports as `EXTERNAL_UNADMITTED` and grants nothing;
18. a raw `REGISTRY-CLAIM` in a malformed comment cannot change occupancy;
19. admitted OCCUPANCY message updates the chart exactly once;
20. chart shows backend kind, binding, health, last sync and transport-only authority label;
21. fake transport and GitHub adapter satisfy the same conformance suite;
22. replacing the backend binding requires no message-schema or org-chart-state change;
23. the actor process cannot invoke issue-comment creation while the runtime App capability can;
24. App secret canaries are absent from process arguments, environment dumps, logs and receipts;
25. `zeo message watch` gives the same addressed-message set after restart without actor `gh` use;
26. imported historical malformed messages remain visible as evidence but cannot drive new effects;
27. Python relay same-ID/different-body behavior is quarantined or explicitly excluded as a
    non-authoritative runtime signal;
28. corpus linter fixtures and Go admission fixtures are byte-equivalent at the declared protocol
    revision;
29. a provider repository rename preserves the binding by numeric repository ID and records the
    new name as observation;
30. Operator absent: Master sends, Sparring receives and consumes, and no human relays or fixes a
    wrapper.

## 13. Packet and sequence disposition

The correct implementation crosses already assigned unit boundaries:

| Slice | Existing owner | Required work |
| --- | --- | --- |
| MG-A | 2D-III-A | canonical message schema, codecs, admission, body store, journal, digest conflict |
| MG-B | 2D-III-B | recipient state, inbox, consume and watch |
| MG-C | Unit 4 minimum | `CommunicationBackendBinding`, route key and org-chart projection |
| MG-D | Unit 7 minimum | GitHub App credential/capability isolation |
| MG-E | adapter | GitHub Issues publish, scan and reconcile behind the message port |
| MG-F | cutover | boot-doc resync, raw poll/render retirement and historical import |

Do not build MG-E first. An adapter without MG-A admits provider comments as the domain and repeats
the current defect in Go. Do not extend Python `RelayMessage` into the domain. Do not add a second
envelope implementation without a parity fixture against the canonical protocol.

The current runtime sequence says RIM0 completes the held 2D-II paths before 2D-III mutation.
MG-A correctly touches `internal/organization/**`, the same semantic area RIM0 owns. Therefore:

1. design and Sparring review proceed now;
2. APP-V0 continues on disjoint `internal/delivery/**` paths;
3. Principal must dispose the active APP-V0/RIM0 order before an MG code clock;
4. the preferred order is APP-V0 current section to a safe checkpoint, RIM0/2D-II closure, then
   MG-A and MG-B as the first released 2D-III work;
5. MG-C and adapter conformance may follow immediately on disjoint paths after MG-A fixes the
   domain contract;
6. live credential cutover waits for the GitHub App capability boundary and its Operator-owned
   installation act, but no additional Operator message-relay duty is introduced.

Urgency does not justify a parallel `messages` package outside `internal/organization` or a raw
GitHub sender presented as native delivery. Those shortcuts would make the migration harder and
leave the exact bypass the Operator asked to remove.

## 14. Refusals and non-goals

- no new actor, Messaging Master, Integrator or GitHub seat;
- no silent permission expansion of the APP-V0 autonomous-delivery GitHub App;
- no GitHub comment ID as message ID;
- no actor-supplied repository, URL, method, header or token;
- no provider success response as recipient consumption;
- no webhook-only correctness;
- no malformed historical-message deletion or silent rewrite;
- no authority from a backend-health, presence or heartbeat projection;
- no removal of independent GitHub PR review where provider mechanics require it;
- no direct mutation of APP-V0, RIM0 or held 2D-II paths under this recon;
- no claim that a wrapper command alone prevents bypass before credential cutover.

## 15. Requested Sparring review

Sparring (zero-employee) should attack, at minimum:

1. whether the domain/adapter separation really permits replacing GitHub;
2. whether direct comments can influence any chart or authority projection after cutover;
3. whether the Python relay disposition loses a required live-runtime use case;
4. whether the same-ID/different-body and ambiguous-POST rules close the paid failures;
5. whether separating message publication, Git push and PR review into narrow capabilities keeps
   every seat able to perform its governed work without exposing a reusable issue-write token;
6. whether MG-A through MG-F hide an unauthorized unit jump or path collision;
7. whether the 30-probe floor contains a hollow gate.

Principal will issue the implementation release only after that verdict and an exact-head sequence
check. Until then, actors continue using the canonical bootstrap envelope and linter; malformed
messages remain non-authoritative even when their factual content is useful.
