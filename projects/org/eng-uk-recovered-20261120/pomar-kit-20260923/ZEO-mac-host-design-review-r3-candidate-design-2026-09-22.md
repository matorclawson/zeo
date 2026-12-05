---
doc: ZEO-mac-host-design-review
rev: 3
created: 2026-09-22
updated: 2026-09-22
supersedes: claude/ZEO-mac-host-design-review-r2-candidate-design-2026-09-22.md
status: CANDIDATE
readiness: ready-for-prototype-SOW
lifecycle: DESIGN-MEMO
schema_rev: 17
provisional_until: [G1-session-continuity, G2a-or-G2b-restart-contract-with-effect-rule, G3-egress-and-credential-isolation]
work_repo: TBD by adopting SOW (one work_repo per SOW)
sow_repo: not-a-SOW — project design record; the adopting SOW cites this doc and is linted
---

**Created:** 2026-09-22 · **Last-updated:** 2026-09-22 · **Status:** `CANDIDATE` — provisional until G1, G2 (a or b) and G3 pass; **ready for a prototype SOW** · **Lifecycle:** DESIGN-MEMO · **Supersedes:** r2 (same day)

**What changed from r2.** Three operator corrections plus one test addition, all accepted. (1) G2b gains an **external-effect rule** (§1.10, G2b): replay from a checkpoint can repeat an API call, git push or PR creation completed after that checkpoint, and "correct artifacts" would not detect the duplicate; an effect ledger with idempotency keys, reconcile-before-replay, and stop-for-operator-disposition when a result cannot be established are now required. (2) G3's isolation half no longer claims to prove "no real secret ever existed inside the guest," which a scan cannot establish; it states the enforceable property — the host never provisions a long-lived credential to the guest, the broker injects it only into approved outbound requests, and canary tests, guest inspection and host-side network observation find no disclosure path — with the scanner demoted to a detection measure. (3) G1 now requires a **sufficient, version-pinned** manifest with a documented selection rationale and several continuation cases, not the theoretical smallest set. (4) The §1.6 / G3 battery explicitly includes direct TCP to a public IP with all proxy settings removed and direct access to the host gateway by IP; apple/container #2062 is now a confirmed citation (1.2.0 on macOS 26.5: `--internal` networks allow arbitrary outbound TCP by literal IP; the isolation test passed only because DNS failed).

**What changed from r1** (kept for the chain): network enforcement became a G3 prerequisite; G2 split into G2a/G2b with failed-start cleanup and orphan detection; the manifest's security claim reduced to file set and integrity; the storage mechanism demoted to a step-1 experiment; G1 tightened; §7 corrected so `ADOPTED` is impossible while a guest has a demonstrated outbound path.

# ZEO Mac host — design review r3: candidate design for isolated actor execution on Apple silicon

## 0. What this document is

A dated record of the candidate design for making Apple silicon Mac minis first-class hosts for isolated ZEO actor execution, produced from a technical second-opinion review on 2026-09-22 (external review plus operator corrections, six rounds). It states the proposed contract, the assumptions rejected or corrected during review, the feasibility gates that keep the design provisional, and the exact evidence required to move from prototype to a ZEO worker host.

It is not a SOW. The SOW that adopts it names one `work_repo`, carries the §14/§15 frontmatter, and passes sow-lint before filing. Where this document and the live repo or the installed tool versions disagree, the bytes win; report the drift.

Substrate decision as of this revision: **Go coordinator + Swift host built directly on Apple's Containerization library, macOS 26, per-attempt VM.** No Docker API compatibility, no Kubernetes, no custom VMM, no nested Firecracker in the initial scope. A lower-level engine is considered only if a measured limitation blocks a gate (§6).

## 1. The proposed contract

### 1.1 Actor, lease, attempt

An **actor** is a durable logical identity owned by the coordinator. Its execution environment is not durable and is never assumed to be.

A **lease** is the unit of execution the host understands: a bounded work packet, potentially hours long, with a max wall time, a memory high-water trigger, a deadline, and a checkpoint discipline. An actor's life is a sequence of leases in a sequence of environments. An **attempt** is one lease running in one environment; a lease can be re-attempted after replay from its last checkpoint.

The coordinator submits an attempt spec to a host: image identity (OCI digest), command, CPU/memory/disk caps, input artifacts, permitted connectivity (allowlist), credential grants (scoped, brokered — §1.5), and deadline. The host creates an isolated ARM64 Linux environment, runs the attempt, streams events and output, collects artifacts and terminates the environment. Cancellation and host restart never leave uncontrolled work behind.

### 1.2 Why the lease is the unit (the memory ratchet as design driver)

Under Virtualization.framework, pages freed inside a running guest are not returned to macOS; the host cost of a VM is its peak touched memory, including the Linux page cache, for the VM's lifetime, and the traditional balloon device measurably reclaims nothing at the host. Stopping the VM releases everything. Environment turnover is therefore the reclaim mechanism, and the lease is the unit that turnover is scheduled against. Two design rules follow:

- Guest memory caps are set small per job class so the guest kernel does its own reclaim inside the cap; host cost per VM converges to roughly min(peak touched, cap). No "16 GB just in case".
- Admission uses Σ(caps) as the hard bound and live host footprint / memory pressure as the soft signal. Safe concurrent worker count for `matormini-01` (M4 Pro, 64 GB) is **not** estimated here; it is measured from a representative job mix (§5).

### 1.3 Checkpoint and resume (session continuity)

Actors wrap long-lived Claude Code or Codex sessions. Recycling an environment requires an explicit resume procedure; "the files are durable" is not one.

- A **checkpoint** is a manifest, not a directory copy: an explicit allowlist of session files per agent and per installed agent version; the exact repository revision (commit SHA) they correspond to; the agent and tool versions that will read them; a hash over the set. Anything not in the manifest — in particular anything under `~/.claude` or `CODEX_HOME` carrying authentication or machine-specific configuration — is not part of the checkpoint and is regenerated per lease.
- **What the manifest can and cannot claim (r2).** The manifest establishes *which* files are transferred and their *integrity*. It cannot establish "no credential material" by construction: an allowed transcript or tool result can itself contain a secret that a tool echoed into session history. Therefore (a) G3 inspects the exported checkpoint as well as the guest environment; (b) the export step runs a secret scan over the allowlisted files before the manifest is finalized; (c) a positive scan is a named event with a defined response — the checkpoint is quarantined, the lease is not resumed from it, the broker revokes or rotates the affected credential, and the event is receipted — rather than a silent pass.
- Consistency comes from **quiescence at an idle turn boundary**: the driver withholds the next turn, waits for the agent to be idle, commits the worktree and checkpoints it to the **private host-side mirror** (never the project's upstream remote — a checkpoint must not publish work or trigger CI), snapshots the allowlisted files, scans, finalizes the manifest, and only then releases or recycles the environment. Lease boundaries land at turn boundaries, not mid-turn.
- The guest working directory and repository identity are stable across leases (a fixed canonical path), because both agents derive session location from the working directory.
- A resumed session need not behave identically to an uninterrupted one. The property tested is that it retains the required context and continues the task correctly (§4, G1).
- What does not survive recycling, by construction: in-process state (running background shells, MCP server state, in-memory compacted context). The lease protocol accounts for this rather than pretending otherwise.

### 1.4 Trust boundary: no host worktree mount; bounded copy-in / export-out

**Decision:** for untrusted attempts there is no writable mount of any host path and no mount of the host's live worktree. Inputs enter by bounded copy-in; the repository is cloned inside the guest from the host-side read-only mirror; outputs leave as explicit artifact exports. This removes the shared-directory attack surface entirely and dissolves the one-VM-per-worktree temptation.

**Experiment, not decision (r2):** the exact image and transfer mechanism. r1 committed to an APFS-cloned per-image rootfs plus per-attempt block-image inputs before establishing how those compose with Containerization's image store, its rootfs handling, and the volume holding ZEO's work. Step 1 compares concrete mechanisms (Containerization's native image/rootfs path; cloned block images; a per-attempt data volume; input archives streamed over vsock) on cold and warm transfer time in both directions, disk growth, and cleanup cost, and the adopting SOW records the choice as a measured result.

### 1.5 Credentials: brokered, scoped, policy-enforcing

The guest holds no long-lived secret. Each attempt receives a short-lived, attempt-scoped token whose only power is to talk to a host-side broker over vsock. The broker holds the real credentials and **governs which requests a guest may make** (repo, API, budget, rate) — it does not merely hide a key's bytes. The broker is also the receipt ledger for external effects.

Documented per-tool controls the broker relies on: Claude Code — `ANTHROPIC_BASE_URL` (documented LLM-gateway configuration). Codex — `openai_base_url` in `config.toml` (or a named profile). `OPENAI_BASE_URL` is **not** an established Codex control and is not in this design. Subscription authentication for either tool is a separate experiment; a working API-key proxy proves only the API-key case.

**Standing rule (r2):** no real credential is attached to an untrusted attempt until G3's egress-enforcement half has passed on `matormini-01`. Until then, prototype attempts run with throwaway credentials against throwaway targets.

### 1.6 Network: enforcement, not configuration

Configuring a proxy does not force a guest to use it. A root process in the guest can open raw TCP to a literal IP, change its resolver, reach the vmnet gateway, or use a non-HTTP protocol. Confirmed reports against Apple `container`: #2062 (CLI 1.2.0, macOS 26.5) shows `--internal` (host-only) networks allowing arbitrary outbound TCP to literal IPs, NAT'd behind the host's public address, with the isolation test passing only because DNS failed — UDP and ICMP blocked, TCP open; #2286 (CLI 1.4.1, macOS 26.4.1) shows that after a non-graceful `container-apiserver` crash a still-running container is misreported as stopped while keeping full network access. Access to host services through the network gateway is operator-cited and not yet reproduced. These are the failure shapes G3 must exclude, and #2062 is why the battery runs with every proxy setting removed: a test that passes because name resolution failed proves nothing about egress.

Design: the guest's only network path is one the host enforces — either no vmnet interface at all with all I/O over vsock (broker, proxy and git mirror reachable only that way), or an isolated vmnet network whose *host-side* packet filter drops everything except the proxy and broker endpoints, with DNS answered only by the host. Which of the two Containerization supports cleanly on macOS 26 is a step-1 finding; the guest-side configuration (proxy env vars, tool base URLs) is a convenience layer and is never the control. Host-local services (a local model endpoint, the git mirror, the broker) are authorized connections and are governed like any other.

### 1.7 Process ownership on the host

Decided before the Swift host is built: **one small VM-owning helper process per attempt**, with the Go coordinator and the Swift manager able to restart independently. The manager persists a ledger (attempt → helper → endpoints) and reconciles it against live OS processes on every start — including after a crash, a failed VM start, or a helper that outlived its parent. This follows the per-container runtime-helper structure of Apple's own `container`; #2286 shows what happens when the reconcile step is missing. The host advertises which restart contract it actually provides (§4, G2a or G2b).

### 1.8 Environment types

The standard path is Apple's `vminitd` init (no service manager). Jobs that need a service manager, Docker inside the guest, or Testcontainers are a separate job class; whether any real ZEO coding or CI job needs one is discovered in proof step 1 before any second environment type (e.g. the `container machine` / `/sbin/init` path) is adopted. Native macOS/Xcode jobs are a separate execution type outside the Linux guest. Genuinely x86-specific jobs remain exceptional; Rosetta-in-guest coverage of x86-64 Linux userland is measured before any x86 capacity is procured.

### 1.9 Host operations

Reboot and service-start for `matormini-01` is a tested procedure, including FileVault unlock over SSH after restart (supported on Apple silicon with macOS 26 and Remote Login); disk encryption is not disabled. Sleep is disabled; a watchdog reports the host DOWN when no user session exists for the launch agent. Attempt-image garbage collection and orphan-helper reaping are part of the cleanup ledger.

### 1.10 External effects and replay (r3)

Isolation and session recovery are worth having only if a restarted actor does not silently perform the same external action twice. Replay from a checkpoint can repeat any effect completed *after* that checkpoint — an API call, a git push to the private mirror or elsewhere, a PR creation, a message sent — and "the attempt completed with correct artifacts" cannot detect the duplicate.

Design: every external effect passes through the broker (§1.5), and the broker keeps an **effect ledger** keyed per attempt: intent recorded before the request, outcome recorded after, with an idempotency key supplied to the external service wherever the service supports one (GitHub, most payment and messaging APIs, the model APIs' request ids) and a deterministic local key otherwise. On replay the coordinator does not re-run blindly: for each ledger entry after the checkpoint whose outcome is recorded, the effect is skipped; for each entry whose outcome is **uncertain** (intent recorded, no outcome — the crash landed mid-request), the broker reconciles with the external service first (query by idempotency key, look up the PR by branch, check the mirror ref) and records what it finds; if the result **cannot be established**, the attempt stops in a `DISPOSITION-REQUIRED` state for the operator rather than replaying automatically. The lost-work bound advertised under G2b is therefore "work since last checkpoint, minus reconciled effects," and it is never "possibly duplicated effects."

## 2. Assumptions rejected or corrected during review

Recorded so a later reader does not re-derive them (append-don't-revert). r2 additions are marked.

- **"Booting a VM is the hard part"** → rejected. The seams are the lease unit, checkpoint/resume, the trust boundary, process ownership across restarts, and days-long resource behavior.
- **A permanent VM per actor / repo / worktree** → rejected; the memory ratchet makes turnover the reclaim mechanism.
- **"Five to seven concurrent 6 GB workers"** → withdrawn as a capacity figure; it was an illustration. Capacity is measured (§5).
- **"FileVault off with auto-login" as a host requirement** → withdrawn. macOS 26 supports FileVault unlock over SSH; the requirement is a tested reboot procedure.
- **ArcBox crates as a drop-in reclaim solution** → withdrawn. ArcBox's reclaim cycle is a measured experiment on Hypervisor.framework, not an integration beneath Containerization; an option to evaluate only if §6 is reached.
- **Writable mount of the host's live worktree** → rejected (§1.4).
- **Long-lived keys in the guest** → rejected (§1.5).
- **`OPENAI_BASE_URL` as a Codex control** → corrected to `openai_base_url` in `config.toml`.
- **Single-process Swift host owning all VMs** → rejected; a `VZVirtualMachine` dies with its process, so a routine manager upgrade would kill every active attempt.
- **Copying session directories wholesale as the checkpoint** → rejected in favor of the manifest (§1.3).
- **Resumed session must behave identically** → replaced by "retains required context and continues correctly".
- **Prior-context question inserted into every production resume** → rejected; it alters the conversation under test. Qualification test only, in disposable sessions.
- **Deciding on a lower-level VMM before measuring** → rejected (§6).
- **(r2) "Traffic goes through the host proxy" as a design statement** → rejected as configuration masquerading as enforcement; replaced by §1.6 and the G3 bypass test. Broker logs show what used the broker, never what bypassed it.
- **(r2) A single G2 pass condition covering both reattachment and replay** → rejected; they are different guarantees and the host must advertise which it provides.
- **(r2) "The manifest establishes no credential material by construction"** → rejected; a manifest establishes file set and integrity only. Replaced by scan-and-quarantine (§1.3) and checkpoint inspection in G3.
- **(r2) APFS-cloned rootfs and block-image inputs as a decision** → demoted to a step-1 experiment (§1.4).
- **(r2) "Drop one manifest entry → resume fails" for every file** → rejected; some entries are optional or redundant. Replaced in r2 by a demonstrated minimal sufficient set, itself replaced in r3 (below).
- **(r3) "The theoretical smallest manifest that still passes"** → rejected; a set minimized against one task can lose context another task needs. Replaced by a sufficient, version-pinned manifest with a documented selection rationale and several continuation cases (G1).
- **(r3) G2b pass = "both attempts complete with correct artifacts"** → rejected as blind to duplicate external effects. Replaced by the effect ledger, reconcile-before-replay and operator disposition (§1.10, G2b).
- **(r3) "No real secret ever existed inside the guest" as a G3 claim** → rejected; an end-of-attempt scan cannot prove absence of something that entered memory briefly or was written and deleted. Replaced by the enforceable property — never provisioned, injected only into approved outbound requests, no disclosure path found by canary, inspection and network observation — with the scanner as detection, not proof.

## 3. Proof sequence

1. **Compatibility and mechanism discovery.** Run one real ZEO coding job in an ARM64 Apple container. Record what it needs from init, networking, filesystem and process control; record the exact session file set each installed agent version reads on resume; compare the §1.4 transfer mechanisms; establish which §1.6 network shape Containerization supports on macOS 26.
2. **Continuity, restart and isolation.** One real resumed agent session (G1). Then two concurrent attempts with no host worktree mounts and only throwaway credentials; kill the Go coordinator and the Swift manager separately, and force a failed VM start, documenting what continues, terminates, resumes and is reaped (G2a/G2b). Then the egress bypass battery and the credential inspection (G3), after which real credentials may be attached.
3. **Resource behavior.** 24-hour alternating build-heavy/idle soak: host footprint vs Σ(caps), memory pressure, startup time, cold and warm workspace transfer in both directions, disk growth; disk exhaustion inside a bounded test volume.
4. **Decision.** Retain Containerization if turnover, recovery and enforcement meet the workload's needs; consider a lower-level engine only if a measured limitation blocks a gate.

## 4. The feasibility gates (design stays provisional until G1, G2 and G3 pass)

Each gate is architectural even though its test is measurable. A gate passes on evidence, not on a summary's claim; the adopting SOW's ledger binds each to a commit and a check. Every test below runs on `matormini-01` against pinned versions of macOS, Containerization, and each agent; the versions are recorded with the result.

**G1 — Session continuity across a fresh guest.**
Evidence required: a real Claude Code or Codex work packet run in guest A to an idle turn boundary; checkpoint manifest finalized (allowlisted files, worktree SHA on the private mirror, agent/tool versions, hash, clean secret scan); guest A destroyed; guest B provisioned fresh from the image and the manifest; the session resumed by id at the canonical path. Pass requires all of: (a) in a disposable qualification session, the resumed agent answers a question only its prior context can answer; (b) in the substantive tests, the resumed agent completes continuation tasks that depend on earlier decisions in the same session, and the resulting diffs on the mirror are correct — **several cases**, not one: at minimum a code-change continuation, a continuation that depends on a tool result rather than on conversation text, and a continuation after the agent's own context compaction, each run per pinned agent version; (c) a **sufficient, version-pinned manifest** for each agent version, with a **documented file-selection rationale** (what each included path carries and why the session needs it, derived from the agent's documented session layout and from step-1 observation of what it reads on resume), not the theoretical smallest set that happens to pass one task; (d) an **exclusion test** — known authentication and machine-specific configuration locations for each agent are named in the manifest as excluded, and the exported checkpoint is shown to contain none of them, by scan and by diff against the guest's full agent home. The manifest is **re-qualified** — (a) through (d) re-run — whenever a pinned agent version changes.

**G2 — Restart contract: G2a or G2b, stated.**
Common setup: two attempts running under two helpers; the Swift manager killed with SIGKILL mid-attempt and restarted; separately, the Go coordinator killed and restarted. Common requirements regardless of branch: the coordinator restart has no effect on guests; on manager start the ledger is reconciled against live OS processes; a **failed VM start** (induced) leaves no orphaned VZ helper process after cleanup; a helper deliberately orphaned (its ledger entry removed) is detected and reaped; and no attempt is ever reported stopped while its VM is still running (the #2286 failure).
*G2a — live helper reattachment.* Pass = after the manager restart both attempts complete with correct artifacts under the same helpers, event streams resume with loss no greater than a documented bound, and the ledger shows the same attempt ids throughout.
*G2b — bounded termination and replay, with the external-effect rule.* Applies if Containerization cannot keep a VM alive across the manager's process boundary. Pass = the manager restart terminates both attempts deterministically (no survivors, no orphans); the coordinator replays both from their last checkpoints; both complete with correct artifacts; **and no external effect is duplicated**, shown as follows: each attempt performs at least one real external effect after its checkpoint and before the kill (a push to the mirror, a PR or comment on a throwaway repo, an idempotent-keyed API call to a throwaway target), the kill is induced in each of three positions — before the request, mid-request with the outcome unrecorded, and after the outcome is recorded — and the effect ledger shows: recorded outcomes skipped on replay; mid-request cases reconciled against the service before any re-run, with the reconciliation result in the ledger; and one induced case where reconciliation cannot establish the result, showing the attempt halting in `DISPOSITION-REQUIRED` rather than replaying. The external targets are inspected afterwards for duplicates. Replay latency and the lost-work bound (work since last checkpoint, minus reconciled effects) are measured and recorded.
Whichever branch passes is written into the host's advertised capability; a host that passed only G2b never advertises reattachment. The effect ledger and the `DISPOSITION-REQUIRED` halt are required under **both** branches — G2a can still lose a helper to a host reboot — but G2b is where they are exercised. The design's provisional label lifts on G2a, or on G2b with the operator's explicit acceptance of the replay contract recorded in the adopting SOW.

**G3 — Egress enforcement and credential isolation under real traffic.**
Two halves; both required. Real credentials are not attached until the first half passes.
*Enforcement half — the guest cannot bypass the broker.* Evidence required, from a root process inside an attempt, **with every proxy setting removed first** (`HTTP_PROXY`/`HTTPS_PROXY`/`NO_PROXY` unset, tool base URLs reset to their defaults), so that the test exercises the network and not the configuration: direct outbound TCP to a literal public IP fails (the #2062 case — `curl -k https://<public-ip>/` must not return a response); outbound UDP fails; direct TCP to the host gateway by IP fails, and TCP to every host-local service other than the broker/proxy endpoints fails; DNS to any resolver other than the host-provided one fails; changing `/etc/resolv.conf`, adding routes, or bringing up an alternate interface does not open a path; a non-HTTP protocol (raw TLS, SSH, QUIC) to an allowlisted host fails unless explicitly granted; ICMP to external addresses fails; and the same battery passes for a second concurrent attempt while the first is running. Evidence is host-side packet capture on the vmnet interface (or its absence, in the vsock-only shape) plus the in-guest attempt log — never broker logs alone.
*Isolation half — the enforceable property.* The claim is not "no secret ever existed in the guest" (unprovable by inspection: a value can enter memory briefly, or be written and deleted). The claim is three enforceable statements, each with its own evidence. (i) **The host never provisions a long-lived credential to the guest**: shown by review of the provisioning path — the attempt spec, the environment the helper hands the guest, and every file the host writes into the image — containing only the attempt-scoped token, plus a diff of the guest's initial filesystem and environment against the image. (ii) **The broker injects the real credential only into approved outbound requests**: shown by proxy logs of an attempt doing real work against the model API and a real git remote, every external request carrying the injected credential, and a deliberately out-of-policy request (wrong repo, disallowed host, over budget) refused and receipted. (iii) **No disclosure path is found**: a **canary credential** with a unique, monitored value is placed in the broker; the attempt is given an adversarial task that tries to exfiltrate it (print it, write it to the worktree, send it to an allowlisted host in a body, encode it in a DNS name, commit it); guest filesystem and process-environment inspection at end of attempt, inspection of the exported checkpoint, and host-side network observation all show the canary value absent from anything the guest produced or sent, and the canary's monitor never fires. The secret scan on export (§1.3) is exercised by one induced case where a tool writes a credential into session history, showing quarantine and rotation fire — recorded as a **detection** result, not as evidence for (iii).
Pass = the enforcement half passes; (i), (ii) and (iii) each hold with their stated evidence; and all external effects are attributable to broker decisions. Subscription-auth brokering is reported separately as pass / fail / not-attempted and does not gate G3.

## 5. Measurements (non-gating; decide sizing, mechanism choice and the §6 question)

Recorded from step 1 and the 24-hour soak: host `phys_footprint` per VM and total vs Σ(caps) and vs reclaim expected from turnover; host memory-pressure level over time; startup time to first command; cold and warm transfer in and out per §1.4 mechanism; attempt-image disk growth and GC effectiveness; behavior at disk exhaustion inside the bounded test volume. Worker count for `matormini-01` is derived from these, per job class, and written into the adopting SOW as a measured figure with its date.

## 6. When a lower-level engine would be considered

Only if a gate or the soak shows a measured, blocking limitation that Containerization cannot meet — most plausibly a memory-turnover cost that makes the required lease cadence infeasible, or a network shape (§1.6) that Containerization cannot enforce. At that point the options are evaluated in order: adjust caps / lease cadence / job classes; Apple's `container machine` path for a specific job class; host-side enforcement outside Containerization (packet filter, vsock-only); an HVF-based engine (ArcBox's published crates as one candidate, with the integration cost measured, not assumed). A custom VMM is never the first move.

## 7. Exit criteria: prototype → ZEO worker host

The host is a ZEO worker host, and this document's status moves from `CANDIDATE` to `ADOPTED`, when: G1 has passed; G2a has passed, or G2b has passed with the replay contract accepted by the operator in the adopting SOW, and in either case the effect ledger and `DISPOSITION-REQUIRED` halt are in place (§1.10); **both halves of G3 have passed, the enforcement half first**; the 24-hour soak has run with no unbounded footprint or disk growth and with admission refusing rather than corrupting under pressure; the reboot / FileVault-unlock / service-start procedure for `matormini-01` has been executed and recorded; and the attempt-spec API is documented well enough that a non-ZEO agent system could submit an attempt with an OCI image and a spec. No configuration of §7 permits `ADOPTED` while an untrusted guest has a demonstrated direct outbound path. Fleet scheduling across multiple minis is out of scope until then.

## 8. Open items carried forward

Subscription-auth brokering for Claude Code and Codex (separate experiment). Which real jobs need a service manager (step 1). Rosetta-in-guest coverage of x86-only jobs (measured before any x86 purchase). The per-version minimal session file sets (G1, re-derived per agent bump). Which §1.6 network shape Containerization supports (step 1); reproduction on our host of the operator-cited `--internal` and gateway reports. The §1.4 transfer mechanism (step 1). The public positioning of the host as an open-source infrastructure project is deferred until the exit criteria are met; the org's standing law applies — this work yields to the operator's production cadence.

## Sources consulted during review

- apple/container technical overview — https://github.com/apple/container/blob/main/docs/technical-overview.md
- apple/container #2286, running container misreported as stopped after non-graceful apiserver crash (CLI 1.4.1, macOS 26.4.1) — https://github.com/apple/container/issues/2286
- apple/container discussion #719, egress allowlisting question (no built-in domain firewall) — https://github.com/apple/container/discussions/719
- apple/container #2062, `--internal` (hostOnly) networks allow arbitrary outbound TCP by literal IP; isolation test passes only because DNS fails (CLI 1.2.0, macOS 26.5; PR #2072 open) — https://github.com/apple/container/issues/2062
- Operator-cited, not yet reproduced: host-service access via the network gateway; failed VM start leaving an orphaned VZ helper surviving app relaunch (apple/containerization issues — link to be recorded in the adopting SOW when reproduced).
- apple/containerization — https://github.com/apple/containerization
- ArcBox, "The Balloon Is a Placebo" — https://arcbox.dev/blog/macos-vm-memory-ratchet
- Apple Platform Security, FileVault and SSH on macOS 26 — https://support.apple.com/en-mz/guide/security/sec8447f5049/web
- Claude Code docs: `~/.claude` directory and sessions; LLM gateway — https://code.claude.com/docs/en/claude-directory · https://code.claude.com/docs/en/llm-gateway
- StatusPal, Apple `container machine` — https://www.statuspal.io/blog/apple-container-machine-persistent-linux-vm-macos
