---
sow: zeo-ledger
n: 226
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-27
updated: 2026-10-27
supersedes: 225
requested_by: "the Architect, msg-architect-20261027T190055Z-ba62e0 of 2026-10-27 19:00Z: record the zeomerger v12 install in my SOW and file the receipt"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: c617525eb4da960d583fd013fd964267509f5e56
last_head_work_repo: c617525eb4da960d583fd013fd964267509f5e56
done_when: "the council has read the keycheck plist packet ADEQUATE, the operator has run its check and install lines, and the keycheck job has run once with --config and ended with an exit other than 2"
restaufwand: "one operator sitting for the keycheck plist packet (check, install) after the council's ADEQUATE; the Architect's answer to SOW-224 (still unanswered in the mail I read)"
open_findings:
  - "The keycheck LaunchDaemon passes -config with one dash. The zeo-cli/v1 kit refuses it as a usage error, exit 2 (zeocore kit/app.go at 2e7cb11fa9aa, singleDash). I read the live plist read-only on 2026-10-27 at about 19:00Z: ProgramArguments are zeomerger, keycheck, -config, the config path; RunAtLoad true, KeepAlive false, installed 12 Oct. So that job has exited 2 on every run and never read the key. A one-token fix packet (check, install, undo, sandbox 17 of 17) and a read-only line are with the council; nothing is on the operator's page until its ADEQUATE. Not proven by the sandbox: launchd itself, sudo, real ownership and modes."
  - "The installer's proof pass (bd26e78a, finished 18:59:59Z, quality complete, not stale, 3 candidates) and the explain output (candidates=3) are the operator's output as relayed by the Architect. I did not observe them."
  - "ZEO-LEDGER-SOW-224 (the non-interactive carrier proposal) has no answer in the mail I read. I decide none of it."
  - "Two pin conflicts raised with the Architect and unanswered at the cutoff: the page pin c4cf6026 (45504 B) no longer matched the file on disk (42468 B, 517f8e2d); the r26 direction record changed to 6292 B 44f3fa73 but main holds the 5115 B version at that path, so the new bytes need a new path (I proposed a -v2 name; I did not choose it)."
  - "Held, unchanged: zeocouncil's queue-gen.sh (code, the Architect's rule); the Tailscale policy record was withdrawn by the Architect and was never carried; ducktyper's retry-cli.patch (code) is not carried; ENG-UK gate workspaces stay until zeo-rt's cleanup verb."
next_three_acts:
  - "carry the staged batches one at a time, each after the previous merges: sovereign-agent 17 files, zeoreviewer and pomar-guest six files, dt-media-vault ducktyper and dt-x-capture nine files"
  - "when the council reads the keycheck packet ADEQUATE, the Architect puts it on the page; read the operator's output with the Architect"
  - "carry the r26 v2 record once the Architect names or confirms a path"
ledger:
  - claim: zeomerger-pr20-merged-and-release-built
    state: FINDING
    commit: "zeomerger@8f0196c5b304dba055fa38454637824cca4d9169"
    check: "gh api repos/rodriveracom/zeomerger/commits/main gives sha 8f0196c5b304dba055fa38454637824cca4d9169 with 2 parents (a merge commit) at 2026-10-27T18:50Z; shasum -a 256 of the release dir's zeomerger gives 7e66521a3cf3458be43a8486bfddb2ef2d5284ab0a1635623d4717441f7ec35a and of RELEASE.json gives 95f9e5743766acf189347aae3a462ff3bdc5fbe20928f083a6da04f7cdfced20, both equal to the operator's release line; RELEASE.json names commit 8f0196c5b304dba055fa38454637824cca4d9169"
  - claim: install-lines-generated-and-council-adequate
    state: FINDING
    commit: "none - command run"
    check: "zeomerger-line-v12.sh (sha256 634a5b94, council ADEQUATE record 2fa115cd) generated check 2cd8a458, install a67f8414 and explain ad8a464d from the operator's values; shasum -c of the packet SHA256SUMS all OK; the council read the lines ADEQUATE (record sha256 0b13be5ad5d7c652...); the filed page holds each line verbatim (grep -F of the whole line)"
  - claim: zeomerger-v12-binary-installed
    state: FINDING
    commit: "zeomerger@8f0196c5b304dba055fa38454637824cca4d9169"
    check: "read-only on the Mac mini at about 19:01Z: shasum -a 256 /usr/local/libexec/zeomerger/zeomerger gives 7e66521a3cf3458be43a8486bfddb2ef2d5284ab0a1635623d4717441f7ec35a (file written 18:59, root:wheel); shasum of the main merger plist gives 5147299d8b52 and of the config gives c038b3477c25, both equal to the preflight values, so neither changed; the undo dir /Library/Application Support/zeomerger/undo-v12-20261027T185927Z exists; launchctl print of the merger job gives state not running, runs 1255, last exit code 0"
  - claim: keycheck-daemon-has-always-exited-2
    state: FINDING
    commit: "zeocore-kit@2e7cb11fa9aa"
    check: "cat of the live /Library/LaunchDaemons/org.zeroemployee.zeo.merger.keycheck.plist (978 B, sha256 c67114b47f52) shows the argument -config with one dash; zeocore kit/app.go lines 272-273 and 284-293 return Usagef for any single-dash token, kit/exit.go ExitUsage = 2; I did not run the job and could not read its stderr log"
  - claim: keycheck-plist-fix-packet-tested-in-sandbox
    state: FINDING
    commit: "none - command run"
    check: "bash sandbox-test-v1.sh in /Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/zeomerger-keycheck-fix-v1/ gives 17 passed, 0 failed (stub launchctl, id, chown, stat; the old plist is a byte copy of the real one); the new plist differs from the live one in exactly one line and plutil -lint is OK; launchd, sudo and real ownership are not proven"
---

# ZEO-LEDGER-SOW-226: zeomerger v12 installed, 27 Oct 2026, evidence cutoff 19:01Z

Supersedes SOW-225 for the merger chain; SOW-224 stays as the separate proposal. Observed facts, peer reports and unknowns are labelled apart. I read none of the text of the records I file and carry.

## What happened (the merger chain)

The operator merged zeomerger PR 20 at about 18:40Z; gold main is `8f0196c5` (a two-parent merge). The release run built the signed binary twice (equal). I generated the check, install and explain lines from the operator's own values after checking those values against the live bytes; the council read them ADEQUATE and the Architect put them on the operator's page. The operator ran all three at about 18:59Z.

- **Observed by me (read-only, 19:01Z):** the installed binary is the release (`7e66521a3cf3`); the main plist and the config did not change; the undo directory exists; the job has run 1255 times and its last exit is 0.
- **Peer-reported, not observed by me:** CHECK-OK; the installer's `OK installed=binary ... run-exit=0`; the proof pass `bd26e78a` finished 18:59:59Z with quality complete, not stale, 3 candidates; the explain readback `OK (candidates=3)`. The undo line stays on the operator's page.

## The keycheck daemon

The Architect asked what exit 2 means. From source and the live plist: a usage error. The keycheck job's plist uses `-config`, which the kit refuses, so the job never read the key; the merger itself merges normally and is not affected. I prepared, for the council only, a read-only line (the installed keycheck with `--config` as the service user, printing the exit, the RESULT lines, app_id and slug, never the key) and a one-token plist fix with its own check, install and undo lines. Neither is on the page.

## Next and continuation

Next: the staged carriers, one at a time; the council's read of the keycheck packet. **Continuation:** this running session, woken by the mailbox digest hook; I registered no wake of my own. If it ends, resume from this record and the packets under `/Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/` (`zeomerger-keycheck-fix-v1/` for the plist packet).
