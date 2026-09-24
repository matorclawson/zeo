---
sow: zeo-rt
rev: m
n: 13
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-23
updated: 2026-09-23
supersedes: l
requested_by: "operator 2026-09-23 item 3: access permissions before re-pin 2; find a fix that survives new builds and prove it with two different builds; self-deploy's signing must work from a launchd job with no prompt"
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org-zeo-rt
work_repo: zeroemployeeorg/zero-employee
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zero-employee
branch: records/zeo-rt
last_host: matormini
last_head_sow_repo: 1ca8d881
last_head_work_repo: f8606b9d
issue_first: true
next_three_acts:
  - "PR: self-deploy installs into one fixed binary path per job and signs every build with the identity (the fix below), through the gate"
  - "re-pin 2 script: jobs move to their fixed paths, each signed; the operator watches for one first grant per path that touches an external volume"
  - "HANDOVER"
ledger:
  - claim: signed-grant-survives-a-new-build-at-the-same-path
    state: FINDING
    commit: 1ca8d881
    check: "run 20260923T181556Z: builds A (cdhash 237df927) and B (220eb6a1), both signed by 'ZEO Runtime Code Signing' with identifier org.zeroemployee.zeo; TCC.db stored for the fixed path P the requirement 'identifier \"org.zeroemployee.zeo\" and certificate root = H\"093e02c5…\"' (auth_value 2, auth_reason 2 user consent, 18:15:59); build B replaced A at P and read /Volumes/ZeoWork with the row unchanged (still 18:15:59), i.e. no new grant"
  - claim: the-path-is-part-of-the-grant
    state: FINDING
    commit: 1ca8d881
    check: "same run, step 3: build B at a different path P2 got a new TCC row, 18:16:03, auth_reason 2 (user consent), with the same identity requirement"
  - claim: signing-from-a-gui-launchd-job-works
    state: FINDING
    commit: 1ca8d881
    check: "codesign with the identity from a gui-domain launchd job: exit 0 in runs 20260923T181238Z (23 s), 20260923T181317Z (1 s) and 20260923T181556Z (1 s); the resulting designated requirement equals A's"
  - claim: identity-created-key-only-in-keychain
    state: FINDING
    commit: 1ca8d881
    check: "create-signing-identity-v2.sh (sha256 fc1afe36): CN 'ZEO Runtime Code Signing', RSA-3072, CA:FALSE, EKU codeSigning, valid 2026-09-23 to 2036-09-20, cert sha1 093e02c5…, sha256 5ccf88d3…; only the public certificate was written to disk; v1's failed run left no key, certificate or p12 file on disk"
---

# ZEO-RT-SOW-13: macOS volume access across builds: a stable signing identity plus a fixed path

## The problem (from SOW-09)

- **Ad-hoc grants.** The runtime's binaries are ad-hoc, linker-signed (`Identifier=a.out`, no
  team). macOS privacy protection (TCC) records a Removable Volumes grant for such a binary with
  its **cdhash**. Re-pin 1's binary is stored as `cdhash H"d90a6a06…"`.
- **Consequence.** Every new build is a new application to macOS. Self-deploy's first deploy of a
  job that touches an external volume would block in `open()` on a prompt only the operator can
  answer. That happened twice on 09-23 (SOW-12).

## The proof

Setup:
- **The identity.** The operator created "ZEO Runtime Code Signing" in the login keychain with
  `create-signing-identity-v2.sh`. The key never touched a disk; only the public certificate is
  here, sha1 `093e02c5…`.
- **The builds.** Two different zeo builds, A (from e0892043) and B (from b3aadce1), were each
  signed with `codesign --sign "ZEO Runtime Code Signing" --identifier org.zeroemployee.zeo`.
- **The probe.** Each build ran as a one-shot **gui-domain launchd job**, the same context as the
  CI jobs, and read a real file on `/Volumes/ZeoWork`.

Run `20260923T181556Z`, with its TCC rows read from this session. The script's own TCC readings
said "none" because they ran inside iTerm2, which cannot read TCC.db.

| step | what ran | result |
|---|---|---|
| static | A: cdhash `237df927…`; B: cdhash `220eb6a1…` | **One designated requirement**, `identifier "org.zeroemployee.zeo" and certificate root = H"093e02c5…"`. B satisfies A's. |
| 1 | A at fixed path P | Prompt, allowed. TCC row for P (18:15:59, user consent). **Stored requirement: the identity, not a cdhash.** |
| 2 | B replaces A at the same P | Read the file. **No new prompt; the row is unchanged.** The grant survives a new build. |
| 3 | B at a different path P2 | New row for P2 (18:16:03, user consent): a prompt appeared and was allowed. **The path is part of the grant.** |
| 4 | `codesign` from a gui-domain launchd job | Exit 0 with the right requirement: 1 s in two runs, 23 s in the first. |

## The fix (both parts are needed)

1. **Sign every runtime build** with "ZEO Runtime Code Signing" and identifier
   `org.zeroemployee.zeo`. After signing, check the binary against the pinned requirement with
   `codesign -v -R=<requirement>`.
2. **One fixed binary path per job** (a "slot"), for example
   `~/.local/share/zeo/bin/slots/<label>/zeo-darwin-arm64`.
   - A deploy keeps every version at a versioned path, for records and rollback, and atomically
     replaces the slot's file with the new signed build.
   - The plist's `ProgramArguments[0]` stays the slot path, so the plist no longer changes on
     deploy, and the job is restarted.
   - Rollback puts the previous version's bytes back into the slot.

With both, each slot that touches an external volume needs **one** first grant, answered at the
screen once, at re-pin 2. After that, no deploy of that job prompts again.

**Merged self-deploy (#146) does not do this yet.** It installs each commit at a new versioned
path and rewrites `ProgramArguments[0]`, so every deploy would be a new path and a new prompt. It
needs a PR before re-pin 2.
- **Engine:** install into the job's slot.
- **Builder:** sign after extraction. The signed-log digest proves the unsigned build; record both
  the unsigned and the signed sha256; verify the requirement.
- **Health:** check the slot program's signature.

## Signing from launchd, and before login

- **From a gui-domain launchd job:** works with no dialog (step 4).
- **Before anyone logs in after a reboot:** no gui-domain job runs at all, not the four CI jobs and
  not deploy-watch, and the login keychain stays locked until login. So self-deploy never signs
  before login. A test of a background (user-domain) job could not be bootstrapped that way, and
  was dropped rather than faked.
- **If the keychain is ever locked during a session** (codesign fails with "User interaction is not
  allowed"), self-deploy should **defer**: record it and retry next pass. It must not count as a
  failed deploy or raise a prompt.
- **After a reboot,** CI and deploys resume only at login. The ledger (SOW-12) lists this as a human
  dependency.

## Open

- **Step 4's 23 s in the first run** (18:12:49–18:13:12Z): a first key access, or a keychain dialog
  the operator answered. The operator is asked to confirm. The later runs took 1 s.
- **Proof tooling:** reading TCC.db needs a reader with Full Disk Access (this session). The proof
  script's own readings are blind from iTerm2.

## Evidence

`projects/zero-employee/evidence/zeo-rt/ZEO-RT-SOW-13/`:
- the three proof logs;
- the TCC rows and decoded requirements, with `codesign` output;
- the public certificate and its hashes;
- `create-signing-identity-v2.sh` and `prove-stable-grant-v3.sh`.
