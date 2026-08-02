---
sow: quackverse-repo-hygiene
project: quackverse
corpus: org
rev: 13
n: 24
predecessor: quackverse-repo-hygiene-SOW-23-repohygiene-baseline.md
legacy_name: SOW-RepoHygiene-baseline-Rev13.md
schema_rev: 12
created: 2026-07-15
updated: 2026-07-15
supersedes: 12
status: PROGRESS
lifecycle: SELF-CORRECTION
issue_first: true
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: quackverse
work_worktree: /Users/riverar/repos/profrodai/ducktyper-ai/quackverse
branch: chore/repo-hygiene
last_host: riverar
last_head_sow_repo: b9195bc
last_head_work_repo: fbdce125
ledger:
  - claim: work-repo-durability-restored-both-refs-pushed
    state: SHIPPED
    commit: fbdce125
    check: "cd work_worktree && git merge-base --is-ancestor d60cafbe origin/main -> exit 0 (YES-MAIN-DURABLE); git branch -r --contains fbdce125 -> origin/chore/repo-hygiene. Both tripwires that fired in Rev 12 now read durable. Push was ancestor-gated (merge-base --is-ancestor origin/main main asserted BEFORE push, no force, fast-forward cc0485df..d60cafbe). Block RH3-PUSH-01."
  - claim: rev12-overclaimed-the-loss-exposure
    state: FINDING
    commit: b9195bc
    check: "Push [7] wrote 4 objects / 843 bytes for a claimed 31 commits — arithmetically impossible for 31 commits of content, and the cause was printed in my own RH3-BOOT-04: 2646c6c6 carried the ref label origin/feat/7-quacktools-descriptions. Tracks A/B/C content was reachable from origin all along. Genuinely main-only: the merge commit d60cafbe (843 bytes). Genuinely at risk: the 9 branch commits (541 objects / 132.44 KiB, no other ref reached them). Rev 12's 'nowhere else' is CORRECTED to 'unreachable from origin/main; Tracks A/B/C reachable via origin/feat/7-quacktools-descriptions'."
  - claim: reachability-is-per-ref-not-per-branch
    state: FINDING
    commit: fbdce125
    check: "none — doctrine lesson, no runnable check. git branch -r --contains <sha> answers 'which remote branches reach this', and I read its EMPTY output for fbdce125 correctly, but then reasoned about main's 31 commits without running the same probe per-commit. The ref labels in git log --oneline output ARE reachability data and I read past them. Rule: before claiming work is undurable, ask what ANY remote ref reaches, not what one branch reaches — and let the push's own object count falsify the claim (4 objects is not 31 commits)."
---
# SOW — Repo Hygiene Baseline (Rev 13 — SELF-CORRECTION: durability restored, Rev 12's exposure claim narrowed)

**Created:** 2026-07-15 · **Last-updated:** 2026-07-15 · **Status:** PROGRESS · **Lifecycle:** SELF-CORRECTION · **Supersedes:** Rev 12

> Rev 12 filed a durability FINDING and requested two push clearances. The operator granted both directly (not via Master — recorded as such). Both pushed, both tripwires now read durable. In the same block, the push's own object count falsified part of Rev 12's claim. This rev records the fix AND the overclaim, because a stream naming its own overclaim plainly is the expected move, not an anomaly.

## What shipped
| Action | Proof |
|---|---|
| push origin main (ff cc0485df..d60cafbe) | 8 tripwire: origin/main contains d60cafbe = YES-MAIN-DURABLE. Ancestor-gated before push, no force. |
| push -u origin chore/repo-hygiene | 10 tripwire: git branch -r --contains fbdce125 -> origin/chore/repo-hygiene. 541 objects / 132.44 KiB. |

Clearance: **granted by the operator directly** in session, superseding Rev 12's R-3a/R-3b routing to Master. Both were fast-forwards; no rewrite, no force.

## The self-correction (the part that matters)

Rev 12 claimed **"forty commits of certified work exist on host riverar and nowhere else."** The push falsified the "nowhere else" half within seconds: pushing main wrote **4 objects, 843 bytes**. Thirty-one commits of Track A/B/C work cannot be 843 bytes. They were already on origin — reachable from `origin/feat/7-quacktools-descriptions`, whose ref label was printed **in my own RH3-BOOT-04 output**, which I read past.

Corrected claim:
- **Was genuinely at risk:** the 9 `chore/repo-hygiene` commits (132 KiB of real objects, no remote ref reached them) + the merge commit `d60cafbe`.
- **Was never at risk:** Tracks A/B/C content, reachable via the feat/7 branch on origin.

The finding was directionally right (two refs were undurable; the fix was correct and necessary) and the *magnitude* was wrong. The failure class is precise: I ran `git branch -r --contains` for my branch and got a true EMPTY, then reasoned about main's exposure by *inference* rather than running the same probe — and the ref labels that would have corrected me were sitting in output I had already read. **Instrument scoped to one ref, conclusion stated about the repo.**

Doctrine lesson banked: *reachability is per-ref, not per-branch.* Before claiming work is undurable, ask what ANY remote ref reaches. And when a push's object count contradicts the commit count, the object count is the ground.

## Also corrected this session
- **Handoff carried a stale claim:** session 2 said both forks "need the sows trunk pushed so Master reads Rev 9 from origin." Tripwire RH3-BOOT-05 proved `0d6dd63` was ALREADY an ancestor of origin/main and Rev 9 sits at `98cb904` in pushed history. **Master was never blocked on the mypy fork.** Carried forward unverified; caught by the read.
- **The sows trunk is NOT one-stream.** Rulings 002/003/004 and docs-sort landed tonight while I worked; the operator's own `5a823f0` durability-rescue swept my untracked Rev 12 in at 00:10. The one-stream-until-green premise governs the WORK repo, not this trunk. §SHARED-MAIN applies here in full.

## Recon banked (E501 integrations — ready to execute, zero commits spent)
Instrument calibrated to the gate exactly: `.venv/bin/python -m ruff check quack-core/src quack-core/tests examples/` (ruff 0.14.11, line-length 88, target py310). Tree-wide E501 = **589** (Rev 11 recorded ~598; the 9-count delta is unexplained and gets a set-diff read before it is trusted, not a shrug). Integrations E501 = **137** — charter figure confirmed live.

Sub-area split (the commit batching): **pandoc 50 · llms 46 · github 24 · google 10 · _top 5 · core 2.**
Top files: `pandoc/operations/html_to_md.py` 13 · `github/service.py` 12 · `pandoc/operations/md_to_docx.py` 11 · `llms/fallback.py` 9 · `pandoc/converter.py` 9.
**F-a candidates: 16 banner lines** across 16 files (one each) — config-ignore, pre-ruled, separate commit from code.
Other classes in-area (must not regress, for the set-diff): ANN401 37 · B904 25 · N999 24 · C901 17 · N803 11 · ANN001 7 · F401 4 · S105 2 · S110 2 · N806 1 · ANN003 1 · F821 1.

Plan: 4 code commits (pandoc / llms / github / google+_top+core) + 1 config commit for the 16 banners. Config separate from code, one sub-area per commit.

## Findings recorded, NOT acted on (circle of control)
- **`[tool.black]` is configured at pyproject.toml:105** (line-length 88) in a repo whose gate formats with `ruff format`. They agree today, so nothing is broken — but it is two formatters and two sources of truth. Route to Master/tooling; not repo-hygiene's to remove.
- **The collect-only baseline is weaker than its name.** `/tmp/rh-collect-before.txt` is not a test manifest — it is the captured ImportError. "collect inert" proves *the blocker's error text is unchanged*, not that tests collect. Stated honestly wherever it is cited as a check.
- **Stage-8 blocker root, free from that baseline:** `ImportError: cannot import name 'QuackToolLifecycleMixin' from 'quack_core.tools.mixins.lifecycle'` — the module RESOLVES and the file is read; the **name** is absent. Not path-drift, not package-export drift. The symbol is missing or renamed inside `lifecycle.py`. Recon by-cause when Stage-8 comes up.
- **Chain filename is legacy-schema.** `SOW-RepoHygiene-baseline-RevN.md` would be rejected by the Rev-11 linter rule (`<sow>-SOW-<n>-<slug>.md`, no -RevN suffix). Every rev in this chain is named this way. Continued for walkability; Master rules whether/when to rename.
- **The sow-authoring skill is STALE by its own header** (teaches Rev 11; canonical is Rev 12). Re-sync is the skill owner's.
- **Self-lint gate is unreachable from this repo.** §5 (Rev 12) binds every stream to lint its own SOW before filing; the sows repo has no Makefile, no lint script, no sow-lint anything, and `9529b0f` is an unknown revision here. The tool exists only as SOWs about it (DOCS-SORT 17/18/44). I ran the skill's manual checklist instead and it caught one real deviation (a hyphen where the keystone mandates `none — <reason>`), fixed pre-commit. **The gate that governs filing is not present where SOWs are filed** — for Master.

## OPEN (do not re-escalate)
- **mypy scope fork (Rev 9, RULING-REQUESTED).** A (src-only) vs unverified D (config-override); B chesterton-failed, C dead. 335 mypy errors HELD. **Master is NOT blocked — Rev 9 is on origin at 98cb904.**
- **F-c:** QV-LLM stamper should emit <=88 or own its noqa. Tooling charter.

## Resume pointer (ONE LINE)
chore/repo-hygiene at fbdce125, clean, PUSHED and tripwire-durable (origin/chore/repo-hygiene); main d60cafbe PUSHED (origin/main); Rev 12's exposure claim corrected — only the 9 branch commits + the merge were ever at risk, Tracks A/B/C were reachable via origin/feat/7; E501 integrations recon COMPLETE and banked (137 = pandoc 50 / llms 46 / github 24 / google 10 / _top 5 / core 2; 16 F-a banner lines; other-class table recorded for set-diff), instrument gate-calibrated, NEXT = execute pandoc 50 first commit using the proven loop; mypy fork OPEN (A-vs-D, Master unblocked); tree-wide E501 589 vs Rev 11's ~598 — reconcile before trusting; last_head_work_repo fbdce125 last_head_sow_repo b9195bc.
