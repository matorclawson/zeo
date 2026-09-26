---
sow: zeoapp
n: 5
rev: a
schema_rev: 17
genre: sow
project: zeoapp
created: 2026-09-25
updated: 2026-09-25
requested_by: "zeoapp#3, operator directive 2026-09-25"
status: BLOCKED
lifecycle: ESCALATION
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeoapp
work_repo: rodriveracom/zeoapp
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeoapp-zeoapp
branch: records/zeoapp
last_host: matormini   # LocalHostName reads Mac-mini (zeoapp#2 §1)
last_head_sow_repo: 690fb410
last_head_work_repo: 6b4c5dae
open_questions:
  - id: zeoapp#5#o1-zeobuild-account
    q: "To the operator: run the §3 block on eng-uk-0006 (a non-admin build account, zeobuild, reachable only by matormini's key from matormini's address) and paste its readback."
    status: OPEN
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "ssh -o BatchMode=yes rodbot@100.125.183.112 -> Permission denied (publickey) (evidence ZEOAPP-SOW-05/build-host-auth.txt); authorizing a key and creating an account are operator acts (boot prompt §2)"
next_three_acts:
  - "operator: the §3 block on eng-uk-0006, and its readback"
  - "ZEOAPP: ssh -o BatchMode=yes zeobuild@100.125.183.112 'id -un; id -Gn' -> zeobuild, no admin; then the toolchain readback"
  - "ZEOAPP: the renderer spike (ZEOAPP-SOW-03 §2.3) in /Users/zeobuild"
ledger:
  - claim: build-host-auth-refused
    state: FINDING
    commit: 690fb410
    check: "evidence ZEOAPP-SOW-05/build-host-auth.txt: ssh -o BatchMode=yes -o ConnectTimeout=10 rodbot@100.125.183.112 -> 'Permission denied (publickey)', exit 255; not retried (boot prompt §2)"
    gate: "read-only recon"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `BLOCKED` on the operator's act in §3 · **Lifecycle:** ESCALATION · **Rev:** a

# ZEOAPP-SOW-05: access to the build host, blocked on one operator act

## 1. What happened

ZEOAPP-SOW-03 §3.2 names eng-uk-0006 as zeoapp's only host for native builds, by the operator's answer.
- **The first contact was refused.** From matormini, `ssh -o BatchMode=yes rodbot@100.125.183.112` was refused with `Permission denied (publickey)` (`build-host-auth.txt`). It was not retried.
- **matormini offers one key:** ED25519 `SHA256:JAZpLUqics9Ffa+lFQ+CXBlQNA3dY71vOJfHiLOQOnE`.
- **That key was retired there on purpose.** It *was* authorized for `rodbot` on eng-uk-0006, and the Pomar stream's runbook removed it on 2026-09-24 as a key "whose purpose nobody can name" (`POMAR-SOW-02` §1.7 and §3b item 4 on `records/pomar`; the operator's readback "JAZp key removed; your iMac key kept").
- **Its purpose now has a name:** zeoapp's native builds from matormini.

## 2. Why a separate account, not `rodbot`

- **`rodbot` on eng-uk-0006 is a credentialed account.** POMAR-SOW-02 §1.8 records the Pomar seat's GitHub token stored as a plain-text file readable by `rodbot`.
- **zeoapp's native tests run candidate code.** Running them as `rodbot` would put that code next to the token. That is what CONTRIBUTING.md:5 forbids on matormini.
- **The operator chose a new build-only account** when asked in chat on 2026-09-25: "New build-only user (Recommended)".
- **The account's properties:**
  - it is non-admin;
  - it holds no credential;
  - it is reachable only by matormini's key, and only from matormini's Tailscale address `100.123.206.49`, with no agent or port forwarding;
  - its purpose is named in the key's comment.

## 3. The operator's block (on eng-uk-0006, from his admin account)

**How to get there:** from the iMac, `ssh <admin>@ENG-UK-0006.local`, or at the machine. Pomar's own runbook uses the same route.

```sh
# 1. The account. Standard (not admin). It asks for a password: use a long random one
#    and keep it in your password manager; nothing zeoapp does uses it.
sudo sysadminctl -addUser zeobuild -fullName "zeoapp builds" -shell /bin/zsh -password -
sudo createhomedir -c -u zeobuild

# 2. Allow it SSH (this Mac limits SSH to the com.apple.access_ssh group).
sudo dseditgroup -o edit -a zeobuild -t user com.apple.access_ssh

# 3. matormini's key, for this account only, from matormini's Tailscale address only.
sudo install -d -m 700 -o zeobuild -g staff /Users/zeobuild/.ssh
echo 'from="100.123.206.49",no-agent-forwarding,no-port-forwarding,no-X11-forwarding ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIHu5Cahnp5WJ+QJBW0fIlTFr4OPu1Javm4VPIPHSWhVX zeoapp-native-builds-from-matormini' | sudo tee /Users/zeobuild/.ssh/authorized_keys >/dev/null
sudo chown zeobuild:staff /Users/zeobuild/.ssh/authorized_keys
sudo chmod 600 /Users/zeobuild/.ssh/authorized_keys

# 4. Readback. Paste all four outputs back.
id zeobuild
dseditgroup -o checkmember -m zeobuild com.apple.access_ssh
dseditgroup -o checkmember -m zeobuild admin
sudo ssh-keygen -lf /Users/zeobuild/.ssh/authorized_keys
```

**Expected readback:**
1. a `uid=` line for `zeobuild`;
2. `yes zeobuild is a member of com.apple.access_ssh`;
3. `no zeobuild is NOT a member of admin`;
4. `256 SHA256:JAZpLUqics9Ffa+lFQ+CXBlQNA3dY71vOJfHiLOQOnE zeoapp-native-builds-from-matormini (ED25519)`.

**Revert:** `sudo sysadminctl -deleteUser zeobuild`.

**The stream's own check afterwards,** from matormini: `ssh -o BatchMode=yes zeobuild@100.125.183.112 'id -un; id -Gn'` should print `zeobuild`, with no `admin` group.

## 4. Pomar's host

eng-uk-0006 is the Pomar stream's host.
- **Everything zeoapp does there stays in `/Users/zeobuild`.** It never touches Pomar's data root (`~rodbot/zeo/pomar-data`) or its processes.
- **Disk:** it refuses heavy work above the org's disk line. POMAR-SOW-02 §1.4 uses 85% there.
- **Xcode:** the host has no Xcode (POMAR-SOW-02 §1.3). If the Command Line Tools can't run `make test`, installing Xcode is the operator's act and shared with Pomar, and a later SOW asks for it.
- **The Pomar stream should know** that the `JAZp` key is back on this host for a named purpose, in a separate account. This SOW is that notice, relayed through the operator and #740.

## 5. Resume pointer

- **Resting status:** `BLOCKED` on the operator's §3 block.
- **Then:**
  1. the stream's check from matormini;
  2. the toolchain readback;
  3. the renderer spike (ZEOAPP-SOW-03 §2.3).
- **Channel audit:** the operator's choice is quoted in §2. No decision exists only in chat.
