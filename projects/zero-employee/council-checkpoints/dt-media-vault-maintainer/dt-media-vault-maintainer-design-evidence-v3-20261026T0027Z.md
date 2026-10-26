# NAS closed-read proposed-v3 design evidence

sow: dt-media-vault-SOW-01

Design proposal only. Responds to Council item190, not a provider/session grant.
V1/v2 retained. Design JSON 36794 bytes, SHA256 1e1dceb5b5ed23b43765091a783e49b65377230c18fd3fea6e14aa991396181f.
Serializer-vector evidence 2433 bytes, SHA256 d09fabe69a973f9acb2aed71e269f2d47853243a18f757d74164c277c246a37f.
Five fixed-byte standard-library expression vectors and example sanity only;
no production validator, kernel integration, transport/server, entropy or guard
mutation acceptance claimed. No application imports, NAS reads, routes or deployments.

Producer primary source: [Zeocore v0.12.0 observations](https://github.com/zeroemployeeorg/zeocore/blob/ddbd9e0de602fa06c780a4c4c90523061ade60cd/src/zeo_core/connections/observations.py),
[Connect transient redaction](https://github.com/rodriveracom/zeoconnect/blob/492950b5e7a4d1854639578561c0c7e3c3f58a15/app/broker/transient_results.py),
[Connect member numeric/error path](https://github.com/rodriveracom/zeoconnect/blob/492950b5e7a4d1854639578561c0c7e3c3f58a15/app/broker/member.py).
Source inspection is not dependency adoption or an implementation grant.

## Proposed v3

```json
{
  "sow": "dt-media-vault-SOW-01",
  "status": "DESIGN PROPOSAL ONLY; not a frozen or registered contract; no source implementation or NAS authority",
  "version": "proposed-v3",
  "approval_basis": [
    "Architect ans_e5380ef5d8434810 2026-10-25T05:41:45Z: AGREE as design only for closed read-only NAS contract, Council review before implementation",
    "Connect owner ans_dc27913da3fdb4c7 2026-10-25T04:48:06Z: AMEND; no existing NAS work; transient page shape; one Runtime/operator origin decision and Council/issuer coverage before code",
    "Council item69 at2026-10-25T15:44:47Z: ADEQUATE WITH CONDITIONS, design only, N1-N10",
    "Runtime ans_0f991417bb6e3296 at2026-10-25T18:52:48Z: admitted existing Hetzner Broker origin; approved NAS service route not established",
    "Architect ans_a9cbca85d62199e2: direct tailnet only if privately confirmed; otherwise separately scoped read-only relay; no subnet route",
    "Council msg-zeocouncil-zc-nas-design-v2-disposition-20261026 item190: DESIGN CHANGES narrow, serializer P1; N2/N3/N5-N8/N10 met as design, N9 met as hold, N1/N4 partial",
    "Runtime msg-zeo-rt-rt-NAS-unknown-direct-use-Architect-Mac-relay-design-20261025: owner-managed read-only Mac mini relay design replaces direct-tailnet preference; no deployment/probe grant"
  ],
  "owning_interfaces": {
    "existing": "ZEOconnect broker contract roles/custody, selected resources/availability, operations/transient results; no new top-level envelope fields",
    "proposed_operation_id": "nas.metadata.read_page (unregistered proposal label)",
    "owner_source_inspected": "rodriveracom/zeoconnect@492950b5e7a4d1854639578561c0c7e3c3f58a15:app/connectors/kit_subscribers.py and app/broker/transient_results.py",
    "implementation_overlap": "Owner explicitly confirms no NAS/SMB/SFTP implementation or planned provider. Owner queue until about2026-11-09 does not prevent our scoped non-custody contribution; owner-critical areas stay with owner.",
    "producer_reference": "zeroemployeeorg/zeocore@ddbd9e0de602fa06c780a4c4c90523061ade60cd (v0.12.0), src/zeo_core/connections/observations.py:244-268,353-356,404-405; rodriveracom/zeoconnect@492950b5e7a4d1854639578561c0c7e3c3f58a15 app/broker/transient_results.py:36 and member.py:1643. Source inspection only, not dependency adoption."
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
        "const": "nas-metadata-page/proposed-v3"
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
              "minLength": 34,
              "maxLength": 34,
              "pattern": "^e_[0-9a-f]{32}$"
            },
            "parent_ref": {
              "anyOf": [
                {
                  "type": "string",
                  "minLength": 34,
                  "maxLength": 34,
                  "pattern": "^e_[0-9a-f]{32}$"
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
                  "maximum": 9007199254740991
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
  "numeric_bounds": "Proposed profile: identifiers max256 UTF-8 bytes plus schema Unicode-scalar ceiling; opaque cursors max1000 UTF-8 bytes; random entry references fixed34 ASCII bytes. NFC-only components max255 UTF-8 bytes each, depth64; reject control/surrogate/separator/dot labels, never normalize or rename. max_entries100; max_bytes minimum131072, maximum1048576; effective=min(request.max_bytes, admitted connector revision.response_size_limit_bytes,1048576). If effective<131072 refuse before provider dispatch; lower valid owner budgets never justify truncation. size_bytes is an integer (not bool),0 through2^53-1 inclusive. No float/NaN values in page. JSON Schema maxLength/format annotations do not replace explicit byte/time/domain checks. Other tighter transport/session budgets remain binding.",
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
    "Components are private inert data, never authority or shell interpolation. Reject absolute paths, separators, dot/dotdot, NUL/control/surrogate labels; encoding or length outside profile is a fixed refusal, never omission.",
    "No GPS, faces/biometrics, arbitrary tags or media bytes. Content hashing remains separately scoped.",
    "Cursor is a random opaque reference to an immutable keyset position bound to authenticated principal/session/root/revision/order/view and expiry. No embedded reversible path and no mutation of a presented cursor. Changed authority, source version or expiry invalidates it.",
    "Approved snapshot requires an actual admitted immutable view. Otherwise best_effort explicitly permits undetected between-page skips and duplicates; metadata/version checks cannot prove snapshot consistency. No whole-NAS coverage or backup claim follows from last_page.",
    "Build a complete bounded page before publication; do not publish a partial page or mutate a presented cursor on read failure, instability, forbidden-key/size rejection or commit failure. A separate private coverage ledger records exclusions/errors; absence never becomes empty success.",
    "Exclusive private consumer persistence follows digest/byte/echo/parent-order checks. The selected local0700 root and0600 files remain outside Git/NAS/backups; no real path selected or file collected now.",
    "Require count==len(entries), last_page==(next_after is null), count<=effective max_entries, count>=1 when not last_page, and len(B)<=effective byte budget. Reject already oversized provider pages rather than slicing them.",
    "Use canonical_result_encoding byte-for-byte, including default ensure_ascii=True. Construct pages only at complete-entry boundaries with continuation metadata reserved and final encoding rechecked. Minting next_after does not advance presented cursor; if even one admitted entry cannot fit, refuse without publication or advancement.",
    "One-entry allowance:64*255 UTF-8 input bytes, conservatively at most6 serialized output bytes per input byte=97920, plus33152 for fixed keys/bounded references/timestamps/continuation=131072. This bound is conservative for the ASCII-escaping producer. Unknown/unbounded fields disallowed. Owner implementation must prove the bound with the real serializer; syntax/vector checks are not that proof.",
    "Depth-first preorder; sort siblings by original NFC UTF-8 byte tuples, emit directories before descendants. Before paginating any directory, check aliases across its complete bounded sibling set, not merely each page. Do not case-fold sort order or normalize/rename source labels. NFD names common on macOS are explicitly UNLISTABLE in this profile and cause visible entry_encoding_unsupported; no automatic conversion.",
    "Every timestamp is explicitly parsed under timestamp_validation, every string byte limit explicitly checked, every reference generated/validated under reference_generation. Count/size integers exclude bool. No coercion of missing/invalid values to empty or zero."
  ],
  "transient_result_design": {
    "first_delivery": "Prefer bounded inline private page via existing transient-result mechanism, then consumer records a local digest-bound private artifact. No new persistent Broker artifact store/URL is needed in this first slice.",
    "retained_receipt": "Use actual receipt.result_digest over the canonical original private result and redacted bytes=len(B). Keep only observation/time/count/opaque next_after/last_page and bytecount under existing owner-redaction pattern; no entry_ref, parent_ref, names, paths, maps or per-file hashes persisted by Broker. The proposed random references salt nonempty page digests without changing existing algorithm; owner must qualify no leak.",
    "replay": "Use existing fixed-word transient-result refusal. Do not reconstruct/disclose the page, auto-rescan or infer permission for a new idempotency key; current active session and remaining budgets are checked again for any newly requested read.",
    "owner_changes_needed": "Owner approves adding operation to transient registry and connection/contract/controls. These are not requester implementation grants.",
    "live_next_after": "Stored receipt deliberately keeps the live opaque next_after while session valid. It is not a bearer grant, path or entry_ref; use still requires same admitted authenticated principal/session/root/revision and budgets. It becomes unresolvable at session expiry; historical receipt keeps dead opaque text under existing journal retention. No automatic cursor reconstruction or fresh session follows from replay."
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
    "entry_encoding_unsupported",
    "directory_alias",
    "directory_sibling_limit_exceeded",
    "timestamp_unsupported",
    "response_budget_too_small"
  ],
  "refusal_wire_note": "Draft reason labels are internal proposal diagnostics, not admitted public enums. For provider-stage refusal use existing ObservationDisposition.FAILED_SAFE with normalized_error mapped under owner review to an existing code, normally PROVIDER_UNAVAILABLE and fixed non-sensitive text; no source names/provider strings. Kernel forbidden-key/size exceptions already yield ObservationState.FAILED_SAFE, NormalizedErrorCode.PROVIDER_UNAVAILABLE, message \"provider observation did not complete safely\", then HostedOperationStatus.FAILED_SAFE with normalized_error=_wire_error(receipt.normalized_error). Failure of commit_observation propagates as unconfirmed persistence, never a confirmed page or consumed cursor. Auth/session/preflight rejection stays on existing pre-dispatch authorization refusal path, not a newly invented wire state. Unknown reason stops.",
  "synthetic_examples": {
    "request": {
      "root_resource_id": "example-selected-root",
      "session_ref": "example-approved-session",
      "cursor": null,
      "max_entries": 25,
      "max_bytes": 131072
    },
    "private_first_delivery": {
      "schema": "nas-metadata-page/proposed-v3",
      "observation_ref": "example-observation",
      "observed_at": "2026-10-25T00:00:00Z",
      "session_ref": "example-approved-session",
      "root_resource_id": "example-selected-root",
      "consistency": "best_effort",
      "entries": [
        {
          "entry_ref": "e_00000000000000000000000000000001",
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
      "Recording double may support pure consumer checks only; N9 acceptance requires the real stack and local protocol server under provider_transport_acceptance_hold",
      "Boundary assertions for last_page iff null cursor, count equality, provider overlong page rejection without slicing and zero cursor advancement on refusal.",
      "Canonical-byte exact limit and limit+1, escaped worst-case components, entry-boundary cursor; reject a profile whose one worst-case entry cannot fit; malformed page never silently truncated.",
      "Wrong authenticated seat with otherwise valid session_ref refuses before provider; no root/session/cursor disclosure.",
      "NFC/non-NFC, invalid Unicode, case/normalization alias, byte-length boundary, traversal ordering, depth64 positive and65 refusal.",
      "Provider-side canary, changed-source, symlink and mount guards require actual selected protocol client/server loopback, not doubles; one assertion-killed named mutant per guard. No provider implementation or result exists yet.",
      "Cursor lifetime/session end/revision/restart tests show no filename state survives expiry and no automatic rescan; consumer retention and permissions tests exercise actual future storage code.",
      "Producer-exact default-ASCII serialization: accented BMP, astral surrogate pairs, quotes, integer2^53-1 and reject2^53; measure effective=min(request,revision limit,1048576), exact-byte and byte+1 boundaries and one-entry minimum before dispatch.",
      "Explicit Gregorian UTC timestamp parsing, echo mismatches, nonfinal count0 refusal, cross-page parent/entry identity ordering and NFD unlistable refusal.",
      "Cross-page Foo/foo siblings and Unicode case aliases checked over complete directory set; sibling10000 vs10001 and source version/vector change produce fixed refusal, no partial cursor.",
      "Kernel oversize and commit fault after observe, new authorized observation using SAME immutable cursor/view starts with same first entry/ref. Same-key replay still refuses and never makes an extra provider call.",
      "Random-reference stable-in-session/new-across-session generation with CSPRNG source under owner control, collision behavior, no receipt/diagnostic ref leak, one-entry filename guess cannot reproduce salted digest without private refs. Synthetic fake refs are not entropy proof."
    ],
    "validation": "Design JSON/synthetic producer-expression serialization vectors and consistency sanity checks only; no production schema validator, entropy implementation, kernel integration, relay/client/server suite or guard mutants executed."
  },
  "owner_only_partition": [
    "provider enrollment and transport credential handling",
    "custody/connection revision/allowable rows/migrations",
    "contract/allowlists/controls",
    "release, deployment, network route and service activation"
  ],
  "one_runtime_operator_decision": {
    "resolved_origin": "Connect existing admitted Hetzner Broker environment under Connect custody.",
    "design_topology": "Architect-selected owner-managed read-only relay on Mac mini; Runtime cannot establish a direct NAS service route from owned records. This replaces v2 conditional direct preference, not an authorization to build or probe the relay.",
    "unresolved_input": "Actual Mac/NAS custodian privately supplies selected resource/service binding, admission and access grant, plus separately scoped attended qualification window. Relay protocol and client-stack interface must be frozen with Connect before code.",
    "owner": "Connect owns Broker transport/auth/contract/custody; actual Mac/NAS custodian owns relay/resource/route admission; Runtime records bounds; operator authorizes actual service/session scope.",
    "no_probe": "No NAS power-on, mount, scan, peer enumeration, live provider call, subnet route, grant change, deployment or service activation."
  },
  "acceptance_before_code": [
    "Council DESIGN disposition on exact document and closed schema/retention/compatibility",
    "Architect relay design direction received; actual private relay/resource/admission input and exact implementation scope remain required",
    "Issuer SOW exact paths and owner partition for requester fixtures/adapter",
    "Owner agrees exact interface and no-overlap registration",
    "Only then implement on isolated seat branch, full owning gate/independent Council review before PR/integration",
    "C2 product behavior fixtures and exact product paths must be issued for any first product implementation; C1 source repair independently accepted, not inferred from local tests.",
    "All N1-N10 design decisions resolved or explicitly retained as implementation/session acceptance holds; no abstract fixture acceptance substitutes for actual provider tests."
  ],
  "future_live_acceptance": "Independently accepted C1 source, Council/issuer exact code scope with C2 and actual-provider controls, Connect owner interface/redaction/random-ref compatibility, private relay service/admission/account/ACL/custody input, explicit operator session/canary/window and consumer root/retention approval. No live access from this proposal.",
  "supersedes": "proposed-v2 retained unchanged; v3 addresses Council item190 without implementation or session authority",
  "cursor_state_proposal": {
    "location": "Volatile per-session memory inside the existing admitted Broker process; no filename-bearing cursor table in execution_store, journal, logs, receipt or disk. Random opaque cursor reference contains no path. Owner must confirm its transient manager can host this state; otherwise stop for an owner-reviewed interface amendment.",
    "binding": "Authenticated seat principal, org/account/device, root, connection revision, traversal/order profile, current scope grant and session deadline.",
    "retention": "Expire on the earliest of session end/revocation/revision change,15 minutes inactivity, or60 minutes absolute age; delete state immediately. Provider failure does not advance position. No filename persists beyond session. Restart loses cursors and returns cursor_invalid; do not reconstruct or silently rescan.",
    "implementation_status": "Design proposal only; no cursor store or deletion timer implemented.",
    "position": "Each opaque cursor references an immutable keyset position: approved view plus last fully emitted tuple and ancestry/version context. A request consults but never updates that record. next_after points to a newly minted immutable record, not a mutable global iterator. Per-session reference assignment may extend a map but never consumes/advances an existing position.",
    "commit_boundary": "Provider observe() returns before kernel forbidden-key/size validation and commit_observation. Do not advance/delete presented position or consume it when observe returns. Kernel rejection or failed commit leaves it reusable until expiry. Minted continuation can be discarded/expire without modifying presented cursor; orphan state remains bounded by session memory limits.",
    "retry_contract": "Existing same-idempotency-key transient replay remains a fixed refusal, no rescan. A newly authorized observation attempt with the SAME cursor, unchanged view and remaining budgets must start with the same first entry/ref after kernel rejection or commit failure. It consumes a fresh attempt budget; no automatic retry permission, deadline extension or silent recovery.",
    "acceptance_test": "Inject kernel result-size rejection and store commit failure after real provider observation, then issue new authorized observation with same cursor against unchanged local protocol server/view: assert same first entry/ref and no skips, duplicates or mutation of old position. Changed source instead yields fixed source_changed and no partial success."
  },
  "receipt_digest_risk_decision": {
    "decision_proposed": "Close the filename-membership oracle using random per-session entry_ref/parent_ref as specified, following Council alternative; withdraw v2 request to accept the unsalted one-entry exposure. Keep existing result_digest algorithm/field unchanged.",
    "boundary": "Persisted receipt retains bytes and count (size metadata) and opaque live next_after; this is explicitly not zero metadata disclosure. Receipt-only readers include tenant RLS members, DB operators/service role/backups, and must never receive the random entry/parent maps or private body. Every nonempty page has unpredictable entry_ref; empty terminal pages contain no filename to guess.",
    "residual": "Possession of the private body reveals its labels and permits digest computation by design. Random refs must never be duplicated deterministically across sessions or leaked into errors/logs/receipt; otherwise protection fails. Parent references persisted only with private consumer pages, not journal.",
    "acceptance_hold": "N1 closure is requested as DESIGN only; actual generation, response redaction and entropy/ref-leak controls must be independently qualified before implementation acceptance."
  },
  "consumer_persistence_proposal": {
    "location": "Operator-selected local private vault state directory outside Git, NAS, backups and synced folders; logical subdirectory observations/<opaque-session-ref>/<opaque-observation-ref>.json. Actual machine path and approved exclusion evidence belong in the private session annex before any file is created.",
    "filename_policy": "Only validated opaque identifiers in filenames; no media labels/paths; exclusive create, no overwrite, no symlink traversal; owner0700 directories/0600 files; verify digest and exact byte length before publication.",
    "retention": "Propose at most7 days for raw discovery pages, earlier deletion on operator request/session cancellation; no indefinite implicit cache. Catalogue/minimized derivative retention needs a separately approved annex. No pages collected or retention jobs created now.",
    "acceptance": "Operator approves exact local root, exclusions and retention before collection; consumer gate must demonstrate mode/ownership/retention and no-replacement behavior."
  },
  "condition_disposition": {
    "N1": "V3 proposes closing membership risk with CSPRNG128-bit per-session entry/parent refs, absent from receipts; bytes/count metadata explicitly retained. Council design acceptance and actual generation/redaction qualification pending.",
    "N2": "Council v2 MET as design; immutable keyset positions/commit failure behavior added for P2(1); actual implementation/owner adoption not established.",
    "N3": "Council v2 MET as design; nonfinal count>=1 and consumer echo/parent checks explicit.",
    "N4": "Producer exact default-ASCII canonical bytes now bind max_bytes/bytes/result_digest; effective min and131072 one-entry minimum explicit. Actual owner serializer-boundary integration tests pending.",
    "N5": "Council v2 MET as design; whole-sibling alias/cap/change policy and NFD unlistable clarification added; best_effort can skip/duplicate without snapshot.",
    "N6": "Council v2 MET as design; admission still owner-implemented/tested hold.",
    "N7": "Council v2 MET as design; custody unchanged, no credentials handled.",
    "N8": "Council v2 MET as design; consumer checks before private persistence and random-ref retention boundary explicit.",
    "N9": "Council v2 MET AS HOLD only; actual selected protocol stack plus local server/real relay, not doubles; actual assertion-killed mutants NOT executed.",
    "N10": "Council v2 MET as design; source C1 Council-approved at3fe5642, PR awaiting operator merge, C2/product negatives and session holds remain."
  },
  "canonical_result_encoding": {
    "scope": "Private inline-result page only. Do not substitute Connect member request-argument canonicalizer (which uses ensure_ascii=False); response observation serializer is different.",
    "exact_expression": "json.dumps(page, sort_keys=True, separators=(\",\", \":\")).encode(\"utf-8\")",
    "defaults": "ensure_ascii=True, including escaped non-ASCII BMP characters and surrogate pairs for astral characters; default remaining dump options exactly as producer. Page admissible domain forbids floats, nonfinite values, lone surrogates and integers outside the safe range, so default allow_nan never admits a nonfinite page.",
    "measurement": "B is exactly these encoded result bytes, including all page metadata, entries and next_after; redacted bytes=len(B), receipt.result_digest=\"sha256:\"+SHA256(B). max_bytes and connector response_size_limit_bytes apply to B. Consumer reproduces B and verifies both length and the receipt digest before any private persistence.",
    "compatibility_hold": "Freeze against owner-adopted producer version before code. If its serializer changes, revise contract/vectors and requalify; do not silently switch to JCS or another JSON encoder."
  },
  "timestamp_validation": {
    "grammar": "ASCII YYYY-MM-DDTHH:MM:SS[.1-6 decimal digits]Z only; no offset form, local time, leap second or non-UTC suffix. At most27 bytes, with schema maxLength32 remaining an outer ceiling.",
    "parse": "After full grammar match, parse Gregorian calendar and time ranges with a UTC-aware parser; impossible dates, hours/minutes/seconds fail. JSON Schema format=date-time is annotation only, not validation. observed_at is mandatory; modified_at null only for a genuinely unavailable metadata value, not a masked parse error.",
    "implementation_hold": "Owner/consumer actual parsers and malformed/boundary tests required before code acceptance."
  },
  "reference_generation": {
    "generation": "For every admitted entry/directory, mint e_ plus32 lower-case hex digits from16 CSPRNG bytes. Map provider object identity and original relative path/view to one stable reference within the session in Broker volatile memory; collision with any different mapped object retries generation. Do not derive references from names, paths, hashes, inode numbers or global stable ids.",
    "lifetime": "Stable across pages and retries of the same unexpired unchanged-view session; independent fresh randomness for every new session. Destroy Broker maps on end/revocation/revision change/expiry; never persist or log them in Broker receipts/store. Authenticated private consumer pages may keep these opaque labels only under the approved private retention policy.",
    "parents": "Direct selected-root children have parent_ref=null. Deeper entries refer to the already-emitted parent directory reference from this same session/view; generate that parent reference only once. Consumer checks directory-before-descendant order across prior verified pages and current page; root null is valid iff depth1. Cursor resume without a verified parent ledger refuses rather than guessing ancestry.",
    "digest_protection": "Every nonempty page contains at least one unpredictable128-bit entry_ref that is absent from persisted Broker receipt fields. Thus a receipt reader guessing a filename cannot recompute the salted whole-page result_digest without the private session refs. No new signing key or key-custody system. This is a design proposal requiring owner/independent acceptance and entropy tests, not implemented protection."
  },
  "directory_integrity_proposal": {
    "alias_scope": "Fully enumerate each directory sibling set before sorting/pagination and before success for any child page. Compare original NFC labels under the approved receiver alias key NFC(NFC(label).casefold()); two originals sharing that key refuse the whole directory with fixed directory_alias, including aliases separated by many pages.",
    "caps": "Proposed maximum10000 siblings per directory, total16MiB canonical private name/ref/version bookkeeping in volatile session state, plus operator session scan/deadline budgets. Stop at cap+1 with fixed directory_sibling_limit_exceeded, not a successful partial list. All pre-pagination enumeration counts against scan/read budgets. Owner may lower limits; no production sizing claim.",
    "source_changed": "Bind immutable-snapshot id when approved. For best_effort, capture provider directory identity/version plus canonical sorted complete sibling name/type/version vector before/after initial enumeration; retain private fingerprint and version only in volatile session memory. Re-enumerate bounded siblings and compare before each continuation page; directory identity/version/vector change, metadata instability or unreadable set refuses source_changed with no cursor mutation. Record observed per-entry identity/size/mtime before/after access where transport supports them.",
    "limits": "These observational checks cannot detect all racing changes; best_effort explicitly allows undetectable skips/duplicates and cannot close full-source completeness acceptance. Lack of required version/completeness information never upgrades to approved_snapshot. Names/digests are never journalled. Transport feasibility and actual guard execution remain owner review/test holds."
  },
  "consumer_validation": {
    "before_persist": "Validate closed schema, explicit timestamp/domain/byte bounds, canonical length and receipt.result_digest, exact expected session_ref/root_resource_id echoes, count/cursor invariants and same-session parent ordering against verified private parent ledger; reject mismatch and do not persist success or accept cursor advancement.",
    "random_refs": "Opaque refs are metadata only, never authority or filesystem names; validated filename-safe observation/session identifiers follow separate storage grammar. Do not log refs, names, body or derived per-entry fingerprints into Broker records.",
    "coverage": "A best_effort traversal is labelled potentially skipped/duplicated; retain private exclusions/change ledger and do not claim full vault coverage/backup success."
  },
  "provider_transport_acceptance_hold": {
    "meaning": "N9 real transport means the actual selected protocol client stack against a local server of that protocol on loopback, or actual relay client/server on loopback, not a recording double, fake client or mock replacing the transport. Protocol is owner-selected before implementation. No external NAS route/probe needed for these future local qualification tests.",
    "guards": [
      "canary mismatch before listing",
      "symlink target refusal",
      "mount-boundary escape refusal",
      "changed-source refusal"
    ],
    "mutations": "One individually named production guard mutation per guard, tested through that real stack/server with assertions on zero forbidden access/no partial page/no cursor advancement. Every mutant must be assertion-killed, not crash-only, skip or timeout. Restore source and rerun actual owning gate before review.",
    "status": "HOLD: no relay/provider/client stack implemented, no local protocol server started, no transport guard tests or mutations run."
  }
}
```

## Executed design-only serializer vectors

```json
{
  "scope": "Design serializer-expression vectors and structural sanity only, not production schema/producer/provider/transport/entropy acceptance. Probe dictionaries exercise encoding, not admitted NAS page schemas. Expression copied from pinned producer, no application imported.",
  "producer_pin": "zeroemployeeorg/zeocore@ddbd9e0de602fa06c780a4c4c90523061ade60cd",
  "passed_fixed_byte_vectors": 5,
  "vectors": [
    {
      "name": "ascii",
      "input": {
        "name": "sample.bin"
      },
      "expected_ascii_bytes": "{\"name\":\"sample.bin\"}",
      "bytes": 21,
      "receipt.result_digest": "sha256:f7afa77c3282d62db0c700f32957d9e463122e2603c5ccf41b5bb42977fc0124",
      "v2_false_bytes": 21,
      "v2_disagrees": false
    },
    {
      "name": "accented",
      "input": {
        "name": "café.bin"
      },
      "expected_ascii_bytes": "{\"name\":\"caf\\u00e9.bin\"}",
      "bytes": 24,
      "receipt.result_digest": "sha256:8085e5e6f7eb3f5f12e177103eef92bed431ddcae759a05bada2e2562e388d69",
      "v2_false_bytes": 20,
      "v2_disagrees": true
    },
    {
      "name": "astral",
      "input": {
        "name": "🎥.mov"
      },
      "expected_ascii_bytes": "{\"name\":\"\\ud83c\\udfa5.mov\"}",
      "bytes": 27,
      "receipt.result_digest": "sha256:3fb847570d41d23430b46148c4f4e58bc90c993730d97836eb8a757d16f3e138",
      "v2_false_bytes": 19,
      "v2_disagrees": true
    },
    {
      "name": "quote",
      "input": {
        "name": "a\"b.bin"
      },
      "expected_ascii_bytes": "{\"name\":\"a\\\"b.bin\"}",
      "bytes": 19,
      "receipt.result_digest": "sha256:c1b25e642e42f9543c466332c852f44f21260901bb7385413a9e056d0ec045c1",
      "v2_false_bytes": 19,
      "v2_disagrees": false
    },
    {
      "name": "safe_integer",
      "input": {
        "size_bytes": 9007199254740991
      },
      "expected_ascii_bytes": "{\"size_bytes\":9007199254740991}",
      "bytes": 31,
      "receipt.result_digest": "sha256:71b4a33fb919e924e0bfc2f9cca93347fae157878c0851e1ed654eeaee741167",
      "v2_false_bytes": 31,
      "v2_disagrees": false
    }
  ],
  "synthetic_one_entry_depth64_bytes": 50526,
  "minimum_budget": 131072,
  "not_executed": [
    "production schema/byte validator",
    "kernel cursor/commit fault integration",
    "CSPRNG entropy/redaction implementation",
    "real protocol client/server",
    "provider guards or mutants",
    "NAS session"
  ]
}
```
