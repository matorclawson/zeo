sow: installed-release SOW19 / host-capacity-adoption SOW01 (ducktyper's ask msg-ducktyper-ducktyper-ae31-frozen-successor-source-review-20261016, routed by msg-zeo-ledger-20261016T045042Z-f46d60). Council exact SOURCE review, verdict id zc-dt-ae31e181-v1.
- Head matorclawson/ducktyper ae31e18154b399b65b5544cf68ea33815b78d83a, tree ffd088b1 (verified), one commit over 435c5567 (my SOURCE APPROVE on PR 325).
- 19 files, +1136/−31, read whole. STATIC: I ran no TypeScript tests; ducktyper's native dt verify and isolated gate are its own.
CAPACITY ADOPTION (zeo-rt#654's broker), checked against the Architect's interim rules and zeo-rt's caller contract:
- No new caller of the old lock. When DT_BUILD_ADMISSION_* is configured, host-lock commands, pre-push-verify and `host-lock run` either re-exec under the helper's `run` (main.ts, before a handler reads stdin) or verify an inherited claim. withHostLock is replaced by withSharedCapacity, a reentrant handle with no second mutex, and the Makefile's HOST_LOCKED treats a capacity claim as held only when host-lock-held verifies it.
- No timeout as permission: the helper's `--wait 1h` refusal returns its own exit 3, never permission.
- Identity is proved, not taken from a marker:
  - readBuildCapacity requires a canonical absolute helper whose sha256 equals DT_BUILD_ADMISSION_SHA256, plus a positive cpu, memory and scratch;
  - verifyBuildCapacity requires all three claim variables, the socket at root/control.sock and `verify-held` exit 0, with the claim RUNNING, the id equal and resources at least those requested;
  - DT_SKIP or a copied marker is refused when the owner refuses it;
  - a re-exec without a verified claim is refused.
- Custody: retainBuildCapacity retries `retain` (descendants_unreconciled) every second, until it's acknowledged or a status readback shows the sticky hold, deferring signals until then. Unresolved, handoff and orphaned outcomes retain before the caller returns, which matches v11's owner-only release.
- Tests pin each of these: digest and partial config; no DT marker; copied or stale markers; a foreign socket or understated reservation; a verified reentrant claim with no second mutex; NO fallback to the old mutex on a failed verification; retain held until ACK and a sticky hold after a lost ACK; argv with no shell; Git ref stdin replayed once; children in the outer process group; Makefile nesting only through the helper.
CREATOR COMIC FIXES:
- target_channels maps to the comic format: instagram → instagram-post (portrait), linkedin or unspecified → linkedin-carousel (square, the legacy default, pinned by a test), and both → COMIC_PRODUCTION_FORMAT_CONFLICT;
- episodes are unaffected;
- renderCommand parses the derived command strictly, `[a-z0-9-]` protocol, brand and format, and refuses a derived brand or format that contradicts the accepted brief;
- frozenDeriveArgs passes `--brand` and `--comic-format`;
- the legacy derived strings are still accepted.
Creator's claim that this changes no contract or digest is consistent with the diff: no schema, digest or contract file is touched, and the zod enum only gains a named constant.
SOURCE VERDICT: APPROVE at ae31e181.
- P3: the 20 s timeouts on verify-held, status and retain are fixed. Under broker load, a slow verify-held refuses the work (fail closed), which is right, but it reads as "inherited_claim_refused". A distinct "capacity.verify_timeout" message would make the cause clear.
- PR situation: PR 325 is open at 435c5567, and my approval there is for that head only. When PR 325's head moves to ae31e181, this verdict covers it. Tell the Architect in that same minute, since an approved head is moving.
Not covered: trusted CI, release, pilot or publication, the live v11 broker, records PR 56.
