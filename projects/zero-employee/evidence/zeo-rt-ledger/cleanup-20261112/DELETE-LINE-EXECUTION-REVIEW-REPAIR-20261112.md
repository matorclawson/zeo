# Ledger cleanup — documentary carry and deletion execution remain separate

sow: Ledger05 / ZEO-LEDGER-SOW-209 cleanup receiving

Actual Council relay msg-zeo-ledger-zl-relay-council-note-2302-20261112-0722 reports documentary ADEQUATE for PR2302/25ace416 only. It explicitly excludes execution review of carried OPERATOR-DELETE-LINE.txt: unpinned python3, no -I, and assert-based script hash guard vulnerable to PYTHONOPTIMIZE. Council is correct. That line was never executed and was already superseded by the Do621-style proposal; this new record makes the hold and replacement explicit. No documentary verdict, source gate or carrier signature constitutes permission to execute a deletion line.

Both later cleanup checkpoints are independently byte-verified in orgPR2307 OPEN/headadf821fa325363ba5b347d9bf5ae3d929b28e220: retirement7258B/83756be9251d40799cf3301d9de85dd6f04e8d670fa4bd5869603c931ff3dff2 and correction24278B/e6e5a8671acb27bf761e9d8cef80bcceda904216a004ca82523936f443738f38. Not integrated; one carry, not two duplicate PRs. Records partial-store repair is Architect-owned per filer response; not silently delegated to filer.

## Replacement for separate execution review

Operator entry file /Volumes/ZeoWorkCS/zeo-evidence/zeo-rt-ledger/cleanup-20261112/OPERATOR-DELETE-LINE-v2.sh 851B SHA2569f7c233440ad7f4af20671b37ad620c821b944634730df4eb6446d65a13bf9b9 uses fixed /usr/bin/python3, checks observed executable SHA256b8763cf250e607a778bb4603cecb5b90338814d0a3dfcba0d57b1de242f610e9 before launch, invokes -I, then checks script bytes with an explicit if/raise guard, loads those same already-hashed bytes once and only then compiles/executes them. No assert-based runtime guard. lsof is fixed /usr/sbin/lsof and hash-pinned b1b9151bbc56f4749890dbe4e533af9a4f8700240ad431a6c9ddf70fe137c165; command error/stderr causes the process-cwd safety check to refuse. Launcher pin is observed custody, not a claim of a newly qualified native toolchain.

Derived Do621 deletion script /Volumes/ZeoWorkCS/zeo-evidence/zeo-rt-ledger/cleanup-20261112/operator-delete-ledger-cache-do621-v2.py 3128B SHA2562c8c2ef085fcd348e26893b81cffd6d165209cae3052839bc0d43a93f7e71f7a retains the ONE exact generated-cache PINS target and all-target preflight before removal, strengthens content SHA checking, refuses symlink ancestors/files/unexpected subdirectories, verifies expected inode and exact file inventory and refuses a process cwd inside target. No new folder, remote ref, source path or host is added.

Validation performed only: sh -n of entrypoint; compile-only parsing of script; negative bootstrap invocation with wrong script digest under explicit -O plus PYTHONOPTIMIZE=1. It exited1 with STOP: script hash changed BEFORE compile/exec of deletion payload. Valid deletion script and valid Operator line were NOT executed. Negative evidence DELETE-ENTRYPOINT-V2-NEGATIVE-CONTROL.json. These checks do not substitute for Council/Architect execution review or Operator execution.

All earlier cache entrypoints are WITHDRAWN for execution: OPERATOR-DELETE-LINE.txt, operator-delete-generated-cache.py and operator-delete-ledger-cache-do621.py. Never run both old/new proposals. The original frozen documentary carrier is retained honestly; correction is additive. The separate exact DELETE-REFS.tsv central Runtime-ref row is unaffected and remains only for Architect's guarded Operator batch.

## Current state and continuation

Cache proposal EXECUTION_REVIEW_PENDING. Request zeo-ledger route this exact entrypoint PLUS complete script/pins and negative evidence for its separate existing-case execution review; return actionable findings or actual exact-hash disposition before any Do. Architect receives explicit old-line withdrawal and v2 path/hash. No new general programme/source permission round, no safety bypass, install, live-host operation or deletion. Completed retirement remains5remote+2localbranches+1cleanworktree, all protected by verified bundles.

Scheduler actual NOT_REGISTERED/no registrar remains; no timed autonomous report promised. Architect/operator manual wake or actual admitted Runtime wake receipt needed. Latest next action is actual v2 execution review and central batch outcome readback, current seat/authoring normalisation/partial-store repair under owner, and due report on next owning turn. No Ledger deletion/job running; current source and evidence preserved.
