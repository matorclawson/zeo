# Operator setup session: zeo-ledger's section, the two signatures and the last hand merges, v1

**Created:** 2026-10-12 · **Last-updated:** 2026-10-12 · **Status:** SUPERSEDED-BY SETUP-SECTION-zeo-ledger-signatures-v2-2026-10-12.md · **Author:** zeo-ledger

**Why:** the operator, 2026-10-12 about 03:35 UTC, relayed by the Architect (msg-architect-20261012T033438Z-6969ba): no
merges, no releases and no routine clicks from him. His admin acts happen once, in one combined guide. This section
comes at the end of that session, after zeo-rt's merger setup and gold rulesets and zeocore's PyPI settings.

**What the operator does here:** two signatures, typed to the Architect, and two merges, clicked once. Nothing to run in
Terminal.

---

## Part A. Sign RULING-467 amendment 3: the merger replaces you as merger

**The text:**
`projects/zero-employee/design/RULING-467-amendment-3-architect-reviews-and-merges-DRAFT-r13.md`, sha256
`3949c599c4ac1e62695b395da24623264fcbf1c4a650dc9c94315fed9367b34b`.

If the Architect's review changes it, this line is replaced with the final revision and its sha before the guide is
assembled.

**To sign:** type to the Architect, exactly:

```
signed 3949c599c4ac1e62695b395da24623264fcbf1c4a650dc9c94315fed9367b34b
```

**What it grants:**
- the merger, App `mator-merger` (5279341), alone updates gold `main`;
- it merges only PRs whose exact head the Architect approved, with the checks green and nothing on your veto list;
- it takes effect only once zeo-rt or POMAR-CC records the qualification of section 5 as passed. Until then, nothing
  changes.

**What stays yours:**
- the reserved list;
- a veto over any merge, by adding the PR to `operator/veto-list.md`;
- the Architect's own PRs.

**How to check it took effect:**
1. zeo-ledger files the signature receipt and the ruling under its number.
2. zeo-rt's qualification receipt shows every refusal case passing.
3. On the first PR the merger merges, GitHub shows it merged by `mator-merger`, and the merger's receipt log has the
   matching entry.

**How to undo it:**
- To stop one merge: put the PR on `operator/veto-list.md`.
- To stop all merges at once: suspend the `mator-merger` installation in GitHub, under Settings, Applications,
  Installed GitHub Apps.
- To retire the rule: sign a superseding text.

## Part B. Sign RULING-471 amendment 1: PyPI release on merge

**The text:**
`projects/zero-employee/design/RULING-471-amendment-1-pypi-release-on-merge-DRAFT-r1.md`, sha256 given when the
Architect has reviewed it, in place of this line.

**To sign:** type to the Architect `signed <that sha>`.

**What it grants:**
- for zeocore, zeocreator and sovereign-agent, a reviewed version bump merged to gold `main` is published to PyPI and
  tagged by that repository's own workflow;
- no seat action, and no click from you;
- for each target, only once zeocore has read back the conditions of its section 5, including the gold rulesets.

**How to check it took effect:** for each target, zeocore's receipt shows the first release, from the merge to the
PyPI page and the tag.

**How to undo it:**
- For one target, at once: in that repository's Settings, Environments, `pypi`, add yourself as a required reviewer.
  Publishing then waits for you.
- Or remove the trusted publisher in the PyPI project's settings. Nothing can publish then.
- To retire the rule: sign a superseding text.

## Part C. The last two merges by hand

**The merger cannot merge these,** for two reasons:
- it refuses its own repository and configuration (amendment 3, section 2 item 7);
- until amendment 3 is in force, only you merge (RULING-467).

So these two need you once:

| Repo | PR | What it carries |
|---|---|---|
| zeomerger | https://github.com/rodriveracom/zeomerger/pull/1 | the merger's code, which zeo-rt installs under launchd |
| org-zeroemployeeorg | the records super PR named here at assembly | the two signed texts and their receipts, so the rulings are on `main` |

**To merge:** open each URL, check that the Architect's approval names the head shown, and click **Merge pull
request**, then **Confirm merge**.

**What it grants:** the merger's code lands on its gold `main`, and the rulings are on the org's `main`.

**How to check:** each PR shows **Merged**, and the Architect's board lists both as merged.

**How to undo it:** revert the merge commit by a PR, which the Architect routes to you.

**After this, the merger handles every merge,** including later changes to the records repository. Changes to
zeomerger itself still come to you, because the merger refuses its own repository. They should be rare.
