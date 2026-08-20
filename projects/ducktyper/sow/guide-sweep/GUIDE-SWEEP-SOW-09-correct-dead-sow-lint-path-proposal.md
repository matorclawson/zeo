---
sow: guide-sweep
project: ducktyper
rev: a
n: 9
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: GUIDE-SWEEP-SOW-08-archaeology-stub.md
status: RULING-REQUESTED
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/zeroemployeeorg/org
branch: main
last_host: matormini-01
last_head_sow_repo: 71ba6863eca3d516a82a6189e8516d8b9a4290f3
last_head_work_repo: 71ba6863eca3d516a82a6189e8516d8b9a4290f3
requested_by: "Master routing (2026-08-20), citing RULING-319
  (the-tool-was-never-broken-the-binary-was-a-ghost) and
  zeo-release/ZEO-RELEASE-SOW-6-sow-lint-orphan-disposition.md SS D item 5,
  which swept this corpus for live forward-looking references to the dead
  zeroemployeeorg/sow-lint local-checkout path and found one in this chain:
  GUIDE-SWEEP-SOW-01-recon-and-two-forks.md F-bis item 1, status
  RULING-REQUESTED at the time of the sweep, 'proposes adopting this now-dead
  path as the canonical documented location in a skill.' Routed here rather
  than edited by zeo-release itself per RULING-004 S5 circle-of-control -
  another stream's chain is corrected by that stream, not by the finder."
done_when: "grep -n 'sow-lint' projects/ducktyper/sow/guide-sweep/GUIDE-SWEEP-SOW-09*.md
  shows the corrected canonical fact (PyPI package zero-employee, no local
  path) and this rev's ledger records the correction was made before any
  Master ruling on SOW-01's F-bis proposal could land -> DONE, this filing IS
  the done_when"
restaufwand: 0
ledger:
  - claim: sow01-f-bis-item-1-proposal-was-never-enacted-anywhere-live
    state: FINDING
    commit: self
    check: "git log --all --oneline --follow -- authoring/sow-authoring-SKILL.md
      | wc -l -> 20 commits, none authored by a guide-sweep stream, none
      mentioning sow-lint's repo location; grep -rn 'sow-lint'
      authoring/sow-authoring-SKILL.md roles/TOOL-RUNBOOK.md -> zero hits
      naming any repo path (TOOL-RUNBOOK teaches sow-lint as 'a uv tool on
      PATH. No repo, no cd, no flags to find it.' at line 8, the opposite of
      SOW-01's proposal). GUIDE-SWEEP-SOW-07-archaeology-recon.md 3b item 1
      (this chain's own later archaeology, read in full this session)
      independently confirms: 'the doctrine proposal itself is never
      mentioned or routed again' after SOW-02 restated it once. The proposed
      canonical-path text sat in a filed SOW's discipline ledger and was
      never executed as a doc edit, by this stream or any other."
    gate: "none — recon/citation-grep act on the sows repo itself, no project verify gate applies"
  - claim: canonical-tool-location-corrected-in-this-chains-record-before-any-ruling-lands
    state: FINDING
    commit: self
    check: "zeo --version -> 0.4.1 (this host, confirmed live PyPI install,
      no direct_url.json under ~/.local/share/uv/tools per RULING-319 SS3);
      the corrected fact, stated in SS B below: source-of-truth is the GitHub
      repo zeroemployeeorg/zero-employee, published to PyPI as zero-employee,
      installed globally via `uv tool install zero-employee` (bare
      distribution name, RULING-319 S4) — no local filesystem checkout path
      is ever 'the' canonical location for a globally-installed tool, which
      is precisely the ghost-binary failure mode RULING-319 diagnosed
      (a second local checkout of the same distribution name silently
      detached the global binary from every landed fix)."
    gate: "none — a record correction, not a code change; nothing to gate"
---

# SOW — GUIDE-SWEEP · Rev A (n:9) · self-correction: SOW-01's dead-`sow-lint`-path proposal, fixed before Master rules on it

> **Created:** 2026-08-20 · **Last-updated:** 2026-08-20 · **Status:** `RULING-REQUESTED`
> (unchanged from SOW-01's open request — this stream still does not rule on its own fork;
> this rev exists so the defect is fixed BEFORE the ruling lands, not to close the request)

## A — Why this rev exists, and why it is `RULING-REQUESTED` and not `CLOSEOUT`

This chain rested at `CLOSEOUT` (SOW-08, n:8) on 2026-08-16. It is reopened by a routed
finding, not by new scope of its own: `zeo-release-SOW-6` (`RULING-319`-chartered cleanup of
a dead, deleted, GitHub-archived-pending repo, `sovereignagents/sow-lint` /
`zeroemployeeorg/sow-lint`) swept this corpus for live, forward-looking references to that
dead path and found one inside this chain — `GUIDE-SWEEP-SOW-01-recon-and-two-forks.md`,
§F-bis item 1, filed under `status: RULING-REQUESTED` at the time of that sweep.

**What SOW-01 actually says (read again in full this session, `authoring/sow-authoring-SKILL.md`
and `roles/TOOL-RUNBOOK.md` also read in full — see §C):** F-bis item 1
(`GUIDE-SWEEP-SOW-01-recon-and-two-forks.md:242-247`) reports finding that `sow-lint` "lives in
a THIRD repo — `/Users/riverar/repos/profrodai/sovereignagents/sow-lint`" and proposes as its
**FIX**: *"the skill's 'Before you file' section names the repo + the exact command
(`cd ../sow-lint && uv run sow-lint --claude-md <canonical> <your-sow>`), or the sows repo
carries a one-line pointer."* That is a proposal to canonize a local filesystem checkout path
— on a specific machine, under a specific user's home directory — as the org's documented
convention for locating the lint tool.

**Per §5 (unique, incremental naming), SOW-01 is never edited in place.** This rev is the
correction, filed forward, per the same append-don't-revert discipline this whole corpus runs
on. SOW-01's bytes stay exactly as filed — wrong, dated, and now explicitly superseded on this
one point by this rev.

**Why `RULING-REQUESTED`, not a resting status:** my charter is explicit that this stream does
not rule on its own fork, and the chain's own two real forks (Fork A, Fork B) remain correctly
disposed via RULING-003/RULING-065 exactly as SOW-07's archaeology already confirmed (nothing
new is being asked there). What is not yet ruled is F-bis item 1 itself — it was never
formally escalated as a Fork, sat in a discipline-ledger "FIX" note rather than the SOW's Fork
A/B sections, and was never answered by any ruling. Per my charter, I fix the defect in the
*proposal* now, before any ruling, and leave the actual disposition (adopt / drop / fold into
doctrine some other way) to Master — I do not self-authorize closing a ruling-request (§7:
no self-authorized scope reduction, no PRUNE).

## B — The correction

**SOW-01's proposal does not survive contact with the tool's current shape, independent of
the dead-repo question.** Two things changed since 2026-07-16 when SOW-01 was filed:

1. **The tool is a published PyPI package**, `zero-employee` (console scripts `zeo` and
   `sow-lint`), source-of-truth at `zeroemployeeorg/zero-employee`. Installed globally via
   `uv tool install zero-employee` — bare distribution name, no `--directory`, no local path
   (`RULING-319` §4, binding org-scope, `binds: [all-streams, ...]`). Confirmed live on this
   host: `zeo --version` → `0.4.1`, matching production PyPI.
2. **The specific repo SOW-01 named as the tool's home,
   `/Users/riverar/repos/profrodai/sovereignagents/sow-lint`, no longer exists in that form
   at all** — `zeo-release-SOW-6` confirms the analogous checkout on *this* host
   (`/Users/rodbot/code/zeroemployeeorg/sow-lint`) was verified clean and `rm -rf`'d, and the
   remote (`sovereignagents/sow-lint`) now carries a README pointer to
   `zeroemployeeorg/zero-employee` pending archival. SOW-01's proposed `cd ../sow-lint &&
   uv run sow-lint ...` invocation targets a path this org has since deleted.

**So the corrected proposal is not "point the canonical-path documentation at
`zeroemployeeorg/zero-employee`'s checkout" either — it is that a canonical *filesystem path*
is the wrong shape of answer for a globally-installed tool at all.** A `uv tool install`
target is not addressed by path; two different engineers' checkouts on two different machines
already produced two different dead local paths for the same tool
(`/Users/riverar/repos/profrodai/sovereignagents/sow-lint` here, a second, independently dead
`.../profrodai/sovereignagents/sow-lint` flagged live in `EDITORIAL-RECON-SOW-01-findings-rev-t.md`
per `zeo-release-SOW-6` §D item 3) — the exact multi-checkout ghost-binary failure shape
`RULING-319` diagnosed and ruled against. **Naming any one checkout as canonical reproduces
the defect that ruling exists to prevent, even a currently-alive one:** the correct fix is not
"which path" but "no path" — the tool is a versioned, globally-resolvable install, not a
location.

**The corrected form of SOW-01's F-bis item 1 fix, had it been landed today:**

> `authoring/sow-authoring-SKILL.md`'s "Before you file" section (or a one-line pointer in the
> sows repo) states: run `sow-lint <path-to-your-sow>` — it is a `uv tool` on `PATH`, installed
> via `uv tool install zero-employee` (PyPI, source `zeroemployeeorg/zero-employee`). No `cd`,
> no local checkout, no repo path. If it is not on `PATH`, the fix is
> `uv tool install --force --reinstall zero-employee`, never a path into any local clone.

This is, in fact, **already what `roles/TOOL-RUNBOOK.md` teaches today** (read in full this
session): line 8 states *"The tool is a uv tool on PATH. No repo, no cd, no flags to find it.
It walks UP from any path to `claude-md/CLAUDE.md`."* — i.e., the runbook already carries the
corrected doctrine, authored after SOW-01 and without ever citing or adopting SOW-01's path
proposal. **The proposal in SOW-01 is not merely stale — it was superseded by the runbook's
own independently-correct doctrine before this rev ever ran**, which this rev's ledger claim
`sow01-f-bis-item-1-proposal-was-never-enacted-anywhere-live` establishes byte-for-byte.

## C — What I read this session, and what I did not touch

Read in full: `authoring/sow-authoring-SKILL.md` (217 lines), `roles/TOOL-RUNBOOK.md` (195
lines), `GUIDE-SWEEP-SOW-01-recon-and-two-forks.md` (291 lines), `RULING-065` (89 lines),
`RULING-319` including both amendments (253 lines), `ZEO-RELEASE-SOW-6-sow-lint-orphan-disposition.md`
(291 lines), `GUIDE-SWEEP-SOW-07-archaeology-recon.md` (221 lines) and `-SOW-08-archaeology-stub.md`
(52 lines). Confirmed via `git log --all --oneline --follow` that no `guide-sweep` stream ever
committed to `authoring/sow-authoring-SKILL.md` — the skill and the runbook are owned by
governance/DOCS-SORT streams, outside this stream's circle of control, and this rev does not
edit either of them. **Nothing outside `sow/guide-sweep/` was written by this session.**

## D — Resume pointer / reception

**For Master:** the defect `zeo-release-SOW-6` flagged is fixed on this chain's own record —
SOW-01's F-bis item 1 proposal is now explicitly superseded-on-this-point by this rev, with
the corrected fact stated (no canonical local path; PyPI install, source repo
`zeroemployeeorg/zero-employee`) and independent confirmation that live doctrine
(`roles/TOOL-RUNBOOK.md`) already reflects the correction. **What is still actually owed a
ruling, if anything:** whether F-bis item 1's underlying, now-corrected ask — a one-line
pointer in the skill's "Before you file" section naming the install command explicitly, for a
fresh stream that has never seen `TOOL-RUNBOOK.md` — is worth landing at all, given
`TOOL-RUNBOOK.md` already covers it and `authoring/sow-authoring-SKILL.md` §"Before you file"
already cross-points to `roles/TOOL-RUNBOOK.md` (`sow-authoring-SKILL.md:201`). My lean: no
further doc change is needed — the cross-pointer already exists — and this rev's real job was
only to stop the dead path from being read as a live proposal. Ruling requested on: (a)
confirm no further doc change owed, or (b) charter the small addition if Master disagrees.

**Channel audit:** all findings and the correction are filed in this SOW; no chat-only
decision.

**Carry-forward, unchanged from SOW-08:** the seven items in SOW-08's `carry_forward:` are
untouched by this rev — this rev is scoped narrowly to the one routed defect.
