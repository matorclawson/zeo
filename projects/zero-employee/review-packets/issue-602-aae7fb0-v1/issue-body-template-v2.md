# Self-contained review: runtime operator consoles and per-seat Git identity

**Review target:** `aae7fb06ce0f774e843da521619ed60a3a16caf0`  
**Base:** `9d09f026c503bf4e2d1aeb7ab7c91ed65113d1a7`  
**Status:** implemented console infrastructure, **not accepted full restoration**. Master and Sparring have not been restored. Existing Principal and production daemons were not replaced.

This body and the indexed comments below are the review packet. **No repository access is needed to read the implementation, tests, or reported results.** All **57 changed files** are embedded in full, along with **13 unchanged supporting files**, exact diffs for changes to existing files, complete operator-run test logs, and the CI result snapshot. Source files split across comments have explicit original line ranges and consecutive segment numbers. Every source file has a SHA-256. The assembled fenced source was compared byte-for-byte with the stated Git revision before publication.

The old issue body and earlier comments are historical. This packet supersedes their request to review code through repository links. The complete previous body is preserved in the committed packet archive. Source snapshots include older design documents and release notes as history; the scope and gaps stated here govern the present review.

## 1. The operator problem and intended outcome

Rod operates continuing Principal, Master and Sparring seats across development and other businesses. He wants to work through ZEO rather than manually finding and repairing tmux sessions. Emdash's practical lessons were explicit session/workspace mapping, reconnectable consoles, and provider-specific capabilities. ZEO must retain separate meanings for seat responsibility, a running process, its files, authentication, organizational authority, and accepted outcomes.

After an outage, inherited Master and Sparring panes were idle shells; Principal was still running. The former local bridge offered useful tmux/profile mechanics but was not a maintained runtime implementation. A pane tag did not prove which process was active or which account its actions would use. Naively starting another process risked the wrong checkout, inherited identity, duplicate execution, or disruption of live work.

**The full commission** includes truthful inspection/adoption, per-seat identity, recoverable provisioning, actual provider restoration, real SSH/HTTPS Git and attribution tests, complete crash/rollback testing, workspace/command parity, and an exclusive bridge transfer before retirement. This PR implements a bounded console increment within that commission. It does not silently close the remaining work.

## 2. What changed

| Area | Previous behavior or gap | Implemented behavior |
| --- | --- | --- |
| Inspection | Library-only observation; recovered fixtures assumed a nonexistent tmux `pane_created` format | CLI `terminal inspect`, `plan`, `status`; real OS process-start observation; v2 contracts distinguish second-precision inspection from stronger activation identity |
| Credential profile | Operational configuration lived in the local bridge | Maintained private profile schema pins account/subject, provider-owned store files, executables, SSH references and Git author/committer environment |
| Workspace | Path/name alone was too weak | Canonical worktree, repository common directory and registered Git directory, device/inode, branch, HEAD, status and remote-routing digests; final cwd uses a checked descriptor |
| Launch | No authenticated runtime console launch path | Dedicated explicit runtime tmux socket; create a new session only after durable target/workspace reservation |
| Activation | A nonce alone or pane tags could be mistaken for identity | Kernel-authenticated Unix peer and process birth; one-time in-memory challenge delivery; atomic nonce redemption; acknowledged receipt before provider exec |
| Nonce handling | An initial implementation design put the nonce in argv | Corrected because tmux retains `pane_start_command`: nonce is sent only through the authenticated socket, never tmux argv, environment or journal |
| Continuity | Restart could lead to naive respawn | Repeat launch returns recorded status; status can recognize an already activated provider by the same birth and pinned image; ambiguous creation is never automatically retried |
| Ordinary Git/gh actions | Launch-time environment could become stale or be overridden | Generated per-console entry points verify provider ancestry, workspace/branch/remotes/profile at use, rebuild environment, refresh API/SSH checks for network operations, and refuse unsupported overrides |
| Authority | Terminal metadata could be overinterpreted | Console results explicitly retain `authority: NONE`; these paths do not create ActorEndpoints, organization bindings, incarnations, admission or work acceptance |

The Go CLI remains a console infrastructure surface. This change does **not** add an embedded console to the macOS ZEO app or demonstrate 24/7 organization operation in that app.

## 3. How the implemented path is connected

```text
Operator supplies explicit private profile + assigned workspace + pinned executables
  -> terminal prepare-console writes a private spec v2
  -> terminal launch calls the existing coordinator Unix API
  -> coordinator records INTENDED and TARGET_RESERVED
  -> pinned tmux creates a new session on the explicit runtime socket
  -> inert runtime child starts, without a nonce in its command line
  -> coordinator observes kernel server/child identity and records CHILD_STARTED
  -> child obtains its challenge once from the authenticated coordinator
  -> coordinator rechecks profile/workspace/pane/peer and atomically records ACTIVATED
  -> child checks the receipt and final local identity, installs tool entry points,
     enters the checked directory, and execs the configured provider
  -> status observes the same process birth with the provider image and records
     PROVIDER_STARTED
  -> descendant git/gh entry points recheck identity when ordinary commands run
```

The source includes the complete CLI and coordinator files, API framing/peer checks, activation store, profile/argument checks, inventory code, and test helpers. `terminal.*` dispatch is visible in `Coordinator.handle`; it routes to the terminal handler rather than lifecycle admission. The broader unchanged runtime is context, not a newly verified admission implementation. This is an inline review snapshot, not a standalone build distribution of the entire pre-existing monorepo.

### Actual state/recovery behavior

| State or operation | Durable evidence before effect | What is permitted | What remains refused or unresolved |
| --- | --- | --- | --- |
| INTENDED | Spec/profile/runtime revision/nonce hash, target and workspace reservation identity | Advance to target reservation | A competing target/workspace/nonce is refused |
| TARGET_RESERVED | Reservation persisted before tmux | Create a new named session on the dedicated socket | Existing session name is not reclaimed; failure may become RECOVERY_REQUIRED |
| CHILD_STARTED | Recorded server/pane and kernel child identity | Deliver one challenge to that exact live child | Wrong peer/birth, expiry or missing challenge refuses; no new nonce after coordinator loss |
| ACTIVATED | Atomic nonce consumption and authentication proof in the hash-linked journal | Receipt acknowledgement permits that child to exec | Lost acknowledgement does not permit replay; activation itself does not prove exec succeeded |
| PROVIDER_STARTED | Same PID/birth observed with the expected provider executable | Report current process evidence | Process/image/server replacement reports unavailable; never spawn from a status check |
| Coordinator restart | Existing immutable journal plus fresh process observation | Reconcile an already activated provider image | A missing child record is not proof no child exists; unresolved launches do not respawn |
| Client closes | No lifecycle stop is requested | tmux-backed probe continues | Server or machine survival is not promised |
| Server disappears | Original binding remains recorded | Report UNAVAILABLE_OR_REPLACED | Repeat launch does not recreate it |
| STOPPED/reservation reuse | No complete release/rollback path implemented | None claimed | No automatic release, prune, clean, reset or reassignment |
| Bridge transfer/admission | Not implemented by this console increment | Existing bridge and managed admission remain separate | No retirement, managed authority or production cutover is authorized by a terminal receipt |

**Nuance for review:** loss of a challenge can leave the stored state at CHILD_STARTED with unverified process status; it is not always rewritten to an explicit RECOVERY_REQUIRED record. Reservations currently remain held indefinitely. These are visible gaps, not claims of complete recovery UX.

## 4. Identity and trust contract

The profile constructs a fresh environment instead of copying inherited tokens, SSH agents, Git overrides, proxies or shell startup variables. Git system/global configuration is disabled for this path; local/worktree configuration is inspected without includes. Credential/URL/authentication overrides refuse. SSH uses the pinned key/reference and host policy, no ambient agent, and the expected GitHub greeting. HTTPS Git is configured to use the selected gh helper, but **configuration and `gh api user` do not prove the real HTTPS fetch/push path**.

The command guard permits a bounded set of ordinary commands. It refuses global Git `-c`, `-C`, config-env/worktree selectors, alternative command-line remotes, force push, hook bypass and unsupported author/signing changes. Commit author reuse is checked for both separate options and compact/clustered forms such as `-CHEAD`, `-cHEAD`, `-aCHEAD`. Ordinary edits/commits may change HEAD while the assigned branch and physical workspace remain fixed. Remote configuration has a separate pinned digest. This is **not yet full Master merge/rebase or multiple-workspace parity**.

**This is a cooperative boundary, not hostile same-UID isolation.** Another process running as the same user can access its resources or bypass entry points with absolute-path tools. Checking a path/hash and later executing it is not atomic immutable resolution. The packet does not claim those weaknesses are solved. It must not be approved as stronger credential custody, managed seat admission, or production restoration merely because its local tests pass.

The host-evidence comment includes actual nonsecret expected subjects/attribution and their profile digests. Private host manifests, credential-store contents, tokens and key paths are intentionally excluded; source and synthetic test fixtures show their schema and handling. This omission protects credentials and does not conceal the implementation.

## 5. Evidence and its limits

| Check | Recorded result for the review head | Limit |
| --- | --- | --- |
| `make verify` on the final local tree | PASS; 1156 Python tests, one existing skip; Go vet/race and distribution checks | Implementer-run evidence; cached Go package results are visibly labeled in the full log |
| Master-profile live console canary | PASS, clean binary from aae7fb0 | Disposable compiled probe, not Claude/Codex |
| Sparring-profile live console canary | PASS, same exact source head | A second credential configuration, not a second independent reviewer |
| GitHub python | SUCCESS, 34 s | Result snapshot is included inline |
| GitHub go | SUCCESS, 3 min 24 s | Linux suite; not private-host credential verification |
| GitHub macos-unit1 | SUCCESS, 52 s | Existing real launchd gate, not full console credential testing under production launchd |
| GitHub zeo | SUCCESS, 16 s | Governance check, not implementation approval |
| GitHub zeo-deep-governance | SKIPPED | Never counted as a pass |

The real console test verifies startup acknowledgement and absence of inherited token variables; actual Git author identity and a local commit through the generated entry point; refusal of an identity override; confirmed tmux client attach/detach; terminal input; survival of coordinator SIGKILL; same-identity repeat launch; no respawn after tmux-server loss; and the existing Principal pane's kernel identity before and after each run.

**The Principal check covers that pane's root process identity. It does not establish a complete before/after comparison of organizational bindings or all descendants.** Error-injected journal write/sync/link tests are not a real daemon kill at every external mutation boundary. API/SSH account checks are not real repository fetch/push, permission, provider-side attribution or signing evidence.

One expanded canary initially missed its startup marker in the captured current screen; a repeat passed without a runtime change. The instrument was corrected to wait for the probe's readiness acknowledgement and tmux attachment event, and to inspect joined scrollback. The final exact-build runs passed. This is recorded as a test limitation/correction, not evidence that a credential leak was found and fixed.

The previously reported Claude auth probe returned loggedIn false/authMethod none in that execution context. It was not retried during this packet-only work. No real Master/Sparring or production daemon was launched or replaced.

## 6. Response to the two design reviews

| Requested safeguard | Implementation/evidence in this issue | Remaining gap |
| --- | --- | --- |
| Single-use nonce and authenticated child | Full kernel-peer code, challenge handler, redemption transaction, replay/wrong-peer tests | Hostile same-UID process containment and every real lost-ack crash window are not proven |
| Durable reservation and no blind respawn | Full store and launch/status source; competing reservation/error tests; real restart/server-loss canary | Complete external crash matrix, explicit recovery UX and reservation release |
| Revalidate targets/files at mutation | Full kernel binding, filesystem/profile/workspace checks and final cwd descriptor | Immutable executable resolution and arbitrary concurrent same-user substitution |
| Effective credential configuration and per-action checks | Full environment/config/argument verifier and generated tool code; actual local Git canary | SSH/HTTPS repository transport matrix, permissions, signing and full command parity |
| Worktree identity and recovery | Device/inode/common-dir/registration/branch/HEAD/status/routing identity; same-path replacement test | Explicit moved/dirty/detached adoption exceptions and multiple-workspace management |
| Exclusive bridge retirement/rollback | No retirement performed; separate authority documented | Shared ownership fence, scoped rollback and accepted parity remain unimplemented |

## 7. What reviewers should return

Review **the bytes embedded here**, not the implementer's conclusions. For each finding give severity, embedded filename and original line, an attack/failure sequence or reproducible counterexample, the invariant violated, and the smallest defensible correction. Prioritize duplicate execution, nonce delivery/replay, process/server substitution, journal recovery, workspace/configuration drift, credential routing, and accidental authority claims.

Please state whether your verdict concerns code inspection, the supplied test evidence, or an independently reproduced test. Nobody without the private host should claim to have independently verified host authentication or process effects. A verdict of “acceptable console increment, full restoration still withheld” is distinct from production approval. If the included evidence is insufficient, name the missing evidence here; do not infer it from a private repository link.

## 8. Inline packet index

{{INDEX}}

{{HOST_EVIDENCE}}

Everything below is in comments on **this issue**. If forwarding this packet to a reviewer without GitHub browsing, forward this body **and all fourteen numbered source/evidence comments plus the host-evidence comment**. A PR link or this summary alone is not the packet.

<details>
<summary>Complete embedded source-file index and hashes</summary>

{{SOURCE_INDEX}}

</details>

## 9. Open acceptance before actual restoration

Full SOW-01 remains open: actual coding-provider startup; real SSH/HTTPS fetch/push and provider-side attribution in an authorized nonproduction repository; reviewer eligibility/provenance and repository permission; signing policy; production launchd/desktop credential context; every external crash transition; scoped rollback and reservation release; full Master workflow and workspace parity; disabled-Steward parity; and exclusive bridge handover/retirement. Actual app-based daily operation is the broader operator goal, beyond this console increment. None is approved or silently removed by this review packet.
