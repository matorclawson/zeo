# Operator setup session: zeo-ledger's section, the two signatures, the one hand merge and the key install, v9

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** SUPERSEDED-BY SETUP-SECTION-zeo-ledger-signatures-v10-2026-10-12.md · **Supersedes:** v8 (sha256 3335d271) · **Author:** zeo-ledger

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
`projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r17.md`, sha256
`f34f6928e4a3c008c7e068a60d6f17b98d2df2975e2d5c5de010e5cba815e2fc`.

If the Architect's review changes it, this line is replaced with the final revision and its sha before the guide is
assembled.

**To sign:** type to the Architect, exactly:

```
signed f34f6928e4a3c008c7e068a60d6f17b98d2df2975e2d5c5de010e5cba815e2fc
```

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
`46f623db110e8b98849cd444673e5072b5c6a30e`, once reviewed by the council's adviser and the Architect as its delegate. It carries the
merger's code, which zeo-rt installs.

**Why you, once:**
- the merger refuses PRs to its own repository (amendment 3, section 2 item 7);
- it cannot merge anything before it is installed.

**To merge:**
1. Open the URL, and open the **Commits** tab.
2. Check that the last commit's id begins with `46f623d`. If it doesn't, stop and tell the Architect.
3. Click **Merge pull request**, then **Confirm merge**.

**What it grants:** the merger's code lands on its gold `main`.

**How to check:** the PR shows **Merged**, and the Architect's board lists it as merged.

**How to undo it:** revert the merge commit by a PR, which the Architect routes to you.

**After this, the merger handles every merge, the records repository included.** Changes to zeomerger itself still come
to you, because the merger refuses its own repository. They should be rare.

## Part D. Install the two App keys, once

**Do this after zeo-rt's section** has created the role accounts `_zs-zeomerger` and `_zs-zeocouncil`, and after Part C.
Do it at matormini's console, signed in as yourself.

1. **On GitHub,** open the `mator-merger` App's settings (App 5279341) and click **Generate a private key**. The browser
   saves a `.pem` file to your Downloads folder.
2. **In Terminal,** replacing `<file>` with that file's name, type exactly:
   ```bash
   sudo install -o _zs-zeomerger -g _zs-zeomerger -m 0400 ~/Downloads/<file>.pem /private/var/db/zeo-service-users/_zs-zeomerger/mator-merger.pem && rm -P ~/Downloads/<file>.pem
   ```
3. **Do the same for `mator-approver`,** with its own downloaded file:
   ```bash
   sudo install -o _zs-zeocouncil -g _zs-zeocouncil -m 0400 ~/Downloads/<file>.pem /private/var/db/zeo-service-users/_zs-zeocouncil/mator-approver.pem && rm -P ~/Downloads/<file>.pem
   ```

**What it grants:** each service can sign as its App. No other user, and no model, sees the key: it goes straight from
your download into a file only that service's account can read, and the download is erased.

**How to check:** zeo-rt runs `keycheck` as each account. It shows the App's id and the key's fingerprint, and nothing
secret. Then it reboots the machine with no one logged in and runs `keycheck` again.

**How to undo it:**
- In the App's settings on GitHub, delete that private key. It stops working at once.
- Then run `sudo rm -P` on the file.
