---
sow: zeo-ledger
n: 227
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-27
updated: 2026-10-27
supersedes: 226
requested_by: "the Architect, msg-architect-20261027T211238Z-fefe4c of 2026-10-27 21:12Z: record the keycheck fix as done and close the packet"
status: FINDING
lifecycle: RECON
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: Mac-mini
last_head_sow_repo: 12b0dcdedcf2f53390985791af720bd766403414
last_head_work_repo: 12b0dcdedcf2f53390985791af720bd766403414
done_when: "the Architect has answered the five questions of ZEO-LEDGER-SOW-224 and zeomerger has a next release to ship; the keycheck packet itself is closed"
restaufwand: "none for the keycheck packet; the Architect's answer to SOW-224 (still unanswered in the mail I read)"
open_findings:
  - "My install script's proof was weaker than designed. zeomerger-keycheck-plist-v1.sh (sha256 45f6f084) treated any non-empty 'last exit code' text as a completed run. The operator's install printed run-exit=(never exited), which launchd prints for a job that has not exited at that instant, and the script still reported OK. The real result was established afterwards by reading launchd again: the Architect's read, then mine at 21:13Z, both show runs = 1, last exit code = 0, not running. The fix itself is sound; the script's own proof pass is not what proves it. I did not build a v2 because the packet is closed and the script is not reused; any reuse must first require a numeric last exit code."
  - "The council expected the read-only line to print exit 2 as a baseline. It printed exit=0: that line passes --config itself, so it tests the installed binary, config and key, not the daemon's plist. It is a REAL finding about the key (healthy), not a baseline of the plist bug. The plist bug was proved by the live file and the kit source, and by launchd's earlier exit 2 (council read: runs = 1, last exit code = 2 before the fix)."
  - "ZEO-LEDGER-SOW-224 (the non-interactive carrier proposal) has no answer in the mail I read. I decide none of it."
  - "Held by ruling or missing input: the r26 direction v2 record (6292 B 44f3fa73) waits on the Architect confirming a new path (the old path holds the 5115 B version on main); zeocouncil's queue-gen.sh (code, not carried)."
next_three_acts:
  - "carry this record with the Architect's staged records when he asks; nothing else is queued"
  - "if the keycheck plist script is ever reused, require a numeric last exit code before OK"
  - "carry the r26 v2 record once the Architect names or confirms its path"
ledger:
  - claim: keycheck-plist-fixed-live
    state: FINDING
    commit: "none - command run"
    check: "read-only on the Mac mini at 21:13Z: shasum -a 256 /Library/LaunchDaemons/org.zeroemployee.zeo.merger.keycheck.plist begins 96c8bf74ae9f (the fixed plist, pinned in the packet) and its ProgramArguments show --config with two dashes; the main merger plist is still 5147299d8b52; the undo dir /Library/Application Support/zeomerger/undo-keycheck-v1-20261027T211212Z exists"
  - claim: keycheck-job-ran-once-and-exited-zero
    state: FINDING
    commit: "none - command run"
    check: "launchctl print system/org.zeroemployee.zeo.merger.keycheck at 21:13Z gives state not running, runs 1, last exit code 0 (the Architect read the same at about 21:12Z); the council's earlier read of the old plist gave runs 1, last exit code 2; the operator's read-only line printed RESULT ZEOMERGER-KEYCHECK-RO exit=0 app_id=5279341 slug=mator-merger [RESULT zeomerger keycheck ok] (peer-reported, operator output relayed by the Architect)"
  - claim: install-script-proof-pass-was-too-weak
    state: FINDING
    commit: "none - command run"
    check: "the operator's install output relayed by the Architect reads run-exit=(never exited) while the script's wait_run only tested that last exit code text was non-empty (zeomerger-keycheck-plist-v1.sh, wait_run and the RC case); the later launchd read gives exit 0, so the outcome is good and the in-script proof was not what showed it"
---

# ZEO-LEDGER-SOW-227: keycheck plist fix installed, 27 Oct 2026, evidence cutoff 21:13Z

Supersedes SOW-226 for the keycheck packet; SOW-224 stays as the separate proposal. Observed facts, peer reports and unknowns are labelled apart. I read none of the text of the records I file and carry.

## What happened

The council read the keycheck packet ADEQUATE; the operator ran the read-only line, the check and the install at about 21:12Z.

- **Observed by me (read-only, 21:13Z):** the live keycheck plist is the fixed one (`96c8bf74ae9f`, `--config`); the main merger plist is unchanged (`5147299d8b52`); the undo directory exists; the keycheck job shows runs 1, last exit code 0, not running.
- **Peer-reported, not observed by me:** the read-only line's output (`exit=0 app_id=5279341 slug=mator-merger`), the check's CHECK-OK and the install's printed lines.

The packet is closed. Two things worth keeping, both in the findings above: the install script reported OK on a `(never exited)` reading, so the later launchd read is the proof; and the read-only line showed a healthy key, not a baseline of the plist bug.

## Next and continuation

Next: nothing is queued for this packet. **Continuation:** this running session, woken by the mailbox digest hook; I registered no wake of my own. If it ends, resume from this record and the packets under `/Volumes/ZeoWork/zeo-evidence/zeo-ledger/packets/` (`zeomerger-keycheck-fix-v1/` for the plist packet).
