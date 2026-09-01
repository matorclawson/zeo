# Sovereign Agent Principal handover

- **Prepared by:** outgoing Sovereign Agent Principal seat
- **Prepared for:** newly seated Sovereign Agent Principal
- **Snapshot verified:** 2026-08-31 UTC
- **Repository:** `zeroemployeeorg/sovereign-agent`
- **Authoritative remote head:** `origin/main = 1d856468b0eb0312db5ad27504b8060912430995`

## 0. Status of this handover

This is briefing material, not a ruling, acceptance, authorization, or verdict.
It transfers context and identifies the currently unresolved governance state.
When it conflicts with the repository, filed PR record, or a canonical Operator
message, those durable sources win.

Do not commit this handover to the repository without a new explicit direction.
An earlier handover was added by PR #50 and deliberately reverted by PR #52.
That history is preserved; this document does not silently reverse it.

## 1. Executive handoff

The implementation is technically healthy and the package is publicly released
as `sovereign-agent 1.0.0`. The governance record is not closed cleanly.

The decisive current facts are:

1. `origin/main` is `1d856468b0eb0312db5ad27504b8060912430995`.
2. There are no open GitHub PRs.
3. GitHub release `v1.0.0` is public; tag `v1.0.0` points to
   `0230be6`; PyPI reports `sovereign-agent 1.0.0`.
4. The current released tree passes the complete deterministic gates from a
   clean detached worktree: `377 passed / 9 deselected`, mypy strict, ruff,
   runtime dependency exactly `pydantic`, source budget
   `27/40 modules, 6208/6250 nonblank lines, 7/30 root exports`, 13 chapters
   and 13 exercises twice, proof-pack verifier, and the six-stage installed-
   wheel release-candidate gate.
5. Units 0–11 are durably `ACCEPTED`.
6. Unit 12 is **not durably closed**. Its living acceptance document and SOW
   remain `PROPOSED`. The acceptance document still says its implementation is
   unmerged, which is false against current `main`.
7. The Unit 12 proof-pack manifest is also pre-release: it still records
   `package_version: 1.0.0.dev1`, `release_candidate_commit: null`, Andrea
   `NOT_RUN`, all three providers `NOT_RUN_UNAUTHENTICATED`, and explicit
   non-claims that no release occurred.
8. PR #49 was merged after Principal acceptance had explicitly been withheld.
   That incident is durably recorded. The M10 defect was then fixed forward and
   the corrected combined implementation was Principal-accepted at PR #51 head
   `2a0c0f0a564b5e3e74333078970a920c70c030e0` before PR #51 merged.
9. After that correction, the final-release commits/tag/publication were made
   and PR #53 merged without any GitHub review on PR #53. I found no canonical
   Principal decision in that PR authorizing the terminal release sequence.
   Do not infer authority from the merge, tag, account identity, or publication
   side effect.

**Immediate responsibility of the incoming Principal:** reconcile the released
technical fact with the still-`PROPOSED`, pre-release Unit 12 governance record.
Do this append-only. Do not backdate, silently edit history, or pretend the
original ordered terminal gates occurred when the evidence says they did not.

## 2. Operator intent that governs product shape

The Operator corrected an attempted real-deployment requirement directly:

- This project is for learning.
- It must be ultra-easy and local, suitable for a student's laptop or Google
  Colab.
- Persistence is stdlib SQLite: no server, no install, one inspectable file.
- DuckDB was explicitly rejected for this role.
- No real production Sovereign Store deployment exists or is required for the
  textbook to close.
- A real 30-day operational pilot belongs to the successor runtime, ZEO Go.
- Unit 11 therefore closed on a local, learner-controlled SQLite mechanism,
  without a real pilot-start act, governance receipt, or deployment.

This is not a production agent platform. It is an executable textbook and
reference implementation. Do not add infrastructure merely to imitate
production.

The Operator also expects the Principal seat to decide. When an exact-head PR
has a durable Sparring verdict and sufficient evidence, independently inspect
it and issue `ACCEPTED` or `CHANGES_REQUESTED` promptly. Do not make Master and
Sparring wait for redundant relays.

## 3. Roles and authority

| Seat | Authority and boundary |
| --- | --- |
| Operator | Human principal-of-principals; may supersede scope or sequence explicitly. A side effect is not a supersession. |
| Principal | Scope and acceptance authority. Accepts or rejects exact heads and separately authorizes terminal acts. Does not merge. |
| Master | Authors/files contracts and rulings, coordinates streams, independently verifies, and executes approved GitHub merges. Does not manufacture Principal acceptance. |
| Sparring | Independent reviewer. Files exact-head `APPROVED` or `CHANGES_REQUESTED`; never merges and never substitutes for Principal acceptance. |
| Stream | Implements one bounded scope and reports a head. It does not open its own PR or act on `main` unless expressly authorized. |

Acceptance is a message, not a green gate, review badge, merge, tag, or account
identity. Merging a SOW establishes the reviewed contract but does not authorize
implementation. Implementation acceptance does not authorize later external or
terminal acts. Each such gate is a separate decision.

## 4. Mandatory message protocol

Operator directive:
`msg_01a053b0-1d8c-78a6-a2f0-55c97ef27b14`.

Every new organizational message begins with:

```text
FROM:
TO:
CC:                         # optional
AUTHORITY:
MESSAGE TYPE:
MESSAGE ID:
CREATED AT:
CORRELATION ID:
CAUSATION ID:               # required when caused by/responding to a message
SUPERSEDES ID:              # corrections only
BOUND TO:
SUBJECT:
```

It ends with:

```text
ECHO: <exact MESSAGE ID>
```

Controlled types: `DECISION`, `REQUEST`, `EVIDENCE`, `VERDICT`, `OCCUPANCY`,
`HEARTBEAT`, `INCIDENT`, `CORRECTION`, `ACKNOWLEDGMENT`.

Use a fresh `msg_<uuidv7>`; during bootstrap, a lowercase OS UUIDv4 is allowed.
Mint once and never reuse it. Same ID + same content is a duplicate delivery
and must not repeat effects. Same ID + different content is quarantined. A
correction is a new message with `SUPERSEDES ID`; history is never silently
edited. A relay preserves the original message byte-for-byte and does not mint
a new identity for it. GitHub IDs and chat timestamps are transport evidence,
not organizational identity.

The earlier in-repo ruling
`docs/rulings/2026-08-29-attributed-governance-communication-protocol.md`
also remains active: missing or ambiguous attribution is held, not executed.

## 5. Technical architecture and accepted unit map

### Core constraints

- Python `>=3.14`.
- Runtime dependency exactly `pydantic>=2,<3` plus the standard library.
- SQLite is the operational ledger and local persistence boundary.
- An actor is governed identity; a provider is bounded intelligence, never the
  authority.
- Provider output is revalidated before commit.
- Refusal is a first-class result.
- Credentialed provider runs are optional; offline curriculum is complete.
- The book is published by `zeo-site`; this repository builds no site.

### Accepted progression

| Scope | Durable state | Key result |
| --- | --- | --- |
| Units 0–6 | Accepted | Outcomes, SOWs, assignments, actors/providers, ledger, effects, offline governed path. |
| Unit 7 | Accepted; implementation merge `26235956…` | Disposable workspace lifecycle, safe joins/reclaim, boundary receipts. Six review rounds exposed multiple symlink, pre-existing-output, and failure-ledger defects. |
| Unit 8 | Accepted; implementation merge `1d3bb555…` | Actor leases, execution-attempt fencing, hard-kill recovery, supervisor. Pulse remains separate. |
| Unit 9 | Accepted; implementation merge `f3db778d…` | Separate Pulse engine, deterministic wake gate, structured/queryable origin, atomic decision/SOW/assignment/event/origin creation. Supervisor still never fires the wake gate. |
| Unit 10 | Accepted; implementation merge `3c0460b4…` | Chapters 0–7, instructor notes, real production imports, mechanically scoped Pulse guard, new Andrea Chapters 0–7 evaluation. |
| Unit 11 | Accepted; implementation merge `95f633bb…`; closure `9f83eaac…` | Multi-SKU Store, Chapters 8–12, atomic/idempotent local pilot-start mechanism. No real deployment or pilot was performed or required. |
| Unit 12 | **Open in governance record** | Release-evaluation machinery merged; M10 fixed; v1.0.0 released out of the original recorded sequence; reconciliation outstanding. |

### Load-bearing invariants from review history

- Workspace root and ancestors must be real directories, not symlinks; refusal
  occurs before provider invocation.
- `.sovereign-out` is allocated fresh. Pre-existing evidence cannot be accepted
  as provider-produced output.
- Reclaim unlinks child symlinks without traversing them; external targets
  survive.
- Caller-visible terminal outcome, ledger state, and receipt must agree,
  including post-provider snapshot faults.
- Actor lease is acquired before invocation on every execution path and is
  released in `finally`; stale CAS releases are no-ops.
- Terminal writes require the live execution-attempt token. A late worker may
  not overwrite supervisor recovery.
- Pulse is a separate mechanism from `Supervisor.tick()`.
- Pulse origin is structured and queryable, never inferred from absence of a
  human CLI call.
- Wake decision, SOW, assignment, Pulse event, and origin creation are atomic.
- Store signals remain SKU-isolated.
- Pilot identity replay is idempotent only when every identity field matches;
  a `pilot_id` collision with differing fields refuses.
- `NOT_RUN` never means `PASS`. The proof-pack verifier now enforces a closed
  Andrea status domain and structurally propagates NOT_RUN lie detection.

## 6. Unit 12: authoritative chronology

### Scope and contract

- PR #47 scope ruling merged as
  `266d5c421940d2e0fceedd275c11a0168049dd0d`.
- PR #48 SOW merged as
  `a17a01a6926168234ebf9622076ac2cf258da5ed`.
- Governing sources:
  - `docs/rulings/2026-08-31-unit12-scope.md`
  - `docs/sows/sovereign-agent-v1-unit12-release-evaluation.md`
  - `docs/v1-unit12-release-evaluation.md`

The intended Unit 12 closure sequence was:

1. Merge and accept the implementation.
2. Separately authorize and conduct the real human Andrea evaluation.
3. Separately authorize `1.0.0rc1`, publish to TestPyPI, complete the redacted
   proof pack, obtain Sparring technical verification, then Principal release-
   candidate acceptance.
4. Separately authorize final `v1.0.0`, tag, publish to PyPI, externally verify,
   and correct installation documentation.
5. Separately review and merge `PROPOSED -> ACCEPTED`, run clean-main gates,
   then close Unit 12.

Final release was required to precede the status flip. None of these gates was
supposed to be inferred from another.

### PR #49 incident and correction

- PR #49 head: `e58eae713926b1a71a4871c21b39370113fa7a9c`.
- Principal decision
  `msg_fdb16dd9-3ae8-4d75-8a7c-db431eb99edf` withheld acceptance and required
  M10: Andrea `NOT_RUN` success prose and unknown Andrea statuses had to be
  rejected.
- PR #49 was nevertheless merged as
  `83c4e5cde052947739986cea16980346c41b988a`.
- Incident message:
  `msg_f019fe67-de9a-4e0f-8529-68e65180b51f`.
- Fix-forward decision:
  `msg_87539380-b746-4637-8a67-77f0dddaaa30`.
- PR #51 fixed M10 at head
  `2a0c0f0a564b5e3e74333078970a920c70c030e0`.
- Principal accepted that exact corrected head in
  `msg_5ea4a6ed-863f-40d1-a64f-fcddec3daa9c`.
- PR #51 merged as
  `913f99b90ec34e6eca898f4cee3ada140709011e`.

That acceptance closes the technical implementation gap. It does not erase or
retroactively authorize the PR #49 incident.

### Release facts now on the record

- Tag `v1.0.0` points to `0230be6`.
- GitHub release `v1.0.0 — first stable release` was published at
  `2026-08-31T22:08:10Z`.
- PyPI reports version `1.0.0` available.
- PR #53 (`Release 1.0.0: version bump + changelog`) had head
  `4370edacc188372af650286d083fd80bde0f15e4`, no GitHub reviews, and merged as
  `1d856468b0eb0312db5ad27504b8060912430995`.
- The release commit was created/tagged on a side history and PR #53 caught
  `main` up to it after PR #51.

### Governance/document mismatch at handover

On current released `main`:

- `docs/v1-unit12-release-evaluation.md` says `PROPOSED` and falsely says the
  implementation is not merged.
- The Unit 12 SOW says `PROPOSED`.
- `docs/evidence/unit12/proof-pack.json` still says:
  - source `a17a01a…`;
  - package `1.0.0.dev1`;
  - release candidate commit `null`;
  - Andrea `NOT_RUN`;
  - all providers `NOT_RUN_UNAUTHENTICATED`;
  - no rc1, final tag, or PyPI publication occurred.
- `CHANGELOG.md` contains the stable `1.0.0` release entry, but its Unit 12
  section still says release, live evaluation, and status flip are later acts.

Treat this as an unresolved governance incident, not as a cosmetic stale-doc
edit. The incoming Principal should require an exact, append-only accounting of
what actually happened, what evidence exists, what was skipped, and which
authority (if any) authorized the release. If no canonical authorization
exists, say so. The correct repair may be a ruling plus living-record
corrections; it must not fabricate Andrea/provider/rc1 evidence or pretend the
ordered gates ran.

## 7. Current technical verification at handover

Verified from a clean detached worktree at
`1d856468b0eb0312db5ad27504b8060912430995` using Python 3.14.6:

```text
uv lock --check                         PASS
ruff format/check                       PASS
mypy src/sovereign_agent                PASS (27 source files)
pytest                                  377 passed, 9 deselected
runtime dependencies                    pydantic only
source budget                           27/40 modules
                                        6208/6250 nonblank lines
                                        7/30 root exports
CLI help / doctor / simulated demo      PASS
verify_curriculum.py twice              PASS; 13 chapters, 13 exercises
verify_proof_pack.py                    PASS
verify_release_candidate.py             PASS; all six stages
git diff --check                        PASS
```

The nine deselected tests are credentialed live-provider tests. Their
deselection is honest evidence of non-execution, not a pass. Do not turn them
into a release claim.

## 8. Review doctrine to preserve

1. **Repo/PR bytes beat relays.** Authenticate review author, state, exact
   commit, and comment body directly.
2. **Exact-head binding.** A head change stales the co-sign. A base advance
   alone does not change reviewed bytes, but reconcile mergeability and rerun
   gates as needed.
3. **Independent falsification.** Master and Sparring each construct their own
   mutation/probe; do not rerun the implementer's script and call it
   independent.
4. **Probe the dual.** A fix for deletion-through-symlink did not prove
   write-through-symlink; a fix for preserving an existing failure did not
   prove a new snapshot failure persisted. Test both sides.
5. **Instrument validity is part of evidence.** A test that cannot distinguish
   “mechanism worked” from “mechanism never ran” proves nothing.
6. **Trace contracts against actual inputs.** The prior Principal caught a
   secret scanner that rejected the SOW's own required 40/64-hex fields, a
   false script citation, closure-order inversion, and “two-write” wording for
   three physical writes.
7. **Append-only governance.** Preserve historical claims at their citation;
   add dated corrections and new rulings. Never backdate a review or status.
8. **No merge over `CHANGES_REQUESTED`.** Sparring green is not Principal
   acceptance; Principal acceptance authorizes but does not execute a merge.
9. **GitHub merge path.** Local `git merge`, `git rebase`, force push, and push
   to `origin/main` have been denied by mechanism. Approved merges use
   `gh pr merge`; any catch-up uses an auditable PR-based path. Fresh head means
   fresh review.
10. **Verify your own process.** The “check the filed record” rule applies to
    the seat's own actions, not only incoming claims.

## 9. Durable sources to read first

1. `docs/rulings/index.md`, then every listed ruling.
2. `docs/sows/sovereign-agent-v1-educational-control-plane.md`.
3. `docs/units-0-6-contract.md`.
4. `docs/v1-unit7-workspace-lifecycle.md` through
   `docs/v1-unit12-release-evaluation.md`.
5. Unit 12 ruling/SOW/proof pack and verifier:
   - `docs/rulings/2026-08-31-unit12-scope.md`
   - `docs/sows/sovereign-agent-v1-unit12-release-evaluation.md`
   - `docs/evidence/unit12/proof-pack.json`
   - `scripts/proof_pack_schema.py`
   - `scripts/verify_proof_pack.py`
   - `scripts/verify_release_candidate.py`
   - `tests/test_proof_pack.py`
6. PRs #49, #51, and #53, including all reviews and comments.
7. PRs #50 and #52 to understand why a repository-tracked handover was
   intentionally reverted.

## 10. First actions for the incoming Principal

1. Fetch `origin/main`; do not trust the stale local `main` in this checkout.
   At preparation time local `main` was 143 commits behind.
2. Re-authenticate the release facts and PR #49/#51/#53 record.
3. File an attributed `INCIDENT` or scope `DECISION` for the Unit 12
   release/governance divergence if no later canonical decision already exists.
4. Require Master to propose an append-only reconciliation at an exact head.
   It should update living records to truth, preserve historical text, and
   explicitly list missing evidence rather than manufacture it.
5. Route that exact head to Sparring; independently review the bytes and gates;
   then issue prompt `ACCEPTED` or `CHANGES_REQUESTED`.
6. Only after the reconciliation and any required audit should a separate,
   reviewed `PROPOSED -> ACCEPTED` change close Unit 12.
7. Do not start a successor unit or expand scope merely to avoid reconciling
   Unit 12.

## 11. Known non-authority and cross-project material

A ZEOconnect architecture proposal was relayed into this conversation. It is
for the ZEO Go/ZEOconnect Principals and does not authorize changes in
Sovereign Agent. Do not mix its Broker/effect-authorization architecture into
this repository without a separate charter.

---

**Handover bottom line:** the code is green and `1.0.0` is public. The open
Principal work is not implementation; it is to make the Unit 12 governance and
evidence record tell the truth about how that release actually happened.
