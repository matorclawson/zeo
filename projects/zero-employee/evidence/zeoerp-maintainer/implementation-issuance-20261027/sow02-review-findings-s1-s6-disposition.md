# SOW02 Council S1–S6 dispositions and rev2 first-code pins

sow: zeoerp-SOW-02 rev1 receiving; requested coalescence in SAME02rev2

Actual Council `ans_67019ac6ea081ba9` read issued7359B/30abb170, allocation8a1173b2, body13a4ab98 and riderb2ddda83: READ COMPLETE/coverage adequate, first code conditional on C1. Its candidate pre-read `ans_0cf38402b06216bb` supplied S1–S6. These are concrete owner dispositions to put in rev2; no first code or gate is claimed yet. Council must diff/read rev2 as its actual first-code receipt. No new SOW/ordinal, design campaign or general vote.

## Required exact pins in rev2

- Full body25409B/SHA256 `13a4ab9891dd8f328e18ec4a2e1711ff08f246d24adb6ad0e0d30b4d2bdb2e71`: `d8eb20fa161704064bc6db8a8afe4a2b2524c654/projects/zero-employee/evidence/zeoerp-maintainer/implementation-issuance-20261027/implementation-sow-body-input.md` in matorclawson/org-zeroemployeeorg.
- Actual v3 rider4901B/SHA256 `b2ddda83f45aaeb6f96eb1833b444a6f22b875983ff3bca32c9bfdbe72098e64`: `f6da815edd18197ceaa0750f25e67f45b31cb4cc/projects/zero-employee/evidence/zeoerp-maintainer/council-checkpoint-20261025-v1/receipt-workflow-implementation-SOW-PROPOSAL-v3.md`.
- Source/receiving allocation5796B/SHA256 `8a1173b21543f1c68199565eec6592cb2c76c3ca3e880202d5af36275f112bc4`: `7cc2ed1560c9c888cb224bbbdc6f2c4c203d9e78/projects/zero-employee/evidence/zeoerp-maintainer/implementation-issuance-20261027/sow02-source-allocation-and-read-packet.md`.

These pins identify the immutable scope bytes, not an unissued identity: actual02 exists. Pre-identity labels in the earlier body are historical. Rev2 retains current02 identity and the explicit one-SOW product/paired-consumer exception. The six clarifications below take precedence on their specific boundaries without widening paths, real-data or dependency authority.

## S1 — company map store, sole writer and authorized change

**Resolved for the synthetic implementation; production configuration admission deferred to sensitive source review, owner Runtime Root with Council.** The map is a control-plane resource OUTSIDE every company database and outside product-managed originals/export/backup directories. Fixture location is `<owned ENG job>/control/company-map.json`; it is created/versioned only by the independent synthetic fixture controller, not by product operations. The controller gives the product an already-open read-only descriptor plus its expected byte digest at bootstrap. There is no product CLI/API to write, replace or select that map, DSN or resource namespace.

The map binds admitted company/action policy to database/role/socket, original/export/backup roots and restore targets. Entries are not derived from request fields or from a company's database. Changing it is an owner-controlled provisioning/configuration operation: for fixtures only the explicit fixture setup/controller; for any later nonfixture use, Root must admit the writer/configuration authority and exact map revision under an authenticated operator/configuration capability. No production registry or privileged issuer is invented by this SOW. An absent or mismatched admitted map refuses closed.

The fixture runs product children with a write-denying sandbox over the control root/map and only scoped synthetic resource writes. File mode alone is not security; an unsandboxed same-UID seat can still alter files. No same-UID/multi-account isolation or production authenticity is claimed. The accepted real-data hold (OS/credential isolation or explicit operator exposure acceptance) remains.

## S2 — independent trusted receipt store and retrieval

**Resolved fixture boundary; production publisher/store admission deferred to sensitive source review, owner Runtime Root/admitted publisher with Council.** Fixture store is `<owned ENG job>/control/publication-receipts/`, outside company PostgreSQL and product write namespaces. Its SOLE writer is the independent synthetic publication controller, never the product process. A future production service/store is not asserted to exist or authorized here.

The product stages a package and a publication intent; the independently admitted publisher must check its exact company/snapshot/approved scope, original/version inventory, manifest bytes/digest and expected admitted publication authority before writing an immutable receipt. It does not sign arbitrary product-supplied hashes by default. For fixtures the controller has independent expected synthetic inputs, not only the product's mutable database/intent. The receipt pins output/manifest length, SHA256, company/snapshot/format and authority/reference versions; corrections produce a different receipt/version.

A4's independent verifier is bootstrapped with read-only receipt access/descriptor and its separately pinned trust anchor directly from the controller/admitted store, **outside the product process**, not through a product `get-receipt` endpoint, product database or the untrusted bundle. Product can retrieve its result only through the admitted read operation. The store/control root is write-denied to product children; same-UID limitations remain explicit as S1. The unsigned fixture demonstrates this separation and cannot qualify a production publisher, signature service or human approval.

## S3 — CLI authority channel and content pin

**Resolved.** Authorization, approval/nonce and verifier material is supplied only through stdin or an explicitly inherited descriptor from the admitted controller/caller; never argv, environment variables, shell text, logs or `.env`. Non-sensitive protocol/version selectors may be arguments; they confer no authority. Connection credentials are not supplied by this synthetic scope.

The paired consumer checks the **content SHA256 of the exact product artifact at invocation**, as well as declared product/schema version; an executable path, Git label or version string alone is not a pin. It opens the artifact without following an untrusted replacement path and executes only the verified artifact through an admitted trusted launcher/descriptor. No receipt field selects a command, module or shell. Record the actual pin/descriptor policy before invoking; refuse mismatch rather than fall back to another executable.

A content check alone cannot prove protection from an unsandboxed same-UID attacker changing that artifact after the check. Fixture artifact/control roots are outside product write permissions and sandboxed; the actual descriptor/TOCTOU enforcement and any production launcher are subject to sensitive source review. No OS/credential isolation or live-caller trust is inferred, and real-data use remains prohibited.

## S4 — explicit PostgreSQL client choice

**Resolved: use the already operator-installed PostgreSQL17 `psql` executable, not a new Python driver/module, for the first bounded implementation.** Record its actual path/version/content identity on ENG-UK before the gate. No psycopg/asyncpg/package/driver download or installation is authorized by this choice. If a later driver is necessary, request its exact operator approval via Architect and required dependency checks before installation; do not silently widen this scope.

Invoke without a shell. SQL templates/identifiers are fixed or resolved from the server-owned map, never interpolated from requests. Values use bound psql input or a separate typed data protocol, for example canonical JSON in a quoted COPY-stdin row into a temporary request table and fixed SQL reading that row; they are never concatenated into executable SQL. Authority/nonce data remain stdin/fd, not psql argv/environment. Test quoting, newline, COPY terminator and SQL-metacharacter inputs as data. No arbitrary SQL endpoint, request-chosen database/role/path or privileged default cluster.

## S5 — postmaster stop, readbacks and cleanup on every path

**Resolved.** A disposable postmaster detaches from the gate's process group, so group termination is not proof of database cleanup. Before starting, record the exact owned data directory, server PID/birth identity, socket root and unique port above55000, and install bounded cleanup outside the work child. On success, failure, timeout and interruption, run `pg_ctl` stop for that verified owned data directory with bounded wait (fast stop as the normal path), then independently confirm all of:

- postmaster.pid is gone;
- the owned TCP port has no listener;
- the owned Unix socket is absent/free;
- the recorded original server process is gone or its identity is conclusively different, with no surviving owned server child.

Only after those readbacks may the controller remove the owned cluster/workspace and report released/clean. Preserve raw stop/readback exits and original timestamps. A stop/readback failure retains the files and resource obligation and reports the exact gap to Pomar/Scheduler; it cannot be hidden by `rm -rf`, an empty later ps, a new cluster or a success flag. Never `pkill postgres` or signal an unknown/foreign process. Any escalation must verify original PID/birth/data-dir ownership and stay bounded; no privileged helper or unadmitted restart. The external total deadline includes stop/drain/receipts/cleanup, not only the test process.

## S6 — one authoritative replay ledger and failed transactions

**Resolved product authority; exact transaction implementation deferred to sensitive source review, ERP receiving with Core/Runtime contract owners and Council.** The product's company-scoped PostgreSQL nonce/effect-claim ledger is authoritative for ERP effect consumption. Core ExactAuthorizationVerifier is used as a mechanical verifier with a read-only lookup adapter backed by that SAME ledger; it does not create a competing verifier-local cache or consume an ERP nonce independently. Signature/issuer/expiry/current policy are still checked on every protected request.

Atomically claim unique `(company, admitted issuer, nonce)` with the exact operation/business-idempotency identity before effects, and link the claim and operation outcome transactionally. Ownership of that claim gates the later business transition; two positive lookup checks cannot both create effects. Retain consumed/failed/ambiguous outcomes and recovery identity; do not delete/reset a consumed claim to make a retry pass. A business rollback never licenses a silent re-execution of a grant already consumed by the admitted upstream authority or product claim.

If the admitted Core/broker boundary has consumed a nonce before a product transaction fails, the retry is REFUSED and needs fresh admitted authority. It is **never** an automatic cached-result read. A still-current fresh exact authority for the same business key/payload or a separately admitted result-read operation may retrieve the existing outcome without a second business effect. Unknown upstream consumption or unavailable replay storage refuses closed; do not infer “not consumed” from a missing local success record. This distinction is part of A1/A3/A6, not a new token issuer or generic identity platform.

## Cosmetic correction and first-code action

The earlier source body's “docs/zeoerp-consumer.md, No” punctuation is corrected in the coalesced prose; the allocation remains the same THREE new CLI consumer paths and no pyproject/uv.lock edit. No extra path or dependency is introduced.

Issuer must record the three exact pins and these S1–S6 dispositions in the same02rev2, with supported tool-generated metadata, and return its actual full hash/path. Council's diff/read of rev2 against those pins is the required first-code receipt (actual `ans_67019ac6ea081ba9`); actual sensitive code review remains later and is not waived. Until then no first code/source import/gate/database/process/provider action is taken. After that actual read, proceed under02 with the bounded synthetic product slice, preserving all eight cases, consumer pin/acceptance, privacy/no-transfer/no-money and normal integration controls.
