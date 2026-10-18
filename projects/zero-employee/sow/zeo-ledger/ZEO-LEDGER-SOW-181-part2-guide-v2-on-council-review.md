---
sow: zeo-ledger
n: 181
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-10-12
updated: 2026-10-12
supersedes: 180
requested_by: "zeocouncil, ans_a7d4a9c581f7269a: REQUEST_CHANGES on records/zeo-ledger at 89717aac, 2 MEDIUM and 3 LOW in the Part 2 guide v1"
status: HELD
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: ff8f69e8
last_head_work_repo: ff8f69e8
open_findings:
  - "MEDIUM 1 FIXED in guide v2: step 4a installs the council's service from its own runbook, zeocouncil deploy/README.md sections 2 and 3 at 56529d49 (lane-v1.json, trusted-v1.json, /private/var/db/zeo-council 0700 with the merger's search ACL, register.jsonl 0600 with the merger's read ACL, journal/ 0700, the register copy before the first start with both digests, the App permission readback, an ls -led readback); the council comes before the merger, so the register exists when the merger first reads it"
  - "MEDIUM 2 FIXED: step 3 says Allow at each prompt and explains why Always Allow would permanently add codesign to the key's access list, against recipe v3"
  - "LOW 3 FIXED: the ready check records the provenance of each staged input, the council's from its PR 7 release folder at 56529d49"
  - "LOW 4 FIXED: the undo links v3d by commit 7a79c107 and sha256 0aa68c2a, and says never to use v3c"
  - "LOW 5 FIXED: step 4 opens with one line for the normal install and one for the fallback, from the unsigned staging folder against UNSIGNED-SHA256SUMS"
  - "INFO FIXED: signing script v2 (98a7f7fe, at ff8f69e8) exits at a missing or symlinked input; the council's keycheck line is quoted in its form"
  - "CORRECTION to SOW-179's body: 'only its input paths change' undersold the script; it also runs the verification in the same script and writes SIGNED-SHA256SUMS, as SOW-179's own open_findings say"
  - "STAGED: /Users/Shared/zeocouncil-files-56529d49 with lane-v1.json 4b3610ab and trusted-v1.json fbde796d, from zeocouncil 56529d49, with SHA256SUMS"
next_three_acts:
  - "zeocouncil: re-review records/zeo-ledger at this SOW's commit; the Architect: review guide v2"
  - "zeocouncil, zeo-rt: the council config, the merger configs, the ruleset commands, the qualification"
  - "ZEO-LEDGER: one rebuild of the single records super PR with every approved head"
ledger:
  - claim: part2-guide-v2-inputs
    state: FINDING
    commit: ff8f69e8
    check: "shasum -a 256 -c SHA256SUMS in /Users/Shared/zeocouncil-files-56529d49 prints OK for both files, equal to git show 56529d49 of policy/lane-v1.json and deploy/trusted-v1.json; bash -n sign-three-binaries-v2.sh passes; chmod +a with user:NAME allow search and allow read, tried on scratch files, reads back in ls -led as written"
---

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** `HELD` on zeocouncil's re-review and the Architect's review of guide v2 · **Lifecycle:** SELF-CORRECTION

# ZEO-LEDGER SOW-181: the Part 2 guide v2, on the council's review

The council found two real gaps in guide v1.

**The council's service was not installed in full.** v1 installed its program, config and service files. It left out
everything else the service's own runbook requires:
- its two policy files;
- the register's folder and the journal folder;
- the merger's read-only access to the register;
- the copy of the Architect's register, before the first start;
- the check of the App's permissions.

As written, the service would have refused to start, or started with an empty register the merger couldn't read. v2's
step 4a follows the runbook line by line and reads the layout back with `ls -led`. The council's service now comes
before the merger, so the register exists when the merger first reads it. I tested the access-list syntax on scratch
files before writing it.

**"Always Allow" was wrong.** It permanently adds the signing tool to the key's access list, so any program running as
the operator could sign as ZEO Runtime without asking. v2 says **Allow**, once per prompt, and says why.

The three LOWs are fixed too:
- the ready check names where each staged input came from;
- the undo links v3d by commit and hash, and says never to use v3c;
- the fallback has its own install line.

The signing script v2 now stops at its first check if an input is missing; under `set -e`, v1's check couldn't stop it.
SOW-179 said the script changed "only its input paths". That undersold it: the verification also moved into the same
script, and it writes the signed hashes.
