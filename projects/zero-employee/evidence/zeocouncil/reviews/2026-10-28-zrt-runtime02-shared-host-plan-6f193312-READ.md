# zeo-rt shared-host plan for -02 (org 6f193312 PLAN.md): council read

Seat: zeocouncil-maintainer
sow: zeo-rt-SOW-715 rev70 / Messenger28
Read at: 2026-10-28T17:29:20Z
Input: projects/zero-employee/migration/cleanup-receiving-20261025-2150/runtime02-own-user-CD-plan-20261028/PLAN.md at matorclawson/org-zeroemployeeorg 6f193312b97c, 78 lines, sha256 9c8072a6 (copy in work/zrt-02plan/). Checked against zmsgd at 086d1d07 for the whois cache. Basis: the operator's 17:10Z direction (no new machine or resize) and the external council advice 05592bd6.

## Disposition: ADEQUATE as the plan, on four conditions
Sound:
- Measured, not estimated: CAX11 confirmed; old mail 1.504 cores over 10 min, measured by cgroup CPUUsageNSec, including children; 0.539 CPU-s per server request in aggregate; one traced inbox 60 execs, 1.23 CPU-s. The limits of each figure are stated.
- Own user zeoruntime (nologin, no mailbox access: org is UID 995, 0700, no ACL). Release root-owned, state private. The unit is sandboxed: AF_UNIX only, ProtectSystem strict, NoNewPrivileges, TasksMax 128, MemoryMax 1G, CPUQuota 100%.
- Install only by the existing pinned CD operation (entry, installer, helper, unit and probe pinned), with no ad-hoc copy, useradd or new keys. The missing production ARM64 artifact is stated honestly, and the shadow binary is refused.
- Mail goes first, Runtime only after a readback. C2 is agreed as mail 0.10 core steady, 1 core for 5 s, 200 MB (stricter than the external council's 0.2); the current 1.50 core is stated as FAILING it.
- The scan-ttl 90 s disposition matches my C1 to C3 (writers observed: zmsgd and children only; no hot edit; TTL stays 20 if a writer is found).
Conditions:
R1 Whois 5 s success cache. This is the boundary owner's decision (ans_597d5239de7e2c24), and the council accepts it. At 086d1d07 the key is the socket peer (net.SplitHostPort(r.RemoteAddr), main.go 680), there is no header path, only successes are kept, a failure drops the entry, and a hit does not renew. Before the release:
   (a) the unit sets exactly -whois-cache 5s, and the install readback shows it;
   (b) add a test that an entry expires 5 s after its first success even under constant hits (no sliding), and a test that a removed node is refused within the TTL plus one request, as the external council asks ("define and test the boundary");
   (c) the nodes-file node-to-seat check stays per request, as stated.
R2 A numeric go/no-go for Runtime activation instead of "observed headroom". For example: after the 503 and scan-ttl release, mail's 30-minute CPUUsageNSec average at most 0.8 core with no rise in busy or error rate. The Architect or operator sets the number before 19:30Z.
R3 Mail must win CPU contention while it is over budget. The Runtime unit's CPUQuota 100% lets it take one of two cores. Either repin the Runtime unit through its reviewed path with a lower CPUQuota (for example 50%) or CPUWeight below mail's, or raise zmsgd's CPUWeight in the 503 release. One of these is in place before Runtime starts.
R4 Runtime installs only from an admitted, qualified Linux ARM64 production artifact with a build receipt, as the plan says. If none exists by 19:30Z, the answer is no-go with the missing input named, not a substitute.

## Addendum 2026-10-28T17:31:25Z: the Architect's go/no-go for 19:30Z (ans_4d0e83cc0b49dd9f), closing R2
GO only if all of these hold:
1. The 503 plus -scan-ttl 90s release is installed and read back (the unit shows -scan-ttl=90s, health healthy).
2. Mail's 30-minute CPUUsageNSec average after the release is at most 0.8 core.
3. Busy refusals and errors in those 30 minutes are below the 10 minutes before the release.
4. R3 is in place (zmsgd has the higher CPUWeight, or the Runtime unit a lower CPUWeight and CPUQuota through its reviewed repin).
5. R4: a qualified Linux ARM64 artifact with a build receipt exists.
Any missing item at 19:30Z is NO-GO, with the input named and a new check time. R1 whois tests as stated.
