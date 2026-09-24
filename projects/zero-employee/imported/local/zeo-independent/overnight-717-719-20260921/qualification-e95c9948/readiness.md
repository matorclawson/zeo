# e95c9948: prepared, not qualified

Candidate e95c9948a8849a5a96896afdb637615fb9e3252e. Published/qualified head remains 71ee022f571069bfb5dd20339ffdb3652b06dba2. No new test run or receipt.

Exact candidate plan ci-review-e95c9948-v1 preserves the full qualified gate plus scheduling, observation, queue and claim-expiry focused tests. TestReviewQueue includes the new legacy-bypass cases. Plan file SHA-256 10f6327784b98dbebe32fc54f24d03f4f9513ef5df8a1785555af8c111ae3afc (not installed plan digest). Source delta SHA-256 56400a46fd9943e42d26bc211dea8e3cf59af32458fe3397f7c0cea4b9149850.

Relative to prepared b6907529, direct BeginReviewAttempt refuses new work once ordered observation history exists for that lane. Existing exact attempts remain reconcilable. This closes a claim bypass only; execution admission still needs its own freshness and budget checks. The production observer, service queue integration, coalescing, retry generations and full #717/#719 acceptance remain incomplete.

Host free capacity remains below 3145728 KiB; host-capacity.txt is a snapshot, never a future preflight. No plan install, source preparation, guest run, retirement or publication was attempted. Require fresh host/guest capacity, clock/capabilities, idle venue and pins before fast-forwarding clean PRIMARY to this exact head and installing the new plan. Follow existing qualified receipt/archive/retirement/publication workflow; no predecessor receipt reuse.

Read-only capacity investigation found no sufficient disposable output in the current task checkouts (~25 MiB each) or task artifact directory (~179 MiB). Broader older worktrees contain native app builds, model data and Swift build output whose current use and retention obligations are not established. They were not changed.

The native-worker-20260909-v1/tart-home/vms directory reports 454791220 KiB by du -x, spread across retained proof, forensic, sealing, provision, template and qualification images. This aggregate is NOT a measurement of uniquely reclaimable APFS blocks; images may share storage. It identifies a major apparent storage consumer, not permission or a safe deletion plan. These native venues are outside the named zeoci qualification delegation, and no VM was stopped, moved, resized or deleted. Other-work bundles, recovery backups, user checkout, unrelated caches and evidence remain untouched.
