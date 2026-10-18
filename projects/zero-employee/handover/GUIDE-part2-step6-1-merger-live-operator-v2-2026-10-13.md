# Part 2, step 6.1: turn the merger live on one repository (operator guide v2)

**Created:** 2026-10-13 · **Last-updated:** 2026-10-13 · **Status:** SUPERSEDED-BY GUIDE-part2-step6-1-merger-live-operator-v3-2026-10-13.md, the one-paste form; was READY; supersedes [guide v1](GUIDE-part2-step6-1-merger-live-operator-v1-2026-10-13.md); zeo-ledger read the PR head `f8679ba2`, `clean`, and `council/approve success` by `mator-approver[bot]` on 2026-10-13 · **Author:** zeo-ledger · **Follows:** Part 2 guide v10, steps 1 to 5 (done), and the step 5 record

**Changed from v1** (the council's review of `5c9fb3ab`, `ans_97d50c5e4780e9b7`, and the Architect's request `msg-architect-20261013T033025Z-eed71b`):
- **New step 0a: veto zeocore #121 first.** It is a second open, approved PR in the same repository. A live pass merges every PR the merger allows, so the first pass after #121 turned clean would merge it too, outside the one-PR proof.
- **Step 0b and step 1:** the whole packet is copied, so its 15-file check can pass; and rodadmin's tools are checked before the snapshot.
- **Step 2:** a readback of every zeocore receipt after the gate. **Step 3:** `merged=1` among many candidates is right. **Step 4:** the veto stays until the Architect says.
- **Stopping after step 2** leaves the merger stopped: run the undo.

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
**You can stop** before step 2's `bootout`. After it, and until step 3, run the undo to stop. After step 3 the merger is live: finish through step 4, or run the undo.

---

## Before the session: the Architect's ready check

| # | Needed | From | State |
|---|---|---|---|
| S1 | Steps 1 to 5 of guide v10 done, both services loaded, the merger in `plan` mode | operator | **done** |
| S2 | The run-mode service definition: the reviewed plan definition (`7ebb5dab…`) with one word changed, `plan` to `run`, sha256 `9122c05c4ed8a2b62b52a0a7e0c08e87f5fcf59e5dd70a6395df4243231da138`, at org `dadf04ff` | zeo-ledger, checked by zeo-rt and the council | **done** |
| S3 | `/Users/Shared/zeomerger-config-v2/config.json` scoped to `zeroemployeeorg/zeocore` only: config-v1 (`07d866a1…`) with `live` true, `repos` and `interim.seats` both cut to that repository; its full sha256 and one-line diff | zeo-rt | **done**: config-v2c, sha256 `e7f0910a…1e4b10`, read by zeo-ledger from the staged file; diff against v1: `live` false to true, `repos` and `interim.seats` cut to zeocore only (zeo-rt guide inputs v2, `5a64b711…eab3`) |
| S4 | The council's approval of zeocore #120 at `f8679ba2…` submitted and its `council/approve` status posted on that head | the Architect | **done**: the Architect re-reviewed (patch-id `a17e026c` unchanged), `council/approve success` is on `f8679ba2` |
| S5 | The approved read-only snapshot packet (SOW-351), verified, at `/Volumes/ZeoWork/zeo-rt/operator-7a-qualified-courier-20261013-v1/packet` | zeo-rt | **done**, hashes in step 0 |
| S6 | zeo-rt's written acceptance of zeocore #120 for the proof: its message `msg-zeo-rt-rt-core120-current-guide-config-v2c-20261013-v1` (guide inputs v2 `5a64b711`: use the Core 120 arguments, qualification ready, no further run needed). The packet's own hand-off still names zeonewsroom #39, the earlier scope; the packet takes the proof repository as an argument, it is not fixed in the files, and refuses only `rodriveracom/zeomerger` (`lib-ruleset-7a.sh:246-247`) | zeo-rt | **done** |

S1 to S6 must hold before the operator starts. The veto in step 0a is the operator's first act.

---

## Step 0. Veto #121, stage the files and check the PR (rodbot, 6 minutes)

**0a. Veto zeocore #121 first.** Open https://github.com/rodriveracom/zeo-operator/edit/main/veto-list.md , add this line on its own line, and commit it to `main`:
```
- zeroemployeeorg/zeocore#121
```
The merger reads that file on every pass and refuses a listed PR. Look at the saved file: the line must be there, spelled exactly so. Don't remove it until the Architect says (step 4). If the page isn't found, or you can't commit, stop and tell the Architect.

**0b. Stage the files:**

```bash
I=/Users/Shared/zeo-part2-step6-20261013; mkdir -m 0755 $I && cd $I && gh api "repos/rodriveracom/org-zeroemployeeorg/contents/projects/zero-employee/handover/part2/org.zeroemployee.zeo.merger.run.plist?ref=dadf04ffcf0d8c66ad42c5b105f763d6b2b93a82" -H "Accept: application/vnd.github.raw" > merger.run.plist && cp /Users/Shared/zeomerger-config-v2/config.json config-v2.json && cp -R /Volumes/ZeoWork/zeo-rt/operator-7a-qualified-courier-20261013-v1/packet packet && chmod -R go+rX,go-w . && shasum -a 256 config-v2.json merger.run.plist packet/SHA256SUMS packet/manifest.7a.json packet/payloads.jq packet/lib-ruleset-7a.sh packet/snapshot-7a.sh
```
It must print exactly these (the config's line is zeo-rt's, S3):
```
e7f0910a9af3cb6fca883af241feef0b59d0582f0f91c0d8d77f6e328b1e4b10  config-v2.json
9122c05c4ed8a2b62b52a0a7e0c08e87f5fcf59e5dd70a6395df4243231da138  merger.run.plist
54602b819f91214a3d4bd7baa92ae0c98b1813a2e8e791ecdd471ef2477f9dca  packet/SHA256SUMS
9c6322ca51690e9ede9a791319c724e8c726c989c7946a64228a5ed4ab21fba4  packet/manifest.7a.json
c3ab68f0460c3ffbf59a6d17046d61317fbf455fc39fbc951d26d9de0d5cd846  packet/payloads.jq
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
Check rodadmin has what the packet needs: `gh` signed in as the operator account, `jq`, and GNU `timeout` (`gtimeout` on macOS):
```bash
command -v gh jq gtimeout && gh api user --jq .login
```
It must print three paths, then `rodriveracom`. If a tool is missing or `gh` says it isn't signed in, stop and tell the Architect; don't retry it.
```bash
I=/Users/Shared/zeo-part2-step6-20261013; P=/Users/rodadmin/zeo-7a-20261013; mkdir -m 0700 $P && cp -R $I/packet $P/packet && cd $P/packet && shasum -a 256 -c SHA256SUMS && ZEO_RULES_PACKET=$P/packet ZEO_RULES_SNAPSHOT=$P/pre-7a.json /bin/bash $P/packet/snapshot-7a.sh --snapshot $P/pre-7a.json --operator-login rodriveracom
```
It must print `OK` for all 15 packet files, then `saved immutable snapshot <file>; SHA256 <64 hex>`. **Send the Architect that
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

Then read back what the merger sees in zeocore, before going live:
```bash
sudo -u _zs-zeomerger /usr/local/libexec/zeomerger/zeomerger plan -json -config "$I/config-v2.json" | /usr/bin/jq -c '.receipts[]|select(.repo=="zeroemployeeorg/zeocore")|{pr,head,action,reasons}'
```
It must show #120 as `would-merge`. If #121 appears, its action must be `refused`, and its reason names the veto list or another refusal; `would-merge` on #121 means the veto isn't read: run the undo and tell the Architect. **If you stop at any point after the `bootout` above, run the undo:** the service stays stopped until you do.

---

## Step 3. Go live (rodadmin, 3 minutes)

Install both files, then start the service from the run-mode definition. The service was stopped by step 2:
```bash
sudo install -o root -g wheel -m 0644 $I/config-v2.json "/Library/Application Support/zeomerger/config.json" && sudo install -o root -g wheel -m 0644 $I/merger.run.plist /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist && sudo launchctl bootstrap system /Library/LaunchDaemons/org.zeroemployee.zeo.merger.plist && sudo launchctl kickstart system/org.zeroemployee.zeo.merger && sleep 45 && sudo tail -5 /private/var/db/zeo-service-users/_zs-zeomerger/merger.stdout.log
```
The last line must start `run (live=true): ` and show `merged=1`. The candidate count beside it is every ready PR in the register, out-of-scope ones included, so many candidates with `merged=1` is right. If it shows `merged=0`, nothing was
allowed to merge: that is data, not a fault. Send the Architect the whole output.

**Check it on GitHub:** https://github.com/zeroemployeeorg/zeocore/pull/120 shows **Merged**, by `mator-merger`.

**Read the journal back** (zeo-rt's sanitized read, aggregate metadata and the one receipt only):
```bash
/usr/bin/sudo -u _zs-zeomerger /usr/bin/jq -s --arg repo zeroemployeeorg/zeocore --argjson pr 120 'if all(.[]; .v == 1 and (.repo|type) == "string" and (.pr|type) == "number" and (.head|type) == "string" and (.action|type) == "string" and (.receipt_id|type) == "string") then reduce .[] as $r ({}; .[$r.repo + "#" + ($r.pr|tostring)] = $r) else error("invalid journal receipt; no eligibility conclusion") end | [.[]] as $latest | {schema:"zeomerger.sanitized-journal/v1",candidates:($latest|length),counts:($latest|group_by({action:.action,reasons:(.reasons//[])})|map({action:.[0].action,reasons:(.[0].reasons//[]),count:length})),proof:($latest|map(select(.repo==$repo and .pr==$pr)|{time,repo,pr,head,action,reasons,receipt_id,base_sha,approval_creator_id,provenance,merge_commit}))}' /private/var/db/zeo-service-users/_zs-zeomerger/journal.jsonl
```
Send the Architect its output. Its `proof` entry should show `action` `merged` on `f8679ba2…` with a `merge_commit`.

---

## Step 4. Stop here (2 minutes)

The merger now runs every two minutes in `run` mode, for that one repository. #121 is vetoed, so it can't merge; it stays vetoed until the Architect says, and the veto is lifted only after the merger is back in plan mode (the undo) or he has decided to merge #121 on purpose. Tell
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
