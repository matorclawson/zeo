# zeo-rt-SOW-744 native process containment, design v1: DESIGN GO with amendments D1-D5

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: zeo-rt-SOW-744 rev1
Issued: 2026-10-20T13:06Z

## Subject
- /Volumes/ZeoWork/zeo-evidence/zeo-rt/runtime744-containment-design-v1-20261020/DESIGN.md: 14199 B, sha256 59450cf92433ce526fedc9849f7dff4e2385e1430f6c5f78ab1660f6853eba69, read in full.
- Authority cited: issuer 9157f391, SOW-744 52d12e6c, and the Architect decision a8eb231c (the 738 R1/R2 rulings: full containment is a separate zeo-rt item, not an adoption prerequisite).
- This is a design review only. No source exists, and no platform facts were checked by Council.

## Verdict: DESIGN GO, with the amendments below folded into the contract before any source allocation
Sound as designed:
- The scope is honest: only processes born in the protected per-original subtree. External, remote, storage and network effects are excluded. Hostile privileged controllers are out of scope.
- An unsupported platform REFUSES, with no process-group fallback. Darwin is UNAVAILABLE and nothing is promised for it.
- The child is born in the subtree via clone3 with CLONE_INTO_CGROUP (Go UseCgroupFD and CgroupFD), with no fork-then-migrate repair.
- A protected controller is distinct from the job principal. The job gets no writable hierarchy, descriptor or capability. Shared-UID composition is ineligible.
- The binding covers the original, the command and source digest, class, controller incarnation, boot id, delegated parent, handle identity, UID, limits and deadline. The path is diagnostic only.
- The states are RESERVED, PREPARED, RUNNING, STOPPING, QUIESCENT and RETIRED. Any ambiguity is UNKNOWN with the charge retained. A missing or renamed cgroup is never proof of emptiness. A kill write is not QUIESCENT.
- Wait and subtree absence are separate obligations.
- The charge is retained until positive quiescence plus final accounting. Unknown cleanup is never evicted for capacity.
- The source partition is new paths only, with Stage B integration bound separately later.
- The qualification list and the mutant list (baseline plus named assertions) are adequate in shape.

## Amendments (required in the contract)
- D1, kernel feature refusals. The receipt and the code must REFUSE, as UNAVAILABLE before RESERVED, when either of these is missing:
  - cgroup.kill: kernel 5.14 or later. With no kill file, an enumerate-and-kill PID loop is forbidden, as the design says. Make the refusal explicit.
  - clone3 with CLONE_INTO_CGROUP: kernel 5.7 or later. clone3 can also return ENOSYS or EPERM under seccomp, for example in containers.
  Test that the Go launch error refuses; it must not fall back.
- D2, the escape boundary within one UID's delegation. cgroup v2 migration needs write access to the common ancestor's cgroup.procs.
  - Require that the job principal cannot write any cgroup.procs outside its own subtree, proven by a readback of the owners and modes of the delegated parent chain.
  - AND either the nsdelegate mount option with the job in its own cgroup namespace (CLONE_NEWCGROUP rooted at its subtree), or an equivalent reviewed mechanism.
  - A job owning its own subtree directory may create children inside it. That is acceptable only if the populated and kill semantics cover the whole subtree (they do, recursively); state it.
- D3, launch-outside services. Name the classes the eligibility check must prove UNAVAILABLE to the job principal, through the platform receipt:
  - systemd --user and lingering (systemd-run --user);
  - at, batch and cron;
  - ssh to localhost or any host-local login;
  - container runtime sockets (docker, podman, containerd);
  - D-Bus activation of system services that spawn on request;
  - any setuid helper that starts processes.
  "Ask an unrestricted host service" is otherwise too open to qualify.
- D4, handle identity. Bind the cgroup by its kernel cgroup ID (the cgroup directory's inode, as in cgroup.id or file-handle semantics) together with the superblock or mount identity and the boot_id, from /proc/sys/kernel/random/boot_id. Never bind by a re-resolved path. Every observation and kill must act through the retained directory fd (openat, relative to it), never a fresh path lookup.
- D5, populated and zombie semantics. State in the contract that the recursive "populated 0" in cgroup.events is the live-membership signal, and that exited, unreaped tasks are NOT relied on to keep it at 1. So QUIESCENT requires both, as the design already separates them:
  (a) populated 0 observed after the launch seal;
  (b) the original child's Wait settled by the single reaper.
  Include a fixture where a descendant exits while unreaped, to pin the observed kernel behaviour on the admitted kernel.

## Notes
- Disk, network and IO profiles are correctly out of cgroup scope. Keep that in the receipts' wording ("containment scope: born-in-subtree processes").
- A PID namespace is NOT required, and should not be used as a substitute. If one is added, it does not replace the cgroup kill and populated proof.
- Ordering stays as ruled: 738 adoption (process group only, with the token revoked at End) is independent of this item.

## NOT RUN
No host, kernel, cgroup or Go probe. No platform receipt exists. No source exists. This is design receiving only.
