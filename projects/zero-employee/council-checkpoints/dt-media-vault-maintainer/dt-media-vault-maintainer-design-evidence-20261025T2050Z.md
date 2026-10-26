# NAS closed-read proposed-v2 design evidence

sow: dt-media-vault-SOW-01

Design only, not an issued implementation contract or live-session grant.
Archival copy of private nas-read-contract-design-v2.json, 24368 bytes,
SHA256 db311e35df5c713f50257f4025ce98b51d2ff2b1641660d2d873b8fd41cfaf16.
Council review request msg-dt-media-vault-maintainer-vault-nas-design-v2-20261025.
JSON syntax and example sanity checks only. No production/provider tests executed.
V1 remains retained. Digest risk, interface acceptance, code coverage, actual-provider
controls and session permissions remain explicit holds.

Publication is BLOCKED: earlier fork push failed EXIT128 with exact
`fatal: transport 'https' not allowed`; current GIT_ALLOW_PROTOCOL is file.
No alternate transport, publication tool, host or actor is authorized as a bypass.
Operator crash-recovery order requires committing all own work; this archival
commit preserves the design while supported publication resolution is pending.

```json
{
  "sow": "dt-media-vault-SOW-01",
  "status": "DESIGN PROPOSAL ONLY; not a frozen or registered contract; no source implementation or NAS authority",
  "version": "proposed-v2",
  "approval_basis": [
    "Architect ans_e5380ef5d8434810 2026-10-25T05:41:45Z: AGREE as design only for closed read-only NAS contract, Council review before implementation",
    "Connect owner ans_dc27913da3fdb4c7 2026-10-25T04:48:06Z: AMEND; no existing NAS work; transient page shape; one Runtime/operator origin decision and Council/issuer coverage before code",
    "Council item69 at2026-10-25T15:44:47Z: ADEQUATE WITH CONDITIONS, design only, N1-N10",
    "Runtime ans_0f991417bb6e3296 at2026-10-25T18:52:48Z: admitted existing Hetzner Broker origin; approved NAS service route not established",
    "Architect ans_a9cbca85d62199e2: direct tailnet only if privately confirmed; otherwise separately scoped read-only relay; no subnet route"
  ],
  "owning_interfaces": {
    "existing": "ZEOconnect broker contract roles/custody, selected resources/availability, operations/transient results; no new top-level envelope fields",
    "proposed_operation_id": "nas.metadata.read_page (unregistered proposal label)",
    "owner_source_inspected": "rodriveracom/zeoconnect@492950b5e7a4d1854639578561c0c7e3c3f58a15:app/connectors/kit_subscribers.py and app/broker/transient_results.py",
    "implementation_overlap": "Owner explicitly confirms no NAS/SMB/SFTP implementation or planned provider. Owner queue until about2026-11-09 does not prevent our scoped non-custody contribution; owner-critical areas stay with owner."
  },
  "request_schema_proposal": {
    "type": "object",
    "additionalProperties": false,
    "required": [
      "root_resource_id",
      "session_ref",
      "cursor",
      "max_entries",
      "max_bytes"
    ],
    "properties": {
      "root_resource_id": {
        "type": "string",
        "minLength": 1,
        "maxLength": 256
      },
      "session_ref": {
        "type": "string",
        "minLength": 1,
        "maxLength": 256
      },
      "cursor": {
        "anyOf": [
          {
            "type": "string",
            "minLength": 1,
            "maxLength": 1000
          },
          {
            "type": "null"
          }
        ]
      },
      "max_entries": {
        "type": "integer",
        "minimum": 1,
        "maximum": 100
      },
      "max_bytes": {
        "type": "integer",
        "minimum": 131072,
        "maximum": 1048576
      }
    }
  },
  "private_page_schema_proposal": {
    "type": "object",
    "additionalProperties": false,
    "required": [
      "schema",
      "observation_ref",
      "observed_at",
      "session_ref",
      "root_resource_id",
      "consistency",
      "entries",
      "count",
      "next_after",
      "last_page",
      "retention"
    ],
    "properties": {
      "schema": {
        "const": "nas-metadata-page/proposed-v2"
      },
      "observation_ref": {
        "type": "string",
        "minLength": 1,
        "maxLength": 256
      },
      "observed_at": {
        "type": "string",
        "format": "date-time",
        "maxLength": 32
      },
      "session_ref": {
        "type": "string",
        "minLength": 1,
        "maxLength": 256
      },
      "root_resource_id": {
        "type": "string",
        "minLength": 1,
        "maxLength": 256
      },
      "consistency": {
        "enum": [
          "approved_snapshot",
          "best_effort"
        ]
      },
      "entries": {
        "type": "array",
        "maxItems": 100,
        "items": {
          "type": "object",
          "additionalProperties": false,
          "required": [
            "entry_ref",
            "parent_ref",
            "relative_components",
            "kind",
            "size_bytes",
            "modified_at"
          ],
          "properties": {
            "entry_ref": {
              "type": "string",
              "minLength": 1,
              "maxLength": 256
            },
            "parent_ref": {
              "anyOf": [
                {
                  "type": "string",
                  "minLength": 1,
                  "maxLength": 256
                },
                {
                  "type": "null"
                }
              ]
            },
            "relative_components": {
              "type": "array",
              "minItems": 1,
              "maxItems": 64,
              "items": {
                "type": "string",
                "minLength": 1,
                "maxLength": 255
              }
            },
            "kind": {
              "enum": [
                "regular",
                "directory",
                "symlink",
                "other"
              ]
            },
            "size_bytes": {
              "anyOf": [
                {
                  "type": "integer",
                  "minimum": 0,
                  "maximum": 9223372036854775807
                },
                {
                  "type": "null"
                }
              ]
            },
            "modified_at": {
              "anyOf": [
                {
                  "type": "string",
                  "format": "date-time",
                  "maxLength": 32
                },
                {
                  "type": "null"
                }
              ]
            }
          }
        }
      },
      "count": {
        "type": "integer",
        "minimum": 0,
        "maximum": 100
      },
      "next_after": {
        "anyOf": [
          {
            "type": "string",
            "minLength": 1,
            "maxLength": 1000
          },
          {
            "type": "null"
          }
        ]
      },
      "last_page": {
        "type": "boolean"
      },
      "retention": {
        "const": "transient"
      }
    }
  },
  "numeric_bounds": "Proposal for owner/Council freeze: request string JSON maxLength remains a Unicode-scalar ceiling, with a separate UTF-8 byte ceiling256 for root/session identifiers and1000 for opaque cursors. Relative components must already be NFC, max255 UTF-8 bytes each, depth at most64, rejecting surrogate/control characters, separators and dot components. 100 entries, page max1048576 canonical UTF-8 bytes, request max_bytes minimum131072. These are protocol limits, not assertions about NAS support. Existing tighter Broker limits win; if transport cannot fit one worst-case admitted entry, this operation is refused, never silently truncated.",
  "session_authority": {
    "issuer": "Owner-approved Broker/Runtime path; no session token created by requester",
    "binding": "Authenticated organization/account/device + active connection revision + selected root + approved time window and remaining budgets; session_ref is an opaque server record reference, not a bearer credential",
    "canary": "Owner-controlled canary hash successful exit and exact independently supplied digest, unchanged approved source/read-only ACL and active window must precede every listing; absence/mismatch stops before discovery",
    "read_scope": "Read/list only; no shell command, arbitrary host/path/URL, writes, delete, move, rename, chmod, mount creation or cross-mount/symlink traversal capability. Symlink target text is not collected.",
    "scope_change": "Recheck revision/grant/control immediately before every physical read. Offline/unreachable is a fixed stop, not proof of power state and not a retry grant.",
    "caller_admission": "Only authenticated Broker principal for seat dt-media-vault-maintainer, admitted organization/account/device binding and this operation are proposed. Broker admission resolves authoritative principal from authentication, not request data. Before provider access, session owner principal must equal that authenticated principal and match the selected resource/connection revision. A valid session_ref presented by another seat is refused. No generic shared-seat grant is inferred; owner must confirm admission compatibility before code.",
    "custody": "Connect retains credential custody. No secret in environment, argv, mount configuration, logs or errors; requester receives only opaque owner-issued references. Transport/auth enrollment, connection revision, contracts/controls, release and deployment remain owner-only."
  },
  "page_semantics": [
    "Relative components are inert private metadata, never authority for a later call or shell interpolation. Reject absolute, dot/dotdot, NUL/separator components; encoding/length outside the agreed profile fails visibly instead of silently omitting an entry.",
    "No GPS/location, faces/biometrics, arbitrary ffprobe tags or media bytes. Exact content hashing is a later separately covered operation.",
    "Cursor is an unforgeable opaque server reference bound to session/root/revision/order and expiry; no reversible embedded personal path. Changed scope or expiry invalidates it.",
    "Approved snapshot only when an actual operator-selected immutable view exists; otherwise best_effort. Page completion is only completion of this scoped bounded listing, never whole-NAS coverage or backup verification.",
    "Build a complete bounded page before publication. Read failure/source instability/budget breach produces a fixed refusal and no partial page or cursor advancement. Directory/source completeness needs a separate private coverage ledger; omission never yields empty success.",
    "No-overwrite rule covers any local private result storage too: client validates digest/length before recording a new observation in its own0700/0600 root outside Git/NAS/backups. No actual private path is chosen by this document.",
    "Normative response invariants: count == len(entries); last_page == (next_after is null); count <= requested/effective max_entries; actual canonical page bytes <= requested/effective max_bytes. Reject a provider page already exceeding either bound; never slice a returned provider page.",
    "Provider constructs pages incrementally at complete-entry boundaries under one frozen canonical serializer: UTF-8 JSON with sorted keys, compact comma/colon separators, ensure_ascii=false, finite integers and no floats, NFC input only. The bytes receipt value measures exactly those serialized private-page bytes. Cursor capacity is reserved before adding an entry. If a next entry would exceed the bound, return the completed prefix with an opaque next cursor; unsupported single entry or inability to represent continuation refuses the page with no publication or advancement. A final-page encoding is budget-checked again.",
    "Worst-entry bound:64 components times255 UTF-8 bytes, escaped pessimistically at6 output bytes per input byte, gives97920 component bytes; reserve33152 for fixed keys, bounded references, timestamps, array punctuation and continuation. Schema admits no unbounded extra fields. Before implementation owner must verify a serializer-derived bound <=131072; if it fails revise the profile before code acceptance. This is a proposed mathematical allowance, not an executed validator test.",
    "Traversal order: depth-first preorder, siblings sorted by tuples of original NFC UTF-8 component bytes, directories emitted before their descendants, no case folding. Do not normalize or rename source labels. Non-NFC names, normalization/case aliases under the receiving filesystem profile, invalid encoding and depth beyond64 cause a fixed visible refusal and no successful coverage claim. Ordering/identity compatibility must be owner-reviewed against actual transport capabilities.",
    "For the serialized bound, size_bytes is at most signed64 maximum; timestamps are at most32 ASCII bytes; all entry/parent/observation/root/session references are at most256 UTF-8 bytes under explicit additional validation. Opaque artifact/session identifiers used in local filenames must match the owner-approved bounded ASCII identifier grammar, with dot/dotdot/separators rejected. These bounds must be enforced before serialization, not assumed from JSON Schema maxLength alone."
  ],
  "transient_result_design": {
    "first_delivery": "Prefer bounded inline private page via existing transient-result mechanism, then consumer records a local digest-bound private artifact. No new persistent Broker artifact store/URL is needed in this first slice.",
    "retained_receipt": "Use actual Broker receipt.result_digest for the first-delivery result; no invented whole_page_digest field. Whitelist only observation/time/count/opaque cursor/last_page/bytes and this page-level digest following existing transient redaction. No entry names, paths, media bytes or per-file hashes in the persistent journal. Unsalted one-entry membership risk remains an explicit decision below.",
    "replay": "Use existing fixed-word transient-result refusal. Do not reconstruct/disclose the page, auto-rescan or infer permission for a new idempotency key; current active session and remaining budgets are checked again for any newly requested read.",
    "owner_changes_needed": "Owner approves adding operation to transient registry and connection/contract/controls. These are not requester implementation grants."
  },
  "refusal_registry_to_freeze": [
    "unknown_or_unselected_root",
    "connection_or_session_refused",
    "window_expired",
    "source_unreachable",
    "read_failed",
    "source_changed",
    "canary_mismatch",
    "cursor_invalid",
    "page_budget_exceeded",
    "entry_encoding_unsupported"
  ],
  "refusal_wire_note": "Internal draft reasons must map to existing normalized error/status shapes under owner/council compatibility review. No new wire enum/message registry is assumed admitted. Unknown refusal always stops; provider text/credentials/paths never become error prose.",
  "synthetic_examples": {
    "request": {
      "root_resource_id": "example-selected-root",
      "session_ref": "example-approved-session",
      "cursor": null,
      "max_entries": 25,
      "max_bytes": 131072
    },
    "private_first_delivery": {
      "schema": "nas-metadata-page/proposed-v2",
      "observation_ref": "example-observation",
      "observed_at": "2026-10-25T00:00:00Z",
      "session_ref": "example-approved-session",
      "root_resource_id": "example-selected-root",
      "consistency": "best_effort",
      "entries": [
        {
          "entry_ref": "example-entry",
          "parent_ref": null,
          "relative_components": [
            "sample.bin"
          ],
          "kind": "regular",
          "size_bytes": 4,
          "modified_at": null
        }
      ],
      "count": 1,
      "next_after": null,
      "last_page": true,
      "retention": "transient"
    },
    "stored_receipt_fields_only": [
      "observation_ref",
      "observed_at",
      "count",
      "next_after",
      "last_page",
      "bytes",
      "receipt.result_digest",
      "retention",
      "redacted"
    ]
  },
  "requester_contribution_after_agreement": {
    "proposed_paths": [
      "tests/fixtures/nas-metadata-read-v1/ synthetic request/page/refusal data (exact files to be named by issuer)",
      "tests/test_nas_metadata_consumer.py (new, exact path proposal only)",
      "non-custody consumer adapter path selected by receiving owner; not guessed now"
    ],
    "test_plan": [
      "selected root/account/revision positive and wrong binding negative",
      "unknown fields/arbitrary host/path/URL/command rejected before provider",
      "expired/revoked/session budgets stop before read",
      "canary mismatch/missing proof yields zero directory-list calls",
      "offline never retries silently or produces empty success",
      "symlink/mount escape rejected without following or retaining target",
      "encoding and changed-source failures yield no page or cursor advance",
      "entry/byte/deadline caps enforced incl malformed oversized pages",
      "no GPS/biometric/arbitrary tags/media bytes accepted",
      "snapshot claim requires authoritative view; scoped last_page not whole-vault coverage",
      "transient first delivery accepted with exact length/digest; tampering rejected",
      "stored receipt has no labels/paths/per-entry fingerprints",
      "same-key replay fixed refusal and no second provider call",
      "consumer private artifact0700/0600 outside Git/NAS/backups",
      "network blocked recording double; privacy mutation checks kill missing guards",
      "Boundary assertions for last_page iff null cursor, count equality, provider overlong page rejection without slicing and zero cursor advancement on refusal.",
      "Canonical-byte exact limit and limit+1, escaped worst-case components, entry-boundary cursor; reject a profile whose one worst-case entry cannot fit; malformed page never silently truncated.",
      "Wrong authenticated seat with otherwise valid session_ref refuses before provider; no root/session/cursor disclosure.",
      "NFC/non-NFC, invalid Unicode, case/normalization alias, byte-length boundary, traversal ordering, depth64 positive and65 refusal.",
      "Provider-side canary, changed-source, symlink and mount guards must run through the actual selected transport implementation with deterministic local transport fixtures. One separately named mutation per guard must fail the intended assertion, not crash or skip. No provider implementation or test result exists yet.",
      "Cursor lifetime/session end/revision/restart tests show no filename state survives expiry and no automatic rescan; consumer retention and permissions tests exercise actual future storage code."
    ],
    "validation": "JSON syntax, structural field consistency and synthetic example count/cursor sanity checks only. Not production schema validation, not an executed provider suite, not acceptance."
  },
  "owner_only_partition": [
    "provider enrollment and transport credential handling",
    "custody/connection revision/allowable rows/migrations",
    "contract/allowlists/controls",
    "release, deployment, network route and service activation"
  ],
  "one_runtime_operator_decision": {
    "resolved_origin": "Runtime confirms Connect existing admitted Hetzner Broker environment under Connect custody.",
    "unresolved_input": "NAS custodian privately confirms an already-approved exact service binding and access grant reachable from that origin. Tailnet membership is insufficient. Runtime currently has no approved NAS service route in its records.",
    "allowed_design_alternative": "If no approved direct tailnet service exists, propose owner-managed read-only local relay under separate operator/network deployment scope. Architect specifically excludes a home-LAN subnet route; broader Runtime alternatives are not an authorization and do not override this restriction.",
    "owner": "Operator/NAS network custodian supplies private route/service grant and later attended window; Connect owns transport/auth contracts; Runtime records origin/binding/bounds.",
    "no_probe": "No power-on, mount, scan, peer enumeration, provider call, subnet route, grant change, deployment or service activation."
  },
  "acceptance_before_code": [
    "Council DESIGN disposition on exact document and closed schema/retention/compatibility",
    "Runtime/operator origin feasibility decision through Architect",
    "Issuer SOW exact paths and owner partition for requester fixtures/adapter",
    "Owner agrees exact interface and no-overlap registration",
    "Only then implement on isolated seat branch, full owning gate/independent Council review before PR/integration",
    "C2 product behavior fixtures and exact product paths must be issued for any first product implementation; C1 source repair independently accepted, not inferred from local tests.",
    "All N1-N10 design decisions resolved or explicitly retained as implementation/session acceptance holds; no abstract fixture acceptance substitutes for actual provider tests."
  ],
  "future_live_acceptance": "C1 independently met; explicit NAS session approval and exact private service route/account/grant/custody/window/canary; N1 risk decision, owner interface and covered code with C2/real-provider guards; consumer root/retention approved. No access follows from this proposal.",
  "supersedes": "proposed-v1, retained unchanged; Council item69 N1-N10 disposition still required",
  "cursor_state_proposal": {
    "location": "Volatile per-session memory inside the existing admitted Broker process; no filename-bearing cursor table in execution_store, journal, logs, receipt or disk. Random opaque cursor reference contains no path. Owner must confirm its transient manager can host this state; otherwise stop for an owner-reviewed interface amendment.",
    "binding": "Authenticated seat principal, org/account/device, root, connection revision, traversal/order profile, current scope grant and session deadline.",
    "retention": "Expire on the earliest of session end/revocation/revision change,15 minutes inactivity, or60 minutes absolute age; delete state immediately. Provider failure does not advance position. No filename persists beyond session. Restart loses cursors and returns cursor_invalid; do not reconstruct or silently rescan.",
    "implementation_status": "Design proposal only; no cursor store or deletion timer implemented."
  },
  "receipt_digest_risk_decision": {
    "risk": "Existing unsalted receipt.result_digest permits offline membership confirmation when a receipt holder can guess all fields of a one-entry page, even when names are redacted.",
    "proposal": "Prefer compatibility with the existing result_digest field and explicitly seek Council/operator acceptance of this limited digest membership exposure within the admitted receipt readership. This seat records the risk but does not claim risk acceptance on their behalf.",
    "alternative": "Owner-designed keyed digest with key custody, algorithm/version and verification contract reviewed before adoption; requester must not silently change the existing digest algorithm or provision a key.",
    "hold": "N1 stays open pending explicit acceptance or approved keyed design; no claim that v2 closes N1."
  },
  "consumer_persistence_proposal": {
    "location": "Operator-selected local private vault state directory outside Git, NAS, backups and synced folders; logical subdirectory observations/<opaque-session-ref>/<opaque-observation-ref>.json. Actual machine path and approved exclusion evidence belong in the private session annex before any file is created.",
    "filename_policy": "Only validated opaque identifiers in filenames; no media labels/paths; exclusive create, no overwrite, no symlink traversal; owner0700 directories/0600 files; verify digest and exact byte length before publication.",
    "retention": "Propose at most7 days for raw discovery pages, earlier deletion on operator request/session cancellation; no indefinite implicit cache. Catalogue/minimized derivative retention needs a separately approved annex. No pages collected or retention jobs created now.",
    "acceptance": "Operator approves exact local root, exclusions and retention before collection; consumer gate must demonstrate mode/ownership/retention and no-replacement behavior."
  },
  "condition_disposition": {
    "N1": "Actual result_digest name corrected; risk decision explicitly OPEN.",
    "N2": "Volatile location and bounded lifetime specified, owner acceptance and implementation unproven.",
    "N3": "Page invariants and reject-not-slice semantics specified; future tests not executed.",
    "N4": "Canonical bytes, entry boundary and minimum budget specified; serializer bound proof pending owner implementation.",
    "N5": "Byte units, NFC rejection policy, traversal order and depth refusal specified for review.",
    "N6": "Allowed authenticated seat and pre-provider admission equality specified; owner compatibility/test pending.",
    "N7": "Credential custody sentence included verbatim in substance, no secret channels permitted.",
    "N8": "Logical filenames, local-root selection, modes and bounded retention specified; actual path/session approval pending.",
    "N9": "Real transport guard tests and assertion-killed mutants required, NOT implemented or executed.",
    "N10": "C1 independent acceptance and C2 first implementation/session holds explicit."
  }
}
```
