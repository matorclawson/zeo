Operator confirmed SSH route: `rodbot@mac-mini`. Run the following **on localhost**; everything inside the quoted command executes on matormini, where the packet, runtime and zeoci VM reside.

```bash
ssh -t rodbot@mac-mini '
  export PATH=/opt/homebrew/bin:/usr/bin:/bin:/usr/sbin:/sbin
  packet=/Users/rodbot/.local/share/zeo-independent/pr135-approved-67d049f9-20260919
  /usr/bin/security unlock-keychain /Users/rodbot/Library/Keychains/login.keychain-db </dev/tty &&
  shasum -a 256 -c "$packet/prepared.sha256" &&
  /bin/bash "$packet/operator-qualify-attest.sh"
'
```

The password prompt is for matormini's login Keychain, entered only in the SSH terminal. No GitHub login, token copying, reviewer identity transfer or local file access is needed. The script uses matormini's established matorclawson publishing profile. It verifies the approved head, installs/runs the fresh full gate, and posts/reads back the App check; no source push or merge. All effectful steps remain operator-triggered.

Immediately before this handoff: PR135 remains OPEN/APPROVED at `67d049f93aeea0e6f1f74d29abe33e485e178747`; the worker worktree is clean at that SHA, the complete prepared manifest passes, and no dispatch claim exists. The [flat source/evidence and script packet](https://github.com/rodriveracom/org-zeroemployeeorg/releases/download/issue-717-elders-review-20260919-v2/issue-717-pr135-approved-67d049f9.md) remains unchanged. I will read resulting records directly; terminal-output relay is unnecessary.

```text
git rev-parse HEAD
eab2b32b1b46989eee514de90f52275e72d21145

git status --short
(no output)
```
