**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** DONE — exact35-directory Principal-admitted guest cleanup

The Principal reviewed the exact35-row allowlist, host custody verifications,
guest outcomes and proposal before authorizing deletion. All35 were removed
from the canonical `/home/rodbot.guest/zeo-ci-jobs` directory. No other path was
included. The script validated the allowlist digest on the host, collected all35
literal paths before deleting any, rechecked their canonical/non-symlink status,
regular terminal outcomes, absence of descendant mounts, no running Docker
containers and no Go/compiler/Woodpecker process. It used only installed guest
tools and `rm --one-file-system` on those explicit paths.

The entire382-line execution log was read. It records35 admitted paths and35
matching removals, final absence checks and every remaining top-level ID.
Root free space increased from15,676KiB to3,182,824KiB, exceeding the Principal's
3GiB threshold. Docker's separate filesystem was not modified by cleanup.
`guest-cleanup-execution-v1.txt` SHA256:
`11dcfd5f08000abbab657bbee141a12e74bb1591de89f6aa307c0e840e4e9d69`.

After removal, the trusted controller successfully reverified all35 retained
host receipts including signature and complete log binding. All35 host source
bundle SHA256 values still matched their signed requests. The new
`cleanup-host-custody-after-v1.tsv` is byte-identical to the pre-deletion
`cleanup-host-custody-verified-v1.tsv`. Host logs, receipts, requests, plans,
bundles and received artifacts were not deleted or changed.

Current Makefile request6000dc50 and its signed UNKNOWN evidence, latest gates
v21/v22, unowned jobs, archive/artifact/native/bootstrap jobs and all other
nonallowlisted directories remain. No automatic retirement record was invented;
this is the separately authorized explicit cleanup action described above.

Under the same Principal instruction, the unchanged admitted v2 qualification
was prepared as new request
`7ab7adf0ed4300a34d7383f7e29e976b98c71b0a5e578c3ce4d92bcaa8304fe5`,
generation `org-go-makefile-20260912-v2-g2`. Its input headff28e6, source
digest2040e452 and canonical plan73922dad remain unchanged. The Principal was
notified before CPU execution. Qualification is a separate pending outcome and
this cleanup report does not claim its success.
