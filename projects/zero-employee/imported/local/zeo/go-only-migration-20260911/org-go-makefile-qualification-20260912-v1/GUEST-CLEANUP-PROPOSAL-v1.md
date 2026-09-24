**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD — exact deletion list prepared for Principal review; nothing deleted

The Operator already authorized thoughtful storage cleanup. This report supplies
the bounded concrete list requested by the Principal; it does not request new
Operator permission. The Principal reserved review of the exact directories
before deletion. Inventory used trusted installed Colima and ordinary guest
df/du/ps/docker-inspect tools only. No candidate executed.

The root filesystem has19,221,248KiB total,19,189,188KiB used and15,676KiB
available, reporting100% usage. The224 guest job directories consume17,782,404KiB.
Docker's separate filesystem has29,159,080KiB available. Pruning Docker caches
would therefore not address the root filesystem that failed Git index-pack.
The complete process census showed no candidate or Woodpecker execution, and
Docker reported no running containers. Four unrelated stopped containers remain
outside this proposed scope. No mounts occur under the proposed job paths.

The exact35-directory allowlist is `cleanup-candidates-v1.tsv`, SHA256
`ddd721ed08b75fd35a9e74902ba6b3a35d1e7b0f63bc4f1547eddc74c6ff45d0`.
Each row records measuredKiB, full64-hex request ID, observed terminal state and
plan ID. The only proposed deletion path for each row is:

```text
/home/rodbot.guest/zeo-ci-jobs/<exact second column request ID>
```

Together these directories occupy3,167,148KiB, approximately3.02GiB. They comprise
superseded full gate generationsv1–v20 and earlier failed bounded tests. The
expected recovered space supplies ample root-filesystem room for the roughly
265MB source bundle and its isolated checkout; build caches and extracted
runtime/org/proxy scratch reside inside the container on Docker's separate
filesystem. Actual free space must be measured after deletion, not inferred as
an execution receipt.

All35 receipts were independently reread through the trusted controller's real
`ci local receipt` command. It verified their signature, request/plan binding,
full log digest and byte count. Each retained host source bundle was then
SHA256-hashed and compared with the signed request's source_digest. All35 match.
These checks are preserved in `cleanup-receipt-verification-v1/` and
`cleanup-host-custody-verified-v1.tsv`, SHA256
`2a39393d8889f8af0b5340b6398f43e3613d183ff63e2987656a9879b13dc0a4`.
These immutable signed host receipts, requests, original plans, logs, bundles,
and already received host artifacts are explicitly outside deletion scope.

Each exact guest directory was verified to be a directory without a final
symlink and to contain a regular non-symlink controller outcome file. All35
guest outcomes match the host terminal exit states. The result is recorded in
`cleanup-guest-outcomes-v1.tsv`, SHA256
`82e1d199cc787fd8bee5096a6b7d70e60536eabc1debc1537fe5fd00a4fa7d56`.

Preserved without exception: latest full gatesv21/v22, the current failed
Makefile transport request6000dc50, every UNKNOWN or unstarted request, all
archive/export/frozen-oracle/native/bootstrap/artifact-specific jobs, every guest
job absent from this runtime root's host inventory, pinned executor/images,
installed controllers, other projects, host source and all host evidence.
The historical source trees remain authoritative in their host source bundles;
the proposal only retires redundant guest execution copies. A directory absent
from the exact35-row allowlist is not eligible by this proposal.

Suggested execution after Principal review: revalidate the pinned allowlist,
all35 non-symlink paths and terminal outcomes, require zero active containers
and no candidate/controller processes for these requests, verify no mounts below
the paths, and remove only those explicit canonical directories. Record before
and afterdf, retained host hashes and absent-target checks. Never use a broad
job-root wildcard, Docker prune, unchecked interpolation, or remove host
evidence. Preserve this inventory and original6000dc50 UNKNOWN receipt.
A new Makefile generation can then use the unchanged admitted v2 plan and input
after the Principal confirms storage and venue availability.
