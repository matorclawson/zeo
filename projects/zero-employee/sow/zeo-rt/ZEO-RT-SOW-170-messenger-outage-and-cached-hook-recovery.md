---
sow: zeo-rt
rev: a
n: 170
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-11
updated: 2026-10-11
supersedes: ZEO-RT-SOW-169-observed-liveness-and-live-orgchart-design.md
requested_by: "operator directive 2026-10-11: restore Messenger after its external-volume failure; repair the supplied UserPromptSubmit pin refusal."
status: HELD
lifecycle: SELF-CORRECTION
issue_first: false
restaufwand: 4
abweichung: SCOPE-CHANGED
next_three_acts:
  - "Obtain an actual affected-session prompt and bounded tool-read result; do not conflate a responding server with actor recovery."
  - "Reconcile original liveness verification and release its own host slot normally after terminal evidence."
  - "Return the outage findings to Messenger, retain the temporary hook receipts, and resume the observer/export and persistent-ladder plan."
done_when: "Affected-session prompt and bounded external-volume read -> PASS with explicit host/user; Messenger network identity/read/write -> PASS; original liveness verification reconciled at its exact head. No service or actor recovery claim from process presence alone."
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeo-recovery-20261003/records/rt-publication-20261008
work_repo: rodriveracom/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee-worktrees/rt-codex-recovery-20261003
branch: records/zeo-rt
work_branch: principal/rt-observed-liveness-20261011
last_host: matormini
last_head_sow_repo: a45708f04c0c4315b39c0356cf09915b9449fe7e
last_head_work_repo: 84a0e7e5208daef729452eaa4aae9343beac4a0a
ledger: []
---

# ZEO-RT-SOW-170: Messenger outage and the cached prompt hook

The Operator directed RT to restore Messenger after supplying its owner's report of EPERM on both external volumes following two launchd consent probes. This is a bounded operational recovery under that direction, not takeover of Messenger's dirty worktree. Messenger's inference about a changed consent decision is not established by RT's measurements. No credential store or TCC database was read; no consent probe, permission reset, process signal, actor restart or repository edit was performed in Messenger's seat.

## Observed service versus unverified actor

On matormini as rodbot UID501, RT could stat and read its admitted files on AIPEMedia1 and ZeoWork. Both ac.zeo.tccprobe-direct and ac.zeo.tccprobe-bash were absent from launchctl list; ~/.cache/zeo-tcc was absent. Their absence is an observation, not a cleanup action by RT.

The existing daemon PID13739, started October11 at03:55:05BST, listened on100.123.206.49:7743. Correctly attributed RT /v1/version and /v1/inbox requests returned HTTP200 within a five-second bound. The installed network client returned zeo-rt generation1 for whoami, and stored the Operator's Architect ping and the incident coordination messages. This establishes current service read/write availability. /health returned404 and is not a successful health check. An initial instance query parameter returned400; the supported X-Zmail-Instance header was used for the successful checks.

Verified installed hashes are zmsgd70310fb7d848ae94f2ecc76c859bcfca0e993c505b4f8567bdb5fc46bce2e963, local CLI081dc2b7d2f08179b70abfea1e2156035bc7dadd9d511ce2e94d1ce6e3eca8a1 and network clienta121106a3738fbb4aac1e3d3d023538dd475bc848c2ab4c4c3dbd0660b8d7c68. No daemon restart was needed or performed. A living Messenger tmux pane is not proof its tools work. The owner's bounded Bash/repository-read result remains requested.

Messenger's source worktree was inspected without editing: branch zeomessenger/super-pr-20261011, head4b20233c1cba0b1b35ebc8fac37b599161d8bbd3, with dirty and untracked implementation/test files. The quoted historical claim that all work was committed does not establish current cleanliness. All of it remains untouched.

## The prompt-blocking failure and the corrected recovery

Rod supplied a UserPromptSubmit error from /Users/rodbot/.local/bin/zmail: its expected relay hash6f4c7c74eda8b0f79593f221c7be0d42fa2b9ac97775092f0d0fadb96d636081 could not be established. The retained relay in peer-first-implementation-20261008/current-main-artifacts/artifacts/zeo matches that exact hash when read by RT. The installed local client searches there; no adjacent relay exists. The ordinary ~/.local/bin/zeo is a different pinned historical tool23835ce2 and was not substituted. A failed hash read under EPERM is indistinguishable from a wrong hash in the old error. The affected session's actual errno/override is not yet measured.

First RT backed up the global Claude settings privately and changed only UserPromptSubmit's mail command to the existing network client guarded by its exact SHA256. The Operator then demonstrated that the running session still invoked the old path. Correction: a changed settings file does not prove the running hook configuration has changed. That first intervention was insufficient for the cached session.

RT then preserved the zmail symlink metadata and redirected that alias to a small installed notification wrapper. Only notify delegates to the existing exact-hash-guarded network client; all other verbs execute the original local client. The daemon-pinned local CLI bytes and all other aliases/wake hooks remain unchanged. The exact old hook command was tested as RT, including an intentionally unavailable local-backend override: no pin error, no stderr and no prompt-blocking exit2. Existing remote notify returns1 with empty mail because its final grep finds no IDs; this is recorded as an owner repair finding, not misreported as exit0. A non-notify whoami control still used the original local path successfully.

This is an interim routing repair, not a declaration of recovered external-volume access, a new identity boundary, or a new authentication mechanism. The daemon's existing identity checks and backend pin remain in force. Settings and alias backups contain local private configuration and remain local under /Volumes/AIPEMedia1/code/zeo-recovery-20261003/messenger-incident-20261011/. They are not uploaded. The safe metadata receipts there bind the settings before/after hashes and the original alias. The installed wrapper's SHA256 is1f1c7d010a4792a902f474c9fb1a4f7f4fa0e4703d139540cc62a75221a64e2b. Its rollback must compare the current wrapper/alias with that receipt before restoring; do not overwrite a successor owner's change.

Messages rt-operator-ping-hook-pin-20261011-v1, rt-userprompt-pin-failure-20261011-v1, rt-hook-interim-repair-applied-20261011-v1 and rt-cached-hook-alias-repair-20261011-v1 inform the Architect/Messenger through zmsg. The Operator retried and then reported "it seems to be working again". This is attributed confirmation of the affected prompt's recovery. The owner's bounded external-volume/tool-read result remains pending; this chain remains HELD on that result and permanent owner reconciliation, rather than claiming end-to-end volume recovery.

## Runtime work continues independently

The original admitted ENG-UK liveness qualification remains owned and tracked; it was not cancelled, replaced or inferred successful because of this incident. Source84a0e7e5208daef729452eaa4aae9343beac4a0a on verified base0d402d723854ff19e87a30fe6d58c6a5d41511b4 adds the first bounded read-only live registry projection. Focused TestLive passed; full Runtime verification was still running at this filing. Signed verification/publication has no result yet. Original wrapper/holder70275 and local coordinator sessions61047/53268 must reach terminal evidence and normal release. DuckTyper's duration ask was answered with the actual stage and no invented ETA.

The next Runtime scope remains SOW169: admit exact safe metadata observations, obtain Messenger's authorised cross-seat summary, then build the durable deduplicated/fenced ladder using existing recovery mechanisms. No observer, five-minute chart service, provider nudge, STALE notification, actor admission or fleet installation was enabled by this first source increment.

DuckTyper's separate structured-ledger authoring ask was source-checked: current sow set coerces scalar fields; sow add appends strings; no supported CLI operation was found for ledger[] mappings. RT acknowledged that tool gap, prohibited a fabricated command/frontmatter bypass, and retained it for a small authoring follow-up. It does not displace the Operator's liveness priority.

All findings, interventions, corrections and open confirmation requests in this batch are filed in this add-only SOW. Messenger owns the permanent product repair and its source branch; no temporary operational recovery is silently promoted into that repository.
