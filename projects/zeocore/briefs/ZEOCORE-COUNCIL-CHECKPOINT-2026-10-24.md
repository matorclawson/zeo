# ZEOcore: council checkpoint, 2026-10-24

Author: zeocore maintainer seat. **Evidence cutoff: 2026-10-24 17:40 UTC** (all times UTC). I checked GitHub, PyPI and the local evidence store at that time; where I could not check something I say so. Mail: the messenger answered normally until about 16:52Z; at about 17:40Z `zmsg pending` timed out (see section 6). The 9 October checkpoint is treated as history.

sow: zeocore-SOW-44 rev 2 (release signing), zeocore-SOW-45 (proof-report contract).

## 1. What I am doing, and what can be used

**Assignment.** I maintain `zeroemployeeorg/zeocore`: review and receive contributions, keep the gate and the release path correct, and answer seats' contract questions from source. Active SOWs: zeocore-SOW-44 rev 2 (release-on-merge, reviewed signing inventory, event authentication) and zeocore-SOW-45 (the `zeo.proof-report/v1` contract, written by dt-proofreader, received by me). Underway today: the checkpoint you are reading, receiving SOW-45 (record in org PR 1190), and the pre-push change for work-in-progress backups (merged, below).

**Versions (verified 17:40Z).**
- Latest published: **0.37.2**, published 17:23:23Z from `main` at `eea5dde8` (PR #186 merge, 17:16:12Z). PyPI file digests are in section 4 and the appendix.
- Unpublished candidate: **none**. No zeocore PR is open.
- Every merge to `main` is a release (release-on-merge). Today: 0.37.0 (06:38Z, signing inventory), 0.37.1 (15:50Z, creator release-target rename), 0.37.2 (17:23Z, hook change).

**What an operator or application can do today.**
- *Merged, published, exercised by me through the release path:* install `zeocore` from PyPI; the `zeocore` command (`validate`, `schema`, `release`, `doctor`, ...) runs on a plain install; committed JSON-Schema snapshots in `contracts/zeocore-v1/` for non-Python consumers; release-on-merge itself (every release since 0.36.8 carries `release-event.json`; PyPI hashes matched the build for 0.36.8).
- *Merged and published, tested only offline with fakes (no live provider or Broker call from zeocore):* the hosted transport conforming to Broker contracts 1.0.0 to 1.4.0; the Revolut, YouTube, Kit, HubSpot, Google clients; the reviewed-inventory signing path.
- *Planned, not usable:* event authentication (the port always answers `event_authentication_unadopted`; nothing signs an event); the proof-report contract (record filed, no source).

**Largest gap between code and usable behavior.** Hosted access (the path an organisational app should use for credentials) is implemented and offline-tested in 0.15.0 and later, but no consumer of record runs it: Newsroom still pins 0.11.0 and ZEOconnect pins 0.12.0 (section 3), and the Broker is reachable only from the organisation's private network, so I have never exercised it live.

**Recommended next deliverable.** Close the hosted-access intake (org #779 and #791) with the release receipt and get one consumer onto a hosted-capable version. That is what turns merged code into used behavior; see section 7.

## 2. The 9 October items

| Item | Outcome (verified) | Remaining obligation / owner |
|---|---|---|
| PRs #82-#88 | All **merged**: #82 keychain proofs (10-10 04:19Z, `dd5cad1c`), #83 lockfile/claims 0.12.0 (04:25Z), #84 release-check refuses a `uv.lock` that disagrees (04:28Z), #85 `make verify` provisions itself (17:59Z), #86 Revolut expenses/receipts/labels, #87 stop dispatched once, #88 relay failures terminal (all three 18:54Z, `0a761a7e`). No replacement was needed. | None. |
| dreamhuggers-expenses #13, #14 | Both **merged** 2026-10-09: #13 Python floor 3.14 (03:57Z), #14 bookkeeping-only Revolut writes, never PAY (03:58:29Z) after an APPROVED review by the account `rodriveracom` at 03:58:19Z. #15 (private finance ERP and read-only Revolut gateway design) is open. | See "write restrictions" below. Owner: Rod / Dreamhuggers. |
| 0.13.0 and 0.14.0 | **Never published.** No tag and no PyPI file exist for either. Their changes shipped together in **0.15.0** (2026-10-12, tag `v0.15.0`, merge `f15d7222`, PR #111); 0.15.0's changelog says so. The Broker-conforming content (planned for 0.14.0) is in 0.15.0: contracts 1.0.0, 1.2.0, 1.2.1, 1.2.2, 1.4.0 pinned by commit and file hash. Successors: 0.15.1 (manual publish, no tag), then every merge from 0.15.2. | None. Owner: done. |
| First successful `zeo-certify` on integrated main | `zeo-certify` (a job of `zeo.yml`) **failed on every main push from 2026-09-26 to 2026-10-21**. The **first success** is run 39704664294 at `44a0bbed`, **2026-10-22 01:15:50Z** (`zeo` and `zeo-certify` both success), after #155 (SOW-40) moved the pandoc tests into their own workflow, on top of #85's self-provisioning. The eight most recent main pushes at the cutoff: six successes (10-23 22:50Z to 10-24 17:16Z) and two failures on the evening of 10-23 (22:17Z, 22:25Z); I did not tabulate 10-22 to 10-23. The two failures match a test-environment defect I fixed in #183, which I did not separately diagnose from the certify logs. | None. Owner: done. |
| Designated-host keychain proof | #82 (run the proofs where a keychain is usable, say why when not; `ZEOCORE_REQUIRE_KEYCHAIN_PROOF=1` makes an unusable keychain a hard error) and #158 (SOW-41 part B, merged 10-21 03:03Z, by Pomar: the absent default keychain is recognised) are merged. **I found no receipt of the three gated proofs run on an unlocked keychain with strict mode on.** It is **not established**. | A run on the designated GUI host with the strict variable set, receipt kept. Owner: operator (unlock) + Pomar. |
| Revolut sandbox enrollment and expense pagination | **Not done.** The Revolut guide still says no sandbox or production request was made by this code. The expense `next_to` is derived from the oldest `expense_date`, a choice **unverified until a live sandbox run**; every `ExpensePage` carries `completeness="unverified"`, so an expense read is never reported complete. | A sandbox account and one live read. Owner: Rod (account), zeocore (the run and the doc update). |
| Dreamhuggers write restrictions and Rod's approval | The allow-list (`BOOKKEEPING_WRITES`: categories, label groups, labels, tax rates; deletes and everything else refused, enforced at `plan` and again at `push`) is merged through #14. The only approval evidence I hold is the repository owner's APPROVED review of #14 at 03:58:19Z; I found **no separate statement** in the sources I read that Rod approved bookkeeping writes in the abstract. I am not reopening it. | If the council wants a distinct statement, Rod gives it; otherwise nothing. |
| Hosted endpoint correction; #779, #791 | **Fixed in 0.15.0:** `ZEOCONNECT_PRODUCTION_ORIGIN` is `https://broker.connect.zeo.ac` (private network only); the retired `connect.zeroemployee.org` and the browser-facing `connect.zeo.ac` are refused as origins. Hosted access was unavailable on 0.10.0, 0.11.0 and 0.12.0; 0.15.0 is the next published release. **Both issues are still OPEN; their last activity is 2026-10-08.** I owe the release receipt and intake there. | Post the receipt on #779 and #791; Newsroom confirms intake. Owner: zeocore, then Newsroom. |

**Later rulings that changed the earlier direction.** (1) 2026-10-12, operator: every merge to a golden main is a release; the operator no longer tags or merges by hand (release-on-merge, RULING-471 amendment 1 r5). (2) 2026-10-24, operator: Kit/HubSpot/other providers move to `zeroemployeeorg/zeointegrations`; zeocore keeps entry points, setup catalogues and the write code for Kit (the Kit package is read-only). (3) 2026-10-24, operator: a PR arrives only after the full gate has passed on the exact head; backups go to `<seat>/wip/<topic>`.

## 3. Scope and consumers

**Division.** zeocore: reusable, provider-neutral primitives, contracts, the CLI, the hosted client, the signing/release machinery. ZEOconnect: hosted access and credential custody (the Broker). A standalone user of zeocore on one machine, with their own `.env` or enrolment, is a supported local use and is not a migration target. An organisational application should reach providers only through the Broker.

| Consumer / seat | Capability needed | Version or contract actually consumed (read from the repo's `main` at 17:40Z) | Integration evidence | Remaining gap / owner |
|---|---|---|---|---|
| ZEOconnect (Broker) | Provider clients for Bluesky, Google, YouTube; owns Broker contract | `zeocore[bluesky,google,youtube]==0.12.0` | Its own tests (not re-read here) | The pin predates 0.15.0, which added Broker contract conformance up to 1.4.0. Owner: ZEOconnect seat. |
| ZeoNewsroom (dt-newsroom) | Kit/HubSpot drafts, hosted client, converter | `zeocore[http]==0.11.0` in `pyproject.toml`; code imports the Kit models, the hosted client and the HubSpot models; its own caller says 0.11.0 cannot express the binding fence | Package-level only; **I found no record that Newsroom accepted an actual converter output or a hosted round trip** | Bump to a hosted-capable version; item 7 needs the proof-report contract (SOW-45). Owner: Newsroom. |
| Dreamhuggers | Revolut read + bookkeeping writes | **No zeocore dependency** (its `pyproject.toml` lists none); it keeps its own Revolut code | None through zeocore | This is the direct-credential path that should migrate; PR #15 is the open design. Owner: Rod / Dreamhuggers. |
| ZeoCreator / dt-creator | Runtime host | `zeocore[runtime-host]==0.18.0` | Release target now names `ducktyper-ai/dt-creator` (#184, 0.37.1) | The PyPI publisher entry for the old owner stays until dt-creator's first publish; owner: operator. |
| dt-proofreader | Proof-report contract (cross-language JSON) | none yet | Record: org PR 1190 | Source starts after 1190 merges. Owner: dt-proofreader / zeocore review. |
| DuckTyper engine and Ops | Signed installed kit | reads `release-event.json` only as unauthenticated metadata (engine PR 336) | Not an installed-kit acceptance | Waits on event authentication. Owner: Architect/operator decision; Pomar for the executor seam. |
| zeointegrations | Kit package | Package merged (`1cb48f52`), no Core backedge | I confirmed no Core change is needed | Shims only after publication, a Python-floor decision (package 3.14, zeocore 3.12) and a named consumer. Owner: zeointegrations. |

**Newsroom converter / Pandoc.** The converter and its docs are in zeocore (`docs/how-to/newsletter-convert.md`). Agreed constraints I can verify: the Pandoc path is fixed (SOW-33), and the Pandoc tests run in `zeocore-pandoc.yml` (SOW-40, #155) while `zeo-certify` skips them with a stated reason; #181 added the release-metadata tests and a gate on Pandoc 3.10 on ENG-UK. These are package-level tests. **I did not verify what blocks newsletter production or whether Newsroom accepted an output; I have no Newsroom acceptance record.** The blockers I know of: hosted access needs a consumer on 0.15.0+, and Newsroom's item 7 needs the proof-report contract.

## 4. Release execution through Pomar

**Short answer: zeocore's own release does not go through Pomar. It runs on GitHub-hosted runners.** The latest run (40115355593, 17:16:15Z to 17:23:25Z, source `eea5dde8e4362aba971bc3c2a3eaf2327e647cb7`, GitHub-hosted `ubuntu-latest`) did, in order: compute version (7 s), verify and build (5 min 36 s), tag (5 s), publish to PyPI by trusted publishing (28 s), smoke test of the published package (25 s), GitHub Release (9 s). Artifacts: `zeocore-0.37.2-py3-none-any.whl` sha256 `49907e5e62867acbff81a73fb97694c457f65e85af3df08c4780544ee6790f7c`, `zeocore-0.37.2.tar.gz` sha256 `760c8a510acd0266f6d26d225dc3c4c5f5d938668b5fd0aa34c520ba15b22bda` (from PyPI), plus the asset `release-event.json`.

| Stage | Who or what does it today |
|---|---|
| Agent session and assignment | Me (maintainer seat); contributions by other seats. Not Pomar. |
| Checkout, verify, build | GitHub-hosted runner, in the reusable `release-on-merge.yml`; no Runtime or Pomar placement. |
| Wheel and sdist custody | The workflow artifact, then PyPI. |
| Publication approval | The merge itself (council `council/approve` at the exact head, Architect signature, merger merges). The `pypi` environment has a branch policy only (no required reviewer) and administrators cannot bypass it. |
| PyPI publish and exact-version smoke | Trusted publishing then the smoke job (`zeocore version` on a plain install). |

**Pomar's actual role** is the signing step for installed kits of other products (SOW-44): an allowlist of exactly two signing nodes (`eng-uk-0006`, `pomar`), the reviewed inventory (merged in 0.37.0), and the engine's installed-kit route. No such run has signed anything yet because the event-authentication step is held. So: **an isolated build demonstration exists for the signing path in tests; an adopted release workflow exists only for the GitHub-hosted wheel release.**

**Before signed installed kits can use this routinely:** (1) the operator and Architect decide the event-authentication mechanism and key purpose (M1 detached CMS or M2 GitHub attestation; my design `design-event-authentication-20261024.md`, sha256 `7ffd33d0...`); (2) the section 6.2 proof needs ruleset 25755705 ("only merger updates main") re-enabled (it is `disabled` now) and the merger fix; (3) the executor seam on Pomar's side, which is theirs. I will name the exact hunks within 2 hours of decision (1).

## 5. Correctness and acceptance gaps

Closed items (0.13.0/0.14.0 content, the hosted origin, certify, the keychain gating, #178 fixtures out of `contracts/`) are not repeated.

| Gap | Observed behavior / evidence | Consequence | Smallest next action |
|---|---|---|---|
| Broker conformance | Contracts 1.0.0 to 1.4.0 are pinned by commit and hash and tested offline against fakes; the client's answers (stopped, unavailable, one refresh on 401, 426) are in the 0.15.0 notes. **No live Broker request was ever made from zeocore** (the Broker is private-network only). | Conformance is a claim of tests, not of a live exchange. | One hosted round trip from a consumer on the private network; Newsroom or ZEOconnect seat. |
| Error classification, headers, stops, retry | Implemented and offline-tested (#87 stop dispatched once and never re-dispatched on replay; #88 relay failures and headerless Broker answers terminal). | Not exercised live. | Same round trip. |
| Ambiguous outcomes of effectful requests | Idempotency keys and recorded outcomes exist; the "close a held job" design (#92) was **closed unmerged** (it waited for E10). | A held job still cannot be closed by release alone. | Decide whether E10 returns; owner: council/Architect. |
| Revolut | Offline contract only; expense completeness `unverified`; no sandbox run; receipt-download bounds were not exercised live and I did not re-verify their values for this checkpoint. | Never rely on an expense read as complete. | Sandbox account, one live run, update the guide. |
| YouTube | The upload and recovery proofs run against a fake upload server with real byte offsets; **no live request was made**; retention no longer deletes during a stop or outage (0.15.0). | Recovery from a real interrupted upload is unproven. | A private-channel live upload; owner: operator for the account. |
| Keychain / installation / release checks | Gating merged (#82, #158); unlocked-keychain proof not established (section 2). Installation is reproducible from `uv.lock` (`make setup`); the pre-push hook now skips the gate only for `<seat>/wip/<topic>` pushes (#186; limits labelled by the council: a WIP-shaped push to the gold repo is also ungated, the seat segment is unchecked). | The gate is the same at merge time. | See section 2. |
| **One unexplained gate failure** | On 2026-10-24 the pre-push hook run for #184's head stopped with pytest exit 3 after 2223 of 7241 tests, output not kept; three complete reruns passed. Tracked in org issue #1194, open. | A possible flaky or teardown fault in `make verify`. | Repeated hook-path runs with output kept. Owner: me. |
| Dependency drift | `uv.lock` pins pydantic 2.13.4; zeointegrations asked for 2.13.5. | None known. | Move it inside my next ordinary change. |

Separation: offline tests are green on `main` (7259 passed, 9 skipped at `657281d4`); live service checks: none for Broker, Revolut or YouTube; downstream use: none through hosted access.

## 6. Coordination and operational blockers

**Communication.** Mail worked normally through about 16:52Z. At about 17:40Z `zmsg pending` did not return within 90 s, so **I could not re-read my inbox at the cutoff**; the last mail I read was the council's APPROVE of #186 and the Architect's note (16:50-16:52Z). I do not know whether newer mail arrived. Nothing I know of was left unanswered at 16:52Z.

**Awaiting my response:** none known (last pass 16:52Z).

**Deliverables others wait for from me:** the event-authentication plan within 2 hours of the Architect/operator decision (promised in ans_a75515b92d8a6d9d); receiving review of the SOW-45 contract once dt-proofreader opens it.

**What I am waiting for.**

| Dependency | Latest acknowledgement | Unblock condition |
|---|---|---|
| Event-authentication decision (M1/M2, key purpose) | Architect asked for my plan and date by 18:00Z; I answered that the date needs the decision first (about 16:25Z) | Architect/operator decision. |
| Org PR 1190 (SOW-45 record, head `a85207744`) | Architect: zeoreviewer or council reviews, he signs on the verdict | Review verdict, signature, merge; then dt-proofreader may push source. |
| Org PR 1156 (SOW-34, 35, 36, 38, 39 records, head `feb75b061`) | council APPROVED earlier; zeo-ledger to update and reissue | zeo-ledger carries it (it is behind org main). |
| Ruleset 25755705 re-enabled; merger fix | operator disabled it ~21:56Z on 10-23 | Operator and the merger owner. |
| Hosted-capable consumer pin | none | Newsroom / ZEOconnect seats. |

**PRs.** zeocore (`zeroemployeeorg/zeocore`): **none open.** Merged today: #181-#185 (10-23/10-24), #184 (15:43Z), #186 (17:16Z). Org records: #1156 and #1190 are open and need review/carry (no failed checks recorded; they are waiting for approval and the ledger, not for implementation). Dependency order: 1190 before dt-proofreader's source; 1156 independent. I infer no integration from CI success alone: each merge above was confirmed by the merge commit on `main` and a successful release run.

## 7. Plan and decisions

**Next three deliverables, in order.**

1. **Hosted-access intake closure.** *Outcome:* a consumer can run a hosted-capable zeocore. *I can do now:* post the 0.15.0 receipt (origin, contracts 1.0.0 to 1.4.0, release run) on #779 and #791 and ask Newsroom and ZEOconnect for their pin bump. *Acceptance:* both issues closed with Newsroom's confirmation; one hosted round trip recorded by a consumer. *Dependency:* the consumer seats, private-network access.
2. **Receive the proof-report contract (SOW-45).** *Outcome:* Newsroom item 7 can consume a reviewed `zeo.proof-report/v1`. *Now:* review and regenerate the committed schema snapshot from dt-proofreader's PR head and compare digests. *Acceptance:* PR approved at the exact head with a header gate log, merged and released; then item 7 consuming acceptance (separate). *Dependency:* org PR 1190 merged, dt-proofreader's PR.
3. **Event authentication, once decided.** *Outcome:* a signed installed kit can be accepted by its consumer. *Now:* nothing but the plan; I will name the hunks (`event_auth.py`, the toolchain protocol, its tests, the verb, the how-to) within 2 hours of the decision. *Acceptance:* source PR approved and merged at exact head; a live signing run is a separate operator step. *Dependency:* the decision (below).

**Can be paused or dropped.** The optional "read `release-event.json` against the assets" reader in Core; a Kit shim (no consumer, package not published, floor mismatch); the council's two P3 hook limits; guard tests against future merger-observation readers; scheme-less credential refusal in `event.py`. Release delivery and real consumer adoption come first.

### Actions I will take under existing authority
- Post the hosted receipt on org #779 and #791 (item 1).
- Receive SOW-45 as above; keep issue #1194 open until a cause is shown or the failure no longer reproduces over a stated number of kept-output runs.
- Move `uv.lock` pydantic to 2.13.5 inside my next ordinary change.
- Keep answering seats' contract questions from source; no key, signing or deployment action.

### Actions needed from named peer seats
- **Newsroom:** bump off 0.11.0 and confirm intake on #779; say whether any converter output was accepted.
- **ZEOconnect:** bump off 0.12.0; one hosted round trip on the private network.
- **zeo-ledger:** carry org #1156 and #1190.
- **zeoreviewer / council:** verdict on #1190.
- **Pomar:** the executor seam, and the unlocked-keychain proof run on the designated host.
- **dt-proofreader:** SOW-45 source after #1190 merges.

### Actions needed from Rod
- Provide a Revolut sandbox account, and a private-channel YouTube test account, so the two live checks can run.
- Unlock the designated host's keychain for the strict proof run.
- Re-enable ruleset 25755705 when the merger fix is ready.
- Remove the old PyPI publisher entry for `zeocreator` only after dt-creator's first publish from `ducktyper-ai/dt-creator`.

### New council decisions
1. **Event authentication: mechanism and key purpose.** *Recommendation:* M2 (GitHub OIDC attestation) for public gold, so nothing new enters custody; M1 for private gold only if the operator accepts the key purpose and the custodian tests that the identity permits it. *Alternatives:* M1 for both (needs key use), or defer. *If we wait:* the engine's installed-kit route stays unauthenticated and `productionEligible:false`; no signed kit can be accepted.
2. **Order of the knowledge-base contracts.** The Architect already allowed proof-report ahead of raw-ref, library-item and selection, as a data-only contract with opaque digest references. *Recommendation:* keep that. *Alternative:* strict SOW-39 order. *If we wait:* Newsroom item 7 slips by the three contracts.
3. **Whether to restore E10 (close a held effectful job).** *Recommendation:* decide explicitly; #92 was closed unmerged. *Alternative:* drop E10 and accept that held jobs are only reconciled by rereading. *If we wait:* ambiguous outcomes stay unresolvable without operator action.

## Evidence appendix (cutoff 2026-10-24 17:40Z)

- `main`: `eea5dde8e4362aba971bc3c2a3eaf2327e647cb7` (PR #186 merge, 2026-10-24 17:16:12Z). Open PRs in zeocore: none. Ruleset 25755705 "only merger updates main": disabled.
- Releases: v0.37.2 17:23:23Z, v0.37.1 15:50:37Z (merge `1f961d30`, run 40108265486), v0.37.0 06:38:30Z (merge `7d3e6877`, run 40070650621). PyPI 0.37.2: wheel `49907e5e62867acbff81a73fb97694c457f65e85af3df08c4780544ee6790f7c`, sdist `760c8a510acd0266f6d26d225dc3c4c5f5d938668b5fd0aa34c520ba15b22bda`. Publish run 40115355593 jobs: plan 17:16:19-26, build 17:16:29-17:22:05, tag 17:22:08-13, publish 17:22:17-45, smoke 17:22:48-17:23:13, release 17:23:15-24. Environment `pypi`: branch policy only, administrators cannot bypass.
- Tags v0.12.0, v0.15.0 exist; v0.13.0 and v0.14.0 do not; PyPI lists 0.12.0 then 0.15.0.
- zeo-certify: first success run 39704664294 (`44a0bbed`, 2026-10-22T01:15:50Z, jobs `zeo=success`, `zeo-certify=success`); failures on main pushes from run 36262351018 (`7124cae6`, 2026-09-26) through 2026-10-21.
- PR #82 `dd5cad1c`, #83 `68861d29`, #84 `3a06f60d`, #85 `4fdfe14d`, #86/#87/#88 `0a761a7e`; PR #158 merged 2026-10-21T03:03:54Z. dreamhuggers-expenses #13 03:57:16Z, #14 03:58:29Z (APPROVED review 03:58:19Z by `rodriveracom`), #15 open.
- CHANGELOG lines: 0.15.0 "Three planned releases were never published ... 0.13.0, 0.14.0, and the binding-fence release"; "Hosted access reaches ZEOconnect again. `ZEOCONNECT_PRODUCTION_ORIGIN` is now `https://broker.connect.zeo.ac`".
- Org issues #779, #791: OPEN, last activity 2026-10-08. Org PRs: #1156 head `feb75b061`, #1190 head `a85207744` (both OPEN).
- Consumer pins read from GitHub `main` `pyproject.toml`: zeoconnect `zeocore[bluesky,google,youtube]==0.12.0`; dt-newsroom `zeocore[http]==0.11.0`; zeocreator and dt-creator `zeocore[runtime-host]==0.18.0`; dreamhuggers-expenses: no zeocore dependency.
- Receipts in `/Volumes/ZeoWork/zeo-evidence/zeocore/`: `gate-hook-wip-657281d4-matormini.log` sha256 `3f8c3772a764af523d8d0766d8a6241539a100e6337ef5026ec1c8d46e291782` (7259 passed, 9 skipped, EXIT 0); `gate-184-dadcf5c7-matormini.log` sha256 `ef9223a38b43fbf1f863e365bbada4f2bb483221d8e590f23aa2f326872710da`; `gate-signing-465d0064-matormini.log` sha256 `cd5dee7090f4135539181c378781bc165ba7cef951cd20f12052311812e5fd4b` (7241 passed); design `design-event-authentication-20261024.md`.
- Council verdicts: #185 at `465d0064` APPROVE (verdict sha256 `cd520c47...`); #184 at `dadcf5c7` APPROVE; #186 at `657281d4` APPROVE (C5).
- Revolut guide: "Live behaviour is unverified"; expense `next_to` "unverified until a live sandbox run"; every `ExpensePage` `completeness="unverified"`. YouTube guide: fake upload server, "No live request has been made by this package."
- Not verified at the cutoff: my inbox after 16:52Z; Newsroom's acceptance of any converter output; the unlocked-keychain proof run; any live Broker, Revolut or YouTube exchange.

sow: zeocore-SOW-44
