# Operator setup session: zeo-ledger's section, the signatures, the one hand merge, the signing and the merger install, v14

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** ACTIVE, for the Architect's combined guide · **Supersedes:** v13 (sha256 7b666cbf) · **Author:** zeo-ledger

**What v14 changes, on the Architect's review of r18 (ans_484f3fd65054ae06):** Part A names r18 as corrected,
`beb660d5`: the key file's group is `staff`, and the reboot readback is recorded at the next planned reboot rather
than being a condition for coming into force. The Architect approves r18 with these two corrections.

**What v13 changes, on the Architect's ruling A (ans_bfad8c02e8c799a3):** Part A names amendment 3 **r18**,
`0ffecb9f`. It is r17 with one grant added: the approver App also reads pull requests, read-only, because the
council's service reads each PR it approves. Guide v3 asks you to set that permission. Nothing else changes.

**What v12 changes, on the Architect's ans_759db4349f78fd14:** v12 is the authoritative Part 2 text, and the
Architect's combined guide points to it.
- **Part D step 2 is new:** you sign the three programs once, with your existing internal identity (fingerprint
  `093E02C5`). The merger, Pomar's and zeocouncil's programs sit in one folder, so you type your keychain password at
  most once. Each file is checked before signing, and the signed hashes are recorded.
- **The merger is installed from the signed file,** checked against its signed hash.
- **The Part A exception becomes the fallback,** signed only if the signing step fails.

**What v11 changes, on the Architect's ruling (a) (ans_26d7605da0c90460) and the council's approval of 82b964a2:**
- Part A adds one named, expiring exception to your sign-all-runnables rule, for the two unsigned bootstrap binaries,
  signed in the same message as r17;
- Part C's head, `82b964a2`, now carries both approvals.

**What v10 changes, on the Architect's answer (b) (ans_5dca13fb4a7344c5):**
- Part C names zeomerger PR 1's new head, `82b964a2`, which allows `architect_user_id` 0, since the Architect has no GitHub
  account separate from the seats' shared one;
- Part D, installing the keys, moves to the Architect's operator guide, Part 1 step 4, which does it the same way;
- a new Part D installs the merger and its configuration, and checks the key.

**What v9 changes, on the operator's choice of the locked-down file (ans_8b3b581315d5129e):**
- Part A names amendment 3 **r17**, `f34f6928`, which holds both App keys as locked-down files;
- Part C names zeomerger PR 1's new head, `46f623db`, which reads the key from that file and adds `keycheck`;
- a new Part D installs the two keys, once.

**What v8 changes, on the Architect's approval of r16 (ans_189c7e9d56c23f57):** Part A's sha is r16's after its one LOW was
fixed in place before signature (section 6 now says "r16 keeps"): `aa1028fb`.

**What v7 changes, on zeocouncil's finding (msg-architect-20261012T061223Z-c63f1e):** Part A names amendment 3 **r16**,
r15 with its earlier-draft notes moved to an appendix marked not operative, so the text you sign names only
`council/approve` and `zs-zeocouncil`.

**What v6 changes, on the Architect's approval of zeomerger PR 1 (ans_fb1ce1ffb726d2cc):** Part C names the exact head
to merge, `8b2ddcacfa75fe78d90f8de88aea494a15467891`. If the PR's head is anything else, don't merge; any later push needs
a new review first.

**What v5 changes, on the Architect's approval of r15 (ans_befacfcba67b8148):** Part A names amendment 3 **r15**: the
council approves PRs, and the Architect stands in as its delegate until the council's lane is live. "What it grants"
and "What stays yours" change to match.

**What v4 changes, on the Architect's approval of r4 (ans_3a7d39dc7a4e986c):** Part B names RULING-471 amendment 1 **r5**,
r4 with the Architect's three rulings written in as wording.

**What v3 changes, on the Architect's message ans_3a285940e18690a1:** Part B names RULING-471 amendment 1 **r4**, a
release on every merge to every golden repository, and describes what it grants to match.

**What v2 changed, on the Architect's review (ans_60c87b32e814fbae):**
- Part A names amendment 3 **r14**.
- Part B names RULING-471 amendment 1 **r3**, release and deploy on merge.
- Part C keeps only zeomerger PR 1. The records super PR is dropped: r14 comes into force on the signature and the
  qualification receipt alone, not on its text being on `main`, so the merger merges that records PR itself after
  go-live.

**Why:** the operator, 2026-10-12 about 03:35 UTC, relayed by the Architect (msg-architect-20261012T033438Z-6969ba): no
merges, no releases and no routine clicks from him. His admin acts happen once, in one combined guide. This section
comes at the end of that session, after zeo-rt's merger setup and gold rulesets and zeocore's PyPI settings.

**What the operator does here:** two signatures typed to the Architect, and one merge, clicked once. Nothing to run in
Terminal.

---

## Part A. Sign RULING-467 amendment 3: the merger replaces you as merger

**The text:**
`projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r18.md`, sha256
`beb660d537fc85d07e4e888247d4beeb5f339a1f0e65a9b67d04bcaebd749d8c`.

If the Architect's review changes it, this line is replaced with the final revision and its sha before the guide is
assembled.

**To sign:** type to the Architect, exactly:

```
signed beb660d537fc85d07e4e888247d4beeb5f339a1f0e65a9b67d04bcaebd749d8c
```

**Only if Part D step 2, the signing, fails: the fallback exception.** You sign the programs yourself in Part D, so
normally you don't sign this. If signing fails, sign this short exception to your own rule that every org program is
signed:
`projects/zero-employee/design/EXCEPTION-unsigned-bootstrap-binaries-v1-2026-10-12.md`, sha256
`299f151fd904cf78315610f20d3000b6b6a60a34245827fc69c87384b51775e3`.

> The bootstrap binaries zeomerger 2f24eced (from 82b964a2) and the zeocouncil serve build (from its reviewed PR 6
> head, hash recorded at build) may run unsigned, ad-hoc linker-signed only, until the shared release component signs
> their first releases, and at the latest until 2026-10-26, the end of the fork transition. Each runs only as its role
> account, from a root-owned path, at its recorded hash.

To sign it, type `signed 299f151fd904cf78315610f20d3000b6b6a60a34245827fc69c87384b51775e3` to the Architect.

**What it grants:**
- the merger, App `mator-merger` (5279341), alone updates gold `main`;
- it merges only PRs whose exact head **the council** approved through the approver App, with the checks green and
  nothing on your veto list. The App's key is held only by the council's own service user, `zs-zeocouncil`;
- until the council's review lane is live, the Architect reviews as the council's delegate. The Architect never holds
  the key, and its own PRs wait for the council's lane;
- the Architect runs the org and approves nothing else. The council stays an adviser on everything but PR approval;
- it takes effect once zeo-rt or POMAR-CC records the qualification of its section 5 as passed. Until then, nothing
  changes.

**What stays yours:**
- the reserved list;
- a veto over any merge, by adding the PR to `operator/veto-list.md`.

**How to check it took effect:**
1. zeo-ledger files the signature receipt.
2. zeo-rt's qualification receipt shows every refusal case passing.
3. On the first PR the merger merges, GitHub shows it merged by `mator-merger`, and the merger's receipt log has the
   matching entry.

**How to undo it:**
- To stop one merge: put the PR on `operator/veto-list.md`.
- To stop all merges at once: suspend the `mator-merger` installation in GitHub, under Settings, Applications,
  Installed GitHub Apps.
- To retire the rule: sign a superseding text.

## Part B. Sign RULING-471 amendment 1: a release on every merge

**The text:**
`projects/zero-employee/design/RULING-471-amendment-1-pypi-release-on-merge-DRAFT-r5.md`, sha256
`8a24b73def136a707d90425b3c111c7826e29568afa5c3dfad6019c190fb9dcb`.

If the Architect's review changes it, this line is replaced before assembly.

**To sign:** type to the Architect, exactly:

```
signed 8a24b73def136a707d90425b3c111c7826e29568afa5c3dfad6019c190fb9dcb
```

**What it grants:**
- **for every golden repository:** each merge to `main` cuts a release by itself, through one shared release
  component. The version is computed, a patch increment by default, and the release carries a tag, a changelog from
  the merged PRs, and signed artifacts. No seat bumps a version or decides when to release;
- **downstream of each release, programmatically:** the PyPI upload for zeocore, zeocreator and sovereign-agent, and a
  release feed for sites and apps such as profrod-site and connect.zeo.ac WEB;
- **consumer seats** deploy each new release, read it back, roll back on a failed readback, and run the daily work
  with the released tools;
- you click nothing;
- for each repository, it takes effect only once its conditions read back, including the gold rulesets.

**How to check it took effect:** for each repository, its owner records the first release under the rule, from the
merge to PyPI or the live target where there is one.

**How to undo it:**
- For one PyPI target, at once: in that repository's Settings, Environments, `pypi`, add yourself as a required
  reviewer, and publishing waits for you. Or remove the trusted publisher in the PyPI project's settings, and nothing
  can publish.
- For one deploy target: the Architect tells its consumer seat to stop deploying, and the target returns to section 3a.
- To retire the rule: sign a superseding text.

## Part C. The one merge by hand

**zeomerger PR 1:** https://github.com/rodriveracom/zeomerger/pull/1, at head
`82b964a2aa59e72311cd893e8605382b1ffddff0`, approved by the council (ans_eb7ad50392c9f819) and the Architect as its delegate (ans_a3a2530bead73998). It carries the
merger's code, which zeo-rt installs.

**Why you, once:**
- the merger refuses PRs to its own repository (amendment 3, section 2 item 7);
- it cannot merge anything before it is installed.

**To merge:**
1. Open the URL, and open the **Commits** tab.
2. Check that the last commit's id begins with `82b964a`. If it doesn't, stop and tell the Architect.
3. Click **Merge pull request**, then **Confirm merge**.

**What it grants:** the merger's code lands on its gold `main`.

**How to check:** the PR shows **Merged**, and the Architect's board lists it as merged.

**How to undo it:** revert the merge commit by a PR, which the Architect routes to you.

**After this, the merger handles every merge, the records repository included.** Changes to zeomerger itself still come
to you, because the merger refuses its own repository. They should be rare.

## Part D. Sign the programs, install the merger and check its key

**Do this after Part C,** and after the Architect's operator guide Part 1, which creates `_zs-zeomerger` and installs
its key. Run it on matormini, in Terminal, signed in as `rodbot`. zeo-rt's section then starts the service.

### 1. Create your veto list, once (2 minutes)

The merger reads your veto list before every merge. While the list is missing, it holds everything, and it can't
merge the change that would add the list. So you create it once, by hand, **before the repository rules are applied:**
1. Open https://github.com/rodriveracom/org-zeroemployeeorg/new/main?filename=operator/veto-list.md
2. Paste this text:
   ```
   # Operator veto list

   Add one line per PR the merger must never merge, in the form "- owner/repo#N". Other lines are ignored.
   ```
3. Click **Commit changes**, and choose **Commit directly to the main branch**.

**To veto a PR later,** add a line such as `- rodriveracom/zeoapp#82`. The merger re-reads the list immediately before
every merge.

### 2. Sign the three programs, once (3 minutes)

All three programs sit in one folder, `/Users/Shared/zeo-signing-20261012/`, and are signed in one go, so macOS asks for
your keychain password at most once. They are signed with your existing internal signing identity, the certificate
whose fingerprint begins `093E02C5`. No new certificate is needed.

**a. Check that each file is exactly the reviewed build, before signing:**
```bash
cd /Users/Shared/zeo-signing-20261012 && shasum -a 256 -c UNSIGNED-SHA256SUMS
```
Every line must end in `OK`. If any line doesn't, stop and send the output to the Architect. The file lists:

| File | Reviewed from | sha256 before signing |
|---|---|---|
| `zeomerger` | `rodriveracom/zeomerger` 82b964a2 | `2f24eced89979ab9368a389cd68c313e8066dd44fc35bf663290136330ecc46d` |
| `pomar-progress` | Pomar's merged source | `f1b9d7d8483cd53c928567dd21522cab28af0bd8c782ba0b136d6c87b6f5b83c` |
| `zeocouncil-serve` | zeocouncil PR 6's reviewed head | the hash zeocouncil records when it stages the file here |

Before the session, zeocouncil stages `zeocouncil-serve` in this folder, appends its line to `UNSIGNED-SHA256SUMS`,
and confirms its identifier, `ac.zeo.zeocouncil.serve` unless it names another. Until it has, step a fails on the
missing file, which is the safe outcome.

**b. Find your signing identity's full fingerprint,** the 40-character line beginning `093E02C5`:
```bash
security find-identity -v -p codesigning | grep -i 093E02C5
```

**c. Sign all three in one command.** Replace `<FINGERPRINT>` with that full 40-character fingerprint:
```bash
ID=<FINGERPRINT>; cd /Users/Shared/zeo-signing-20261012 && codesign --force --sign "$ID" --identifier ac.zeo.zeomerger.zeomerger zeomerger && codesign --force --sign "$ID" --identifier ac.zeo.pomar.pomar pomar-progress && codesign --force --sign "$ID" --identifier ac.zeo.zeocouncil.serve zeocouncil-serve && shasum -a 256 zeomerger pomar-progress zeocouncil-serve | tee SIGNED-SHA256SUMS && for f in zeomerger pomar-progress zeocouncil-serve; do codesign -dv "$f" 2>&1 | grep -E '^(Identifier|Authority|TeamIdentifier)='; done
```
If macOS asks for your keychain password, enter it once and choose **Always Allow** for this one session. No
entitlements are added.

**Send the Architect the whole output.** It holds the three signed hashes and each file's identifier and signing
authority, and nothing secret. Each file's hash now differs from the one before signing. That is expected: from here on
the signed hash is the one checked.

**If the signing step fails** (no prompt, a refused identity, or an error), stop. Send the output to the Architect, and
use the fallback instead: the exception in Part A, which lets the unsigned reviewed builds run until 2026-10-26.

### 3. Install the merger program (1 minute)

Install the **signed** file, after checking it against the signed hash you just recorded:
```bash
cd /Users/Shared/zeo-signing-20261012 && grep ' zeomerger$' SIGNED-SHA256SUMS | shasum -a 256 -c - && sudo install -d -o root -g wheel -m 0755 /usr/local/libexec/zeomerger && sudo install -o root -g wheel -m 0755 zeomerger /usr/local/libexec/zeomerger/zeomerger
```
It must print `zeomerger: OK` before installing. Pomar's and zeocouncil's signed files are installed by their own
sections, from the same folder, against the same `SIGNED-SHA256SUMS`.

### 4. Install its configuration (1 minute)

zeo-rt sends you the finished `config.json`, with its sha256, once the last ids exist. Those are `mator-approver`'s
ids, the installation ids, the register path, and the ids of the private repositories. Check the sha256 it gives
you, then install the file. Root owns it, so the merger can read it but not change it:
```bash
sudo install -d -o root -g wheel -m 0755 "/Library/Application Support/zeomerger" && sudo install -o root -g wheel -m 0644 /Users/Shared/zeomerger-config-v1/config.json "/Library/Application Support/zeomerger/config.json"
```

### 5. Check the key, without seeing it (1 minute)

```bash
sudo -u _zs-zeomerger /usr/local/libexec/zeomerger/zeomerger keycheck -config "/Library/Application Support/zeomerger/config.json"
```
It must print one line starting `keycheck ok: app_id=5279341 slug=mator-merger public_key=SHA256:`. Anything else means
the key or its folder is not right; send the line to the Architect.

**What Part D grants:** the merger program can read its key and sign as `mator-merger`. It merges nothing until zeo-rt
starts it with `"live": true`, after the qualification.

**How to undo it:** `sudo rm -r /usr/local/libexec/zeomerger "/Library/Application Support/zeomerger"`. The key stays
in its account's folder until you delete it as the guide's undo says.

### For zeo-rt: the configuration it fills

These are the facts known today. Every `<FILL ...>` is a value that doesn't exist yet. The merger's strict loader
refuses the file while any of them is left in, so a missed one fails closed.
```json
{
  "register": "<FILL: the council's register path, from zeo-rt's custody move>",
  "journal": "/private/var/db/zeo-service-users/_zs-zeomerger/journal.jsonl",
  "api": "https://api.github.com",
  "app_id": "5279341",
  "installations": {"rodriveracom": "<FILL>", "zeroemployeeorg": "<FILL>", "profrodai": "<FILL>"},
  "key_path": "/private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem",
  "veto_repo": "rodriveracom/org-zeroemployeeorg",
  "veto_path": "operator/veto-list.md",
  "approver_user_id": "<FILL: mator-approver[bot]'s numeric id>",
  "architect_user_id": 0,
  "council_lane_live": false,
  "merger_user_id": 341177313,
  "merger_repo": "rodriveracom/zeomerger",
  "protected_paths": [],
  "role_apps": {},
  "acknowledged_register_lines": [
    "d1567718204b52a90b2c3f3f16e813d203c14d5a7aeebc57137fe3ada0cf343b",
    "18cb8f55eb1fe3876b6c15d2407664befe292818961ddee9617f900f38d55946"
  ],
  "interim": {
    "fork_owner": "matorclawson",
    "seats": {"<FILL: each gold repository>": ["<FILL: its seat prefixes from actors.yaml, each ending in />"]},
    "architect_prefix": "architect/",
    "expires": "2026-10-26T00:00:00Z"
  },
  "repos": {
    "zeroemployeeorg/zeocore": {"id": 1337139177, "base_policy": "unchanged-base"},
    "zeroemployeeorg/zeocreator": {"id": 1357757063, "base_policy": "unchanged-base"},
    "zeroemployeeorg/pomar": {"id": 1382567082, "base_policy": "unchanged-base"},
    "profrodai/sovereign-agent": {"id": 1219569035, "base_policy": "unchanged-base"},
    "rodriveracom/org-zeroemployeeorg": {"id": 1271719396, "base_policy": "unchanged-base"},
    "<FILL: each private rodriveracom repository>": {"id": "<FILL>", "base_policy": "unchanged-base"}
  },
  "live": false
}
```
Notes for zeo-rt:
- **`unchanged-base`** is the safe default: a PR whose base moved after review is refused until it is re-approved.
  Switch a repository to `checks-on-current-base` only once its ruleset requires strict up-to-date checks or a merge
  queue; the merger verifies that rule before trusting it.
- **`installations`** holds each account's `mator-merger` installation id. It is the number at the end of the App's
  Configure page address for that account.
- **The `register` file** must be readable by `_zs-zeomerger`.
- **Run `zeomerger plan` first,** as `_zs-zeomerger`, with `"live": false`. It decides and journals but never merges.
