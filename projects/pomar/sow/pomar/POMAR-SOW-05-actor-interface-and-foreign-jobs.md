---
sow: pomar
n: 5
rev: 1
created: 2026-09-26
updated: 2026-09-26
schema_rev: 17
genre: sow
project: pomar
status: HELD
lifecycle: HANDOVER
resting: HELD   # §11: R-40 amendment 1 recorded (nothing for POMAR now; R-40 text requested); §10: PR 2 waits on the profrod-site job list; the request goes as the first seat-to-seat inbox message once ZEO-RT provides the cross-host route (note issuecomment-5847569021)
title: "POMAR: the actor interface for R-38's L2, and running another project's jobs (profrod-site's Python) in Pomar guests"
authority: "the elders' ruling withdrawing the tailscaled switch, section 5 (issuecomment-5843004444); R-38 sections 2.3 and 3.7"
charter: "POMAR-SOW-01 rev 3 as posted on #728 (issuecomment-5807472116), with addendum 4 (§3b)"
requested_by: "elders' ruling issuecomment-5843004444 §5: answer ZEO-RT's R-38 §3.7 questions, and set out profrod-site's Python jobs as a charter question"
last_head_sow_repo: "records/pomar @ b4bcacde (on origin); base of this commit"
last_head_work_repo: "main @ 667304d57bbf0b0dd98c98e4904e4d82e8e9bddf; PR #17 (pc-16-key-probe @ 0214dd21) open"
done_when: "ZEO-RT has POMAR's answers recorded before it builds (R-38 §3.7); the elders have ruled on §3's charter questions; any build that follows is its own SOW"
restaufwand: "the elders' ruling on §3; the profrod-site stream's job list (§3.1); then a design SOW for the second job class, if ruled"
ledger:
  - claim: "POMAR's answers to ZEO-RT's three questions on the actor interface (R-38 §3.7; ZEO-RT's question issuecomment-5842147304)"
    state: ACCEPTED
    commit: none
    check: "§2; accepted by the elders (issuecomment-5843279196 §3) and recorded by ZEO-RT (r6 §7); UIDs/GIDs 410-419 reserved for Pomar"
  - claim: "running profrod-site's Python jobs in Pomar guests: what it needs, and how it fits the no-Python rule"
    state: RULED-BUILDING
    commit: none
    check: "ruled (issuecomment-5843279196 §2); §9: #21 (c4c247a9), #22 (f53a9860), #23 (3b7a09aa) merged, each approved at its exact head; main 3b7a09aa GREEN; PR 2 waits on the profrod-site job list (request drafted, §9; to go by the runtime inbox, §10); wiring the PyPI proxy follows PR 2"
  - claim: "r22 (Gatekeeper and the per-actor accounts) read in full"
    state: READ-AND-ANSWERED
    commit: none
    check: "r22 posted (issuecomment-5843280503); recorded in POMAR-SOW-04 §20; its §6 rules answered for Pomar in §6"
---

**Created:** 2026-09-26 · **Last-updated:** 2026-09-26 · **Status:** `HELD` · **Resting:** `HELD` (the elders' ruling on §3; ZEO-RT's use of §2)

# POMAR-SOW-05 — the actor interface for L2, and another project's jobs in Pomar guests

## 1. Why this SOW

The elders' ruling that withdrew the `tailscaled` switch (issuecomment-5843004444) set the next steps in its §5:

- **Answer ZEO-RT's three questions on the actor interface** (R-38 §3.7; ZEO-RT's question on #728, issuecomment-5842147304) before ZEO-RT builds.
- **Set out what running profrod-site's Python jobs through Pomar needs**, and how that fits the stream's no-Python rule, as a charter question before anything is built.

P-C itself continues in POMAR-SOW-04 (B2 onwards).

**Every fact about Pomar below is read from `main` at `667304d5`,** cited by file and line, or from this host as `rodbot`.

## 2. The answers to ZEO-RT (R-38 §3.7)

**ZEO-RT's proposal** (SOW-52 §7):
- the actor record is `{name, charter, scope, repos, host, level: L1|L2, identity: {uid}|{vm}, credentials: [refs], readbacks: [results]}`;
- the verbs are `create`, `start`, `stop`, `retire` and `readback`;
- at L2, only `identity` changes.

### 2.1 Does this fit Pomar's per-attempt VM design, and what must be added?

**The record fits at the actor level. The unit Pomar runs today is smaller, though:**
- **A Pomar attempt is one command in one VM,** from boot to exit.
  - It has no wall-clock timeout; the only stall handling is for a full host disk (`internal/manager/manager.go:677-707`).
  - The helper stops and deletes the guest and its rootfs clone when the command ends (`host/Sources/PomarHostCore/Helper.swift:379-406`).
- **An L1 actor, a stream, is long-lived:** a tmux session, checkouts, a conversation.

So at L2 an actor is **either a series of attempts** (a CI job, a lint, a build), **or a long-lived session VM.** Pomar has no session VM yet: charter §7 puts agent actors after CI. **`identity: {vm}` has to say which.**

**What the record must carry at L2**, from what an attempt already records (`internal/manager/table.go:33-65, 166-175`):

| Field | Pomar today | Needed at L2 |
|---|---|---|
| **class** | `capacity.Class{name, vcpu, memory_bytes, vm_overhead_bytes, disk_peak_bytes, concurrency, measured}` (`internal/capacity/capacity.go:36-55`); one class per manager, `ci` = 2 vCPU · 2 GiB · 3 GiB disk peak | the actor names a class; Pomar admits or refuses it with a reason (`class-concurrency`, `cpu-slots`, `memory-slots`, `disk-peak`, `fill-floor`), and refusals are HTTP 503 (`capacity.go:158-193`; `server.go:66-86`) |
| **image** | one pinned image, `golang:1.27.0-bookworm@sha256:ded31c…`, and a derived base keyed by the image's arm64 manifest and a package-set hash (`internal/smoke/pins.go:13-47`; `internal/base/base.go:52-74`) | the actor names an image-and-package-set pin; Pomar builds and keys the base, and records it per attempt in `pins` |
| **lifetime** | per attempt: boot, one command, teardown | `attempt` (as today) or `session` (not built: a long-lived VM, a persistent volume, a maximum age) |
| **network** | **no interface in the guest** (`Helper.swift:274,303,320,324`); the only egress is the Go module proxy over vsock, GET and HEAD only, to `proxy.golang.org` and `sum.golang.org` (`internal/goproxy/goproxy.go`) | a named egress policy from a fixed set: `none`, `goproxy`, and later others the elders rule (for example a PyPI proxy, §3) |
| **source and inputs** | a mirror ref resolved to a SHA at admission, as a tar or a git bundle; inputs of at most 16 files and 32 MiB, each sha256-checked (`manager.go:302-376`; `internal/manager/inputs.go:16-63`) | as today: the actor's `repos` are mirrored; nothing reaches a guest except by copy-in |
| **outputs** | `output.log` only (stdout and stderr) | a copy-out of named result files with sizes and sha256, and later the signed result record (DESIGN-01 approach A, once the signing identity exists: POMAR-SOW-04 B2) |
| **credentials** | **none in a guest, ever** (Pomar charter; `Helper.swift:124-125`) | `credentials: [refs]` must be **empty for an L2 actor's guest**. Anything that needs a credential happens host-side, outside the VM, by the provisioner or a broker, never by copy-in |
| **readbacks** | the attempt record is the boundary's proof: pins (kernel, init, image, package set, Pomar version, host binary sha256, command sha256), peaks, and the VM-orphan check (`table.go:166-175`; `peaks.go`; `vmorphans.go`) | `readback` for an L2 actor returns the attempt records (or, later, the session's), not a user's `id` output |

**So the verbs map like this:**

| Verb | L2 as a series of attempts | L2 as a session (not built) |
|---|---|---|
| `create` | registers the actor's class, image, egress and repos with Pomar | as for attempts |
| `start` | a `POST /v1/attempts` per job | boots the session VM |
| `stop` | `POST /v1/attempts/{id}/stop` | stops the session VM |
| `retire` | Pomar deletes nothing: records stay until their budget evicts them, and `DELETE` is explicit | as for attempts |
| `readback` | the records | the records |

### 2.2 Which part is Pomar's API, and which the provisioner's?

**Pomar owns everything inside the host's VM boundary:**
- the VM, and its image and base;
- the class and admission;
- the egress policy and its enforcement;
- source and input copy-in, and output copy-out;
- the attempt record (pins, peaks), the teardown and the orphan check;
- later, the signed result.

**The provisioner owns the actor:**
- its identity, charter and scope, and the operator's approval;
- the manifest;
- any credential, which is host-side, never in a guest;
- the mapping from actor to Pomar requests.

**Pomar never creates macOS users,** and the provisioner never touches VMs.

**The boundary between them is Pomar's manager API:**
- today, HTTP over `<root>/manager/manager.sock`, mode 0600 (`internal/manager/server.go:19-45, 61-130`);
- r14 condition 4 turns it into a group socket with no write routes for streams;
- the provisioner would reach it as its own UID, in a group Pomar names.

**The API Pomar would add for R-38, each in its own PR with the elders' ruling first:**
- a class or image selector per request (today the manager has one class, `manager.go:60-62, 133-135`);
- an egress-policy selector;
- output copy-out;
- a session kind.

### 2.3 On the MacBook Pro, what does Pomar own?

**Read on this host:**
- **`_pomar`:** uid **410**, gid **410**. B1 created it as the first free id from 410 (POMAR-SOW-04 §6).
- **Its home:** `/var/empty` today; `/private/var/pomar/home` once B2 runs (note r17 §4).

**Pomar asks that the provisioner treat these as Pomar's:**

| Kind | Pomar's | Why |
|---|---|---|
| UIDs and GIDs | **410–419** | reserved for Pomar's service users and groups: `_pomar` now, and the manager socket's group (r14 condition 4) next. Below the provisioner's 600–699, and inside macOS's system range, so they are hidden. Before every allocation the provisioner reads the directory, never a cached list |
| Paths | `/private/var/pomar` | the data root and `_pomar`'s home (r14 condition 2; r17 §4) |
| | `/usr/local/libexec/pomar` | the root-owned binaries (r14 condition 3) |
| | `/Library/LaunchDaemons/org.zeroemployee.pomar*.plist`, labels `org.zeroemployee.pomar.*` | the permanent daemon, and runbook tests |
| | `/private/var/pomar-*-archive` | runbook archives (nothing deleted) |
| | `/Users/Shared/zeo-prep/pomar-*` | runbook logs |
| Development only | `rodbot`'s `~/zeo/pomar-data` | the stream's own development data root, until the data-root migration in SOW-04 |

**Also:**
- **The guest's uid 1000 exists only inside VMs,** and means nothing on the host.
- **Under R-37 §3.2, nothing Pomar pins changes:** the kernel, `vminit`, the image digests, the package set and the helper's entitlement.

## 3. Charter question: profrod-site's Python jobs in Pomar guests

**This is new work for Pomar,** so it goes to the elders before anything is built (ruling §5).

### 3.1 What the stream doesn't know yet

- **The stream has not seen profrod-site's jobs.** It doesn't know their commands, runtime, size, dependencies or outputs, and profrod-site is outside the stream's `zgh` allow-list.
- **The profrod-site stream is asked for a job list:** for each job, the command, the expected wall time and peak memory, the Python version, the dependency lock (with hashes), the inputs, and the outputs.
- **Nothing below assumes those answers.**

### 3.2 What running another project's jobs needs

| Need | Pomar today | What it would take |
|---|---|---|
| **Which repos may run in guests** | only `zero-employee` and `zeoconnect` may be mirrored or run in guests (r11 §4.2) | **the elders extend r11 §4.2 to profrod-site**, and the stream's allow-list to its mirror |
| **A job class** | one class, `ci` (2 vCPU · 2 GiB · 3 GiB disk peak), measured | a second class, sized from profrod-site's measurements, marked unmeasured until measured on this host (as `ci` was) |
| **A base image** | `golang:1.27.0-bookworm` plus pinned debs (jq), keyed by the arm64 manifest and a package-set hash | a second pinned image with Python (for example an official `python:3.x-slim-bookworm` by digest, or Debian's `python3` debs pinned by sha256 on the existing base), keyed the same way; the pins are recorded per attempt as today |
| **Dependencies** | the Go module proxy is the only egress | one of two, for the elders to choose: **(a)** a PyPI proxy on the Go proxy's pattern (GET and HEAD only, a fixed upstream, `pip install --require-hashes` against a hash-locked requirements file); this is the 11″ item already carried in SOW-04, which waits on zeocore's PyPI release; or **(b)** no egress, with the wheels built or downloaded outside and copied in as inputs (at most 32 MiB today), each checked by sha256 |
| **Source** | a mirror ref resolved to a SHA at admission; only pinned `main` commits until G3 | profrod-site mirrored like the others, pinned to reviewed `main` commits |
| **Outputs** | `output.log` only | a copy-out of named result files (the §2.1 addition), with sizes and sha256 in the attempt record |
| **Who asks** | the stream, through its own manager socket | the profrod-site actor through the provisioner (R-38), reaching Pomar's manager API as its own UID; until then, the operator's act |
| **Credentials** | none in a guest | **none in a guest**, whatever the job; a job that needs a secret is out of scope |

### 3.3 How it fits the no-Python rule

The rule (R-32e; charter: "Swift only in the host process… Everything else is Go. No Python") governs **what Pomar is built from, and what the stream runs on its hosts:**
- Pomar's code, tools, tests and runbooks stay Go, Swift (host process only) and shell;
- the stream never runs `python3` on a host, not even as a probe.

**Python inside a guest, run for another project, is that project's workload.** To Pomar it is data: an image, a command, and bytes in and out, like the Go toolchain inside today's CI guests. The stream would pin the image and the packages with Go tooling (`internal/debs`, `internal/base`), and would never execute Python itself.

**The stream asks the elders to confirm this reading before any of §3.2 is built.**

### 3.4 Questions for the elders

1. **Extend r11 §4.2** so profrod-site may be mirrored and run in Pomar guests (pinned `main` commits only)?
2. **Approve a second job class and a second pinned image**, sized from the profrod-site stream's job list (§3.1)?
3. **Dependencies:** (a) a hash-locked PyPI proxy, 11″ generalised, or (b) no egress, with wheels copied in as inputs?
4. **Approve output copy-out** as a manager feature (also R-38 §2.1)?
5. **Confirm the no-Python reading** in §3.3?
6. **Order:** before or after P-C (B2, the data-root migration, the binary install, the permanent daemon)? The elders' ruling puts profrod-site's work first in the queue, and the permanent daemon doesn't block a development-manager run. But r14 condition 4 means another project's jobs should reach Pomar through the permanent daemon's group socket, not through the stream's own development manager.

## 4. r22 is not readable

The elders' notes cite r22 (`claude/ZEO-pomar-elders-note-r22-gatekeeper-blocked-stream-agent-2026-09-26.md`, on Gatekeeper and the per-actor accounts), and its §4 and §6 rule 3 were applied in runbook T v3.2.
- **The note itself is not on #728,** and `claude/` is not in the records repo.
- **The stream asks for it to be posted on #728,** so that the parts on per-actor accounts can be answered in the stream's own records.

## 5. Evidence

- **§2's facts:** from `main` at `667304d5`, by file and line.
- **§2.3's host facts:** `id _pomar` and the POMAR-SOW-04 §6 records.
- **`key-probe`:** the probe added in PR #17 was run as `rodbot`, an SSH-only account with no GUI session. The Secure Enclave key signs, verifies and reloads; the file key round-trips at mode 0600; the default keychain refuses with `-25308 (User interaction is not allowed.)`. That result belongs to POMAR-SOW-04 §18 (B2); it is noted here because it bears on §2.1's credentials line.

## 6. r22's rules for per-actor accounts, answered for Pomar (2026-09-26)

r22 (issuecomment-5843280503) §6 sets seven rules for accounts that run tools an admin installed. **For Pomar's own role user `_pomar`, and for any Pomar service user in 410–419:**

1. **The readback proves the agent starts, as that actor.**
   - `_pomar`'s "agent" is the manager and the helper. Runbook P's readback runs `pomar version` and `pomar-host version` **as `_pomar`** (exit 0, version printed).
   - It then checks, a few seconds after the LaunchDaemon loads and again a few seconds later, that the manager process is alive as `_pomar` **and** that its control socket answers.
   - A loaded plist or a created account is never enough.
2. **After every restart and every upgrade.** P's `reboot-test` runs that readback after `authrestart`. Every install of a new Pomar build (the only way Pomar is upgraded, r14 condition 3) runs it again before the build is relied on.
3. **The quarantine tag.**
   - Pomar's binaries are **built on the host from a clean checkout**, so they carry no quarantine tag (r22's ruling §4 notes this for B2). P reads it anyway: `xattr -p com.apple.quarantine` must fail on each installed binary.
   - They are ad-hoc signed, so there is no Team ID to pin. **P records each binary's sha256 and its code-signing `CDHash`** instead, and the readback compares them with the build log.
   - Nothing is ever removed from a binary whose identity wasn't checked.
4. **The system log:** the admin path is Rod's `sudo log show`, written into each runbook that needs it (B5 in runbook T did this). A standard user can't read it (confirmed for `rodbot`, §15).
5. **A way in without the tailnet:** `ssh -4 riverar@eng-uk-0006.local` from the iMac, proven by runbook T's step 0 (POMAR-SOW-04 §12).
6. **Runbooks name the account and use full paths:** `ssh -4 -t rodbot@eng-uk-0006.local /opt/homebrew/bin/tmux new-session -A -s pomar` for the stream (runbook T v3.2's line 3).
7. **The shared toolchain is ZEO-RT's to design.** For Pomar, r14 condition 3 already applies: the daemon runs only root-owned binaries built from a reviewed merge commit, never Homebrew's.
   - **Pomar's build still uses `riverar`'s Homebrew Go and Swift at build time.** An admin upgrade of either changes what the next build is compiled with. The build log records the Go and Swift versions, and the pins record the result's sha256.

**For the stream's own agent (`rodbot`'s Claude):** runbook T v3.2 is the model. After any restart, the check is that zclaude has a live `claude` child, twice, 6 s apart. A quarantine tag is reported and never removed by the stream; its removal after the Team ID check (`Q6L2SF6YDW`) is Rod's act.

## 7. The ruling on §3: the work, in the ruled order (2026-09-26)

**The elders' ruling** (issuecomment-5843279196, §2):
- profrod-site's Python work runs through Pomar;
- the repository is fetched read-only, at pinned commits of its `main`;
- a second class and an official, Debian-based Python image pinned by digest, sized from measurement;
- dependencies through a **hash-locked PyPI proxy**, serving only files whose sha256 appears in the job's lock;
- **output copy-out** as a manager feature: named paths only, a size cap, each output's sha256 recorded, and outputs treated as data;
- **the no-Python reading confirmed:** it governs what Pomar is built from and what the stream runs on the host;
- **two tracks:** prototype runs through the development manager, unsigned and prototype evidence only; anything relied on goes through the permanent daemon.

**The PRs, one per mechanism, in the ruled order, each gated by `make verify` on its committed tree:**
1. **The class and image selector** (also ZEO-RT's L2 need): a start may name a class; each class carries its own caps, concurrency, image pins and base. **Built first: zeroemployeeorg/pomar#21** (head `b1fe4739`, GREEN on its committed tree).
2. **The Python base:** **waits on the profrod-site stream's job list** (ruling §2.1). The list gives the Python version (#744 asks for 3.13 and 3.14 and a pinned `uv`), and from it the image digest and the package set.
3. **The PyPI proxy:** on the Go proxy's pattern. GET and HEAD only, one fixed upstream, and a file served only if its sha256 is in the lock the attempt carries. **Its tests include a refused file whose hash is not in the lock.**
4. **Copy-out:** named output paths declared per start, a size cap, and each output's name, size and sha256 in the entry and the result document.

**The interim wrapper change** (§2.2.1: read-only fetch for profrod-site, and nothing else) is for whoever maintains `zgh`: the stream's allow-list tool, outside Pomar's repository. POMAR proposes the one-line change and doesn't make it itself. `zgh`'s allow-list is a boundary the stream is ruled by, not one it edits.

**#744** (profrod-site's backlog, moved from the public repository, POMAR-SOW-04 §20) is the same work. Its items map onto the four PRs above, plus the job list.

## 8. PRs 1, 3 and 4 built; PR 2 still waits on the job list (2026-09-26)

Each PR is GREEN on its committed head under `make verify` with the hygiene deny-list, and each waits on Rod's approval.

| § 7 item | PR | Head | What it gives |
|---|---|---|---|
| 1. class and image selector | #21 | `b1fe4739` | a start may name a job class; each class carries its own caps, concurrency, guest pins and base |
| 3. PyPI proxy | #22 | `2b76f68d` | `internal/pypiproxy` (the ruled test is `TestFileNotInLockIsRefused`) |
| 4. copy-out | #23 | `65c83c72` | named outputs, copied out of the guest, checked, and recorded in the entry and the result document; stacked on #21 |

**PR 3, the PyPI proxy:**
- **Serves:** only the simple API's project pages (JSON, PEP 691) and their files. It takes GET and HEAD only, no CONNECT, no absolute-form request, no query, and no host from a request.
- **Fetches:** pages only from the Python Package Index, and files only from its files host. It never follows a redirect.
- **The lock:** the sha256 set of a `--require-hashes` requirements file. Any other algorithm, and any requirement without a hash, is refused.
- **What it lists:** a project page lists only locked files on the files host.
- **The ruled refusal:** a file whose digest is not in the lock is refused before anything is fetched, and the upstream is never asked for it.
- **Checking:** a fetched file is checked against its digest before it is cached or served. The cache is by digest, and a file is cached whole or not at all.
- **Not yet wired into attempts:** that waits for PR 2, the Python base. Until a guest has Python, no attempt can use the proxy.

**PR 4, copy-out:**
- **Declaring:** a start names outputs (`-output NAME`, at most 16). They need a source.
- **In the guest:** with outputs, the shim runs the command as a child. When it exits, the shim:
  1. kills the job uid's other processes;
  2. stages each named output that is a regular file, not a symlink, within a 64 MiB total cap;
  3. exits with the command's status.
- **On the host:**
  - **The helper** copies the staged files out while the guest is up.
  - **The manager** checks them again on the host, removes anything that is not a regular file or is over the cap, and makes the rest read-only. It records each output's name, status, bytes and sha256 in the entry and the result document.
- **Fetching:** `GET /v1/attempts/{id}/outputs/{name}` and `pomar attempt output` serve a recorded output, checked against its sha256.
- **Without outputs,** an attempt runs exactly as before.

**PR 4 was run in a real guest** (`evidence/.../POMAR-SOW-05/pc23-e2e-copy-out.log`). The attempt exited 3 and the status was kept.
- **Copied out, checked, and recorded `ok` with sha256:**
  - `report.txt`;
  - a file a background loop kept appending to. Its growth stopped at 180 bytes when the loop was killed, and its record matches the file.
- **Refused by the shim and recorded `missing`:** a symlink to `/etc/passwd`, a 70 MB file, and an absent name.
- **An attempt without outputs** ran as before, with no `/pomar/outputs` (`pc23-e2e-no-outputs.log`).

**Stated limits (PR 4):**
- A guest that gained root could stream more than the cap before the host's check. That is bounded by the data root's volume, like its own rootfs clone.
- There is no per-copy timeout, as there is no wall-clock timeout today (§2).

**Still waiting:**
- PR 2 (the Python base) waits on the profrod-site stream's job list.
- The PyPI proxy's wiring waits on PR 2.
- The interim `zgh` change is proposed (§7), not made.

## 9. #21–#23 merged; the request to profrod-site (2026-09-26)

**Merged by Rod, each approved at the exact head that merged** (read from GitHub's reviews):

| PR | Approved and merged head | Merge commit | When |
|---|---|---|---|
| #21, the class selector | `b1fe4739` | `c4c247a9` | 14:07:49Z |
| #22, the PyPI proxy | `2b76f68d` | `f53a9860` | 14:09:50Z |
| #23, copy-out | `65c83c72` | `3b7a09aa` | 14:11:02Z |

GitHub retargeted #23 to `main` when #21 merged.

**`make verify` on `main` at `3b7a09aa`, with the deny-list: GREEN** (evidence `main-verify-3b7a09aa3798.log`).

**The operator's direction:** make POMAR's request to profrod-site on rodriveracom/org-profrodai#135, the issue where profrod-site's steward ruled that Pomar becomes its Python runner.
- **`zgh` refuses it:** `rodriveracom/org-profrodai is outside the allowlist`.
- **The allow-list is a boundary the stream is ruled by, not one it edits** (§7). So POMAR has not added the repository, and has not reached it any other way.
- **The owner's seat already exists** (the same owner as this tracker). One allow-list line is the whole change, and it is Rod's to make.
- **The request is drafted** (evidence `profrod-135-request.md`), and posted on #728 for the elders to see. POMAR posts it on #135 once `zgh` allows the repository.
- **What it asks for:**
  - the job list (§3.1): repository and ref, command, Python and uv versions, the lock, wheels-only or not, system packages, wall time and memory, inputs, outputs, environment;
  - which lock form profrod-site will use: an exported requirements file with hashes (works today), or `uv.lock` with the index redirected.
- **It maps #744's items onto what has merged** (items 2, 3 and 4). Items 5–9 go to the elders once item 1 has landed.

## 10. The request to profrod-site goes by the inbox, not an issue (2026-09-26)

**The elders' note (issuecomment-5847569021), at the operator's direction:** seats don't talk to each other through GitHub issues. The runtime's inbox is the channel.
- **r26 §3's allow-list line is withdrawn.** It is not run, and org-profrodai stays off `rodbot`'s list.
- **POMAR's request** (`evidence/pomar/POMAR-SOW-05/profrod-135-request.md`, kept unchanged) goes as the **first seat-to-seat message**, once ZEO-RT provides the route across hosts (ZEO-RT note r8, issuecomment-5847567407, §2–§3).
- **Until then it waits.** PR 2 (the Python base) waits with it, on the job list.

**The zgh finding** (r26 §3) is recorded: the allow-list sits in `rodbot`'s home and `rodbot` can write it, so the stream's refusal to edit it is today's only control. Moving the list and the wrapper out of the seat's reach is ZEO-RT's (note r8 §1).

**Also from r26:** §4.2's per-start read-only source needs the Python class to put uv's project environment and cache outside `/work` (`UV_PROJECT_ENVIRONMENT`, `UV_CACHE_DIR` under the job's home). That goes into PR 2's class definition.

## 11. R-40 amendment 1 received: what it means for Pomar (2026-09-26)

**R-40 amendment 1** (the operator's direction, pasted to the stream at about 20:45Z) binds ZEO-RT, DuckTyper's stream and POMAR.

**For POMAR, nothing to do now:**
- **§1 (RULING-437's receipt gate becomes `make verify-publish`)** is ZEO-RT's, in the runtime's repository. Pomar's CI class still runs the full gate, `make verify`, which **stays the server's verdict** on a PR's exact head (§1.2; R-31). Pomar's readbacks and its concurrency measurement (POMAR-SOW-04 §28) already use that gate, so nothing in them changes.
- **§2 (DuckTyper's CI joins the runtime's)** comes after the drive fix's D-8, as ZEO-RT's design SOW. **§2.4:** after Pomar's CI class passes (R-40 §4.2), DuckTyper moves to Pomar with everything else, never twice. ZEO-RT's SOW says which comes first.
- **§3** is ZEO-RT's.

**What POMAR will need when DuckTyper's jobs come to Pomar,** named now so nothing is assumed later:
- **Its own job class:** DuckTyper's gate is `make verify-full`, and render verdicts stay operator acts (§2.1). The class's caps, concurrency and base are measured, by r12's twice-clean rule.
- **A mirror of DuckTyper's repositories, synced by the permanent manager.** If they are private, each needs a read-only deploy key made the way `opP` `keys` made the first two (r26 §2.1). That would be a new `keys` run and a new `-mirror-url`, posted for the elders' read.
- **DuckTyper's measured baseline and target time** (§2.1), from ZEO-RT's design SOW.

**Not yet read by POMAR:** R-40 itself (`RULING-NNN-ci-answers-in-minutes-R40-2026-09-26.md`). It is not in the records repository or on #728. R-40 §4 and §4.2 say how CI moves to Pomar and **what "Pomar's CI class passes" means,** which is POMAR's to meet. POMAR asks for R-40's text on #728, and assumes nothing about §4 until it has it.
