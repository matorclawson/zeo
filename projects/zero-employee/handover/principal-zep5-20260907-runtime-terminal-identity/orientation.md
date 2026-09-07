**Created:** 2026-09-07 · **Last-updated:** 2026-09-07 · **Status:** `HANDOVER`

# Principal SeatHandover orientation — ZEO Runtime zep5

This is the cognitive half of `zeo.seat-handover/v1` for outgoing binding
`principal-zeroemployee-zep5-20260906-codex`. Reachable bytes prevail over this reconstruction.
The incoming binding must verify the bundle digest, re-fetch every mutable observation, record all
discrepancies, and file a ResumeReceipt before making a ZEO Runtime decision or external effect.

## 1. Why this handover exists

The Operator directed a clean SeatHandover on 2026-09-07 because the current provider thread is
attached to the wrong tmux process and GitHub identity. The stable seat is Principal
(`zero-employee`, product-facing name ZEO Runtime), handle `zep5`. The current process inherited
`TMUX_PANE=%10`; the selected tmux server identifies that pane as DuckTyper `team`, tagged
`master`. A fresh API observation from this process returned GitHub subject
`matorclawson/261499607`, not the new dedicated Principal subject
`profrod-principal/325801611`.

The Operator attempted a Principal relaunch. The observed tmux client focus moved to a Principal
pane, but this provider thread retained `%10` and the Master account. That falsifies the premise
that client focus, pane relabelling, or starting another Codex process migrates a running thread's
environment. This outgoing process therefore performed no push, PR, merge, registry update,
provider launch, process signal, or credential mutation.

This handover does not release `zep5`, claim a successor, select the next ordinal, assign Master or
Sparring, or authorize cleanup. The Operator provisions a completely fresh Principal instance.
The successor derives the next never-used handle from the complete registry journal immediately
before claim.

## 2. Exact durable cutoffs

At `2026-09-07T02:18:15Z`:

- org protected remote main: `30eee603247f69e34a245437804c607132a9d9fe`;
- runtime protected remote main: `8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef`;
- runtime open PR: #83 only, head `612099ed7160c57892434e2397c17bddfd06a88f`,
  `REVIEW_REQUIRED` and `BLOCKED`;
- org open PR: #597 only, Zeocore handover head
  `0fe125e6a6c232e0ca49a979bffc61dbba231d76`, `REVIEW_REQUIRED` and `BEHIND`;
- installed bridge SHA-256:
  `951243d65be71fcdc062d0ebecb0128b26ce3e4533604fc9affe7fec34a3b7be`;
- bridge account checks: Master `matorclawson`, Sparring `profrod-sparring`, and Principal
  `profrod-principal` passed GitHub CLI plus SSH verification; Steward remained disabled; and
- selected tmux server observation: 64 live panes in 16 `team` windows, exactly 16 each tagged
  Master, Sparring, Principal, and Steward, with zero dead panes.

All remote, provider, process, credential, and tmux observations are mutable. Re-fetch them. The
installed bridge check proves profiles at its observation time; it does not prove that any already
running actor inherited one of those profiles.

## 3. Work completed and made crash-safe

### 3.1 Runtime increment TMUX-ID-A

Local branch `stream/tmux-id-a/runtime-01` is clean at exact commit:

`e0949632c76fd588e1170853f91979cd9fd33dc3`

It is based on runtime main `8fb65ba8b7750fe7b1114e7cdbc3ffdcce2f95ef` and contains seven
append-only implementation commits. It changes only:

- `.release/tmux-id-a-terminal-adoption.md`;
- `contracts/contracts_test.go`;
- terminal observation/adoption JSON schemas and fixtures;
- `docs/terminal-adoption.md`; and
- `internal/terminal/{inventory,plan,store,terminal_test,types}.go`.

The slice provides an evidence-only terminal boundary:

- every tmux query uses the selected `-S <socket>`;
- server PID and server `start_time` are derived from that same selected server;
- the observing executable supplies a clean, available build identity before tmux is queried;
- real topology is modelled as 16 sessions, one shared `team` window per session, and four panes;
- pane labels remain observed metadata, not authority;
- inherited credential and control state remain `UNKNOWN`;
- process disposition remains `PRESERVE`;
- deterministic dispositions are `ADOPT`, `CREATE_REQUIRED`, `CONFLICT`, and `UNVERIFIABLE`;
- observations and plans are canonical, content-addressed, immutable records;
- current status requires fresh ground and refuses server, release, session, pane, process, tag,
  command, path, TTY, dead-state, and freshness drift; and
- persistence creates no ActorEndpoint, EndpointRunEvent, organization binding, allocation,
  assignment, credential claim, or effect authority.

Independent exact-head QA initially held four successive candidates and drove repairs for ambient
tmux selection, caller-asserted provenance, stale status replay, record-ID/symlink integrity,
server generation, real shared-window topology, pane-less session drift, empty-session
classification, and documentation truthfulness. Exact head `e0949632...` then received final PASS.
At that head, `go test -race -count=1 -v ./internal/terminal ./contracts` passed and full
`make verify` passed: 1,156 Python tests, one documented sibling-org digest skip, distribution
verification, and every Go package.

This branch is committed but not pushed, has no PR, and is not merged. Its local worktree is
`/private/tmp/runtime-tmux-id-a`. The branch ref lives in the runtime repository even if the
temporary worktree disappears.

### 3.2 Implementation SOW chain

Local org branch `stream/tmux-id-a/sow-01` is clean at:

`040708b172a845c1630a4a8330fe029aca682ebd`

It contains six append-only SOWs under `projects/zero-employee/sow/tmux-id-a/`, one for the initial
slice and five transparent correction/closeout records. The latest SOW is:

`tmux-id-a-SOW-06-window-validation-documentation-correction.md`

The exact latest file passes the ZEO SOW linter. This branch is committed but not pushed and has no
PR. Its current worktree is `/private/tmp/org-tmux-id-a`.

### 3.3 Promoted Operator charter

Local org branch `stream/tmux-seat-identity/intake-01` is clean at:

`49f0de95021af3b37c4ea62ed77ebf996c1ddf83`

It contains the promoted intake, grounded proposal, and generated charter:

`projects/zero-employee/sow/tmux-seat-identity-runtime/`
`tmux-seat-identity-runtime-SOW-01-truthful-tmux-seat-adoption-and.md`

The charter covers the complete program: truthful adoption, credential observations, child
activation receipts, hardened API/SSH/HTTPS/commit identity, crash-recoverable topology
provisioning, controlled actor cutover, approved credential storage, and bridge retirement only
after parity. The org `make verify` gate passed with 88 tests plus envelope, mirror, identity,
doctrine, and changed-file checks.

The intake promoter initially emitted `example-org/*` repository placeholders despite passing its
own lint. Because the generated SOW was uncommitted and unconsumed, those two identity fields were
corrected before commit. The underlying generator drift remains open. This branch is committed but
not pushed and has no PR. Its worktree is `/private/tmp/org-tmux-seat-identity-intake`.

## 4. What remains open

### P0 — establish a correctly bound successor

The incoming Principal must start in the intended ZEO Runtime Principal pane from a shell that has
successfully loaded `~/.config/zeo-tmux-seats/activate.zsh`. It must independently prove:

- tmux session/window/pane tag is the intended ZEO Runtime Principal endpoint;
- `ZEO_TMUX_SEAT=principal` and `ZEO_TMUX_ACCOUNT=profrod-principal` are present in the child;
- `gh api --hostname github.com user` resolves to `profrod-principal/325801611`; and
- the current Git author/committer policy is explicit and not inferred from authentication.

If Codex is already foregrounded, do not inject shell commands into its prompt. Stop cleanly,
activate at an idle shell, then launch a completely fresh instance. Pane focus is insufficient.

### P0 — preserve and publish local accepted work

All three branches above are local-only. The successor must verify their exact refs and worktree
cleanliness before any rebase. It must not squash away the implementation's QA correction history
or silently combine the charter branch and implementation-report branch. Principal decides and
commissions; Master or an explicitly chartered stream owns runtime branch publication and PR
delivery. Protected main remains untouched until the normal exact-head review and merge ritual.

### P0 — restore Master and Sparring through controlled cutover

The Operator reports Master and Sparring offline. Historical registry occupancy is not a release,
and idle zsh panes are not staffed seats. Do not infer vacancy or reuse `zem7`, `zes6`, or `zes7`
without retrieving the full registry and handover chains. The new dedicated profiles are:

- Master: `matorclawson`;
- Sparring: `profrod-sparring`;
- Principal: `profrod-principal`; and
- Steward: intentionally disabled.

Increment A only observes/adopts infrastructure. It does not launch actors or authorize effects.
The successor should use the bridge only as the preserved transition mechanism, then commission
the next runtime slice: secret-free CredentialProfile references, typed VerificationObservations,
and a nonce-bound child activation receipt tied to terminal generation, process start, seat/profile
digest, expected account, transport checks, freshness, and runtime release.

### P1 — bridge hardening and retirement gates

The installed 460-line bridge remains the only operational seat/profile selector and must not be
retired yet. Audit found:

- tags do not prove running-process activation;
- inherited Git URL rewrites or credential-bearing URLs can bypass the intended HTTPS helper;
- install rollback is exception-scoped, not interruption-safe or durably recoverable;
- installed file, executable, SSH-config, key, and profile identity are not fully revalidated at
  every use;
- partial project creation is retained safely but wedges retry because no resume/repair verb exists;
- new shells fail closed during provider outages, while old shells can remain stale indefinitely;
- credential storage was reported as plaintext with restrictive filesystem modes, not proven
  Keychain custody; and
- obsolete `TMUX_SESSION_NAME` hooks and two-account presentation remain in `.tmux.conf`.

Bridge retirement requires maintained source and tests, nonce-bound activation truth, all four Git
identity paths, crash recovery, one real canary, controlled cutover, and an accepted rollback path.

### P1 — adjacent live runtime defects

Current runtime main still contains an APP-LIVE0 candidate-policy defect: the candidate compares
policy-value digests but does not bind the expected ruleset identity. A same-repository ruleset with
the same seven policy values can replace the expected ruleset and still emit `FRESH`. Independent
QA recorded this at org commit `ba3a77dbdbcb78416c09f1e79a6f5bce03669856` and org PR #575.
Do not let the accepted terminal slice erase this queued finding.

The cold-start containment repair and corpus `make verify` target have landed on current main. The
promoter's repository-placeholder behavior proves that corpus tooling is not fully closed.

## 5. Resource and deviation inventory

- Current shared org checkout is clean but remains on stale branch
  `principal/zap3/zeo-operator-dogfood-handover-20260906` at `9185cf33`; do not author there.
- Runtime implementation, SOW, intake, and this handover each have isolated worktrees and local
  branch refs. No cleanup is authorized.
- The installed bridge audit accidentally created regenerable cache file
  `/Users/rodbot/.local/bin/__pycache__/zeo-tmux-seats.cpython-314.pyc`, 31,322 bytes, mode 0600.
  It was not removed because deletion was not authorized and the bridge does not reference it.
- A production daemon and a canary daemon were previously reported live; their last observed PIDs
  were 22705 and 11318. This handover did not revalidate, signal, restart, or stop them. The
  successor must reobserve them before making any claim.
- Increment A's remaining declared blind spots are: no live tmux execution by the runtime package,
  no portable owner/UID policy for the terminal journal root, and no deterministic fault injection
  of the hard-link `EEXIST` race branch. These do not negate its accepted bounded scope.

## 6. Must not restart or infer

- Do not rebuild TMUX-ID-A from memory; use exact runtime commit `e0949632...`.
- Do not repeat already-resolved QA loops unless bytes change; read the six SOWs for why each repair
  exists.
- Do not treat a tag, title, pane index, current directory, process name, profile path, environment
  label, or successful authentication as organizational authority.
- Do not signal, restart, inject into, delete, relabel, or adopt control of existing panes during
  read-only inspection.
- Do not enable Steward or substitute another seat's profile.
- Do not retire the bridge or stale tmux hooks before runtime parity and recovery are accepted.
- Do not push runtime code from Principal, self-review it, merge it, or bypass protected-trunk
  ritual.
- Do not silently release legacy Master/Sparring rows because the Operator reports the actors
  offline; occupancy, liveness, endpoint reachability, and authority are separate facts.
- Do not expose device codes, tokens, `hosts.yml`, credential values, or private-key paths in
  prompts, fixtures, logs, receipts, or the corpus.
- Do not clean historical branches, worktrees, the derived Python cache, or daemon state during
  successor boot.

## 7. First three acts for the successor

1. Read `handover.yaml`, `manifest.sha256`, and this orientation to EOF. Recompute the manifest;
   verify the four local branch heads and clean worktrees; re-fetch org/runtime mains, open PRs,
   registry occupancy, bridge hash/profile checks, pane topology, and daemon state. File a
   ResumeReceipt with every discrepancy and the measured orientation interval.
2. Prove the fresh Principal pane, process, dedicated GitHub identity, and explicit Git author
   policy. Derive the next never-used Principal handle only at claim time. Preserve the outgoing
   zep5 binding until the ResumeReceipt and cutover are accepted.
3. Commission publication and exact-head review of the accepted TMUX-ID-A runtime branch and the
   two org branches. Then charter increment B for CredentialProfile, VerificationObservation, and
   nonce-bound activation receipts. Use that path to restore Master and Sparring without treating
   terminal metadata or authentication as authority.

The successor continues the runtime-recovery and GitHub-deluge program. It does not begin by
rewriting the bridge, deleting resources, merging local branches, or declaring seats active.
