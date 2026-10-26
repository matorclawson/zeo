# NAS v3 conditions addendum and mutation manifest

sow: dt-media-vault-SOW-01

Proposed conditions addendum to Council item201 DESIGN ACCEPT WITH CONDITIONS.
Not implementation, code-scope, relay/deployment or live-session authority.
Raw JSON 24743 bytes, SHA256 76bce82a542096738c80326b770d27c9be7b2f89f92d120f85b0add4accaa12a.
Twenty-five named mutations are design plans only, zero executed; proposed test
paths require owner agreement and separate owning-repository SOW coverage.
Actual relay host/user and explicit metadata-risk decision remain OPEN.

```json
{
  "sow": "dt-media-vault-SOW-01",
  "status": "PROPOSED CONDITIONS ADDENDUM to accepted v3; no implementation, relay, code-scope or session authority",
  "basis": {
    "Council": "msg-zeocouncil-zc-nas-design-v3-disposition-20261026 item201 DESIGN ACCEPT WITH CONDITIONS",
    "accepted_v3_sha256": "1e1dceb5b5ed23b43765091a783e49b65377230c18fd3fea6e14aa991396181f",
    "unchanged": "V3 accepted design and byte-vector evidence retained; closed findings are not reopened."
  },
  "custody_and_enforcement_proposal": {
    "actual_binding_status": "UNCONFIRMED/HOLD: Architect selects Mac mini relay, while Council requires host/user not a shared-UID host. Current shared rodbot agent context is not a compliant relay identity. No actual isolated host/user binding or NAS principal is asserted.",
    "required_owner_decision": "Architect/Runtime/actual Mac custodian identify a concrete isolated host and dedicated relay OS user satisfying Council, or authorize a different isolated relay host boundary. Clarify whether dedicated isolated service user on current Mac mini suffices; do not silently interpret host-wide condition as satisfied.",
    "relay_to_nas_credential": {
      "custodian": "Actual Mac/NAS custodian, coordinated with Connect enrollment/custody owner; requester never receives credential.",
      "principal": "Dedicated metadata-read-only NAS account and dedicated unshared relay service OS user; role names are requirements, not claims that accounts exist.",
      "storage": "Dedicated service user Keychain item, app-scoped access; no password in mount configuration, argv, environment, source, logs or error text. No generic OS-mounted share. Confirm Keychain unlock/read path under approved service identity before code scope.",
      "scope": "NAS ACL limits selected approved root; deny writes/deletes/moves/renames and media-content reads to extent service permits. NAS ACL alone is not proof of metadata-only: relay code boundary must enforce."
    },
    "broker_relay_auth": {
      "proposal": "Mutual authenticated TLS between existing Connect Broker and only the closed relay operation, layered on separately approved route. Connect owns enrollment, certificate/key custody/trust and revocation; relay private key stays in dedicated relay identity custody.",
      "binding": "Both sides pin enrolled peer identity and validate current Connect connection revision plus owner-issued organization/principal/root/session/window/budget grant. Relay must not trust a caller-supplied revision string alone. Stale revision, peer, operation, root or grant refuses before NAS access.",
      "compatibility_hold": "Exact relay protocol/private context format, cert store/rotation and current-revision verification path require Connect agreement; no new Broker top-level envelope fields or currently admitted authentication service claimed."
    },
    "enforcement": {
      "relay": "Expose only closed metadata operation for admitted opaque resources; enforce physical root/ancestor containment, no symlink follow or cross-mount escape, canary, source/sibling checks and metadata-only file-info/list operations. Never provide generic SMB share, shell, path/URL operation or media open/read/download to Broker. Internal canary proof may read only the separately approved non-media canary, never media content or an arbitrary path; canary bytes are not emitted. Exact canary/account grant remains operator/custodian input.",
      "broker": "Enforce authenticated seat/selected connection revision/root/session/deadline/budgets before dispatch; validate closed response, byte/digest/invariants/ref redaction; never proxy arbitrary operation/body.",
      "consumer": "Validate digest/length/session-root echoes/parent ledger before private persistence. Treat labels/refs as metadata, never path authority.",
      "double_enforcement": "Relay physical restrictions cannot be delegated to Broker checks; Broker must also refuse media bytes/unknown fields. Actual owner interface must define cursor/reference ownership consistently with v3 immutable-position and volatile-state rules before code."
    },
    "host_user_receipt_needed": [
      "actual host id and dedicated isolated service OS user from Runtime/custodian",
      "independent absence of shared agent UID access to credential/service state",
      "NAS account read-only root grant via private owner record",
      "Connect peer enrollment/current-revision binding and revocation path",
      "owner-approved process/Keychain/service admission; no deployment yet"
    ]
  },
  "P2_B_mutation_manifest": {
    "provider_side_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
    "consumer_side_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED new exact test path, not issued coverage)",
    "coverage": "Two owning repositories require separate exact-path SOW coverage after P2-A and owner interface agreement. Paths are proposed design targets only; no code assignment claimed.",
    "execution_rule": "Each row becomes an individually named production guard mutation mapped to a real source location after owner interface agreement. Must fail its intended assertion in actual code path; crash/timeout/skip is not an assertion kill. Preserve positive controls, source restoration and full owning gate. No transport replacement doubles for N9; privacy/admission tests inspect actual persistence/log side effects.",
    "mutants": [
      {
        "id": "R01",
        "guard": "CSPRNG per-session refs",
        "production_mutation_to_map_after_owner_interface": "Replace16-byte CSPRNG refs with per-session counter or per-session fixed-seed generator.",
        "assertion_that_must_fail": "Same admitted object in two fresh sessions must have different refs; retry unchanged session must reuse same refs. Also assert real entropy primitive invoked to kill a process-global counter that alone passes inequality.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual Broker reference assignment through real selected loopback client/server; no entropy claim from inequality alone",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R02",
        "guard": "no ref in persistent receipt",
        "production_mutation_to_map_after_owner_interface": "Include entry_ref or parent_ref/map in persisted redaction.",
        "assertion_that_must_fail": "Actual persisted receipt contains neither known fixture refs nor reference maps, recursively, after success and refusal.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R03",
        "guard": "no ref in logs/errors",
        "production_mutation_to_map_after_owner_interface": "Add a known ref into success/error/log output.",
        "assertion_that_must_fail": "Actual captured logs/errors/diagnostic storage contain neither fixture refs nor private names across success/refusal/replay.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R04",
        "guard": "digest validation",
        "production_mutation_to_map_after_owner_interface": "Skip whole-page result_digest comparison.",
        "assertion_that_must_fail": "Tampered canonical body must fail before private persistence or accepted continuation.",
        "proposed_test_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual consumer path, not a copied validator",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R05",
        "guard": "length validation",
        "production_mutation_to_map_after_owner_interface": "Skip exact canonical bytecount comparison.",
        "assertion_that_must_fail": "Incorrect length receipt at exact and +1 boundaries must fail before private persistence.",
        "proposed_test_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual consumer path",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R06",
        "guard": "session echo",
        "production_mutation_to_map_after_owner_interface": "Omit expected session_ref equality.",
        "assertion_that_must_fail": "Well-formed valid-digest page from a different session must be refused.",
        "proposed_test_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R07",
        "guard": "root echo",
        "production_mutation_to_map_after_owner_interface": "Omit expected selected root_resource_id equality.",
        "assertion_that_must_fail": "Well-formed valid-digest page for another root must be refused.",
        "proposed_test_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R08",
        "guard": "parent ledger",
        "production_mutation_to_map_after_owner_interface": "Permit unknown/cross-session/late parent_ref.",
        "assertion_that_must_fail": "Root-depth rule and directory-before-child across pages must reject missing or wrong parent.",
        "proposed_test_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R09",
        "guard": "count equality",
        "production_mutation_to_map_after_owner_interface": "Skip count==len(entries).",
        "assertion_that_must_fail": "Nonmatching count fails at producer/consumer applicable boundary with no accepted page.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R10",
        "guard": "last_page/cursor equivalence",
        "production_mutation_to_map_after_owner_interface": "Skip terminal-flag/null-cursor equivalence.",
        "assertion_that_must_fail": "Both contradictory flag/cursor combinations fail, no committed page.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R11",
        "guard": "nonterminal progress",
        "production_mutation_to_map_after_owner_interface": "Permit count0 with nonnull continuation.",
        "assertion_that_must_fail": "Nonterminal empty page is refused, not a successful endless traversal.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R12",
        "guard": "effective budget",
        "production_mutation_to_map_after_owner_interface": "Ignore revision response_size_limit_bytes or one-entry minimum.",
        "assertion_that_must_fail": "If effective limit below131072, provider dispatch count stays0; exact result-byte limit succeeds, +1 refuses.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "pre-dispatch budget and producer result boundary, so downstream kernel size rejection cannot mask missing guard",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R13",
        "guard": "whole-sibling alias",
        "production_mutation_to_map_after_owner_interface": "Check aliases only in current page.",
        "assertion_that_must_fail": "Foo/foo separated by many sorted entries must cause directory refusal before any accepted page.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual relay closed response boundary; downstream consumer rejection alone is insufficient",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R14",
        "guard": "sibling cap",
        "production_mutation_to_map_after_owner_interface": "Remove10000 sibling ceiling.",
        "assertion_that_must_fail": "10001 small unique sibling labels produce fixed directory_sibling_limit_exceeded, not partial success;10000 within other budgets stays positive.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R15",
        "guard": "volatile-state cap",
        "production_mutation_to_map_after_owner_interface": "Remove16MiB session-state bound.",
        "assertion_that_must_fail": "State admission at limit+1 returns fixed session_state_limit_exceeded with unchanged presented cursor; isolate other limits so they do not mask the mutation.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R16",
        "guard": "cursor immutability",
        "production_mutation_to_map_after_owner_interface": "Consume or mutate presented position when observe returns.",
        "assertion_that_must_fail": "After separate kernel oversize and commit-failure cases, new authorized request with same cursor/unchanged view begins with same first entry/ref; original cursor immutable; same-key replay never rescans.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R17",
        "guard": "seat admission",
        "production_mutation_to_map_after_owner_interface": "Permit another authenticated seat with a valid session_ref.",
        "assertion_that_must_fail": "Wrong-seat request refuses before any provider read, even with valid resource/session/cursor.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R18",
        "guard": "canary",
        "production_mutation_to_map_after_owner_interface": "Skip canary mismatch/missing-proof refusal.",
        "assertion_that_must_fail": "Wrong/missing fixture canary results in zero directory-list calls, no page or continuation.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual selected protocol stack against local same-protocol server or actual relay on loopback",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R19",
        "guard": "symlink containment",
        "production_mutation_to_map_after_owner_interface": "Follow a symlink instead of refusing.",
        "assertion_that_must_fail": "Protocol-server fixture outside-root sentinel is never read; fixed refusal/no page or cursor.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "same real client/server boundary, no recording double",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R20",
        "guard": "mount boundary",
        "production_mutation_to_map_after_owner_interface": "Remove cross-mount/volume boundary check.",
        "assertion_that_must_fail": "Fixture foreign-volume sentinel is not read; fixed refusal/no page or cursor.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual selected stack/relay plus owner-admitted synthetic boundary fixture",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R21",
        "guard": "changed source",
        "production_mutation_to_map_after_owner_interface": "Omit source identity/version/vector stability check.",
        "assertion_that_must_fail": "Controlled local-server metadata change yields source_changed, no partial page or cursor mutation.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual selected protocol stack/local protocol server",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R22",
        "guard": "ancestor stability",
        "production_mutation_to_map_after_owner_interface": "Recheck child only, skipping one ancestor.",
        "assertion_that_must_fail": "Changed root/ancestor with unchanged child fails before next page.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual relay response; no downstream masking",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R23",
        "guard": "timestamp validation",
        "production_mutation_to_map_after_owner_interface": "Accept impossible date/non-UTC/leap second or out-of-range year.",
        "assertion_that_must_fail": "Invalid timestamps fail explicit parser; sub-microsecond source fractions truncate toward earlier representable instant without rounding.",
        "proposed_test_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R24",
        "guard": "safe integer domain",
        "production_mutation_to_map_after_owner_interface": "Permit size_bytes=2^53 or bool.",
        "assertion_that_must_fail": "Only integer0..2^53-1 accepted; overflow/bool refused.",
        "proposed_test_path": "ducktyper-ai/dt-media-vault:tests/test_nas_metadata_consumer.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual closed-operation pipeline",
        "status": "PLAN ONLY; not implemented/run"
      },
      {
        "id": "R25",
        "guard": "NFD unsupported",
        "production_mutation_to_map_after_owner_interface": "Normalize or silently pass an original NFD label.",
        "assertion_that_must_fail": "Unique NFD filename produces visible entry_encoding_unsupported without rename/omission/success.",
        "proposed_test_path": "rodriveracom/zeoconnect:tests/test_nas_metadata_relay_guards.py (PROPOSED new exact test path, not issued coverage)",
        "assertion_boundary": "actual relay result boundary so later consumer rejection does not mask missing provider guard",
        "status": "PLAN ONLY; not implemented/run"
      }
    ],
    "executed": 0
  },
  "metadata_length_oracle_decision": {
    "status": "OPEN, explicit Architect/operator acceptance required; not accepted by this seat.",
    "retained_fields": [
      "bytes",
      "count",
      "observed_at",
      "next_after"
    ],
    "exposure": "With one-entry pages, exact bytes reveal serialized-length information; count/time and live opaque cursor correlate observations. Receipt readers include tenant RLS members, DB operators/service role/backups and may retain this metadata indefinitely under current journal retention. Random references close the digest confirmation oracle but do not remove this metadata channel.",
    "recommendation": "Prefer owner-scoped persistent-metadata minimization/coarsening while keeping exact live validation. If owner compatibility requires exact persistent fields, Architect/operator must explicitly accept all four fields and their one-entry/retention/readership exposure before code scope.",
    "decision_owner": "Architect or operator; route through Architect. Any redaction/retention change belongs to Connect and needs separate covered design/code compatibility review, not requester edits."
  },
  "implementation_clarifications": {
    "session": "Whole listing must fit one60-minute absolute session (or lower operator bound). On expiry refuse/mark incomplete, never silently renew, carry old cursor into a new session or claim full coverage from a partial listing. New session starts a new admitted traversal with new random refs.",
    "ancestor_checks": "Before each page recheck every ancestor directory to selected root under v3 bounds; change in any identity/version/sibling fingerprint refuses source_changed. Best_effort still cannot prove an immutable snapshot.",
    "state_cap_refusal": "session_state_limit_exceeded is fixed INTERNAL draft reason for16MiB volatile-state cap, mapped via owner-approved FAILED_SAFE/PROVIDER_UNAVAILABLE public error; no new wire enum implied.",
    "mtime": "Convert valid provider UTC mtime to six fractional decimal digits by truncating sub-microsecond precision, never round into a later instant. Refuse UTC calendar years outside1..9999 or unparseable/out-of-range values; do not mask as null. Page timestamp remains explicitly parsed UTC RFC3339 profile.",
    "availability": "NFD names are unlistable in NFC-only profile, and a directory over10000 siblings causes visible refusal/incomplete traversal. Do not silently omit, normalize, rename or page around these limits. Operator must see that valid archives may therefore remain unlistable until a separately reviewed profile change.",
    "private_reason": "Propose custodian-only <relay-private-state>/diagnostics/<observation_ref>.json, directory0700/file0600 outside Git/NAS/backups; contains fixed internal reason/control id, no names, entry refs, cursor, credentials or raw provider text. Custodian uses observation_ref to correlate generic PROVIDER_UNAVAILABLE; retention at most24h or earlier session-policy end. Actual private root/access and any UI are owner decisions; no diagnostic file or UI created now."
  },
  "still_binding": [
    "P2-A concrete custody/host/user/enforcement acceptance before any relay or code scope",
    "Architect/operator explicit metadata length-oracle decision",
    "N9 actual real-transport guard qualification",
    "producer compatibility and random-ref/redaction/no-leak acceptance",
    "Connect owner interface/partition and exact per-repo SOW coverage",
    "C2 product controls/public-scrub and source PR operator integration",
    "private service/account/custody/session/window/canary inputs"
  ],
  "validation": "JSON syntax, unique mutation IDs and manifest coverage sanity only; no production guard, entropy, relay/auth/store, protocol/server, live NAS or mutation test executed.",
  "at": "2026-10-26T00:48:35Z"
}
```
