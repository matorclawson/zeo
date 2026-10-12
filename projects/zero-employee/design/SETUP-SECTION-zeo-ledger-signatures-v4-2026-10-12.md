# Operator setup session: zeo-ledger's section, the two signatures and the one hand merge, v4

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** SUPERSEDED-BY SETUP-SECTION-zeo-ledger-signatures-v5-2026-10-12.md · **Supersedes:** v3 (sha256 2722e8fb) · **Author:** zeo-ledger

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
`projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r14.md`, sha256
`66727ab16976b6412568e06abd8f1e223a245348bedf596da64d733fe61c2448`.

If the Architect's review changes it, this line is replaced with the final revision and its sha before the guide is
assembled.

**To sign:** type to the Architect, exactly:

```
signed 66727ab16976b6412568e06abd8f1e223a245348bedf596da64d733fe61c2448
```

**What it grants:**
- the merger, App `mator-merger` (5279341), alone updates gold `main`;
- it merges only PRs whose exact head the Architect approved through the approver App, whose key only `za-architect`
  holds, with the checks green and nothing on your veto list;
- it takes effect once zeo-rt or POMAR-CC records the qualification of its section 5 as passed. Until then, nothing
  changes.

**What stays yours:**
- the reserved list;
- a veto over any merge, by adding the PR to `operator/veto-list.md`;
- the Architect's own PRs.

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

**zeomerger PR 1:** https://github.com/rodriveracom/zeomerger/pull/1. It carries the merger's code, which zeo-rt
installs.

**Why you, once:**
- the merger refuses PRs to its own repository (amendment 3, section 2 item 7);
- it cannot merge anything before it is installed.

**To merge:** open the URL, check that the Architect's approval names the head shown, and click **Merge pull request**,
then **Confirm merge**.

**What it grants:** the merger's code lands on its gold `main`.

**How to check:** the PR shows **Merged**, and the Architect's board lists it as merged.

**How to undo it:** revert the merge commit by a PR, which the Architect routes to you.

**After this, the merger handles every merge, the records repository included.** Changes to zeomerger itself still come
to you, because the merger refuses its own repository. They should be rare.
