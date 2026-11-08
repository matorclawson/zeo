---
sow: zeo-rt
project: zero-employee
n: 417
rev: 1
supersedes: 416
schema_rev: 17
created: 2026-10-13
updated: 2026-10-13
requested_by: "operator directive 2026-10-13"
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
last_host: matormini
last_head_sow_repo: b79d34109cc1773e6b47ac57453b890ba97b61cf
status: HELD
lifecycle: HANDOVER
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/worktrees/rt-ax-discovery-20261012
branch: zeo-rt/job-placement-planner-20261013
last_head_work_repo: 7de7bbd2b6b974125f8d0b6b3531d732ce699102
restaufwand: 3
restaufwand_unit: steps
done_when: "Exact source and rendered bootstrap sensitive voices -> Ledger guidev6 and actual attended PROVED"
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "Sensitive v4 source qualified; exact source approvals and live-window freeze ruling remain pending before operator use"
next_three_acts:
  - "Reconcile Council and Architect exact auth/controller and bootstrap verdicts"
  - "Ledger files guidev6 only with all approved source pins and actual verdict ids"
  - "Operator runs attended credential/proof/safe-cleanup flow; actual PROVED alone releases Core freeze"
---


# Additive auth v4 and controller v3.2b repairs

Parent zeo-rt#359. Architect msg-architect-20261013T175840Z-b9ec3e and Council withdrawal msg-zeocouncil-zeocouncil-61-v3-withdraw-20261013 supersede all sensitive import60af/cleanup66d7 APPROVE claims: those and controller171d are REQUEST_CHANGES. The records415 and416 approvals remain documentary only. Bootstrap416 delta approval does not make its renderedfb3 usable. No predecessor is rewritten.

The v4 import paste is 7dbda1dc129097bb6425f55a7b39f4c4b47a4d314ccdec48010590f55cdc249b; cleanup v3 is e88b4da04fab872975a286c31a72613f9f62d17060c9483a8469da487c60c788; controller v3.2b is 9a1041d1631cfa03b59e7c3354a9d1a6912dba672a88a85c055924be9a2d9d81. Evidence is projects/zero-employee/evidence/zeo-rt/sow417-20261013. Nested role f485905cbda9c177f7dadd6076e4ffc2784802f67041da1aaf325b7bdcf708e5 and root guard f71abccb6c6b2833845fdac6b24478442b4121e4079a3b26e30fa3d6dd0e6175 are rendered into both pastes. Diffs against consumed source415 are retained.

HIGH1: every read -d heredoc is serialized with printf '%s', preserving exactly its existing final newline. Native tests execute the actual outer extraction and production pin checks in both pastes, and the nested role read and hash check, matching emitted bytes to exact files. The original v3 tests compared embedded files and missed this execution path.

HIGH2: login, logout and API each pass /usr/bin/env HOME=/Users/rodadmin GH_CONFIG_DIR="$PROFILE" GH_PROMPT_DISABLED=1 explicitly through the unchanged bounded runner. Both role and root guard cd / at entry; root guard sets HOME=/var/empty before its jq calls. Three native tests invoke those production commands through the real bounded implementation with a harmless owned fake gh: its observed environment is the explicit operator profile and cwd /, with inherited host/profile settings excluded. No real gh token/auth/API is executed.

HIGH3: both early prior-state failures clear rootdir before fail. Native tests execute the production gates (only the root UID stat expectation translated to owned504 for the fixture), with the production finish() installed as the EXIT trap. Missing, malformed, predecessor-v2 and wrong-target state all exit7 with state-unreadable/UNKNOWN, without recovery/checkpoint writes or state modification. The actual root owner/permission gate and real role operations are not qualified. This does not authorize adapting a predecessor recovery to the new target.

Council activation HIGH: removed the fixed open-Core121/122 list; the scoped exactly-one-proof plan and current register scan remain. Head06b137a5a7878e114a42c0315b6e133fb9f516cf/baseb86259fc13c1e9ce7db2c29a7eb9b71ddea4b796 and all config/plist/binary/snapshot pins remain unchanged. MEDIUM remains CONDITIONAL: Council permits an explicit Architect ruling freezing every other Core verdict from activation through final PROVED or UNDONE. Request rt-golive417-core-verdict-freeze-ruling-20261013-v1 is pending; this source comment is no authentication or structural veto. Without the actual ruling and both reviewers' acceptance, do not use this controller. The 600-second live window is not safe merely because the initial plan refused other candidates.

LOW repairs: cleanup refuses a final line with merge_state=UNKNOWN or MERGED even if recovery=complete; unknown() disables the import EXIT trap before its one conservative RESULT; native injection with the trap armed returns exactly one RESULT. Root jq's home is separated as above. Council withdrew its su -f INFO in ans_4a74d141258377e9: arguments after login pass -f to zsh/NO_RCS, suppressing user rc files; /etc/zshenv remains read. Earlier routing warning is corrected, not repeated in the guide.

Missing-final-line limitation remains explicit: ordinary cleanup is HELD if no safe final controller result exists. Never manually delete state or report token absent from an incomplete import/recovery. The guide must route attended manual recovery to the Architect, retain protected state and backups, inspect the exact original attempt and credential profile, and obtain an explicitly reviewed removal/revocation procedure. This packet does not invent emergency cleanup authority or claim to implement that procedure. Token expiry is an operator choice tomorrow, not a provider-verified or machine-enforced deadline.

Native original49197, ordinary ENG-UK-0006 UID504 job zeo-rt-auth417-source-gate-20261013-v1, completed2026-10-13T18:02:45.844434Z; native and wrapper exit0, normal2-second resultok release. Ten inherited guard/fault witness groups passed; new extraction/environment/refused-recovery/single-result witnesses passed, path log d86464c6bffd268aaf89449f4576b1de131d6133259730bb215f04d465df2d02. Inputs were hash-checked before and after; all received artifacts matched source before filing. No actual root/sudo/PAM/operator/role/credential/network activation. Native passing witnesses are not sensitive approval or live proof.

Next: exact source reviews, explicit live-window ruling and any additive required corrections; then render and qualify a new bootstrap from the committed controller pin, obtain both exact voices, and Ledger files guidev6 with the three approved blocks and actual verdict IDs. Actual attended PROVED alone lifts the general Core freeze. No token creation, service deployment or independent unsafe retry occurred. Product scheduler source7de, PR249 sequencing and supervision412 design-only approval remain preserved.
