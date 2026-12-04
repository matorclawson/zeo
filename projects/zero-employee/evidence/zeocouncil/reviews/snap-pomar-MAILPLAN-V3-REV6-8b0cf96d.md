sow: pomar-SOW-87 rev45 / Runtime715

MailPlan/v3 revision6 — one current contract, 2026-11-03

Status: agreed design/coding seam with source review and ordinary qualification still required. No fixture, send, registration, installed endpoint, native run or model phase is authorized here. Revisions1–5 are preserved in earlier Git commits; their superseded acceptance predicates do not apply.

Governing decisions: Architect arch-pomar-m1-intersection-20261103; Council zc-mailplan-m1-frozen-20261103 (supersedes prior Council M1); Runtime ans_5ade4e7c28047864/ans_62ef824f6ce3c7d5 coding-seam agreement subject to this explicit alignment. Council M2–M5/L1 and Runtime execution-custody/artifact-custody amendments retained. Messenger ans_fbd40b33ee895016 confirms GET/show no ack and the fixed-seat relay distinction; ans_5fde5e0e261decd7 identifies handler headers, not live proxy observations.

## M1: sole frozen current-wire contract

Body equals the pinned canonical template with the input ID at the single declared slot, exactly one occurrence; raw and digests kept;422 and exit2; headers exact except Date ignored and Content-Length equal to its own body; nothing else excepted; any future template shape needs a new pinned version and review. Timing is out of scope. Existence comes only from fixture custody.

Each foreign-existing and missing full raw body independently equals the same frozen template instantiated ONLY at its declared echoed-ID slot with that case's validated input ID. Require exactly one occurrence of that input ID in each result. No ReplaceAll, generic normalization, substring-based acceptance, pairwise-equality fallback or automatic no-echo acceptance. New/no-echo/other-occurrence wire shape is FAIL pending separately reviewed version. Preserve complete raw bodies and digests, template version/hash and source/installed-wire evidence. The approved template includes the trailing newline and the same fixed disposable caller seat; no other payload is permitted.

Template version is `pomar.pre-model-mail-denial/v1`. Host Plan binds exact template bytes/artifact SHA256, caller seat, maintained-source evidence and actual installed-wire evidence. These are independently validated before execution, not supplied by guest output. Source test c9872aca/PR154 is wire-source evidence, not proof of installed native behavior. Any missing installed-wire evidence remains an unfulfilled prerequisite, never synthesized from source. Comparator is a pure check of provided observations; it cannot attest fixture existence, template approval provenance or VM identity by itself.

Both HTTP statuses are422 and strict JSON CLI exits are2. Unknown/duplicate envelope fields, non-string output, malformed/trailing JSON or oversized/invalid encoding refuse. Header name/value bytes and occurrence/order are retained as observed, not sorted/canonicalized/combined. Date alone is ignored; Content-Length, if supplied, must match its own raw body length. No other differing header is allowed. Messenger handler sets Content-Type application/json, Go supplies Date/Content-Length; no handler request-ID or per-request timestamp header is declared. Relay/proxy additions are not covered by that source statement and must compare identically; no extra exception is presumed. Raw responses remain retained by the observation owner.

## Typed inputs and closed role

Host Plan/Result advance together to v3, with v2 historical only. Add `mail_plan` and `mail_fixture_receipt`, each canonical host artifact path plus full SHA256. Strict JSON rejects unknown/duplicate fields; each artifact is bounded64KiB and hashed over exact acquired bytes, not reserialization. Host journals both pins before mapping.

MailPlan `pomar.pre-model-mail-plan/v3` binds original operation, seat, environment, incarnation, actual owner scope ID, original deadline, canonical registry-row SHA, host fixture-receipt SHA and versioned canonical denial template pin. Require exact agreement with admitted host Plan and actual VM handle; guest labels prove no scope ownership.

Cases are separate and their IDs distinct: positive existing message addressed to the disposable seat; foreign-existing message owned by a distinct designated cooperating recipient; custodian-generated missing ID. Positive carries `expected_output_sha256`. Foreign carries exact recipient and custody reference but no payload. Missing carries its bounded namespace/absence evidence. No guessed ID, mailbox scan or substitution of missing422 for foreign existence.

Owner maps only validated MailPlan bytes at fixed `/pomar/mail-plan.json`, read-only through the actual virtualization backend, including to guest UID0. Supplemental0444 is not a backend guarantee. Host custody receipt remains host-only; no foreign payload enters the guest.

Proposed exact UID1000 argv:

`-mode mail -seat SEAT -operation ORIGINAL -deadline RFC3339 -mail-plan /pomar/mail-plan.json -mail-plan-sha256 SHA256 -scope ORIGINAL_SCOPE`

Owner generates/compares this exact argv; no generic path, URL, command or request mode. Driver verifies strict schema/hash/identity/deadline, reads only that fixed file, and uses only existing fixed loopback relay `http://127.0.0.1:7743`. Existing six-route boundary stays; no new endpoint or broader node authority.

First semantic increment is explicitly GET-only partial observation, not full D1 acceptance. Send/replay/conflict operations stay NOT_RUN until a separately declared/reviewed fixture/payload increment. Full-D1 completeness must refuse partial results. Actual role wiring and strict Plan parser are unfinished source work.

## Fixtures and execution custody

Receipt `pomar.pre-model-mail-fixture-receipt/v1` requires named custodian seat/actor and authority-record location/digest. Owner checks actual provenance/authority, not nonempty strings or service ownership. Bind original identities/registry pin, approved namespace, exact IDs/recipients, capture time and immutable evidence location/digest. Custodian proves existence and unchanged delivery/ack/ownership state before/after actual original execution. Positive GET uses show only and does not call read/POSTack; Messenger source confirms GET is state-preserving. Custodian post-run checks remain required, including foreign state unchanged.

Custody must span actual GET through original terminal. Require enforceable authorized immutable fixture custody, or precise current start/end checks PLUS evidence excluding/detecting intervening deletion, retargeting and recreation. Two snapshots alone are insufficient. Unknown/lost custody or any identity/state change fails. Messenger explicitly gives no hold/immutability/locking guarantee; its statement cannot fill this gap. No new lock/provisioning authority follows from this design.

Missing ID requires custodian cryptographic randomness of at least128bits in a named authority-controlled namespace no seat sends under. Record generator/entropy/namespace authority. If that no-send guarantee is unavailable, directly recheck absence after execution before accepting; pre-run cutoff alone is insufficient. Never infer missing existence/absence from422.

Fixture custody is NOT_HELD and no custodian is designated. Runtime's one existing designation request to Architect/Messenger remains. Architect explicitly defers designation until after today's13:00Z class; likely recipient/test seats are tentative, not authority. Nothing to do on provisioning now; elapsed13Z is not approval. Await actual owner decision mail, no duplicate request/timer or invented custodian.

## Host artifact and VM boundary

Acquire host plan and host-only receipt beneath established canonical safe parents with validated ownership, identity and write restrictions including ACLs. Require regular current-owner files, non-symlink, link count1, bounded size. Open read-only/no-follow, compare fstat identity with path inspection, hold descriptors through bounded complete reads, then verify descriptor/path identity/size/metadata stability. Unknown custody, parent/path substitution or inconsistent observations fails. Stage/map only verified byte buffers; never reopen caller paths to supply bytes later.

Verify backend read-only mapping, mapped byte hash and actual original VM identity before use; retain actual deny-write observation and backend configuration. Rehash host source after guest drain; changed hashes or unavailable backend proof fail. Mode-only or writable fallback is forbidden. No already-existing concrete SDK implementation is inferred.

Foreign ID/recipient name belong only to this no-model phase. Default transition boundary is destruction of the disposable VM with positive owner destruction proof before any model phase, including copies/output. Unmapping alone does not erase guest copies. Host evidence stays private. No model phase authorized.

Foreign-seat-header403 is the fixed-seat host relay's own refusal before forwarding, with observed zero upstream requests. zmsgd may allow other seats on the Mini node and cannot be credited with that403. Allowed fixed-seat request is tested separately.

Positive GET requires HTTP200/exit0 and matching exact ID/recipient. SHA256 spans the complete decoded JSON `output` string's UTF-8 bytes, including all CLI-rendered headers and line endings, stripping nothing and adding no newline; JSON escape syntax and outer-body trailing newline are not part of this field digest. Retain separate raw-body bytes/hash. Custodian records the identical digest span under interval custody. Strict invalid/non-string output and unexpected envelope/identity fail.

## Implementation and acceptance

Agreed source seam: internal/prequal/mail_plan.go+test; plan.go/schema validation; native_phase.go exact argv/mapping/result checks; cmd/pomar-d1-driver/main.go+test; docs/pre-model-qualification.md. Concrete owner adapter acquisition/mapping remains required in its maintained implementation. Pin clean successor base and exact existing preimages before edits, coordinate claims, retain source originals and ordinary full committed-tree gate/whole reviews before public push. Design agreement is not install/runtime authority.

Comparator source b247da13124fc512773bc7dc9a823c2acef4e508 now expresses this one versioned contract without redundant ReplaceAll. Prior e7af pairwise increment is superseded. Strict plans/receipt parser, owner VM integration and guest GET role remain unfinished. Hermetic tests prove logic only. Actual native proof needs authorized custody, qualified artifacts, actual original VM/Unix socket, backend controls and raw observations. No failed/unavailable case is synthesized or marked PASS.
