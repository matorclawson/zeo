Worker-v2 slice2 exact-source qualification independently verified **PASSED / exit0**.

- Head `f8569db91b5a4549426119846e43c754b4f79751`; unchanged main `71f15edf5d4bff7bf37e71aac8bba7a7efa303d2`.
- Request `51fdf2ceb2fd04c91bc7bba1a39145fcddf870f10241bca2760bd50e8c5412db`: 20 isolated race-enabled repetitions of the previously failing cutover test, then full `make verify`, all passed (`passed-verified-output.log`, verification:L10,L96,L176).
- Trusted receipt reader reverified; source bundle and actual executor log independently matched: **20,821 bytes**, SHA256 `0a2f5850ef3ffadc4bfc81f0422d07b0344050ce16fab75175e3966bceba7e2b`.
- Clock custody/NTP checks passed before and after. Earlier failure was not reproduced; its root cause remains **UNKNOWN**, not declared fixed. Diagnostic commit changes no production guard or timeout.

[Download one flat Markdown packet: verified receipt/full log, complete source/diffs, fourth bootstrap policy and publication script](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-worker-v2-qualified-f8569db9.md)

Published download verified: **760,981 bytes**, SHA256 `52ff1c030510384472438adf3a534f7aa293dd9fffcf745099e2da4388680d0b`.

The fourth workspace-bound policy is prepared, **not installed**: `ci-worker-v2-migration-bootstrap-20260920-v1`, expires **2026-10-03T00:00:00Z**. Same authorized App4796237/R3 and reviewer identity, exact migration worktree; elder authority comment5745752401. Full JSON and script are in the packet (`publication/bootstrap-policy.json:1`, `publication/operator-publish.sh:1`). Branch/PR/policy are absent at preflight; source remains local and clean.

Next operator act from **localhost**:

```bash
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/worker-v2-migration-f8569db9-20260920/publication
  /usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db </dev/tty &&
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-publish.sh"
'
```

This installs the fourth policy, uses the trusted receipt-gated source publisher, confirms the ref, creates a non-draft PR, publishes the App check and reads it back. It does not rerun qualification, merge, transition the worker, activate the controller, write a ruleset or revoke anything. Installation/source publication remain operator-only under the standing instruction. Stop on any failure and reconcile retained records; do not retry the consumed gate script.

Independent elder/reviewer approval and merge remain outstanding. The live migration procedure follows merged qualification; bootstrap revocation follows the first standing-controller App proof, before expiry.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```
