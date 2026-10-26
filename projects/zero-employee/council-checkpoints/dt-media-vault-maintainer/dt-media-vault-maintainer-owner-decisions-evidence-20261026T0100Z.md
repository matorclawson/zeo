# NAS v3 owner decisions and corrected contribution partition

sow: dt-media-vault-SOW-01

Authoritative decisions attributed to Architect/Connect primary messages below;
remaining choices are proposals, not issued code coverage. No implementation,
account creation, key provisioning, service, protocol server or NAS operation.
Raw JSON27150 bytes, SHA256 212ef5924e4b45da17977a4fc0a7d5f82f7eb04704200720297eaa68cc468346;25 guard rows retained,0 mutants executed.

```json
{
  "sow": "dt-media-vault-SOW-01",
  "status": "OWNER-DECISION AMENDMENT to v3 conditions; design contribution input, no implementation/runtime authorization",
  "at": "2026-10-26T00:59:10Z",
  "basis": {
    "accepted_v3": "Council item201; JSON1e1dceb5b5ed23b43765091a783e49b65377230c18fd3fea6e14aa991396181f retained",
    "host_decision": "Architect ans_18988618c320dc6e at2026-10-26T00:52:08Z",
    "metadata_acceptance": "Architect ans_62a215d0b881a2e1 at2026-10-26T00:52:08Z",
    "connect_owner_review": "ans_dc3df82dba3dc39e at2026-10-26T00:52:34Z; owner read custody/enforcement/test-path parts, NOT25-mutant plan line by line"
  },
  "decisions_applied": {
    "host": "Dedicated relay-only macOS service user on current Mac mini satisfies Architect host condition; no separate host needed. No agent UID, including rodbot, may read credentials/state. This supersedes addendum host-design uncertainty, not actual runtime identity verification.",
    "account_creation": "Operator creates service user only when code is ready; do not prepare/publish an operator action before then. Runtime then reads back actual username, UID and home permissions before any relay scope runs. No account/Keychain/service created by this seat; do not invent its current username/UID. This is not a new blocker on permitted design preparation.",
    "nas_secret": "Architect explicitly places read-only NAS account in that dedicated user Keychain. Connect owner agrees NAS credential stays ONLY at relay, NEVER copied to Broker custody. Record that placement as the documented NAS credential exception requested by Connect, without seeking the same placement authority again; formal policy/repository receiving stays Architect/Connect responsibility.",
    "metadata": "Architect ACCEPTS residual bytes,count,observed_at,next_after exposure, max_entries1, tenant RLS members/DB operators/service role/backups and existing journal retention. NO MINIMIZATION WORK. Exact live digest/length validation remains. This supersedes prior proposed coarsening and silence-based open decision; random refs/no-ref-leak qualification still applies."
  },
  "connect_current_vs_new": {
    "current_owner_report": "Tailnet-only HTTP Broker, provider HTTPS calls, AES-GCM Vault-key custody, allowlisted operations/devices via owner-allowable function and env allowlist, per-connection pins and immutable connector revisions.",
    "not_existing": [
      "mTLS client/enrollment",
      "certificate/relay-trust custody",
      "relay protocol",
      "NAS/SMB connector kind",
      "root/session/window/budget authority grant schema"
    ],
    "new_kind_design_required": "Owner-authored Connect relay connection-kind note must cover enrollment, connection record and pin, Broker client-key custody, peer trust/rotation/revocation, closed relay protocol, owner-allowable SECURITY function row and budgets; Council review before code scope. These are new implementation/design work, not configuration.",
    "owner_partition": "Connect retains all Broker connector/enrollment/auth/custody/revision/security-function/contract/redaction/retention/release design and control. Relay owns physical guards and its credential; consumer owns persistence and validation. No current interface/adoption claim."
  },
  "requirements_amended": {
    "revision": "WITHDRAW relay verification of Connect current revision/grant context. Broker enforces selected immutable connection revision before dispatch; relay trusts only pinned Broker client identity plus its closed operation. No new Broker envelope fields or caller revision/grant string. Exact trust/revocation implementation awaits owner note.",
    "grant_choice": "Existing per-operation device allowlist/grant expiry plus Broker-side budgets SUFFICE for authority; no new root/session/window/budget GRANT schema requested. Traversal session_ref/cursor are private operation state, never bearer grants or authority expansion. They remain bound to actual authenticated org/device/principal and selected connection/resource through server-side state, not caller seat strings.",
    "bounds": "Broker-owned operation deadline/budgets narrow existing authority: expiry no later than device grant expiry or60-minute traversal absolute/inactivity bounds; revocation/revision change invalidates state; no auto-renewal. Budget exhaustion fails closed with immutable old cursor. This state/budget support is NEW operation implementation requiring owner design, not an existing grant capability.",
    "identity_hold": "Owner note must show how actual authenticated caller/device maps to the permitted seat principal and isolates state. Do not treat a shared device grant or claimed seat string as verified seat admission. If existing auth cannot enforce this, identify exact design amendment; no new grant-table migration silently introduced.",
    "selected_root": "Opaque approved root_resource_id is operation data validated against owner-selected connection/resource configuration; never an arbitrary host/path/URL or new authority grant. Exact relay handle/protocol interface remains owner-agreed before code.",
    "physical_enforcement": "Relay exposes only closed metadata operation and enforces no-follow, mount/ancestor containment, canary/source/sibling and no-media/generic-share rules itself. Broker also refuses media bytes/unknown fields; does not replace relay physical guards. Approved nonmedia canary exception remains private and fixed.",
    "no_ownership_transfer": "This contribution supplies requirements, test mapping and consumer inputs; it does not implement or approve Connect owner-critical design/security functions."
  },
  "relay_repository_assignment": {
    "status": "PENDING Architect assignment; not invented by this seat.",
    "recommendation": "Own relay implementation and physical-guard tests in ducktyper-ai/dt-media-vault, receiving maintainer dt-media-vault-maintainer; Connect owns Broker-only connector. This keeps NAS filesystem policy in its domain project and avoids a new repo.",
    "scope": "No code coverage requested/claimed until owner note/interface and Council conditions permit; separate exact-path SOWs per owning repo. Operator service-user action waits until code ready; actual Runtime binding required before execution."
  },
  "corrected_mutation_and_test_partition": {
    "supersedes": "Previous proposal placing relay physical-guard tests in Connect is WITHDRAWN, explicitly not owner accepted.",
    "broker_side_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)",
    "relay_side_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)",
    "consumer_side_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED consumer-owned path, no issued coverage)",
    "rules": "25 guard rows preserved,0 executed. Physical relay tests live with actual relay repo; Connect tests only Broker connector/closed response/redaction/budgets/auth/refusals/state. Every actual source site gets its own named assertion-killed mutant. N9 requires actual selected protocol client and local same-protocol server/real relay on loopback, no transport doubles. Actual mutation source locations follow agreed code/interface and coverage.",
    "state_partition_hold": "V3 total16MiB volatile-state bound remains; owner protocol note must partition accounting between Broker state and relay sibling/physical state without silently doubling budget. Component tests must isolate their guard and prevent downstream masking.",
    "guard_rows": [
      {
        "id": "R01",
        "guard": "CSPRNG per-session refs",
        "production_mutation_to_map_after_owner_interface": "Replace16-byte CSPRNG refs with per-session counter or per-session fixed-seed generator.",
        "assertion_that_must_fail": "Same admitted object in two fresh sessions must have different refs; retry unchanged session must reuse same refs. Also assert real entropy primitive invoked to kill a process-global counter that alone passes inequality.",
        "assertion_boundary": "actual Broker reference assignment through real selected loopback client/server; no entropy claim from inequality alone",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)"
        ]
      },
      {
        "id": "R02",
        "guard": "no ref in persistent receipt",
        "production_mutation_to_map_after_owner_interface": "Include entry_ref or parent_ref/map in persisted redaction.",
        "assertion_that_must_fail": "Actual persisted receipt contains neither known fixture refs nor reference maps, recursively, after success and refusal.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)"
        ]
      },
      {
        "id": "R03",
        "guard": "no ref in logs/errors",
        "production_mutation_to_map_after_owner_interface": "Add a known ref into success/error/log output.",
        "assertion_that_must_fail": "Actual captured logs/errors/diagnostic storage contain neither fixture refs nor private names across success/refusal/replay.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)",
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ],
        "site_rule": "Separate named source mutant/assertion per component after interface and coverage; do not claim one layer qualifies the other."
      },
      {
        "id": "R04",
        "guard": "digest validation",
        "production_mutation_to_map_after_owner_interface": "Skip whole-page result_digest comparison.",
        "assertion_that_must_fail": "Tampered canonical body must fail before private persistence or accepted continuation.",
        "assertion_boundary": "actual consumer path, not a copied validator",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED consumer-owned path, no issued coverage)"
        ]
      },
      {
        "id": "R05",
        "guard": "length validation",
        "production_mutation_to_map_after_owner_interface": "Skip exact canonical bytecount comparison.",
        "assertion_that_must_fail": "Incorrect length receipt at exact and +1 boundaries must fail before private persistence.",
        "assertion_boundary": "actual consumer path",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED consumer-owned path, no issued coverage)"
        ]
      },
      {
        "id": "R06",
        "guard": "session echo",
        "production_mutation_to_map_after_owner_interface": "Omit expected session_ref equality.",
        "assertion_that_must_fail": "Well-formed valid-digest page from a different session must be refused.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED consumer-owned path, no issued coverage)"
        ]
      },
      {
        "id": "R07",
        "guard": "root echo",
        "production_mutation_to_map_after_owner_interface": "Omit expected selected root_resource_id equality.",
        "assertion_that_must_fail": "Well-formed valid-digest page for another root must be refused.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED consumer-owned path, no issued coverage)"
        ]
      },
      {
        "id": "R08",
        "guard": "parent ledger",
        "production_mutation_to_map_after_owner_interface": "Permit unknown/cross-session/late parent_ref.",
        "assertion_that_must_fail": "Root-depth rule and directory-before-child across pages must reject missing or wrong parent.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED consumer-owned path, no issued coverage)"
        ]
      },
      {
        "id": "R09",
        "guard": "count equality",
        "production_mutation_to_map_after_owner_interface": "Skip count==len(entries).",
        "assertion_that_must_fail": "Nonmatching count fails at producer/consumer applicable boundary with no accepted page.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)"
        ]
      },
      {
        "id": "R10",
        "guard": "last_page/cursor equivalence",
        "production_mutation_to_map_after_owner_interface": "Skip terminal-flag/null-cursor equivalence.",
        "assertion_that_must_fail": "Both contradictory flag/cursor combinations fail, no committed page.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)"
        ]
      },
      {
        "id": "R11",
        "guard": "nonterminal progress",
        "production_mutation_to_map_after_owner_interface": "Permit count0 with nonnull continuation.",
        "assertion_that_must_fail": "Nonterminal empty page is refused, not a successful endless traversal.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)"
        ]
      },
      {
        "id": "R12",
        "guard": "effective budget",
        "production_mutation_to_map_after_owner_interface": "Ignore revision response_size_limit_bytes or one-entry minimum.",
        "assertion_that_must_fail": "If effective limit below131072, provider dispatch count stays0; exact result-byte limit succeeds, +1 refuses.",
        "assertion_boundary": "pre-dispatch budget and producer result boundary, so downstream kernel size rejection cannot mask missing guard",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)"
        ]
      },
      {
        "id": "R13",
        "guard": "whole-sibling alias",
        "production_mutation_to_map_after_owner_interface": "Check aliases only in current page.",
        "assertion_that_must_fail": "Foo/foo separated by many sorted entries must cause directory refusal before any accepted page.",
        "assertion_boundary": "actual relay closed response boundary; downstream consumer rejection alone is insufficient",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ]
      },
      {
        "id": "R14",
        "guard": "sibling cap",
        "production_mutation_to_map_after_owner_interface": "Remove10000 sibling ceiling.",
        "assertion_that_must_fail": "10001 small unique sibling labels produce fixed directory_sibling_limit_exceeded, not partial success;10000 within other budgets stays positive.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ]
      },
      {
        "id": "R15",
        "guard": "volatile-state cap",
        "production_mutation_to_map_after_owner_interface": "Remove16MiB session-state bound.",
        "assertion_that_must_fail": "State admission at limit+1 returns fixed session_state_limit_exceeded with unchanged presented cursor; isolate other limits so they do not mask the mutation.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)",
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ],
        "site_rule": "Separate named source mutant/assertion per component after interface and coverage; do not claim one layer qualifies the other."
      },
      {
        "id": "R16",
        "guard": "cursor immutability",
        "production_mutation_to_map_after_owner_interface": "Consume or mutate presented position when observe returns.",
        "assertion_that_must_fail": "After separate kernel oversize and commit-failure cases, new authorized request with same cursor/unchanged view begins with same first entry/ref; original cursor immutable; same-key replay never rescans.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)"
        ]
      },
      {
        "id": "R17",
        "guard": "seat admission",
        "production_mutation_to_map_after_owner_interface": "Permit another authenticated seat with a valid session_ref.",
        "assertion_that_must_fail": "Wrong-seat request refuses before any provider read, even with valid resource/session/cursor.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "rodriveracom/zeoconnect:tests/test_nas_metadata_connector.py (PROPOSED Broker-side path, no issued coverage)"
        ]
      },
      {
        "id": "R18",
        "guard": "canary",
        "production_mutation_to_map_after_owner_interface": "Skip canary mismatch/missing-proof refusal.",
        "assertion_that_must_fail": "Wrong/missing fixture canary results in zero directory-list calls, no page or continuation.",
        "assertion_boundary": "actual selected protocol stack against local same-protocol server or actual relay on loopback",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ]
      },
      {
        "id": "R19",
        "guard": "symlink containment",
        "production_mutation_to_map_after_owner_interface": "Follow a symlink instead of refusing.",
        "assertion_that_must_fail": "Protocol-server fixture outside-root sentinel is never read; fixed refusal/no page or cursor.",
        "assertion_boundary": "same real client/server boundary, no recording double",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ]
      },
      {
        "id": "R20",
        "guard": "mount boundary",
        "production_mutation_to_map_after_owner_interface": "Remove cross-mount/volume boundary check.",
        "assertion_that_must_fail": "Fixture foreign-volume sentinel is not read; fixed refusal/no page or cursor.",
        "assertion_boundary": "actual selected stack/relay plus owner-admitted synthetic boundary fixture",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ]
      },
      {
        "id": "R21",
        "guard": "changed source",
        "production_mutation_to_map_after_owner_interface": "Omit source identity/version/vector stability check.",
        "assertion_that_must_fail": "Controlled local-server metadata change yields source_changed, no partial page or cursor mutation.",
        "assertion_boundary": "actual selected protocol stack/local protocol server",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ]
      },
      {
        "id": "R22",
        "guard": "ancestor stability",
        "production_mutation_to_map_after_owner_interface": "Recheck child only, skipping one ancestor.",
        "assertion_that_must_fail": "Changed root/ancestor with unchanged child fails before next page.",
        "assertion_boundary": "actual relay response; no downstream masking",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ]
      },
      {
        "id": "R23",
        "guard": "timestamp validation",
        "production_mutation_to_map_after_owner_interface": "Accept impossible date/non-UTC/leap second or out-of-range year.",
        "assertion_that_must_fail": "Invalid timestamps fail explicit parser; sub-microsecond source fractions truncate toward earlier representable instant without rounding.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED consumer-owned path, no issued coverage)"
        ]
      },
      {
        "id": "R24",
        "guard": "safe integer domain",
        "production_mutation_to_map_after_owner_interface": "Permit size_bytes=2^53 or bool.",
        "assertion_that_must_fail": "Only integer0..2^53-1 accepted; overflow/bool refused.",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED consumer-owned path, no issued coverage)"
        ]
      },
      {
        "id": "R25",
        "guard": "NFD unsupported",
        "production_mutation_to_map_after_owner_interface": "Normalize or silently pass an original NFD label.",
        "assertion_that_must_fail": "Unique NFD filename produces visible entry_encoding_unsupported without rename/omission/success.",
        "assertion_boundary": "actual relay result boundary so later consumer rejection does not mask missing provider guard",
        "status": "PLAN ONLY,0 run; source location follows owner interface and SOW",
        "proposed_receiving_paths": [
          "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_relay_guards.py (PROPOSED relay-owned path; repository/maintainer assignment pending Architect)"
        ]
      }
    ],
    "executed_mutants": 0
  },
  "next_concrete_inputs": {
    "architect": "Assign relay repository/receiving maintainer, with current Keychain placement ruling explicitly carried as NAS custody exception; no re-request of accepted metadata/host decision.",
    "connect": "Use existing-operation grant authority choice, no relay revision fields, host/Keychain decisions and corrected test ownership as inputs to owner relay-kind design note. Noncustody requester contribution remains available after interface+scope, not a start-date request.",
    "runtime": "Actual binding receipt after operator-created dedicated account, when code ready; do not create account/timer or new actor now.",
    "council": "Existing accepted-v3 case receives owner decisions/corrected test partition. New connection-kind design needs independent Council review; do not claim all conditions or actual transport qualified."
  },
  "remaining_holds": [
    "Connect relay-kind protocol/auth/custody design and independent Council review",
    "Architect relay code ownership assignment",
    "owner interface/compatibility and separate exact code-path SOW coverage",
    "random-ref/redaction/no-leak and full25-guard implementation qualification",
    "N9 real client/server assertion-killed guards",
    "C2 product controls/public scrub and operator source integration",
    "actual dedicated account/isolation/Keychain/ACL/service binding before relay execution",
    "operator-approved private root/account/route/canary/session/window and later protection/restore scope"
  ],
  "validation": "JSON syntax and25 unique guard-id/owner-partition sanity only; no code, auth enrollment, server, grant migration, service-user action, relay scope or NAS operation executed."
}
```
