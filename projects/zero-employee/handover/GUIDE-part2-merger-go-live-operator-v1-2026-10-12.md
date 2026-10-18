# Part 2: the merger goes live, so no one merges by hand: operator guide v1

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** SUPERSEDED-BY GUIDE-part2-merger-go-live-operator-v2-2026-10-12.md, on zeocouncil's review · **Author:** zeo-ledger · **Follows:** the zeomerger setup guide v3, Part 1

**Why:** the operator, 2026-10-12: "who will merge those PRs? it is not me, we are supposed to have this now automated".
Part 1 created the two Apps, the two hidden accounts and their keys. Part 2 turns the merger on.

**Where:** on matormini, in Terminal, signed in as `rodbot`, with a browser signed in to GitHub as **rodriveracom**.
**How long:** about 30 minutes, in six steps, in this order. You can stop between steps. Nothing merges by itself until
step 6.

Every file this guide uses is in the org, pinned to a commit, and checked by its sha256 before use.

---

## Before the session: the Architect's ready check

The Architect marks this guide READY only when every line below holds. The operator doesn't do these.

| # | Needed | From | State |
|---|---|---|---|
| R1 | Part 1 done, with the two UIDs | operator | pending |
| R2 | r18 and RULING-471 amendment 1 r5 approved for signature | Architect | **done** (ans_640c06fcfeb813b1) |
| R3 | zeomerger PR 1 approved at `82b964a2` | council and Architect | **done** |
| R4 | The three unsigned inputs staged and matching, in `/Users/Shared/zeo-signing-20261012/` | zeo-ledger | **done**: `2f24eced`, `847e078b`, `f1b9d7d8` |
| R5 | The merger's `config.json` (live false), its sha256, in `/Users/Shared/zeomerger-config-v1/` | zeo-rt | pending: needs `mator-approver`'s ids and the installation ids from Part 1 |
| R6 | The council's `config-v1.json`, its sha256, in `/Users/Shared/zeocouncil-config-v1/` | zeocouncil | pending: needs the same ids |
| R7 | The per-repository ruleset commands for section 7a, filed in the org with their sha256 | zeo-rt | pending |
| R8 | The merger's live `config.json` (live true), its sha256, in `/Users/Shared/zeomerger-config-v2/` | zeo-rt | pending, for step 6 |
| R9 | The qualification of r18 section 5 recorded as passed | zeo-rt | pending, before step 6 |
| R10 | One small approved PR named for the first live merge | Architect | pending, for step 6 |

---

## Step 1. Two signatures (2 minutes)

Type each line to the Architect, exactly.

**RULING-467 amendment 3 r18:** the council approves PRs, and the merger alone updates main.
[Text](https://github.com/rodriveracom/org-zeroemployeeorg/blob/56ff6db83cab689cfc4ab7f5ee5b85ec2243ba6f/projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r18.md)
```
signed beb660d537fc85d07e4e888247d4beeb5f339a1f0e65a9b67d04bcaebd749d8c
```

**RULING-471 amendment 1 r5:** a release on every merge.
[Text](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc/projects/zero-employee/design/RULING-471-amendment-1-pypi-release-on-merge-DRAFT-r5.md)
```
signed 8a24b73def136a707d90425b3c111c7826e29568afa5c3dfad6019c190fb9dcb
```

**What it grants, and how to undo it:** setup section v14, Parts A and B:
[v14](https://github.com/rodriveracom/org-zeroemployeeorg/blob/56ff6db83cab689cfc4ab7f5ee5b85ec2243ba6f/projects/zero-employee/design/SETUP-SECTION-zeo-ledger-signatures-v14-2026-10-12.md).
In short: the merger merges only what the council approved at its exact head, with checks green and nothing on your
veto list, and you keep the reserved list and a veto. Neither takes effect until its conditions read back.

---

## Step 2. The last merge by hand, and your veto list (3 minutes)

**a. Merge zeomerger PR 1.** The merger never merges its own repository, so this one is yours.
1. Open https://github.com/rodriveracom/zeomerger/pull/1 and open the **Commits** tab.
2. Check that the last commit's id begins with `82b964a`. If it doesn't, stop and tell the Architect.
3. Click **Merge pull request**, then **Confirm merge**.

**b. Create your veto list.** The merger holds everything while the list is missing, and after step 5 no one can add
it except through the merger. So you add it now, once:
1. Open https://github.com/rodriveracom/org-zeroemployeeorg/new/main?filename=operator/veto-list.md
2. Paste:
   ```
   # Operator veto list

   Add one line per PR the merger must never merge, in the form "- owner/repo#N". Other lines are ignored.
   ```
3. Click **Commit changes**, choose **Commit directly to the main branch**, and confirm.

**Check:** PR 1 shows **Merged**, and the veto list opens at
https://github.com/rodriveracom/org-zeroemployeeorg/blob/main/operator/veto-list.md

**Undo:** revert PR 1's merge by a PR. To veto a PR later, add a line such as `- rodriveracom/zeoapp#82`.

---

## Step 3. Sign the three programs (3 minutes)

This uses your existing internal signing certificate, **ZEO Runtime Code Signing** (`093E02C5…`). No new certificate is
needed. It signs the merger, the council's service and Pomar's manager, from the reviewed builds, into
`/Users/Shared/zeo-part2-signed-20261012-v3/`. It reads no key and prints nothing secret.

Fetch the script, check it, and run it:
```bash
mkdir -p ~/zeo-setup && cd ~/zeo-setup && gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/handover/part2/sign-three-binaries-v1.sh?ref=cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc" -H "Accept: application/vnd.github.raw" > sign-three-binaries-v1.sh && shasum -a 256 sign-three-binaries-v1.sh
```
It must print `7da688730cee1de5a1c04287ec13d185d1c97b8d8833240ebcea838e1c1b76ff`. If it does:
```bash
bash ~/zeo-setup/sign-three-binaries-v1.sh
```
If macOS asks to use the signing key, enter your password once and choose **Always Allow** for this session. It ends
with `SIGNED: three executables` and three hashes. **Send the Architect the whole output.**

**If it stops with an error,** don't run it again, and send the output to the Architect. The fallback is the exception
that lets the reviewed unsigned builds run until 2026-10-26:
[exception v2](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc/projects/zero-employee/design/EXCEPTION-unsigned-bootstrap-binaries-v2-2026-10-12.md).
To sign it: `signed 41d1d50096543fd76380a1b2562b6a24d5aae8d557ab7ae218514d8893a487ed`. Then step 4 installs from
`/Users/Shared/zeo-signing-20261012/` instead, checked against `UNSIGNED-SHA256SUMS`.

Pomar's signed manager stays in the folder for Pomar's own update step. It isn't installed here.

**Undo:** nothing is installed by this step. The signed copies sit in their own folder, and the originals are unchanged.

---

## Step 4. Install both services and check their keys (10 minutes)

### 4a. The merger

```bash
S=/Users/Shared/zeo-part2-signed-20261012-v3; cd $S && grep ' zeomerger$' SIGNED-SHA256SUMS | shasum -a 256 -c - && sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/zeomerger && sudo install -o root -g wheel -m 0755 zeomerger /usr/local/libexec/zeomerger/zeomerger
```
It must print `zeomerger: OK` before installing.

Its configuration. zeo-rt gives you its sha256 (R5); check it first:
```bash
shasum -a 256 /Users/Shared/zeomerger-config-v1/config.json
```
If it matches:
```bash
sudo install -d -o root -g wheel -m 0755 "/Library/Application Support/zeomerger" && sudo install -o root -g wheel -m 0644 /Users/Shared/zeomerger-config-v1/config.json "/Library/Application Support/zeomerger/config.json"
```

Its two service definitions, reviewed in zeo-rt's SOW-271:
```bash
cd ~/zeo-setup && for f in org.zeroemployee.zeo.merger.keycheck.plist org.zeroemployee.zeo.merger.plist; do gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow271-20261012/$f?ref=eafe1d1fca073f885fadb014500c225fb5360875" -H "Accept: application/vnd.github.raw" > $f; done && shasum -a 256 org.zeroemployee.zeo.merger.keycheck.plist org.zeroemployee.zeo.merger.plist
```
They must print `c67114b47f5223df2759c4c671496e81b7bb7db585ad2934488aef9cb0d2a138` for the keycheck file and
`7ebb5dabff6461db66bc15f58affc46c330b1874e63695e5199f53a279ee7144` for the merger file.

**Check the key first.** Load only the one-shot keycheck. It runs as `_zs-zeomerger` with no login session, which is the
proof r18 asks for:
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 org.zeroemployee.zeo.merger.keycheck.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.keycheck.plist && sleep 5 && sudo cat /private/var/db/zeo-service-users/_zs-zeomerger/keycheck.stdout.log /private/var/db/zeo-service-users/_zs-zeomerger/keycheck.stderr.log
```
It must print one line starting `keycheck ok: app_id=5279341 slug=mator-merger public_key=SHA256:`. If it prints
anything else, stop and send it to the Architect. The keycheck stays loaded and runs again at each boot, which records
the reboot proof at the next planned reboot.

**Only after that line,** load the merger. It runs `plan` every two minutes: it decides and journals, and never merges:
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 org.zeroemployee.zeo.merger.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist
```

### 4b. The council's service

```bash
S=/Users/Shared/zeo-part2-signed-20261012-v3; cd $S && grep ' zeocouncil$' SIGNED-SHA256SUMS | shasum -a 256 -c - && sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/zeocouncil && sudo install -o root -g wheel -m 0755 zeocouncil /usr/local/libexec/zeocouncil/zeocouncil
```
It must print `zeocouncil: OK` before installing.

Its configuration. zeocouncil gives you its sha256 (R6); check it first:
```bash
shasum -a 256 /Users/Shared/zeocouncil-config-v1/config-v1.json
```
If it matches:
```bash
sudo install -d -o root -g wheel -m 0755 /usr/local/etc/zeocouncil && sudo install -o root -g wheel -m 0644 /Users/Shared/zeocouncil-config-v1/config-v1.json /usr/local/etc/zeocouncil/config-v1.json
```

Its two service definitions, reviewed in zeo-rt's SOW-272:
```bash
cd ~/zeo-setup && for f in ac.zeo.zeocouncil.keycheck.plist ac.zeo.zeocouncil.plist; do gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow272-20261012/$f?ref=eafe1d1fca073f885fadb014500c225fb5360875" -H "Accept: application/vnd.github.raw" > $f; done && shasum -a 256 ac.zeo.zeocouncil.keycheck.plist ac.zeo.zeocouncil.plist
```
They must print `7355d4d0382f5035bb5b1ea6d9039ed967c3e83953e42cbea511d30eeceddbb4` for the keycheck file and
`e4487bc54b5a3cb273ba347a1fb9852e810020fec37c30c124ca9df6934133ce` for the service file.

**Check the key first:**
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 ac.zeo.zeocouncil.keycheck.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/ac.zeo.zeocouncil.keycheck.plist && sleep 5 && sudo cat /private/var/db/zeo-service-users/_zs-zeocouncil/keycheck.stdout.log /private/var/db/zeo-service-users/_zs-zeocouncil/keycheck.stderr.log
```
It must show `mator-approver`'s App id and a `SHA256:` fingerprint, and nothing secret. Send it to the Architect.

**Only after that,** start the service. It keeps running and posts `council/approve` only for the council's approvals:
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 ac.zeo.zeocouncil.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/ac.zeo.zeocouncil.plist
```

**Check:** `sudo launchctl print system/org.zeroemployee.zeo.merger | grep -E 'state|last exit'` and
`sudo launchctl print system/ac.zeo.zeocouncil | grep -E 'state|pid'`. Send both to the Architect.

**Undo, before any merge:** stop and remove each service, then its files:
```bash
for l in org.zeroemployee.zeo.merger org.zeroemployee.zeo.merger.keycheck ac.zeo.zeocouncil ac.zeo.zeocouncil.keycheck; do sudo launchctl bootout system/$l; sudo rm -f /Library/LaunchDaemons/$l.plist; done
```
The keys stay in their accounts' folders. Never use the account undo script v3c once a service has run; use zeo-rt's v3d
instead, which checks for loaded services.

---

## Step 5. The repository rules (10 minutes)

These make the merger the only way to update `main` in the 19 gold repositories, so even an admin can't push around
the council's approval. zeo-rt prepared them from a live read of all 19 repositories:
[section 7a](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc/projects/zero-employee/handover/part2/SETUP-SECTION-7a-gold-rulesets-zeo-rt-2026-10-12.md)
and its
[desired policy](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc/projects/zero-employee/handover/part2/gold-rulesets-courier-7a-zeo-rt-2026-10-12.json).

**a. First, take admin away from matorclawson on zeocore.** It is the only repository where the seats' shared account is
an admin, and an admin could bypass the rules.
1. Open https://github.com/zeroemployeeorg/zeocore/settings/access
2. Next to **matorclawson**, change the role from **Admin** to **Write**, and confirm.

**Check:** the page now shows matorclawson as **Write**.

**b. Then apply the rules,** with the commands zeo-rt files for this (R7). They run with your admin rights, read back
every rule, and stop at the first difference. Each repository gets:
- an **update rule** on `main` whose only bypass is the merger App, `mator-merger` (5279341). zeomerger itself doesn't
  get this rule, because its merges stay yours;
- a **quality rule** with no bypass at all: a pull request is required with zero reviews, only merge commits, the
  `council/approve` check from `mator-approver` plus each repository's existing CI checks, strict up-to-date checks, and
  no force pushes or deletions.

The old `main` rules are replaced, not layered under the new ones. Tag rules stay as they are.

**Undo:** each repository's rules can be restored from the snapshot zeo-rt takes immediately before the change, through
the same commands. In an emergency, suspend the `mator-merger` installation under Settings, Applications, and nothing
merges.

---

## Step 6. The first live merge (5 minutes)

Only after zeo-rt records the qualification (R9), and the Architect names the PR (R10).

Install the live configuration. zeo-rt gives you its sha256 (R8); check it first:
```bash
shasum -a 256 /Users/Shared/zeomerger-config-v2/config.json
```
If it matches, install it, switch the merger from `plan` to `run`, and restart it:
```bash
sudo install -o root -g wheel -m 0644 /Users/Shared/zeomerger-config-v2/config.json "/Library/Application Support/zeomerger/config.json" && sudo launchctl bootout system/org.zeroemployee.zeo.merger && sudo /usr/libexec/PlistBuddy -c "Set :ProgramArguments:1 run" /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist
```

Within a few minutes the named PR shows **Merged**, by `mator-merger`. Tell the Architect. That merge is the first real
proof that the merger alone can update `main`.

**Undo, at once:** put the PR's line on your veto list, or suspend the `mator-merger` installation. To go back to
deciding without merging:
```bash
sudo launchctl bootout system/org.zeroemployee.zeo.merger && sudo /usr/libexec/PlistBuddy -c "Set :ProgramArguments:1 plan" /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist
```

---

**After Part 2:** the council approves, the merger merges, and every merge cuts a release by itself. You click
nothing. You keep the reserved list and your veto list.
