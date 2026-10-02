---
sow: zbs
n: 48
rev: 1
created: 2026-09-29
updated: 2026-09-29
schema_rev: 17
genre: sow
project: zeobroadcastingstudio
status: HELD
lifecycle: HANDOVER
title: "PR #33 merged at its first head, so its four later commits go to main as PR #34 (identical tree to 1841e78); and PR #35: screensavers for the MacBook prop, Rasa and Prof Rod, built to survive an f/1.4 blur, with an offline pack"
requested_by: "operator 2026-09-29 (chat): 'we need for the macbook that is on the background and serves as a prop a beautiful rasa screensaver, same for profrod, both must be on brand and in world and remember also to be visible, we are using lenses that can go to f1.4 and thus, this means things must be very large and legible'"
authority: "ZBS charter rev 3 §4; the operator's direction above; elders' merge bridge R-41"
charter: "ZBS charter rev 3, #735 comment 5832233359, sha256 05a82ff118b4d4543ad121522fde26dd31a7425e80fc3eb63dfecf4ff9e43498"
predecessor: projects/zeobroadcastingstudio/sow/zbs/ZBS-SOW-47-thumbnail-series.md
sow_repo: rodriveracom/org-zeroemployeeorg   # private
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zbs
work_repo: rodriveracom/zeobroadcastingstudio   # private
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/zeobroacastingstudio-zbs
branch: "zbs/thumbnail-series-2026-09-29 (#34), zbs/set-screensaver-2026-09-29 (#35)"
records_branch: records/zbs
evidence_path: projects/zeobroadcastingstudio/evidence/zbs/ZBS-SOW-48/
last_host: Mac-mini
last_head_sow_repo: 086f7ee5
last_head_work_repo: "16985b1 (#34), 5baf9f8 (#35)"
issue_first: true
standdown_cause: BLOCKED-EXTERNAL
standdown_ground: "PRs #34 and #35 need the operator's merges, one at a time; the booth serves from the #34 branch until #34 merges"
next_three_acts: ["after each merge: make verify on the new main (R-41); rebase the second of #34/#35 onto the first (one .PHONY line)", "the operator's batch shoot and generation; review of the variants and the series grid", "turn off the tailnet serve on 4397 when the operator is done with the booth"]
ledger:
  - claim: R-41 after #33 merged
    state: FINDING
    commit: "zeobroadcastingstudio@7a9275d00a1c809f9246cc3a71d3ea15437b7a87"
    gate: "make verify"
    check: "exit 0 in 16 s, 117/117; posted on #33 with the correction that #33 merged at b27b712 (15:12Z), before 1a26bc9, 5775bc8, 72e6808 and 1841e78 were pushed, so the R-41 records posted for those heads verified the branch, not main"
  - claim: "PR #34: the four commits, cherry-picked onto main"
    state: SHIPPED
    commit: 16985b1
    gate: "make verify"
    check: "exit 0 in 17 s, 117/117; git diff 1841e78 16985b1 is empty (the tree the operator's booth ran)"
  - claim: "PR #35: the MacBook screensavers"
    state: SHIPPED
    commit: 5baf9f8
    gate: "make verify"
    check: "exit 0 in 17 s, 117/117, 958 pages; every scene rendered sharp and at simulated 24 px and 60 px blur; the packed files load offline from file:// with zero network requests"
---

**Created:** 2026-09-29 · **Last-updated:** 2026-09-29 · **Status:** `HELD` · **Lifecycle:** HANDOVER · All times UTC

# ZBS-SOW-48: the #33 merge, and the MacBook screensavers

## 1. What #33 merged

The operator merged #33 at 15:12Z, when its head was `b27b712`. ZBS kept pushing to the branch after that and posted R-41 records on the PR for each head. Those four commits never reached `main`:

- `1a26bc9`: Tailscale access;
- `5775bc8`: the camera picker and the frame-filling guide;
- `72e6808`: the first-run fixes;
- `1841e78`: the series system.

The operator's booth ran from the branch, so what he used worked. `main` has only the first version.

**The fix.**
- The four commits are cherry-picked onto `main` as **PR #34**, with a tree identical to `1841e78`.
- A correction is posted on #33.

**The lesson.** Check that a PR is still open before pushing more to its branch. After a merge, new work starts from `main`.

## 2. The screensavers (PR #35)

**The constraint.** The MacBook stands behind Rod as a prop and is shot at f/1.4, so it is far out of focus. Only very large shapes, strong light-dark contrast and slow motion survive. So each screensaver follows these rules:

- one mark, or one or two words, per scene, at about a fifth of the screen height or more;
- the heaviest weights;
- a dark screen, with no white field to blow out;
- 1.8 s crossfades every 9 s;
- nothing that flashes.

**The two screensavers:**

- **Rasa:** an ink panel. Three scenes: the cream logo; the Rasa × Prof Rod lockup; the logo in ink on a pink field. A pink glow drifts behind.
- **Prof Rod:** a chalkboard. Three scenes: the head on a sweater-red disc; "Prof / Rod"; "profrod / .ai", with a red rule drawn in.

**Use.**

- The pages are `/screensaver/rasa` and `/screensaver/profrod`. They also work over the booth's tailnet address.
- Click once for fullscreen. The cursor hides, and the screen is kept awake with Wake Lock.
- URL options: `?lens=` previews the blur, and `?dim`, `?hold` and `?scene` are also available.
- `make screensaver` packs each show into one self-contained HTML file in `data/screensaver/`, which git ignores because it embeds the licensed fonts.

**Checked.**

- **Rendered:** each scene sharp, and at 24 px and 60 px of simulated blur (`evidence/.../screensaver-renders/`).
  - At 24 px, everything reads.
  - At 60 px only the shapes and colors carry: the logo block, the pink field, the face on red.
- **Fixed after the first render:**
  - the lockup's logo was black on ink;
  - the lockup overflowed the frame;
  - "profrod.ai" was too small.
- **Offline:** the packed files work from `file://`, with no network requests.

**Channel audit:** all decisions and requests in this SOW are filed on #735: yes.
