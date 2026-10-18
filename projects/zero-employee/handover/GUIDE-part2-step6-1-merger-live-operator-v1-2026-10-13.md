# Part 2, step 6.1: turn the merger live on one repository (operator guide v1)

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** SUPERSEDED-BY GUIDE-part2-step6-1-merger-live-operator-v2-2026-10-13.md, the council found a HIGH (zeocore #121) and a MEDIUM (step 1 packet check); was READY, the ready check held (S1 to S5 below); zeo-ledger read the PR head `f8679ba2`, `clean`, and `council/approve success` by `mator-approver[bot]` on 2026-10-13 · **Author:** zeo-ledger · **Follows:** Part 2 guide v10, steps 1 to 5 (done), and the step 5 record

**What this does:** the merger has run in `plan` mode since 22:50 UTC on 2026-10-12: it decides and journals, and merges
nothing. Step 6.1 switches it to `run` with `"live": true`, scoped to **one repository**, so it merges one approved PR
and nothing else. That first live merge is the proof that the merger alone can update `main`. The rulesets (step 6.2)
follow it: they replace the old review rules that still block most repositories.

**The proof PR:** `zeroemployeeorg/zeocore` **#120**, head `f8679ba2cf92c1617a3d0fa02c56c914e2e57c43` (5 files). It is
mergeable and its checks pass. Merging it may cut a zeocore release, which the Architect accepts as a real proof of
RULING-475 too.

**Why one repository:** a live pass merges *every* PR the merger allows, in register order, with no limit of one. So the
first configuration lists a single repository, and a check before going live requires exactly one would-merge.

**Where:** on matormini, signed in as `rodbot`, then in one `su - rodadmin` shell. **How long:** about 15 minutes.
**You can stop** before step 3. After step 3 the merger is live: finish through step 4, or run the undo.

---

## Before the session: the Architect's ready check

| # | Needed | From | State |
|---|---|---|---|
| S1 | Steps 1 to 5 of guide v10 done, both services loaded, the merger in `plan` mode | operator | **done** |
| S2 | The run-mode service definition: the reviewed plan definition (`7ebb5dab…`) with one word changed, `plan` to `run`, sha256 `9122c05c4ed8a2b62b52a0a7e0c08e87f5fcf59e5dd70a6395df4243231da138`, at org `dadf04ff` | zeo-ledger, checked by zeo-rt and the council | **done** |
| S3 | `/Users/Shared/zeomerger-config-v2/config.json` scoped to `zeroemployeeorg/zeocore` only: config-v1 (`07d866a1…`) with `live` true, `repos` and `interim.seats` both cut to that repository; its full sha256 and one-line diff | zeo-rt | **done**: config-v2c, sha256 `e7f0910a…1e4b10`, read by zeo-ledger from the staged file; diff against v1: `live` false to true, `repos` and `interim.seats` cut to zeocore only (zeo-rt guide inputs v2, `5a64b711…eab3`) |
| S4 | The council's approval of zeocore #120 at `f8679ba2…` submitted and its `council/approve` status posted on that head | the Architect | **done**: the Architect re-reviewed (patch-id `a17e026c` unchanged), `council/approve success` is on `f8679ba2` |
| S5 | The approved read-only snapshot packet (SOW-351), verified, at `/Volumes/ZeoWork/zeo-rt/operator-7a-qualified-courier-20261013-v1/packet` | zeo-rt | **done**, hashes in step 0 |

All five must hold before the operator starts.

---

## Step 0. Stage the files and check the PR (rodbot, 3 minutes)

```bash
I=/Users/Shared/zeo-part2-step6-20261013; mkdir -m 0755 $I && cd $I && gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/handover/part2/org.zeroemployee.zeo.merger.run.plist?ref=dadf04ffcf0d8c66ad42c5b105f763d6b2b93a82" -H "Accept: application/vnd.github.raw" > merger.run.plist && cp /Users/Shared/zeomerger-config-v2/config.json config-v2.json && mkdir packet && cp /Volumes/ZeoWork/zeo-rt/operator-7a-qualified-courier-20261013-v1/packet/{SHA256SUMS,snapshot-7a.sh,lib-ruleset-7a.sh,payloads.jq,manifest.7a.json} packet/ && chmod -R go+rX,go-w . && shasum -a 256 config-v2.json merger.run.plist packet/*
```
It must print exactly these (the config's line is zeo-rt's, S3):
```
e7f0910a9af3cb6fca883af241feef0b59d0582f0f91c0d8d77f6e328b1e4b10  config-v2.json
9122c05c4ed8a2b62b52a0a7e0c08e87f5fcf59e5dd70a6395df4243231da138  merger.run.plist
9c6322ca51690e9ede9a791319c724e8c726c989c7946a64228a5ed4ab21fba4  packet/manifest.7a.json
c3ab68f0460c3ffbf59a6d17046d61317fbf455fc39fbc951d26d9de0d5cd846  packet/payloads.jq
54602b819f91214a3d4bd7baa92ae0c98b1813a2e8e791ecdd471ef2477f9dca  packet/SHA256SUMS
d0a8b69308188bb768ee43a95a0610fd34b60580f901fe91eba5f9feaeae40d3  packet/lib-ruleset-7a.sh
ce3223f89283ee685166ec46c36e0618b0202214ad316d7e368e54b6586b16aa  packet/snapshot-7a.sh
```
Then check the PR has the council's approval on its exact head:
```bash
gh api repos/zeroemployeeorg/zeocore/pulls/120 --jq '.head.sha, .mergeable_state' && gh api repos/zeroemployeeorg/zeocore/commits/f8679ba2cf92c1617a3d0fa02c56c914e2e57c43/statuses --jq '.[]|.context+" "+.state+" "+.creator.login'
```
It must print `f8679ba2cf92c1617a3d0fa02c56c914e2e57c43`, then `clean`, then a line
`council/approve success` with the approver App's bot as creator. If the head differs, the state isn't `clean`, or the
status is missing, stop and tell the Architect.

---

## Step 1. Take the read-only snapshot (rodadmin, 4 minutes)

zeo-rt's rule apply, later, refuses a merge older than this snapshot, so it must come first. It makes only GitHub reads
and writes one local file.
```bash
su - rodadmin
```
```bash
I=/Users/Shared/zeo-part2-step6-20261013; P=/Users/rodadmin/zeo-7a-20261013; mkdir -m 0700 $P && cp -R $I/packet $P/packet && cd $P/packet && shasum -a 256 -c SHA256SUMS && ZEO_RULES_PACKET=$P/packet ZEO_RULES_SNAPSHOT=$P/pre-7a.json /bin/bash $P/packet/snapshot-7a.sh --snapshot $P/pre-7a.json --operator-login rodriveracom
```
It must print `OK` for every file, then `saved immutable snapshot <file>; SHA256 <64 hex>`. **Send the Architect that
whole line.** Keep `/Users/rodadmin/zeo-7a-20261013/`. If it stops with an error, don't run anything else, and send the
output to the Architect.

---

## Step 2. Check what is installed, and the one-merge gate (rodadmin, 3 minutes)

Check the installed files and the staged ones against their full hashes:
```bash
I=/Users/Shared/zeo-part2-step6-20261013; printf '07d866a1d9c15aef233ffbaf0aa8800d56edbbe608a489128d751831cffc8a6d  /Library/Application Support/zeomerger/config.json\n7ebb5dabff6461db66bc15f58affc46c330b1874e63695e5199f53a279ee7144  /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist\ne7f0910a9af3cb6fca883af241feef0b59d0582f0f91c0d8d77f6e328b1e4b10  %s/config-v2.json\n9122c05c4ed8a2b62b52a0a7e0c08e87f5fcf59e5dd70a6395df4243231da138  %s/merger.run.plist\n' "$I" "$I" | shasum -a 256 -c -
```
It must print four `OK` lines. Now the gate. It stops the service so two passes can't collide, then runs one planning
pass with the new scoped config (a planning pass never merges, whatever the config says) and requires **exactly one**
would-merge, on zeocore #120 at its exact head:
```bash
sudo launchctl bootout system/org.zeroemployee.zeo.merger; sudo -u _zs-zeomerger /usr/local/libexec/zeomerger/zeomerger plan -json -config "$I/config-v2.json" | /usr/bin/jq -e --arg h f8679ba2cf92c1617a3d0fa02c56c914e2e57c43 '[.receipts[]|select(.action=="would-merge")] as $w | ($w|length)==1 and $w[0].repo=="zeroemployeeorg/zeocore" and $w[0].pr==120 and $w[0].head==$h'
```
It must print `true`. **If it prints `false`, prints nothing, or shows an error: do not go live.** Run the undo (it puts
the service back) and send the Architect the output of this block.

---

## Step 3. Go live (rodadmin, 3 minutes)

Install both files, then start the service from the run-mode definition. The service was stopped by step 2:
```bash
sudo install -o root -g wheel -m 0644 $I/config-v2.json "/Library/Application Support/zeomerger/config.json" && sudo install -o root -g wheel -m 0644 $I/merger.run.plist /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist && sudo launchctl kickstart system/org.zeroemployee.zeo.merger && sleep 45 && sudo tail -5 /private/var/db/zeo-service-users/_zs-zeomerger/merger.stdout.log
```
The last line must start `run (live=true): ` and show `merged=1`, one candidate. If it shows `merged=0`, nothing was
allowed to merge: that is data, not a fault. Send the Architect the whole output.

**Check it on GitHub:** https://github.com/zeroemployeeorg/zeocore/pull/120 shows **Merged**, by `mator-merger`.

**Read the journal back** (zeo-rt's sanitized read, aggregate metadata and the one receipt only):
```bash
/usr/bin/sudo -u _zs-zeomerger /usr/bin/jq -s --arg repo zeroemployeeorg/zeocore --argjson pr 120 'if all(.[]; .v == 1 and (.repo|type) == "string" and (.pr|type) == "number" and (.head|type) == "string" and (.action|type) == "string" and (.receipt_id|type) == "string") then reduce .[] as $r ({}; .[$r.repo + "#" + ($r.pr|tostring)] = $r) else error("invalid journal receipt; no eligibility conclusion") end | [.[]] as $latest | {schema:"zeomerger.sanitized-journal/v1",candidates:($latest|length),counts:($latest|group_by({action:.action,reasons:(.reasons//[])})|map({action:.[0].action,reasons:(.[0].reasons//[]),count:length})),proof:($latest|map(select(.repo==$repo and .pr==$pr)|{time,repo,pr,head,action,reasons,receipt_id,base_sha,approval_creator_id,provenance,merge_commit}))}' /private/var/db/zeo-service-users/_zs-zeomerger/journal.jsonl
```
Send the Architect its output. Its `proof` entry should show `action` `merged` on `f8679ba2…` with a `merge_commit`.

---

## Step 4. Stop here (2 minutes)

The merger now runs every two minutes in `run` mode, for that one repository, which has no other approved PR open. Tell
the Architect the output of step 3. **Step 6.2, the rulesets and the second proof merge, is a separate guide.** Widening
the scope beyond zeocore follows a successful proof, never the staged config.

**To stop a PR before it merges:** add `- owner/repo#N` to `veto-list.md` in `rodriveracom/zeo-operator`.

---

## Undo (rodadmin)

Put back the plan-mode service and the step 5 configuration, from the files step 5 installed:
```bash
sudo launchctl bootout system/org.zeroemployee.zeo.merger; printf '07d866a1d9c15aef233ffbaf0aa8800d56edbbe608a489128d751831cffc8a6d  /Users/Shared/zeomerger-config-v1/config.json\n7ebb5dabff6461db66bc15f58affc46c330b1874e63695e5199f53a279ee7144  /Users/Shared/zeo-part2-install-20261012/org.zeroemployee.zeo.merger.plist\n' | shasum -a 256 -c - && sudo install -o root -g wheel -m 0644 /Users/Shared/zeomerger-config-v1/config.json "/Library/Application Support/zeomerger/config.json" && sudo install -o root -g wheel -m 0644 /Users/Shared/zeo-part2-install-20261012/org.zeroemployee.zeo.merger.plist /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist
```
It must print two `OK` lines. The merger is then back to deciding and journaling, and merges nothing.

**In an emergency,** suspend the `mator-merger` installation under Settings, Applications, and nothing merges.

**A merge can't be undone by the undo.** A PR the merger already merged stays merged.
