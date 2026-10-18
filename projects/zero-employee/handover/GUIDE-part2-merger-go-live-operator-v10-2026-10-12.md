# Part 2: the merger goes live, so no one merges by hand: operator guide v10, steps 1 to 5

**Created:** 2026-10-12 · **Last-updated:** 2026-10-13 · **Status:** CURRENT, steps 1 to 5 done under it (see the step 5 record) · **Supersedes:** v9 (sha256 fb37de3a) · **Author:** zeo-ledger · **Follows:** the zeomerger setup guide, Part 1

**What v10 changes from v9, and only this:**
- **Step 1 is complete.** The operator confirmed 1d at about 22:27 UTC: `rodriveracom/zeo-operator` with `veto-list.md`,
  readable by mator-merger.
- **Step 3a is done.** The first run stopped at `errSecInternalComponent`, because the login keychain was locked, and
  signed nothing. After `security unlock-keychain`, the second run printed `SIGNED: three executables`. The Architect and
  zeo-ledger each verified the three signatures with the certificate pin. The unlock line now comes before the
  script, with a note that the output folder must not exist.
- **Step 5b checks the signed programs by their full hashes** as well as their signatures: zeomerger
  `0188f8e0d56043cea773a5f28459e68c353f41ad81cad036455a3b82ea160aed`, zeocouncil
  `c729a371660b421225d27a577102c29e5f3871dafdc3a2e4eb26007c97f79b69`.
- **Step 3b, zeomessenger's correction** (msg-zeomessenger-sign-block-correction-121ff34-20261012): it signs the exact merge
  `121ff34b96a8e338ef343fbbcda724946dbe5c08`, not whatever `origin/main` is at run time, and `bin/zmsg-remote`'s hash is
  `f4ef3371…`, not `8ae35c8c…`. zeo-ledger checked all four hashes against that commit.

**What v9 changed from v8, and only this:**
- **Steps 1a to 1c are done.** The operator merged zeocouncil PR 7 (22:14 UTC), zeomerger PR 3 (22:15) and zeomessenger
  PR 36 (22:17), each at its named head, as GitHub reads back.
- **R12 is closed.** zeomerger PR 3 merged as `b7b50d581b64792516eb87a65831ef2836f76606`, whose tree equals the approved
  head `1e959002`. zeo-ledger ran `make verify` there and rebuilt the merger with `CGO_ENABLED=0 go build -trimpath`, twice,
  getting the same unsigned sha256 `ce2b2ddc6b27c653cf91f4e6e88a6f93409de508bbc55d31fbd6225118f2685c` both times. Anyone can
  rebuild it from that commit and check. It is staged in `/Users/Shared/zeo-signing-20261012-v2/` with the unchanged council
  and Pomar inputs. Signing script v3 is filed at `c684b24a`, sha256 `133c55b28aacb5e4db6909620d02e20ac7613dbff0765bd6b3d6bf731c8dd384`.
- **R7 is closed.** zeo-rt staged the merger's configuration byte-identical to template v2, sha256
  `07d866a1d9c15aef233ffbaf0aa8800d56edbbe608a489128d751831cffc8a6d`, checked by zeo-ledger with `cmp`.

**What v8 changed from v7, on the Architect's corrections (ans_a69213813721b7f9), and only this:**
- **Every root act runs as rodadmin.** rodbot has no sudo. Step 5 now has rodbot fetch every file into one
  shared folder, then one `su - rodadmin` shell checks each file again by its full hash and does every act that needs
  root. Steps 1, 3 and 4 need no root and stay with rodbot.
- **Step 2's readback is gone.** v3o printed its key checks, and the Architect read back the three homes as rodbot
  himself. Step 2 is now only the wait for the rebuilt merger. The key listing moves into step 5c's readback, as
  rodadmin.
- **R10 names zeomessenger PR 36's current head, `5c0f650b`,** with its LOWs fixed.
- **R7 names the merger config template v2** (`07d866a1`), with the operator's three installation ids.

**Why tonight:** the operator, about 21:15 UTC: "before i left, we were supposed to enable the automated merger, what
happened there? i don't do pr merges anymore". Step 6 (the two proof merges and the rulesets) is a separate short guide,
after zeo-rt's scratch proof.

---

## Before the session: the Architect's ready check

The Architect marks this guide READY only when every line below holds. The operator doesn't do these.

| # | Needed | From | State |
|---|---|---|---|
| R1 | Part 1 done | operator | **done**: v3o `c7ee3c7b` at 21:41 UTC printed "Merger452 Council453 Recorder454. Two key-file metadata checks passed; no services activated", and the Architect read back the three homes as rodbot: 0700, each owned by its role, both keys unreadable to rodbot |
| R2 | r18, RULING-471 amendment 1 r5, code-signing r5 and storage r4 approved for signature | Architect | **done** |
| R3 | zeomerger PRs 1 and 2 merged | operator | **done**, main `80c2e074` |
| R5 | zeocouncil PR 10 approved at `67ed40cd8796e0764780c3cc7bf95191a8939d06`, carrying `deploy/config-v1.json` sha256 `f89d7919ff83659ea5d694b4317bf14adfb94638de8a1b41449a31c7425efdf3` | zeocouncil, Architect | **done**, APPROVE-WITH-LOWS |
| R7 | The merger's `config.json` staged byte-identical from template v2 (`07d866a1d9c15aef233ffbaf0aa8800d56edbbe608a489128d751831cffc8a6d`) in `/Users/Shared/zeomerger-config-v1/`, with its full sha256 | zeo-rt | **done**, staged byte-identical, sha256 as template v2 |
| R8 | At step 5c's register copy, the Architect stops writing his register, then sends its line count and full sha256 | Architect | at the session |
| R9 | zeocouncil PR 7 approved at `56529d49` | Architect | **done** |
| R10 | zeomessenger PR 36 approved at `5c0f650b4955d88a92adc0271a888f4e78258d88` | zeocouncil, Architect | **merged** at 22:17 UTC at this head; the Architect confirms its approval before step 3b |
| R11 | zeomerger PR 3 approved at `1e959002096ee935181881cc5c7dd708008141a0` | zeocouncil, Architect | **done**, both voices |
| R12 | The merger rebuilt from zeomerger main after PR 3, staged, and the signing script v3 filed with its full hash | zeo-ledger | **done**: merger `ce2b2ddc6b27c653cf91f4e6e88a6f93409de508bbc55d31fbd6225118f2685c` from `b7b50d58`; script v3 `133c55b28aacb5e4db6909620d02e20ac7613dbff0765bd6b3d6bf731c8dd384` at `c684b24a` |

Steps 1a to 1c are done. Step 1d and then steps 3 to 5 can run now. If the Architect doesn't confirm R10, step 3b waits
for a second short session.

---

## Step 1. The last hand merges, and your veto list

**Step 1 is complete.** You merged all three at 22:14 to 22:17 UTC, each at the head below, as GitHub shows, and
created your veto list (1d) at about 22:27.

No merger runs yet, and the merger never merges its own repository, so these are yours. For each one: open the PR, open
the **Commits** tab, check the last commit's id, then click **Merge pull request** and **Confirm merge**. If an id
differs, stop and tell the Architect.

### 1a. zeocouncil PR 7

https://github.com/rodriveracom/zeocouncil/pull/7, last commit `56529d49531dbaa28f8f280d6af2c1f4e6b8a252`. The
council's service is built from it. It already contains PRs 4 and 6, and merging it marks them merged too. Leave PRs 5,
8, 9 and 10 open.

### 1b. zeomerger PR 3

https://github.com/rodriveracom/zeomerger/pull/3, last commit `1e959002096ee935181881cc5c7dd708008141a0`. The
merger reads your veto list with a token that can read it and can't write it. Tell the Architect when it shows
**Merged**: zeo-ledger rebuilds the merger from it for step 3a (R12).

### 1c. zeomessenger PR 36, only if R10 holds

https://github.com/rodriveracom/zeomessenger/pull/36, last commit `5c0f650b4955d88a92adc0271a888f4e78258d88`. It makes zeomessenger's build
sign with the certificate pinned. Without it, skip step 3b.

### 1d. Create your veto list, in your own repository

The merger holds everything while the list is missing. The list lives in a private repository only you write to,
which the rulesets never cover, and the merger reads it with a read-only token.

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

**Check:** the list opens at https://github.com/rodriveracom/zeo-operator/blob/main/veto-list.md. The seats never write
to `zeo-operator`.

**To veto a PR later:** add a line such as `- rodriveracom/zeoapp#82` to `veto-list.md`, committed to main.

**You can stop after this step.** Tell the Architect each PR shows **Merged**. zeo-ledger then rebuilds the merger from zeomerger main (R12), which takes about ten minutes.

---

## Step 2. The rebuilt merger: done

zeo-ledger rebuilt the merger from zeomerger's main after PR 3, staged it, and filed the signing script v3 with both
full hashes (R12). Nothing for you to do here. Steps 3 to 5 can follow in one sitting or several.

Part 1 needs no readback here: v3o printed its key checks, and the Architect read back the three homes himself (R1).

---

## Step 3. One signing session (5 minutes)

Every program is signed with your internal certificate, **ZEO Runtime Code Signing**
(`093E02C58091461DDDC1320EC7F163B9854590B9`). No new certificate is needed. If macOS asks to use the key, enter your
password and click **Allow**, once per prompt. **Don't click Always Allow:** it would permanently let any program
running as you sign with this key, without asking.

### 3a. The merger, the council's service and Pomar's manager

| Program | Built from | Unsigned sha256 |
|---|---|---|
| zeomerger | zeomerger main `b7b50d581b64792516eb87a65831ef2836f76606`, after PR 3 | `ce2b2ddc6b27c653cf91f4e6e88a6f93409de508bbc55d31fbd6225118f2685c` |
| zeocouncil | zeocouncil PR 7 head `56529d49531dbaa28f8f280d6af2c1f4e6b8a252` | `847e078b9856a36b9fd5e0f304939ae964d35ffe02653717c18dcb158567d9ad` |
| pomar | Pomar's signing input | `f1b9d7d8483cd53c928567dd21522cab28af0bd8c782ba0b136d6c87b6f5b83c` |

The signing script checks each hash itself, before and after signing, and stops at the first difference. Fetch it and
print its hash. The output folder `/Users/Shared/zeo-part2-signed-20261012-v4` must not exist yet, so if an earlier
run stopped, remove that folder first:
```bash
mkdir -p ~/zeo-setup && cd ~/zeo-setup && gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/handover/part2/sign-three-binaries-v3.sh?ref=c684b24a50771061298ed3f3a36cbf234a85c837" -H "Accept: application/vnd.github.raw" > sign-three-binaries-v3.sh && shasum -a 256 sign-three-binaries-v3.sh
```
It must print `133c55b28aacb5e4db6909620d02e20ac7613dbff0765bd6b3d6bf731c8dd384`. If it does, unlock your login keychain, which a locked keychain shows as `errSecInternalComponent`, and run it:
```bash
security unlock-keychain ~/Library/Keychains/login.keychain-db && bash ~/zeo-setup/sign-three-binaries-v3.sh
```
It ends with `SIGNED: three executables` and three hashes. **Send the Architect the whole output.**

**Done at 22:26 UTC.** The signed hashes, which step 5b checks: zeomerger
`0188f8e0d56043cea773a5f28459e68c353f41ad81cad036455a3b82ea160aed`, zeocouncil
`c729a371660b421225d27a577102c29e5f3871dafdc3a2e4eb26007c97f79b69`, pomar
`1bd1a22100f70d8ff8294b7d000e81c29667fabba40ac701e8d4b6d7e316e402`.

**If it stops with `errSecInternalComponent`,** the keychain was locked and nothing was signed: remove the output
folder, unlock, and run it again. If it fails again, run it in Terminal on the mini's own screen. **On any other error,**
don't run it again; send the output to the Architect, and stop the session there. The
unsigned-binary exception v2 names the old merger build `2f24eced`, not the rebuilt one, so there is no unsigned
fallback for this merger.

Pomar's signed manager stays in the folder for Pomar's own update step. It isn't installed here.

### 3b. zeomessenger, only after PR 36 merged (step 1c)

zeomessenger's block, verbatim, as corrected at its merge `121ff34`. Run it in a Terminal window, with no other macOS dialog open:
```bash
cd /Volumes/AIPEMedia1/code/zeroemployeeorg/zeomessenger-release && git fetch -q origin && git checkout -q --detach 121ff34b96a8e338ef343fbbcda724946dbe5c08 && git log --oneline -1 && make stage CODESIGN_IDENTITY="ZEO Runtime Code Signing"; echo "stage exit=$?"
```
It prints `121ff34 Merge pull request #36 ...` first, then a keychain prompt per binary (click **Allow**), then
`staged 121ff34b96a8e338ef343fbbcda724946dbe5c08 in /Volumes/ZeoWork/zeo-messenger`, then `stage exit=0`. It stops and exits non-zero if a
signature doesn't pin the certificate.

Check:
```bash
cd /Volumes/ZeoWork/zeo-messenger && printf '4b0df79b54c70b6ac7395c5c84ed9e777fa21e445e0b1d8d4d31bfb1bba347d3  bin/zmsg\nf4ef3371b796af63dc0f7055c1a25fee0456f02edb98b8d79588cd8127615cac  bin/zmsg-remote\na7b4d90bd23ce22d0b96bdc6f699d86acc22356602d9e371065b6e8c9ad4bde0  bin/zmsg-council\n598d7ad2c23b86824d1f09c1d36a505e490e8e031b7517635eb3f1eeafbadd64  deploy/codex-seats.json\n' | shasum -a 256 -c - && for b in zmsgd zmsg-backup zmsg-codex-wake; do codesign -d -r- bin/$b 2>&1 | grep designated; done
```
It must print four `OK` lines, then three lines of the form
`designated => identifier "ac.zeo.messenger.<binary>" and certificate leaf = H"093e02c58091461dddc1320ec7f163b9854590b9"`,
for `zmsgd`, `zmsg-backup` and `zmsg-codex-wake`.

Install:
```bash
/Volumes/ZeoWork/zeo-messenger/bin/zmsg upgrade --install --confirm-no-prompt; echo "exit=$?"
```
It prints `upgrade --install: installed`, `live build 121ff34b96a8e338ef343fbbcda724946dbe5c08`, no `WITHOUT THE ORG SIGNATURE` line, and
`exit=0`. On any failure it rolls back to `7cf01ee` by itself and says so. Send the Architect the output.

**Undo for step 3a:** nothing is installed. The signed copies are in their own folder, and the inputs are unchanged.

**You can stop after this step.** The signed programs wait in their folder.

---

## Step 4. The signatures (3 minutes)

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

**The code-signing ruling r5:** every runnable is signed, and ZeoApp is admitted beside Pomar.
[Text](https://github.com/rodriveracom/org-zeroemployeeorg/blob/874122b58f61d264c97e4a7922e8eb54b51a282b/projects/zero-employee/design/RULING-DRAFT-code-signing-r5.md)
```
signed d9615a57ce6f531c376a30d41ee0299501f2164da7965e563f85008d96a764be
```

**The storage ruling r4:** documents in `mem-`, cited artifacts in `art-`, tooling in `tools-`, and the legacy org
repositories take nothing new.
[Text](https://github.com/rodriveracom/org-zeroemployeeorg/blob/9c4b3b177bdf29ca26c816e3c06f11537a5273a8/projects/zero-employee/design/RULING-DRAFT-org-storage-discipline-r4.md)
```
signed 7aba4facee60093bafbfdecfac4d6ab0249241fc2ab003ef898e0ca162672dfa
```

**What r18 and 471 grant, and how to undo them:** setup section v14, Parts A and B:
[v14](https://github.com/rodriveracom/org-zeroemployeeorg/blob/56ff6db83cab689cfc4ab7f5ee5b85ec2243ba6f/projects/zero-employee/design/SETUP-SECTION-zeo-ledger-signatures-v14-2026-10-12.md).
In short: the merger merges only what the council approved at its exact head, with checks green and nothing on your
veto list, and you keep the reserved list and a veto.

**You can stop after this step.**

---

## Step 5. Install both services and check their keys (15 minutes)

rodbot has no sudo, so this step has two parts. As **rodbot**, you fetch every file into one shared folder.
Then, in one **rodadmin** shell, you check each file again and do every act that needs root.

### 5a. As rodbot: fetch every file into one folder

```bash
I=/Users/Shared/zeo-part2-install-20261012; mkdir -m 0755 $I && cd $I && for f in deploy/config-v1.json policy/lane-v1.json deploy/trusted-v1.json; do gh api "repos/rodriveracom/zeocouncil/contents/$f?ref=67ed40cd8796e0764780c3cc7bf95191a8939d06" -H "Accept: application/vnd.github.raw" > $(basename $f); done && for f in ac.zeo.zeocouncil.keycheck.plist ac.zeo.zeocouncil.plist; do gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow272-20261012/$f?ref=eafe1d1fca073f885fadb014500c225fb5360875" -H "Accept: application/vnd.github.raw" > $f; done && for f in org.zeroemployee.zeo.merger.keycheck.plist org.zeroemployee.zeo.merger.plist; do gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/evidence/zeo-rt/sow271-20261012/$f?ref=eafe1d1fca073f885fadb014500c225fb5360875" -H "Accept: application/vnd.github.raw" > $f; done && cp /Users/Shared/zeomerger-config-v1/config.json merger-config.json && chmod 0644 * && gh api apps/mator-approver --jq '.permissions|tojson'
```
The last line must print `{"metadata":"read","pull_requests":"read","statuses":"write"}`, in any key order. If it
shows anything else, stop: open the App's page, Permissions & events, fix it, and accept the change on each
installation.

The council's three files come from zeocouncil PR 10's approved head `67ed40cd` (R5). The four service definitions were
reviewed in zeo-rt's SOW-271 and SOW-272. The merger's configuration is the one zeo-rt staged (R7).

### 5b. As rodadmin: check the files and programs again

Open the rodadmin shell, then stay in it to the end of step 5:
```bash
su - rodadmin
```
Check every file against its full hash, and both programs against their signature and your certificate:
```bash
I=/Users/Shared/zeo-part2-install-20261012; S=/Users/Shared/zeo-part2-signed-20261012-v4; cd $I && printf 'f89d7919ff83659ea5d694b4317bf14adfb94638de8a1b41449a31c7425efdf3  config-v1.json\n4b3610ab082b96b84cd71168a57ff6bbd1c521154332e5dbda59152d6936c5a5  lane-v1.json\nfbde796d26531ed8fb68bf72eafc6470e3575b9f7b8b40e8dab9a80f4d496a3d  trusted-v1.json\n7355d4d0382f5035bb5b1ea6d9039ed967c3e83953e42cbea511d30eeceddbb4  ac.zeo.zeocouncil.keycheck.plist\ne4487bc54b5a3cb273ba347a1fb9852e810020fec37c30c124ca9df6934133ce  ac.zeo.zeocouncil.plist\nc67114b47f5223df2759c4c671496e81b7bb7db585ad2934488aef9cb0d2a138  org.zeroemployee.zeo.merger.keycheck.plist\n7ebb5dabff6461db66bc15f58affc46c330b1874e63695e5199f53a279ee7144  org.zeroemployee.zeo.merger.plist\n07d866a1d9c15aef233ffbaf0aa8800d56edbbe608a489128d751831cffc8a6d  merger-config.json\n' | shasum -a 256 -c - && cd $S && printf '0188f8e0d56043cea773a5f28459e68c353f41ad81cad036455a3b82ea160aed  zeomerger\nc729a371660b421225d27a577102c29e5f3871dafdc3a2e4eb26007c97f79b69  zeocouncil\n' | shasum -a 256 -c - && for p in zeomerger zeocouncil; do codesign --verify --strict -R="identifier \"ac.zeo.$p.$p\" and certificate leaf = H\"093E02C58091461DDDC1320EC7F163B9854590B9\"" $p && echo "$p: signature OK"; done
```
It must print ten `OK` lines, then `zeomerger: signature OK` and `zeocouncil: signature OK`. Anything else, stop.

### 5c. As rodadmin: the council's service

**The program, its configuration and its policy files:**
```bash
sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/zeocouncil /usr/local/etc/zeocouncil && sudo install -o root -g wheel -m 0755 $S/zeocouncil /usr/local/libexec/zeocouncil/zeocouncil && sudo install -o root -g wheel -m 0644 $I/config-v1.json $I/lane-v1.json $I/trusted-v1.json /usr/local/etc/zeocouncil/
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

**Read back the layout,** owners, modes and access lists only, never a key:
```bash
sudo ls -led /private/var/db/zeo-service-users /private/var/db/zeo-service-users/_zs-zeomerger /private/var/db/zeo-service-users/_zs-zeocouncil /private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem /private/var/db/zeo-service-users/_zs-zeocouncil/mator-approver.pem /private/var/db/zeo-council /private/var/db/zeo-council/register.jsonl /private/var/db/zeo-council/journal
```
It must show:
- `zeo-service-users` owned by root, `drwxr-xr-x`;
- each home owned by its own account, `drwx------`, and each key owned by its own account, `-r--------`, with no
  access lists;
- `zeo-council` owned by `_zs-zeocouncil`, `drwx------+`, with one line `user:_zs-zeomerger allow search`;
- `register.jsonl` owned by `_zs-zeocouncil`, `-rw-------+`, with one line `user:_zs-zeomerger allow read`;
- `journal` owned by `_zs-zeocouncil`, `drwx------`, with no access list.

**Check the key first.** The one-shot keycheck runs as `_zs-zeocouncil` with no login session, the proof r18 asks for:
```bash
sudo install -o root -g wheel -m 0644 $I/ac.zeo.zeocouncil.keycheck.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/ac.zeo.zeocouncil.keycheck.plist && sleep 5 && sudo cat /private/var/db/zeo-service-users/_zs-zeocouncil/keycheck.stdout.log /private/var/db/zeo-service-users/_zs-zeocouncil/keycheck.stderr.log
```
It must print one line starting `keycheck ok: app_id=5289508 slug=mator-approver public_key=SHA256:`, and the
fingerprint must be the one on the App's settings page. Anything else, stop and send it to the Architect. The keycheck
stays loaded and runs again at each boot.

**Only after that line,** start the service and check it's healthy:
```bash
sudo install -o root -g wheel -m 0644 $I/ac.zeo.zeocouncil.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/ac.zeo.zeocouncil.plist && sleep 10 && curl -sS --fail http://127.0.0.1:7745/v1/health
```
The answer shows the version, the phase and the last reconcile. Send it to the Architect.

### 5d. As rodadmin: the merger

**The program and its configuration:**
```bash
sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/zeomerger "/Library/Application Support/zeomerger" && sudo install -o root -g wheel -m 0755 $S/zeomerger /usr/local/libexec/zeomerger/zeomerger && sudo install -o root -g wheel -m 0644 $I/merger-config.json "/Library/Application Support/zeomerger/config.json"
```

**Check the key first:**
```bash
sudo install -o root -g wheel -m 0644 $I/org.zeroemployee.zeo.merger.keycheck.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.keycheck.plist && sleep 5 && sudo cat /private/var/db/zeo-service-users/_zs-zeomerger/keycheck.stdout.log /private/var/db/zeo-service-users/_zs-zeomerger/keycheck.stderr.log
```
It must print one line starting `keycheck ok: app_id=5279341 slug=mator-merger public_key=SHA256:`. Anything else,
stop and send it to the Architect.

**Only after that line,** load the merger. It runs `plan` every two minutes: it decides and journals, and never merges:
```bash
sudo install -o root -g wheel -m 0644 $I/org.zeroemployee.zeo.merger.plist /Library/LaunchDaemons/ && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist
```

**Check:** after two minutes, `sudo tail -3 /private/var/db/zeo-service-users/_zs-zeomerger/merger.stdout.log` shows a
line like `plan (live=false): N candidates; …`, which means it read the council's register and your veto list. Send it
to the Architect. A repository the merger's installations don't cover shows there too, as a refused token.

Then `exit` the rodadmin shell.

**Undo, before any merge,** as rodadmin: stop and remove each service, read back that it's gone, then remove the programs
and their configuration:
```bash
for l in org.zeroemployee.zeo.merger org.zeroemployee.zeo.merger.keycheck ac.zeo.zeocouncil ac.zeo.zeocouncil.keycheck; do sudo launchctl bootout system/$l; sudo rm -f /Library/LaunchDaemons/$l.plist; sudo launchctl print system/$l >/dev/null 2>&1 && echo "STILL LOADED: $l"; done; sudo rm -f /usr/local/libexec/zeomerger/zeomerger /usr/local/libexec/zeocouncil/zeocouncil /usr/local/etc/zeocouncil/config-v1.json /usr/local/etc/zeocouncil/lane-v1.json /usr/local/etc/zeocouncil/trusted-v1.json "/Library/Application Support/zeomerger/config.json" && sudo rmdir /usr/local/libexec/zeomerger /usr/local/libexec/zeocouncil /usr/local/etc/zeocouncil "/Library/Application Support/zeomerger"
```
It must print no `STILL LOADED` line. The keys, the register and the journal stay. The Architect resumes his own
register from the council's. To remove the accounts, use only zeo-rt's undo script, reviewed for the three accounts.

**You can stop between 5c and 5d,** but not partway through either one.

---

## Step 6, in its own guide

Once both services run in plan mode, nothing merges yet. Step 6 turns merging on, in the Architect's order:
1. the first proof merge of one small council-approved PR, with no rulesets;
2. the rulesets, applied with zeo-rt's section 7a scripts (snapshot, apply, restore) after its scratch proof passes;
3. at once, the second proof merge, which proves the merger's bypass on a protected main.

Its guide follows as soon as zeo-rt's scratch proof passes.

---

**After Part 2:** the council approves, the merger merges, and every merge cuts a release by itself. You click
nothing. You keep the reserved list and your veto list.
