**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HELD — exact two-directory cleanup awaiting Principal review

Only these two guest execution copies are proposed for removal:

| Exact directory below `/home/rodbot.guest/zeo-ci-jobs/` | Measured KiB | Terminal outcome |
|---|---:|---|
| `7ab7adf0ed4300a34d7383f7e29e976b98c71b0a5e578c3ce4d92bcaa8304fe5` | 807728 | FAILED, outcome 1 |
| `4a347ef143295e8ed7b34de0a0b27a0e34b3eebbb93541b952f2dac473b235b0` | 690080 | PASSED, outcome 0 |

Fresh trusted-controller `ci local receipt` reads verified both signed receipts,
request/plan bindings and complete host log digests/byte counts. Host source
bundles match the signed source digests. All 32 received result files for g2 and
all six received result files for the corrected corpus match their recorded
SHA256 values, including the needed inert Go binary
`864f3aad9ab8aa183608859e6a1ba5af3f5d1003068098564b7aebebfdeff758`.
The complete fresh checks are `host-custody-v1.json`, SHA256
`fe12234fba3543dd8cd7294798e124a8f8d119c14dde1c9f5404e8ec31e42f6d`.
Neither host requests/bundles/logs nor received results would be deleted.

`guest-inventory-v2.txt` records direct nonsymlink canonical job directories,
their complete top-level entries and regular outcome bytes, actual du/df,
the complete process-name census and no running containers or mounts naming
either target. `guest-holds-v1.txt` records a privileged read-only scan of process
cwd/root/exe/fd links with no target-path hold. The first unprivileged du could
not traverse the candidate-owned build directory; its failed partial v1 output
is retained, and v2 uses trusted sudo du solely for read-only accounting.

Measured root filesystem availability is 1,116,900 KiB. The two proposed
directories occupy 1,497,808 KiB, so expected availability after removal is
roughly 2,614,708 KiB, subject to the actual subsequent df. This is below the
earlier conservative 3 GiB threshold; Principal must explicitly accept the
measured new capacity before the complete-org qualifier starts. Prior actual
full-org guest copies occupied 690–808 MiB each. Container scratch resides on
Docker's separate filesystem; no Docker prune is proposed. A post-deletion
capacity check remains mandatory, never inferred from this estimate.

Preserve every other guest job, especially v23/v24/v25 and Darwin artifacts,
archive/bootstrap jobs, every host record and received artifact. After admission,
recheck terminal outcomes, canonical direct paths, no active containers or target
process/mount holds, and retain before/after path inventory and df. Delete only
the two explicit complete paths. No deletion or candidate execution has occurred.
