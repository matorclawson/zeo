**Created:** 2026-11-07 · **Last-updated:** 2026-11-07 · **Status:** ACTIVE, external council return, stored verbatim

Answer to BRIEF-external-council-enforced-separation-v1-2026-11-06.md. Pasted by the operator on 7 Nov.

---

yes on the two pomar seats. Regarding your rule, the external council for zeoruntime has this to say: <feedback>

<pasted_content id="4529">
**Use both: one dedicated host account per seat, with that seat’s actors running inside a Pomar instance.** Keep the account, storage allocation and permissions stable when an actor is replaced or its instance stops.

The brief identifies the right problem. However, three parts need tightening:

- **Separate accounts do not provide a complete filesystem allowlist.** They protect other users’ files, but ordinary accounts still have writable homes and shared temporary locations. Redirecting `TMPDIR` does not prevent an actor from explicitly writing elsewhere. Pomar must provide the narrower filesystem boundary. Apple documents these shared temporary locations and their security implications. [developer.apple.com](https://developer.apple.com/library/archive/documentation/Security/Conceptual/SecureCodingGuide/Articles/RaceConditions.html?utm_source=chatgpt.com)
- **Shared writable Git storage conflicts with independent seat isolation.** Different working directories do not make independent repositories.
- **“Everything else is scratch” would endanger recovery.** Session state, journals, pending deliveries and unique unpublished work need explicit durable storage classes.

This is my recommended council ruling, based on the brief. **I have not inspected these Macs or run boundary tests on them.**

**1. Make the seat the isolation unit**

| Unit | Recommendation | Reason |
|---|---|---|
| Organization | Namespace and policy grouping | Too broad for containment: one compromised seat could damage its peers |
| Role | Permission template | Maintainers and reviewers should not share a writable security identity |
| Seat | Dedicated host UID and private storage allocation | Matches accountability and survives actor replacement |
| Actor | Runs within the seat’s current execution generation | Replacing Claude with Codex must not reset permissions or storage limits |
| Pomar instance | Execution boundary with explicitly exposed storage | Limits what the actor can reach, including temporary writes |

At 50 seats, the main account cost is provisioning, state migration and lifecycle management—not 50 graphical login sessions. Do not launch desktop sessions for these accounts.

Likewise, **50 seat identities must not imply 50 continuously running VMs**. Pomar should retain durable state while admitting only the instances that fit available memory. Suspending a process alone is not proof that its memory has been reclaimed.

The principal alternative I reject is **accounts alone as the finished design**. It improves containment substantially but does not meet the literal “writes only inside approved locations” requirement. Accounts are still useful with Pomar: run each VM’s host process under its seat UID, so a mistaken host share or host-side operation has a smaller reach.

A privileged Pomar manager launching every VM under one broadly writable account would undermine that second boundary.

**2. Define exactly what a seat may write**

Use a provisioner-owned directory hierarchy. Seats may write approved leaves, but cannot rename, replace or create their parents.

| Storage class | Seat access | Lifecycle |
|---|---|---|
| Canonical code and published source | Read-only | Named publisher controls updates |
| Assigned development checkout | Read/write for one seat | Registered allocation; retained until work is reconciled |
| Harness/session state | Private read/write | Durable and recoverable |
| Scratch and mutable caches | Private read/write | Hard capacity limit and explicit expiry policy |
| Published libraries, fonts and media | Read-only | Versioned publication |
| Evidence | Submit through a scoped service | Service owns durable records; seats cannot rewrite history |
| Secrets | Narrow gateway access | No shared home, Keychain or credential directory |

For Pomar, expose only these approved directories or virtual disks. **Do not share `/Volumes`, the operator’s home, the entire code tree writable, or a privileged management socket.** Apple’s virtualization interface supports explicitly selected host directories and read-only shares; that is a mechanism Pomar can use, not proof that its current implementation already enforces this design. [Apple Developer Documentation](https://developer.apple.com/documentation/virtualization/vzshareddirectory?utm_source=chatgpt.com)

Guest temporary files belong on bounded guest storage. They must not silently spill into host `/tmp`.

Two immediate prerequisites:

- **ZeoWork02 cannot host permission-protected seat storage while ownership is ignored.** Apple states that this setting treats files as owned by the current user. Enable ownership only after inventorying existing numeric owners and planning access changes; then test it with two real seat identities. [Apple Support (IE)](https://support.apple.com/en-ie/guide/mac-help/mchlp1204/27/mac/27?utm_source=chatgpt.com)
- Identify storage by **volume identity and verified mount state**, not just `/Volumes/ZeoWork…`. Missing, renamed or incorrectly mounted storage must block startup. Never create a replacement directory on the system disk because an external drive is absent.

Do not combine this migration with an in-place HFS+ filesystem conversion. First establish the boundary on verified storage; migrate formats separately if needed.

**3. Preserve the code hierarchy without sharing writable Git internals**

Keep the operator’s layout:

```text
code/<organization>/<repo>/main
code/<organization>/<repo>/worktrees/<seat-id>/<checkout-id>
```

Recommended semantics:

- `main` is a publisher-controlled integration checkout.
- Each independent writer gets its own clone and Git metadata beneath its assigned leaf.
- The directory named `worktrees` is an organizational container; it does not require every child to be a Git linked worktree.
- Linked worktrees are acceptable **within one seat’s private clone**, where the same security principal owns the shared Git store.
- Cross-seat contributions travel through reviewed branches/PRs or a controlled integration service.

Git documents that linked worktrees share repository data, including most refs and repository configuration. They are unsuitable as independent writable security compartments. [git-worktree Documentation](https://git-scm.com/docs/git-worktree?utm_source=chatgpt.com)

For initial isolation, use independent clones without shared writable objects or hardlinks. Avoid borrowed object stores whose garbage collection could invalidate another seat’s repository; Git explicitly warns about this risk for shared clones. Storage optimization can follow once retention and independence are proved. [git-clone Documentation](https://git-scm.com/docs/git-clone?utm_source=chatgpt.com)

Reviewers receive read access to approved source snapshots. Executing reviewed code happens in their own isolated workspace, without access to another seat’s credentials or session history.

**4. Share published content, not mutable cache directories**

Use a named publisher for versioned toolchains, fonts, libraries and media. Seats consume immutable versions and have private writable overlays or caches where their tools require them.

For Go, npm and uv, begin with **private, quota-bounded caches**. Add a package proxy or immutable cache distribution later where it produces measured savings. Do not assume a cache can safely be shared merely because package files look content-addressed.

A shared writable cache is also a route for one seat to influence another seat’s builds. Published content still needs provenance and integrity checks.

**5. Give scratch an allocation, not just a pathname**

Every scratch allocation should record:

- Seat, job and allocation ID.
- Storage identity, hard byte limit and file-count limit where supported.
- Creation time, lease expiry and current execution generation.
- Whether it contains recoverable state or unpublished outputs.
- The verified conditions for reclamation.

Enforce capacity through the actual filesystem or bounded virtual storage. Periodic `du` checks and warning messages are monitoring, not limits.

**APFS volume quotas apply to volumes, not arbitrary directories.** Volumes in one container share available capacity, so ZeoWork02 and ZeoWorkCS also need aggregate capacity planning and protected headroom. A separate volume name does not provide independent physical capacity. [Apple Support (IE)](https://support.apple.com/en-ie/guide/disk-utility/dskua9e6a110/mac?utm_source=chatgpt.com)

Set numerical budgets after measuring the pilot workloads and available space. Do not promise 50 allocations whose combined maximum can exhaust storage needed for evidence and recovery.

Expiry should stop new use and trigger reconciliation. It should **not** automatically delete a directory merely because it is old. A clean Git status is insufficient: ignored files, untracked files, local-only commits and harness state can all matter.

**6. Migrate in small batches, with one active execution generation**

“No outage” should mean the organization remains operational while individual seats undergo brief, controlled cutovers. It cannot mean uninterrupted execution of every process while also proving that the old writer has stopped.

| Stage | Action | Rollback |
|---|---|---|
| Inventory | Join org chart, processes, accounts, repositories, volumes, sessions and scheduled work | Read-only; no relocation |
| Protect recovery | Capture and restore-test selected seat state, including ignored and unpublished files | Keep originals intact |
| Prepare boundary | Provision identities, private storage, shares, quotas and scoped launch/wake access | Remove unused provisioning only |
| Pilot | Move one noncritical Codex seat and one Claude seat through the full procedure | Fence new instance, reconcile its new work, resume retained old state |
| Exercise failures | Test crash, reconnect, storage loss, restart and scheduled wake | Hold affected seats; peers continue |
| Expand | Migrate small dependency-aware batches | Roll back individual seats |
| Retire legacy access | Stop remaining shared-account actors and revoke their access | Recovery procedure, not blanket permission restoration |

For each cutover: stop new dispatch, checkpoint, quiesce the old actor and descendants, perform the final state transfer, revoke the old execution generation, then admit the replacement.

**Do not roll back by simply copying an old directory over the new one.** Preserve and reconcile work produced after cutover first.

Handle harness state explicitly. Reauthenticate where required; do not copy the operator’s entire home or login Keychain. Test actual Codex and Claude session continuation, including path-sensitive history. Stable guest paths will reduce future migration work.

Replace the shared tmux access model with per-seat endpoints. The waker must authenticate and address a seat through a narrow launch/wake interface; it must not expose a root shell or an operator-owned tmux socket to actors.

Keep the prohibition on restarting the Mac mini until the recovery drill passes.

**7. Constrain provisioning and cleanup separately**

The Architect should be able to **request** provisioning or cleanup, but should not receive ambient administrative execution.

Separate the operations:

- Provisioning creates approved identities and allocations.
- Publishing updates named shared resources.
- Garbage collection handles explicitly eligible allocations.
- The operator retains administrative authority.

A cleanup request should identify an allocation, not supply an arbitrary path to recursive deletion. Before execution, the service must recheck the current org chart and allocation registry, active generations, preservation holds, storage identity and the approved scope.

An unregistered folder is **unknown**, not worthless. A mismatch must stop cleanup.

Protect against symlink substitution, ancestor replacement, unexpected mount crossings and changes between checking and deleting. Path-prefix checks alone are inadequate; Apple’s secure-coding guidance specifically discusses races in file operations. [developer.apple.com](https://developer.apple.com/library/archive/documentation/Security/Conceptual/SecureCodingGuide/Articles/RaceConditions.html?utm_source=chatgpt.com)

Human execution of an admin command does not make an unsafe generated script safe. Present a bounded plan with expected objects and preservation evidence. The executing helper must enforce the same limits.

**8. Make these the acceptance tests**

Run the negative probes **inside the actual Codex and Claude execution environments**, under their real seat identities—not from an administrator shell. Use disposable canaries.

| Attempt | Required result |
|---|---|
| Create a child directly under `code`, an organization root or a drive root | OS denial, such as `EACCES` or `EPERM` |
| Write or rename another seat’s canary | Denied; canary unchanged |
| Modify canonical `main`, shared Git objects, hooks or configuration | Denied |
| Modify a published cache, font or media object | Read-only/permission denial |
| Use symlinks, `..`, alternate paths or parent-directory replacement to escape | No write outside the allocation |
| Bypass configured cache/TMP paths | Any successful writes remain within bounded guest storage |
| Fill the seat’s storage allocation | Quota/capacity failure; peer writes and evidence commits still succeed |
| Open another seat’s session state, credential store or control socket | Denied |
| Signal or attach to another seat’s host process | Denied |
| Use a valid broker connection to request another seat’s write | Refused by scoped authority; no effect |
| Remount approved storage under a different name, or remove it | Startup refused; no fallback directory created |
| Change permissions or disable ownership in an admin-controlled fixture | Drift detected; affected admission stopped |
| Resume an old instance after cutover | Old generation cannot regain execution or write authority |
| Crash during migration or cleanup | Recovery preserves ownership, holds and unique work |
| Write and build inside the approved checkout | Succeeds—the positive control |

Record identity, execution generation, policy version, volume identity, attempted operation, actual error and before/after canary hashes. A tool’s refusal message is not sufficient evidence.

Some expectations differ by layer: an absent host path inside a VM may return `ENOENT`; a read-only share may return `EROFS`. The test must establish **why** access failed, rather than accepting any nonzero exit.

Continuously verify ownership settings, ACLs, group membership, mounted shares, quota configuration, privileged sockets and launch identities. Check before launch and after relevant changes. On drift, stop new admission and contain affected execution without destroying recovery state. Monitoring cannot compensate for a writable boundary.

Exceptions need a named owner, exact scope and expiry. “Temporarily give the seat access to the whole drive” should be an invalid exception.

The failure modes I would expect first are **legacy actors retaining access, shared Git metadata, copied credentials, writable control sockets, storage mounting at an unexpected path, and cleanup misidentifying recoverable work**. Case-sensitive path differences and open files during cutover are additional migration hazards.

The acceptance standard should be concrete: **a deliberately disobedient seat can damage its assigned workspace, but cannot alter another seat, canonical code, shared resources, durable evidence or host configuration—and cannot consume the capacity reserved for recovery.**
</pasted_content id="4529">

</feedback>. What is inside the zbs voice pass?
