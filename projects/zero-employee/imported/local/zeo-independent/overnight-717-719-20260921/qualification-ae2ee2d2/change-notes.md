## Protected runtime work-ledger startup configuration

Exact source: ae2ee2d2640d86cfe9b561227a5d5fb68e8529c9; previous published checkpoint 871ce016d6d61662ce6c1afeb6e93ebe27832588.

Adds a private, exact-byte SHA-256-pinned closed JSON startup manifest for existing organization record checkouts. All mappings validate before installation; duplicate organization/repository mappings and overlapping roots refuse. The loader validates local Git origin/ref/directory without creating a checkout, ledger control state or actor grants. Run-only CLI flags refuse other daemon actions. The Git executable is pinned and checked before each command and tree stream. The socket integration fixture now exercises this loader rather than injecting a map.

New regression coverage includes valid read-only loading, manifest digest mismatch, public permissions, path alias, duplicate mappings, nested roots, wrong origin, wrong executable digest, second-entry failure without partial installation, unknown fields, and an executable changed after startup. The full gate also exercises actual managed-helper Unix-socket writes and offline clone reads.

Existing zeoci qualification and receipt-bound publication are explicitly delegated by the operator. No candidate host execution, native activation, live organization charter, controller/worker/owner changes, credential operations or act9 are included. These checks trust the runtime UID and platform libraries; they are not hostile same-UID containment or atomic kernel executable measurement.

Remaining scope includes audited read routing with service-frame-compatible pages, additional ledger kinds/verbs, mirrors, projections/distillation, native/live qualification and other #717/#719 acceptance criteria. Neither issue is complete.
