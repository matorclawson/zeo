# Part 2: the merger goes live, so no one merges by hand: operator guide v2

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** SUPERSEDED-BY GUIDE-part2-merger-go-live-operator-v3-2026-10-12.md · **Supersedes:** v1 (sha256 e586f1bc) · **Author:** zeo-ledger · **Follows:** the zeomerger setup guide, Part 1

**What v2 changes, on zeocouncil's review of v1 (ans_a7d4a9c581f7269a):**
- step 4 now installs the council's service in full, from its own runbook (zeocouncil `deploy/README.md` sections 2 and
  3 at `56529d49`): its policy files, the register's folder with the merger's read-only access, the journal folder, the
  copy of the Architect's register before the first start, the App's permission readback, and an `ls -led` readback.
  The council's service now comes before the merger, so the register exists when the merger first reads it;
- step 3 says **Allow** at each prompt. **Always Allow** would permanently let any process of yours sign with the key;
- step 3 runs the signing script v2, whose first check stops on a missing input;
- the fallback has its own commands, and the undo links v3d by commit and hash;
- the ready check names every input, including the council's policy files and the register copy.

**Why:** the operator, 2026-10-12: "who will merge those PRs? it is not me, we are supposed to have this now automated".
Part 1 created the two Apps, the two hidden accounts and their keys. Part 2 turns the merger on.

**Where:** on matormini, in Terminal, signed in as `rodbot`, with a browser signed in to GitHub as **rodriveracom**.
**How long:** about 35 minutes, in six steps, in this order. You can stop between steps. Nothing merges by itself until
step 6. Run each block in the same Terminal window, because step 4 sets two names that later blocks use.

Every file this guide uses is in the org, pinned to a commit, or staged in `/Users/Shared` from a pinned commit, and is
checked by its sha256 before use.

---

## Before the session: the Architect's ready check

The Architect marks this guide READY only when every line below holds. The operator doesn't do these.

| # | Needed | From | State |
|---|---|---|---|
| R1 | Part 1 done, with the two UIDs, and `mator-approver` created with Pull requests read | operator | pending |
| R2 | r18 and RULING-471 amendment 1 r5 approved for signature | Architect | **done** (ans_640c06fcfeb813b1) |
| R3 | zeomerger PR 1 approved at `82b964a2` | council and Architect | **done** |
| R4 | The three unsigned inputs staged in `/Users/Shared/zeo-signing-20261012/`, matching `UNSIGNED-SHA256SUMS` | zeo-ledger | **done**. The merger from `/Users/Shared/zeomerger-bootstrap-82b964a2` (`2f24eced`); the council from `/Volumes/ZeoWork/zeo-evidence/zeocouncil/releases/56529d49/zeocouncil` (`847e078b`, its PR 7 head `56529d49`); Pomar from its signing input (`f1b9d7d8`) |
| R5 | The council's `lane-v1.json` and `trusted-v1.json` staged in `/Users/Shared/zeocouncil-files-56529d49/` from zeocouncil `56529d49` | zeo-ledger | **done**: `4b3610ab` and `fbde796d` |
| R6 | The council's `config-v1.json`, with `mator-approver`'s `app_id` and `approver_user_id`, in `/Users/Shared/zeocouncil-config-v1/`, with its sha256 | zeocouncil | pending |
| R7 | The merger's `config.json` (live false, `register` = `/private/var/db/zeo-council/register.jsonl`) in `/Users/Shared/zeomerger-config-v1/`, with its sha256 | zeo-rt | pending |
| R8 | The Architect stops writing its own register at the moment of step 4a's copy, and writes nothing more there | Architect | at the session |
| R9 | The per-repository ruleset commands for section 7a, filed in the org with their sha256 | zeo-rt | pending |
| R10 | The merger's live `config.json` (live true) in `/Users/Shared/zeomerger-config-v2/`, with its sha256 | zeo-rt | pending, for step 6 |
| R11 | The qualification of r18 section 5 recorded as passed | zeo-rt | pending, before step 6 |
| R12 | One small approved PR named for the first live merge | Architect | pending, for step 6 |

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
needed. It signs the merger, the council's service and Pomar's manager, from the reviewed builds staged in
`/Users/Shared/zeo-signing-20261012/` (R4), into `/Users/Shared/zeo-part2-signed-20261012-v3/`. It reads no key out and
prints nothing secret.

Fetch the script, check it, and run it:
```bash
mkdir -p ~/zeo-setup && cd ~/zeo-setup && gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/handover/part2/sign-three-binaries-v2.sh?ref=ff8f69e83774b4845e23a7ad6d078d86a04d1c98" -H "Accept: application/vnd.github.raw" > sign-three-binaries-v2.sh && shasum -a 256 sign-three-binaries-v2.sh
```
It must print `98a7f7fead07dd65e8fafb58dfb67394f976f5778e2b87a98619ecb35e19bb67`. If it does:
```bash
bash ~/zeo-setup/sign-three-binaries-v2.sh
```
If macOS asks to use the signing key, enter your password and click **Allow**, once per prompt. **Don't click Always
Allow:** that would permanently let any program running as you sign with this key, without asking. The script ends with
`SIGNED: three executables` and three hashes. **Send the Architect the whole output.**

**If it stops with an error,** don't run it again, and send the output to the Architect. The fallback is the exception
that lets the reviewed unsigned builds run until 2026-10-26:
[exception v2](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc/projects/zero-employee/design/EXCEPTION-unsigned-bootstrap-binaries-v2-2026-10-12.md).
To sign it, type to the Architect: `signed 41d1d50096543fd76380a1b2562b6a24d5aae8d557ab7ae218514d8893a487ed`. Step 4
then shows which line to use for the unsigned builds.

Pomar's signed manager stays in the folder for Pomar's own update step. It isn't installed here.

**Undo:** nothing is installed by this step. The signed copies sit in their own folder, and the originals are unchanged.

---

## Step 4. Install both services and check their keys (15 minutes)

First, name the folder to install from. **Normally** (step 3 succeeded):
```bash
S=/Users/Shared/zeo-part2-signed-20261012-v3; SUMS=SIGNED-SHA256SUMS
```
**Only on the fallback** (step 3 failed and you signed exception v2):
```bash
S=/Users/Shared/zeo-signing-20261012; SUMS=UNSIGNED-SHA256SUMS
```

### 4a. The council's service

**The program:**
```bash
cd $S && grep ' zeocouncil$' $SUMS | shasum -a 256 -c - && sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/zeocouncil && sudo install -o root -g wheel -m 0755 zeocouncil /usr/local/libexec/zeocouncil/zeocouncil
```
It must print `zeocouncil: OK` before installing.

**Its configuration and policy files.** Check them first. zeocouncil gives you the config's sha256 (R6):
```bash
shasum -a 256 /Users/Shared/zeocouncil-config-v1/config-v1.json && cd /Users/Shared/zeocouncil-files-56529d49 && shasum -a 256 -c SHA256SUMS
```
The config's hash must match zeocouncil's, and the policy files must both print `OK`: `lane-v1.json` is
`4b3610ab082b96b84cd71168a57ff6bbd1c521154332e5dbda59152d6936c5a5` and `trusted-v1.json` is
`fbde796d26531ed8fb68bf72eafc6470e3575b9f7b8b40e8dab9a80f4d496a3d`, the bytes at zeocouncil
[`56529d49`](https://github.com/rodriveracom/zeocouncil/tree/56529d49531dbaa28f8f280d6af2c1f4e6b8a252). If all match:
```bash
sudo install -d -o root -g wheel -m 0755 /usr/local/etc/zeocouncil && sudo install -o root -g wheel -m 0644 /Users/Shared/zeocouncil-config-v1/config-v1.json /Users/Shared/zeocouncil-files-56529d49/lane-v1.json /Users/Shared/zeocouncil-files-56529d49/trusted-v1.json /usr/local/etc/zeocouncil/
```

**The register's folder and the journal folder.** The council's service owns both. The merger may only pass through the
register's folder and read the register:
```bash
sudo install -d -o _zs-zeocouncil -g staff -m 0700 /private/var/db/zeo-council && sudo chmod +a "user:_zs-zeomerger allow search" /private/var/db/zeo-council && sudo install -d -o _zs-zeocouncil -g staff -m 0700 /private/var/db/zeo-council/journal
```

**The register, copied from the Architect's, before the first start.** Tell the Architect you're at this line (R8), so
it stops writing its register. Then copy it, and keep the two hashes that print, which must be equal:
```bash
sudo cp /Volumes/ZeoWork/zeo-evidence/architect/merge-queue/events-v1.jsonl /private/var/db/zeo-council/register.jsonl && sudo shasum -a 256 /Volumes/ZeoWork/zeo-evidence/architect/merge-queue/events-v1.jsonl /private/var/db/zeo-council/register.jsonl && sudo chown _zs-zeocouncil:staff /private/var/db/zeo-council/register.jsonl && sudo chmod 0600 /private/var/db/zeo-council/register.jsonl && sudo chmod +a "user:_zs-zeomerger allow read" /private/var/db/zeo-council/register.jsonl
```

**Read back the layout.** This shows owners, modes and access lists, never a key:
```bash
sudo ls -led /private/var/db/zeo-service-users /private/var/db/zeo-service-users/_zs-zeocouncil /private/var/db/zeo-service-users/_zs-zeocouncil/mator-approver.pem /private/var/db/zeo-council /private/var/db/zeo-council/register.jsonl /private/var/db/zeo-council/journal
```
It must show:
- `zeo-service-users` owned by root, `drwxr-xr-x`;
- `_zs-zeocouncil`'s home owned by `_zs-zeocouncil`, `drwx------`, with no access list;
- the key owned by `_zs-zeocouncil`, `-r--------`, with no access list;
- `zeo-council` owned by `_zs-zeocouncil`, `drwx------+`, with one line `user:_zs-zeomerger allow search`;
- `register.jsonl` owned by `_zs-zeocouncil`, `-rw-------+`, with one line `user:_zs-zeomerger allow read`;
- `journal` owned by `_zs-zeocouncil`, `drwx------`, with no access list.

Send the output to the Architect.

**The App's permissions,** under ruling A:
```bash
gh api apps/mator-approver --jq .permissions
```
It must print exactly `{"metadata":"read","pull_requests":"read","statuses":"write"}`. If it shows anything else, stop:
open the App's page, Permissions & events, fix it, and accept the change on each installation.

**Its two service definitions,** reviewed in zeo-rt's SOW-272:
```bash
cd ~/zeo-setup && for f in ac.zeo.zeocouncil.keycheck.plist ac.zeo.zeocouncil.plist; do gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow272-20261012/$f?ref=eafe1d1fca073f885fadb014500c225fb5360875" -H "Accept: application/vnd.github.raw" > $f; done && shasum -a 256 ac.zeo.zeocouncil.keycheck.plist ac.zeo.zeocouncil.plist
```
They must print `7355d4d0382f5035bb5b1ea6d9039ed967c3e83953e42cbea511d30eeceddbb4` for the keycheck file and
`e4487bc54b5a3cb273ba347a1fb9852e810020fec37c30c124ca9df6934133ce` for the service file.

**Check the key first.** The one-shot keycheck runs as `_zs-zeocouncil` with no login session, which is the proof r18
asks for:
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 ac.zeo.zeocouncil.keycheck.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/ac.zeo.zeocouncil.keycheck.plist && sleep 5 && sudo cat /private/var/db/zeo-service-users/_zs-zeocouncil/keycheck.stdout.log /private/var/db/zeo-service-users/_zs-zeocouncil/keycheck.stderr.log
```
It must print one line of the form `keycheck ok: app_id=<mator-approver's id> slug=mator-approver
public_key=SHA256:<fingerprint>`, where the fingerprint is the one on the App's settings page. If it prints anything
else, stop and send it to the Architect. The keycheck stays loaded and runs again at each boot.

**Only after that line,** start the service, and check it's healthy:
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 ac.zeo.zeocouncil.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/ac.zeo.zeocouncil.plist && sleep 10 && curl -s http://127.0.0.1:7745/v1/health
```
The health answer shows the version, the phase and the last reconcile. Send it to the Architect.

### 4b. The merger

**The program:**
```bash
cd $S && grep ' zeomerger$' $SUMS | shasum -a 256 -c - && sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/zeomerger && sudo install -o root -g wheel -m 0755 zeomerger /usr/local/libexec/zeomerger/zeomerger
```
It must print `zeomerger: OK` before installing.

**Its configuration.** zeo-rt gives you its sha256 (R7); check it first:
```bash
shasum -a 256 /Users/Shared/zeomerger-config-v1/config.json
```
If it matches:
```bash
sudo install -d -o root -g wheel -m 0755 "/Library/Application Support/zeomerger" && sudo install -o root -g wheel -m 0644 /Users/Shared/zeomerger-config-v1/config.json "/Library/Application Support/zeomerger/config.json"
```

**Its two service definitions,** reviewed in zeo-rt's SOW-271:
```bash
cd ~/zeo-setup && for f in org.zeroemployee.zeo.merger.keycheck.plist org.zeroemployee.zeo.merger.plist; do gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow271-20261012/$f?ref=eafe1d1fca073f885fadb014500c225fb5360875" -H "Accept: application/vnd.github.raw" > $f; done && shasum -a 256 org.zeroemployee.zeo.merger.keycheck.plist org.zeroemployee.zeo.merger.plist
```
They must print `c67114b47f5223df2759c4c671496e81b7bb7db585ad2934488aef9cb0d2a138` for the keycheck file and
`7ebb5dabff6461db66bc15f58affc46c330b1874e63695e5199f53a279ee7144` for the merger file.

**Check the key first:**
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 org.zeroemployee.zeo.merger.keycheck.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.keycheck.plist && sleep 5 && sudo cat /private/var/db/zeo-service-users/_zs-zeomerger/keycheck.stdout.log /private/var/db/zeo-service-users/_zs-zeomerger/keycheck.stderr.log
```
It must print one line starting `keycheck ok: app_id=5279341 slug=mator-merger public_key=SHA256:`. If it prints
anything else, stop and send it to the Architect. The keycheck stays loaded and runs again at each boot.

**Only after that line,** load the merger. It runs `plan` every two minutes: it decides and journals, and never merges:
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 org.zeroemployee.zeo.merger.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist
```

**Check:** after two minutes, `sudo tail -3 /private/var/db/zeo-service-users/_zs-zeomerger/merger.stdout.log` shows a
line like `plan (live=false): N candidates; …`, which means it read the council's register. Send it to the Architect.

**Undo, before any merge:** stop and remove each service, then its files:
```bash
for l in org.zeroemployee.zeo.merger org.zeroemployee.zeo.merger.keycheck ac.zeo.zeocouncil ac.zeo.zeocouncil.keycheck; do sudo launchctl bootout system/$l; sudo rm -f /Library/LaunchDaemons/$l.plist; done
```
The keys, the register and the journal stay. The Architect resumes its own register from the council's. To remove the
two accounts, use only zeo-rt's undo v3d,
[`undo-service-users-v3d.sh`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/7a79c10741c20be34b3bb1c7cad93317f86d678d/projects/zero-employee/handover/scripts/undo-service-users-v3d.sh)
(sha256 `0aa68c2a74337675029e8034ed82db1bdb44b128b24a4da57dcf51fbe5b2e408`). It refuses while any service is loaded or
either account runs a process. Don't use v3c at all: its check looks for services that don't exist.

---

## Step 5. The repository rules (10 minutes)

These make the merger the only way to update `main` in the 19 gold repositories, so even an admin can't go around the
council's approval. zeo-rt prepared them from a live read of all 19 repositories:
[section 7a](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc/projects/zero-employee/handover/part2/SETUP-SECTION-7a-gold-rulesets-zeo-rt-2026-10-12.md)
and its
[desired policy](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc/projects/zero-employee/handover/part2/gold-rulesets-courier-7a-zeo-rt-2026-10-12.json).

**a. First, take admin away from matorclawson on zeocore.** It is the only repository where the seats' shared account is
an admin, and an admin could bypass the rules.
1. Open https://github.com/zeroemployeeorg/zeocore/settings/access
2. Next to **matorclawson**, change the role from **Admin** to **Write**, and confirm.

**Check:** the page now shows matorclawson as **Write**.

**b. Then apply the rules,** with the commands zeo-rt files for this (R9). They run with your admin rights, read back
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

Only after zeo-rt records the qualification (R11), and the Architect names the PR (R12).

Install the live configuration. zeo-rt gives you its sha256 (R10); check it first:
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
