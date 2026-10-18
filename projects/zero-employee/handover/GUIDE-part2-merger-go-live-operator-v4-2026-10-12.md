# Part 2: the merger goes live, so no one merges by hand: operator guide v4, steps 1 to 5

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** SUPERSEDED-BY GUIDE-part2-merger-go-live-operator-v5-2026-10-12.md · **Supersedes:** v3 (sha256 72528a82) · **Author:** zeo-ledger · **Follows:** the zeomerger setup guide, Part 1

**What v4 changes from v3, and only this:**
- **Part 1 is done.** The operator ran zeo-rt's v3o (`c7ee3c7b`) at 21:41 UTC: "Resume completed; Merger452 Council453
  Recorder454. Two key-file metadata checks passed; no services activated." The Architect's own read-only readback
  agrees (msg-architect-20261012T214221Z-c1458b). Step 1 is now a short readback.
- **R6's full hash** is filled in step 5a: zeo-rt staged the council's config unchanged at
  `/Users/Shared/zeocouncil-config-v1/config-v1.json`, sha256
  `3ed180829c4c5e556ed8a85f1fb2823ebb53ee9b0009e276b9fd8c82e677e25d`. The council still confirms that it's final.
- **R7 has an owner template:** the merger's config, with every factual value bound and nine choices left for the
  Architect, at `evidence/zeo-ledger/zeomerger-config-20261012/` (template sha256 `befa20ec`).
- **A correction in step 4a:** v3 said the merger never merges the council's repository. That's wrong: mator-merger is
  installed on zeocouncil. PR 7 is a hand merge only because no merger runs yet.

**Why tonight:** the operator, about 21:15 UTC: "before i left, we were supposed to enable the automated merger, what
happened there? i don't do pr merges anymore". Every approved PR now waits for the merger. The Architect asked for
this guide in his order (msg-architect-20261012T211312Z-a03a93). Step 6 (the two proof merges and the rulesets) is a
separate short guide, because zeo-rt's scratch proof isn't done: its live scratch run refused the App bindings
(ZEO-RT-SOW-321).

**What v3 changes from v2:**
- **The Architect's order.** Part 1 first, then one signing session, then the signatures, then the hand merges, then the
  two services. The proof merges and the rulesets move to step 6, in the order he ruled (ans_252b81ee0ddd24bf): first
  proof merge with no rulesets, then the rulesets, then the second proof merge, with no pause between those two.
- **The veto list moves** to a new private repository, `rodriveracom/zeo-operator`, which the operator owns and which is
  outside the ruleset inventory, so it never depends on the merger it stops (his ruling, item 1).
- **Every check prints full hashes** and compares them with full values written here. No `shasum -c` against a sums
  file sitting beside the files (zeocouncil's MEDIUM on v2). Signed programs are checked by their signature and
  certificate, because their hashes are only known once signed.
- **The register copy waits for the Architect.** He sends the line count and the full sha256 in the same minute, the
  operator compares them, `cmp` runs before any `chown`, and the copy refuses if the destination exists (his ruling,
  item 4; zeocouncil's LOW 2).
- **The LOWs:** `curl -sS --fail`; the App's permissions printed with `tojson`; `gh auth status` checked first; the undo
  reads back and removes the program folders.
- **What is already done:** zeomerger PR 1 (`82b964a2`) and PR 2 (`62a5a98c`) were merged at 11:06 and 12:49 UTC. The
  only hand merge left is zeocouncil's.

---

## Before the session: the Architect's ready check

The Architect marks this guide READY only when every line below holds. The operator doesn't do these.

| # | Needed | From | State |
|---|---|---|---|
| R1 | Part 1 done: zeo-rt's account script run as rodadmin, both App keys installed in custody | operator, through the Architect | **done**, v3o `c7ee3c7b` at 21:41 UTC; the Architect's readback agrees |
| R2 | r18 and RULING-471 amendment 1 r5 approved for signature | Architect | **done** (ans_640c06fcfeb813b1) |
| R3 | zeomerger PRs 1 and 2 merged | operator | **done**, main `80c2e074` |
| R4 | The three unsigned inputs staged in `/Users/Shared/zeo-signing-20261012/` | zeo-ledger | **done**, full hashes in step 2 |
| R5 | The council's `lane-v1.json` and `trusted-v1.json` staged in `/Users/Shared/zeocouncil-files-56529d49/` | zeo-ledger | **done**, full hashes in step 5 |
| R6 | The council's `config-v1.json` final, in `/Users/Shared/zeocouncil-config-v1/`, with its full sha256 | zeo-rt and zeocouncil | **staged**, `3ed180829c4c5e556ed8a85f1fb2823ebb53ee9b0009e276b9fd8c82e677e25d`; the council confirms it's final |
| R7 | The merger's `config.json` (live false, register `/private/var/db/zeo-council/register.jsonl`, `veto_repo` `rodriveracom/zeo-operator`, `veto_path` `veto-list.md`) in `/Users/Shared/zeomerger-config-v1/`, with its full sha256 | zeo-rt, from zeo-ledger's template | **template filed** (`befa20ec`); waits for the three installation ids and the Architect's nine choices |
| R8 | At step 5's register copy, the Architect stops writing his register, then sends the line count and full sha256 in the same minute | Architect | at the session |
| R9 | zeocouncil PR 7 approved at `56529d49` | Architect | **confirm**: this guide doesn't find the approval recorded |
| R10 | zeomessenger's signing block for `1f7c18f`, with a designated requirement that names the certificate | zeomessenger | **open**, see step 2b |
| R11 | A ruling on the merger's write access to `rodriveracom/zeo-operator`, see step 4b | Architect | **open** |

R6, R7, R9, R10 and R11 must be closed before the guide goes to the operator. Step 6, the proof merges and the
rulesets, has its own ready check in its own guide.

---

## Step 1. Part 1 is done: read it back (1 minute)

You ran Part 1's last step at 21:41 UTC. Read back the layout, as rodbot. This prints owners and modes only, never a
key:
```bash
gh auth status 2>&1 | grep -E 'Logged in|account' ; sudo ls -led /private/var/db/zeo-service-users /private/var/db/zeo-service-users/_zs-zeomerger /private/var/db/zeo-service-users/_zs-zeocouncil /private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem /private/var/db/zeo-service-users/_zs-zeocouncil/mator-approver.pem
```
It must show:
- `gh` logged in to github.com as **matorclawson**, the seats' account;
- `zeo-service-users` owned by root, `drwxr-xr-x`;
- each home owned by its own account (`_zs-zeomerger`, `_zs-zeocouncil`), `drwx------`, with no access list;
- each key owned by its own account, `-r--------`, with no access list.

If anything differs, stop and send the output to the Architect.

---

## Step 2. One signing session (5 minutes)

Every program is signed with your internal certificate, **ZEO Runtime Code Signing**
(`093E02C58091461DDDC1320EC7F163B9854590B9`). No new certificate is needed. If macOS asks to use the key, enter your
password and click **Allow**, once per prompt. **Don't click Always Allow:** it would permanently let any program
running as you sign with this key, without asking.

### 2a. The merger, the council's service and Pomar's manager

These are the reviewed builds staged in `/Users/Shared/zeo-signing-20261012/`:

| Program | Built from | Unsigned sha256 |
|---|---|---|
| zeomerger | zeomerger `82b964a2aa59e72311cd893e8605382b1ffddff0` | `2f24eced89979ab9368a389cd68c313e8066dd44fc35bf663290136330ecc46d` |
| zeocouncil | zeocouncil PR 7 head `56529d49531dbaa28f8f280d6af2c1f4e6b8a252` | `847e078b9856a36b9fd5e0f304939ae964d35ffe02653717c18dcb158567d9ad` |
| pomar | Pomar's signing input | `f1b9d7d8483cd53c928567dd21522cab28af0bd8c782ba0b136d6c87b6f5b83c` |

The signing script checks each of these hashes itself, before and after signing, and stops at the first difference.
Fetch it and print its hash:
```bash
mkdir -p ~/zeo-setup && cd ~/zeo-setup && gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/handover/part2/sign-three-binaries-v2.sh?ref=ff8f69e83774b4845e23a7ad6d078d86a04d1c98" -H "Accept: application/vnd.github.raw" > sign-three-binaries-v2.sh && shasum -a 256 sign-three-binaries-v2.sh
```
It must print `98a7f7fead07dd65e8fafb58dfb67394f976f5778e2b87a98619ecb35e19bb67`. If it does:
```bash
bash ~/zeo-setup/sign-three-binaries-v2.sh
```
It ends with `SIGNED: three executables` and three hashes. **Send the Architect the whole output.**

**If it stops with an error,** don't run it again; send the output to the Architect. The fallback is the exception that
lets the reviewed unsigned builds run until 2026-10-26:
[exception v2](https://github.com/rodriveracom/org-zeroemployeeorg/blob/cfdb9f4aa24fedaa3e3f86258e2cc655d5b4e5fc/projects/zero-employee/design/EXCEPTION-unsigned-bootstrap-binaries-v2-2026-10-12.md).
To sign it, type to the Architect `signed 41d1d50096543fd76380a1b2562b6a24d5aae8d557ab7ae218514d8893a487ed`. Step 5
shows the lines to use for the unsigned builds.

Pomar's signed manager stays in the folder for Pomar's own update step. It isn't installed here.

### 2b. zeomessenger `1f7c18f`

zeomessenger's mail fixes (main `1f7c18f`, its PR 34) are signed by its own `make stage` target, with
`CODESIGN_IDENTITY="ZEO Runtime Code Signing"`. zeomessenger supplies this block (R10), with the folder to run it in
and the hashes to send back. One requirement for it: the code-signing ruling (section 4) says each signature's
designated requirement names its identifier **and** the certificate. Today's `make stage` passes only `--identifier`,
which macOS turns into a requirement that doesn't pin the certificate. So the block needs the `--requirements` form
step 2a uses.

**Undo for step 2:** nothing is installed. The signed copies are in their own folders, and the originals are unchanged.

---

## Step 3. The signatures (3 minutes)

Type each line to the Architect, exactly. Each text is in the org, pinned to its commit.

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

**Only if the Architect says each is ready:**
- the storage ruling r3:
  [text](https://github.com/rodriveracom/org-zeroemployeeorg/blob/bbd88c8a4/projects/zero-employee/design/RULING-DRAFT-org-storage-discipline-r3.md),
  `signed 19955cdedc78cca2cf15fd8895f50b253155baa80066d9de2149cc4f428def91`;
- the code-signing ruling r5, which admits ZeoApp beside Pomar:
  [text](https://github.com/rodriveracom/org-zeroemployeeorg/blob/874122b58f61d264c97e4a7922e8eb54b51a282b/projects/zero-employee/design/RULING-DRAFT-code-signing-r5.md),
  `signed d9615a57ce6f531c376a30d41ee0299501f2164da7965e563f85008d96a764be`.

**What r18 and 471 grant, and how to undo them:** setup section v14, Parts A and B:
[v14](https://github.com/rodriveracom/org-zeroemployeeorg/blob/56ff6db83cab689cfc4ab7f5ee5b85ec2243ba6f/projects/zero-employee/design/SETUP-SECTION-zeo-ledger-signatures-v14-2026-10-12.md).
In short: the merger merges only what the council approved at its exact head, with checks green and nothing on your
veto list, and you keep the reserved list and a veto.

---

## Step 4. The last hand merge, and your veto list (5 minutes)

### 4a. Merge zeocouncil PR 7

The council's service is built from PR 7's head. Its main still holds only the initial commit, and no merger runs yet
to merge it, so this one is yours. PR 7 already contains PRs 4 and 6, the lane's policy and
the service, and merging it marks those two merged as well.

1. Open https://github.com/rodriveracom/zeocouncil/pull/7 and open the **Commits** tab.
2. Check that the last commit's id is `56529d49531dbaa28f8f280d6af2c1f4e6b8a252`. If it isn't, stop and tell the Architect.
3. Click **Merge pull request**, then **Confirm merge**.

**Check:** PRs 4, 6 and 7 show **Merged**. Leave PRs 5, 8 and 9 open; they aren't part of the service.

### 4b. Create your veto list, in your own repository

The merger holds everything while the list is missing. The list lives in a private repository only you write to,
which the rulesets never cover, so the merger can't block your veto.

1. Open https://github.com/new. Owner **rodriveracom**, name `zeo-operator`, **Private**, tick **Add a README file**,
   and click **Create repository**.
2. Open https://github.com/rodriveracom/zeo-operator/new/main?filename=veto-list.md and paste:
   ```
   # Operator veto list

   Add one line per PR the merger must never merge, in the form "- owner/repo#N". Other lines are ignored.
   ```
   Click **Commit changes**, choose **Commit directly to the main branch**, and confirm.
3. Let the merger read it: open https://github.com/settings/installations, click **Configure** next to **mator-merger**,
   add `zeo-operator` under **Repository access**, and save.

**Check:** the list opens at https://github.com/rodriveracom/zeo-operator/blob/main/veto-list.md

**Open for the Architect (R11):** the merger asks GitHub for `contents: write` on every repository it touches,
`internal/apptoken/apptoken.go:36` at zeomerger `80c2e074`. Once installed on `zeo-operator`, it could write the veto
list it obeys. The code only reads it, but the ruling says the list must never depend on the merger. Two ways out: a
small zeomerger change, which asks for `contents: read` alone when it reads the veto repository; or a ruling that a
read in code is enough for now. zeo-ledger can write the change tonight.

The seats never write to `zeo-operator`. zeo-ledger pushes only records branches, never any main, so nothing here
needs a seat.

**To veto a PR later:** add a line such as `- rodriveracom/zeoapp#82` to `veto-list.md`, committed to main.

---

## Step 5. Install both services and check their keys (15 minutes)

First, the folder to install from. **Normally**, when step 2a succeeded:
```bash
S=/Users/Shared/zeo-part2-signed-20261012-v3; MODE=signed
```
**Only on the fallback**, when step 2a failed and you signed exception v2:
```bash
S=/Users/Shared/zeo-signing-20261012; MODE=unsigned
```

**Check the two programs before installing.** On the signed path, each signature must verify against its identifier and
your certificate, and the hash prints for the Architect. On the fallback, each hash must equal the reviewed value:
```bash
cd $S && if [ "$MODE" = signed ]; then for p in zeomerger zeocouncil; do codesign --verify --strict -R="identifier \"ac.zeo.$p.$p\" and certificate leaf = H\"093E02C58091461DDDC1320EC7F163B9854590B9\"" $p && echo "$p: signature OK" && shasum -a 256 $p; done; else printf '2f24eced89979ab9368a389cd68c313e8066dd44fc35bf663290136330ecc46d  zeomerger\n847e078b9856a36b9fd5e0f304939ae964d35ffe02653717c18dcb158567d9ad  zeocouncil\n' | shasum -a 256 -c -; fi
```
Signed: it must print `zeomerger: signature OK` and `zeocouncil: signature OK`, with hashes equal to the ones step 2a
printed. Fallback: `zeomerger: OK` and `zeocouncil: OK`. Anything else, stop.

### 5a. The council's service

**The program:**
```bash
cd $S && sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/zeocouncil && sudo install -o root -g wheel -m 0755 zeocouncil /usr/local/libexec/zeocouncil/zeocouncil
```

**Its configuration and policy files.** Each must match the full value written here:
```bash
printf '%s  /Users/Shared/zeocouncil-config-v1/config-v1.json\n4b3610ab082b96b84cd71168a57ff6bbd1c521154332e5dbda59152d6936c5a5  /Users/Shared/zeocouncil-files-56529d49/lane-v1.json\nfbde796d26531ed8fb68bf72eafc6470e3575b9f7b8b40e8dab9a80f4d496a3d  /Users/Shared/zeocouncil-files-56529d49/trusted-v1.json\n' '3ed180829c4c5e556ed8a85f1fb2823ebb53ee9b0009e276b9fd8c82e677e25d' | shasum -a 256 -c -
```
All three must print `OK`. The config is zeo-rt's staged council config (R6). The two policy files
are the bytes at zeocouncil
[`56529d49`](https://github.com/rodriveracom/zeocouncil/tree/56529d49531dbaa28f8f280d6af2c1f4e6b8a252). Then:
```bash
sudo install -d -o root -g wheel -m 0755 /usr/local/etc/zeocouncil && sudo install -o root -g wheel -m 0644 /Users/Shared/zeocouncil-config-v1/config-v1.json /Users/Shared/zeocouncil-files-56529d49/lane-v1.json /Users/Shared/zeocouncil-files-56529d49/trusted-v1.json /usr/local/etc/zeocouncil/
```

**The register's folder and the journal folder.** The council's service owns both. The merger may only pass through the
register's folder and read the register:
```bash
sudo install -d -o _zs-zeocouncil -g staff -m 0700 /private/var/db/zeo-council && sudo chmod +a "user:_zs-zeomerger allow search" /private/var/db/zeo-council && sudo install -d -o _zs-zeocouncil -g staff -m 0700 /private/var/db/zeo-council/journal
```

**The register, copied from the Architect's, before the first start.**
1. Tell the Architect you're at this line. He stops writing his register, and sends you its line count and full sha256
   in the same minute. Wait for that message.
2. Copy it. The copy refuses if a register is already there:
   ```bash
   R=/private/var/db/zeo-council/register.jsonl; A=/Volumes/ZeoWork/zeo-evidence/architect/merge-queue/events-v1.jsonl; sudo test ! -e $R && sudo cp $A $R && sudo cmp $A $R && sudo wc -l $A && sudo shasum -a 256 $R
   ```
3. Compare the line count and the hash with the Architect's message. Only if both match:
   ```bash
   sudo chown _zs-zeocouncil:staff $R && sudo chmod 0600 $R && sudo chmod +a "user:_zs-zeomerger allow read" $R
   ```

**Read back the layout:**
```bash
sudo ls -led /private/var/db/zeo-council /private/var/db/zeo-council/register.jsonl /private/var/db/zeo-council/journal
```
It must show:
- `zeo-council` owned by `_zs-zeocouncil`, `drwx------+`, with one line `user:_zs-zeomerger allow search`;
- `register.jsonl` owned by `_zs-zeocouncil`, `-rw-------+`, with one line `user:_zs-zeomerger allow read`;
- `journal` owned by `_zs-zeocouncil`, `drwx------`, with no access list.

**The App's permissions,** under ruling A:
```bash
gh api apps/mator-approver --jq '.permissions|tojson'
```
It must print `{"metadata":"read","pull_requests":"read","statuses":"write"}`, in any key order. If it shows anything
else, stop: open the App's page, Permissions & events, fix it, and accept the change on each installation.

**Its two service definitions,** reviewed in zeo-rt's SOW-272:
```bash
cd ~/zeo-setup && for f in ac.zeo.zeocouncil.keycheck.plist ac.zeo.zeocouncil.plist; do gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow272-20261012/$f?ref=eafe1d1fca073f885fadb014500c225fb5360875" -H "Accept: application/vnd.github.raw" > $f; done && printf '7355d4d0382f5035bb5b1ea6d9039ed967c3e83953e42cbea511d30eeceddbb4  ac.zeo.zeocouncil.keycheck.plist\ne4487bc54b5a3cb273ba347a1fb9852e810020fec37c30c124ca9df6934133ce  ac.zeo.zeocouncil.plist\n' | shasum -a 256 -c -
```
Both must print `OK`.

**Check the key first.** The one-shot keycheck runs as `_zs-zeocouncil` with no login session, the proof r18 asks for:
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 ac.zeo.zeocouncil.keycheck.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/ac.zeo.zeocouncil.keycheck.plist && sleep 5 && sudo cat /private/var/db/zeo-service-users/_zs-zeocouncil/keycheck.stdout.log /private/var/db/zeo-service-users/_zs-zeocouncil/keycheck.stderr.log
```
It must print one line starting `keycheck ok: app_id=5289508 slug=mator-approver public_key=SHA256:`, and the
fingerprint must be the one on the App's settings page. Anything else, stop and send it to the Architect. The keycheck
stays loaded and runs again at each boot.

**Only after that line,** start the service and check it's healthy:
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 ac.zeo.zeocouncil.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/ac.zeo.zeocouncil.plist && sleep 10 && curl -sS --fail http://127.0.0.1:7745/v1/health
```
The answer shows the version, the phase and the last reconcile. Send it to the Architect.

### 5b. The merger

**The program:**
```bash
cd $S && sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/zeomerger && sudo install -o root -g wheel -m 0755 zeomerger /usr/local/libexec/zeomerger/zeomerger
```

**Its configuration** (R7). It must match the full value zeo-rt gives:
```bash
printf '%s  /Users/Shared/zeomerger-config-v1/config.json\n' 'R7-FULL-SHA256' | shasum -a 256 -c - && sudo install -d -o root -g wheel -m 0755 "/Library/Application Support/zeomerger" && sudo install -o root -g wheel -m 0644 /Users/Shared/zeomerger-config-v1/config.json "/Library/Application Support/zeomerger/config.json"
```
`R7-FULL-SHA256` is replaced by the config's full hash when R7 closes. It must print `OK` before installing.

**Its two service definitions,** reviewed in zeo-rt's SOW-271:
```bash
cd ~/zeo-setup && for f in org.zeroemployee.zeo.merger.keycheck.plist org.zeroemployee.zeo.merger.plist; do gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow271-20261012/$f?ref=eafe1d1fca073f885fadb014500c225fb5360875" -H "Accept: application/vnd.github.raw" > $f; done && printf 'c67114b47f5223df2759c4c671496e81b7bb7db585ad2934488aef9cb0d2a138  org.zeroemployee.zeo.merger.keycheck.plist\n7ebb5dabff6461db66bc15f58affc46c330b1874e63695e5199f53a279ee7144  org.zeroemployee.zeo.merger.plist\n' | shasum -a 256 -c -
```
Both must print `OK`.

**Check the key first:**
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 org.zeroemployee.zeo.merger.keycheck.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.keycheck.plist && sleep 5 && sudo cat /private/var/db/zeo-service-users/_zs-zeomerger/keycheck.stdout.log /private/var/db/zeo-service-users/_zs-zeomerger/keycheck.stderr.log
```
It must print one line starting `keycheck ok: app_id=5279341 slug=mator-merger public_key=SHA256:`. Anything else,
stop and send it to the Architect.

**Only after that line,** load the merger. It runs `plan` every two minutes: it decides and journals, and never merges:
```bash
cd ~/zeo-setup && sudo install -o root -g wheel -m 0644 org.zeroemployee.zeo.merger.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist
```

**Check:** after two minutes, `sudo tail -3 /private/var/db/zeo-service-users/_zs-zeomerger/merger.stdout.log` shows a
line like `plan (live=false): N candidates; …`, which means it read the council's register and your veto list. Send it
to the Architect.

**Undo, before any merge:** stop and remove each service, read back that it's gone, then remove the programs and their
configuration:
```bash
for l in org.zeroemployee.zeo.merger org.zeroemployee.zeo.merger.keycheck ac.zeo.zeocouncil ac.zeo.zeocouncil.keycheck; do sudo launchctl bootout system/$l; sudo rm -f /Library/LaunchDaemons/$l.plist; sudo launchctl print system/$l >/dev/null 2>&1 && echo "STILL LOADED: $l"; done; sudo rm -f /usr/local/libexec/zeomerger/zeomerger /usr/local/libexec/zeocouncil/zeocouncil /usr/local/etc/zeocouncil/config-v1.json /usr/local/etc/zeocouncil/lane-v1.json /usr/local/etc/zeocouncil/trusted-v1.json "/Library/Application Support/zeomerger/config.json" && sudo rmdir /usr/local/libexec/zeomerger /usr/local/libexec/zeocouncil /usr/local/etc/zeocouncil "/Library/Application Support/zeomerger"
```
It must print no `STILL LOADED` line. The keys, the register and the journal stay. The Architect resumes his own
register from the council's. To remove the two accounts, use only zeo-rt's undo v3d,
[`undo-service-users-v3d.sh`](https://github.com/rodriveracom/org-zeroemployeeorg/blob/7a79c10741c20be34b3bb1c7cad93317f86d678d/projects/zero-employee/handover/scripts/undo-service-users-v3d.sh)
(sha256 `0aa68c2a74337675029e8034ed82db1bdb44b128b24a4da57dcf51fbe5b2e408`). It refuses while any service is loaded or
either account runs a process.

---

## Step 6, in its own guide

Once both services run in plan mode, nothing merges yet. Step 6 turns merging on, in the Architect's order:
1. the first proof merge of one small council-approved PR, with no rulesets;
2. the rulesets, applied with zeo-rt's section 7a scripts (snapshot, apply, restore) after its scratch proof passes;
3. at once, the second proof merge, which proves the merger's bypass on a protected main.

Its guide follows as soon as zeo-rt's scratch proof passes. It names the PR, the live configuration with its full
hash, the reviewed run-mode service file, and the scripts with their full hashes.

---

**After Part 2:** the council approves, the merger merges, and every merge cuts a release by itself. You click
nothing. You keep the reserved list and your veto list.
