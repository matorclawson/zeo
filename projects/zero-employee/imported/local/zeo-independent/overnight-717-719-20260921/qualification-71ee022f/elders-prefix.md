#717/#719 checkpoint: explicit review admission and progress-preserving ruling completion recovery.

Implementation PR: https://github.com/rodriveracom/zero-employee/pull/138
Published head71ee022f571069bfb5dd20339ffdb3652b06dba2, base9ed71c3eb9cf8f090b2b31f4b5886326dd0ddb6b.

Protected exact-source configuration can now carry a separately explicit admission for canonical assignment and one retained job/resource transaction. Source-only entries remain claim-only. Initial occupancy preserves later PAUSED/BLOCKED/ENDED history, and unknown execution evidence prevents reconstruction. Repeated configuration openings retain the same attempt, job and accounting bytes. Worker startup and qualified production capacity remain open; no live startup configuration was installed.

Published19a Woodpecker79 failed all three bounded completion passes. The new implementation removes one duplicate complete-history scan within each locked answer proof and resumes finalization from the first missing durable stage. Each new write still requires fresh proof. Retained stages keep exact-byte/private-file/link/durability checks, and a completed receipt never bypasses current authority. Tests cover bounded successive proof expiry, unchanged proof/ownership identity, and refusal of symlinked, hard-linked, public or noncanonical release files. Earlier admission/fixture failures and their fixes are retained in the packet. This does not claim the server-side timeout resolved before a replacement-head check succeeds.

The operator's explicit existing-zeoci qualification and receipt-bound publication delegation authorized this checkpoint. Reserved activation, controller retry, ownership, credential/ruleset, act9 and venue-provisioning acts were not performed.
