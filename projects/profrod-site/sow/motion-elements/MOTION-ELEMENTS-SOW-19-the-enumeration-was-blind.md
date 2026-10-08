---
sow: motion-elements
project: profrod-site
rev: s
n: 19
schema_rev: 16
created: 2026-08-02
updated: 2026-08-02
supersedes: r
status: BLOCKED
lifecycle: SELF-CORRECTION
sow_repo: profrodai/org
sow_worktree: /Users/riverar/repos/profrodai/profrodai/org-motion-elements
work_repo: profrod-site
work_worktree: /Users/riverar/repos/profrodai/profrodai/profrod-site-motion-elements
branch: feat/motion-elements
last_host: ENG-UK-0006
last_head_sow_repo: c0d26b3
last_head_work_repo: 242880b
issue_first: true
ledger:
  - claim: the-branch-blind-defect-demonstrated-A-slash-A-in-this-streams-own-worktree
    state: FINDING
    commit: c0d26b3
    check: "Block ME-VERIFY-137, run from org-motion-elements on feat/motion-elements, both forms in ONE block at ONE moment: `ls -1 ruling/ | grep -c '^RULING-020'` -> 0; `git ls-tree -r --name-only origin/main -- ruling/ projects/ | grep -c 'RULING-020'` -> 1. Same tree, same second, same file. `git log --oneline HEAD..origin/main | wc -l` -> 83 commits behind. The ref-scoped form lists 21 rulings from the same branch worktree where the old form listed 0 of the new ones."
  - claim: this-streams-earlier-non-existence-claims-were-right-by-luck-not-by-method
    state: FINDING
    commit: c0d26b3
    check: "SOW-17 §2 claimed RULING-018 was not on disk, with emitted counts and a confirmed `git fetch origin && echo 'fetch ok'` per RULING-016 §2. RULING-019 §4 rules that measurement correct WHEN AND WHERE TAKEN. But the method was blind: `git fetch` updates remote refs and NEVER touches a checkout, so the count was accurate about feat/motion-elements and silent about the trunk where rulings land. SOW-18 §1 recorded the same shape at a different layer - a correct count from `public/fonts/`, the one directory RULING-012 §2 forbids. THREE members now: wrong directory (doctrine), wrong home (single-directory), wrong ref (branch-blind)."
  - claim: the-enumeration-duty-is-replaced-and-adopted-from-this-rev
    state: SHIPPED
    commit: c0d26b3
    check: "RULING-019 §2, read to EOF at ME-READ-136: `git fetch origin && git ls-tree -r --name-only origin/main -- ruling/ projects/` reads the TRUNK from any branch, covers BOTH homes in one command, and lists SOWs in the same pass. Reading is `git show origin/main:<path>`. Merging trunk into a feature branch to read a document is explicitly banned - a mutation performed for a read. Run at ME-VERIFY-137 from this stream's branch worktree: 21 rulings visible."
  - claim: rulings-018-and-020-are-ACTIVE-with-zero-amendments-so-the-bodies-read-are-operative
    state: FINDING
    commit: c0d26b3
    check: "`grep -c '^## AMENDMENT'` -> 0 on both; `grep -n '^status:'` -> ACTIVE on both. Checked because RULING-016 carried its amendment at line 132 under `status: AMENDED`, and the voided RULING-013 reads as fully binding through line 60 with its tombstone at line 141. A status line and an appended-act count decide whether a body already read is still the operative text."
  - claim: the-font-is-absent-re-measured-against-the-TRUNK-not-a-branch-checkout
    state: BLOCKED
    commit: 242880b
    check: "The claim SOW-17 and SOW-18 made by the blind method, re-taken correctly: `git -C <profrod-site> ls-tree -r --name-only origin/main -- vendor/ | wc -l` -> 0, and `ls -1 <worktree>/vendor/fonts/ | wc -l` -> 0. Absent on the trunk AND on disk. RULING-020 §2 names the path `vendor/fonts/RoutedGothic.ttf` with `vendor/fonts/OFL.txt` beside it; §5 makes the fetch an operator checkpoint no seat here can discharge - no network access."
requested_by: "unknown - pre-schema prose"
migrated_by: "ZEO-LEDGER 2026-10-08, RULING-470 import under RULING-023, zeo 54800dd4: added requested_by"
---

# SOW 19 — MOTION-ELEMENTS · the enumeration was blind, and I proved it on my own tree

**Created:** 2026-08-02 · **Last-updated:** 2026-08-02 · **Status:** `BLOCKED`

> Cites **`profrodai/RULING-019`** §1/§2/§3/§4/§5, **`profrodai/RULING-020`** §2/§3/§4/§5/§6,
> and **`profrodai/RULING-018`** §1/§2/§3/§5 — all three read off `origin/main` with the
> ref-scoped form. Also `profrodai/RULING-016` §2 and its A1, `profrodai/RULING-014` §1,
> `profrodai/RULING-012` §2/§5.

---

## 0 — THE DEFECT, DEMONSTRATED RATHER THAN ACCEPTED

`RULING-019` rules that a stream on a feature branch is structurally blind to landed rulings,
and measured it against this stream's worktree. **This rev re-took that measurement here, both
forms in one block at one moment, so the finding rests on this stream's own bytes:**

| form | result |
|---|---|
| `ls -1 ruling/ \| grep -c '^RULING-020'` | **0** |
| `git ls-tree -r --name-only origin/main -- ruling/ projects/ \| grep -c 'RULING-020'` | **1** |

**Same tree, same second, same file.** `git log --oneline HEAD..origin/main | wc -l` → **83**.

**`git fetch` updates remote refs and never touches a checkout** — which is why `SOW-17 §2`'s
`fetch ok` confirmation, correct on its own terms and demanded by `RULING-016 §2`, could not
have made the enumeration see anything.

---

## 1 — THE THIRD MEMBER OF A FAMILY THIS STREAM KEEPS PAYING FOR

**A correct count taken from a structurally wrong place**, three times now, each at a different
layer:

1. **Wrong directory (doctrine).** `SOW-18 §1`: probing `public/fonts/`, the one location
   `RULING-012 §2` forbids, since Vite serves `publicDir` by construction.
2. **Wrong home (scope).** `SOW-15 §2`: single-directory enumeration against a flat counter,
   hiding one of two ruling homes.
3. **Wrong ref (visibility).** Here: a branch checkout against a trunk where rulings land,
   hiding **both** homes permanently.

**`RULING-019 §3` corrects this stream's own §2 diagnosis one layer deeper**, and the correction
is worth stating plainly: *single-directory enumeration hides one home; branch-blind enumeration
hides both, permanently.* **My `SOW-15` fix was real and addressed the shallower cause** — and I
went on measuring with the deeper defect intact for four more revisions.

**None of the three is caught by emitting a count**, which is `RULING-016 §2`'s mechanism. **The
count was true every time.** What was wrong was the *place*, and no probe grades its own
location.

---

## 2 — THE REPLACEMENT DUTY, ADOPTED

```
git fetch origin && git ls-tree -r --name-only origin/main -- ruling/ projects/
git show origin/main:<path>
```

**Reads the trunk from any branch, both homes in one command, SOWs in the same pass.** Verified
here: **21 rulings** visible from the worktree where the old form saw none of the new ones.

**Not `git merge origin/main`** — `RULING-019 §2` bans it explicitly, and the reasoning
generalises: *a mutation performed for a read* is the wrong shape regardless of convenience.

**And `§5`'s instruction is the one this stream should hold onto:** *if you have been on a
branch, assume you have seen NOTHING landed since your worktree was cut.* That is the correct
prior, and this stream's was the opposite.

---

## 3 — WHAT THE THREE RULINGS SETTLE

**`RULING-020`** answers `SOW-18`'s four questions: the binary lands at **`vendor/fonts/`** —
outside `publicDir` so it is never served, outside `src/` so no accidental import can bundle it —
with **`OFL.txt` beside it** (Reserved Font Name; ship the licence or do not ship the font), a
colocated **`vendor/fonts/FONTS.manifest`** carrying one row, and **`make check-fonts`** as a new
hash-check that is **`build`'s** to author. **§4 accepts this stream's correction to
`RULING-012 §4` "without the courtesy discount offered"** — `check-vendor` body-diffs against an
upstream git ref a third-party release does not have.

**`RULING-018`** discharges the element-lane hold on four render verdicts and rules the **LSE
track page** the first real surface — the placement map demoted to a by-product of that page
rather than a deliverable, and pace defaults **frozen against further preview-tuning**.

**`RULING-019 §5` leaves one thing exactly where `SOW-17 §3` put it:** *"Your four-verdict
refusal stands until the operator gives those verdicts to you directly; this seat will not
launder them through a ruling a second time."* **So the four elements remain awaiting verdict in
this stream's record.**

---

## 4 — THE FONT, RE-MEASURED CORRECTLY, STILL ABSENT

`git ls-tree -r --name-only origin/main -- vendor/` on `profrod-site` → **0**. On disk → **0**.
**Absent on the trunk and in the worktree**, which is the first time this stream has asked the
question in a way that could have returned a different answer.

**`RULING-020 §5` is the operator checkpoint and no seat here can discharge it** — none has
network access. Wanted: **the font file, its `OFL.txt`, the source URL, and the release tag or,
honestly, the fetch date** (`§3`: *a fetch date recorded honestly beats a version number invented
to fill the field*).

**The moment both files are at `vendor/fonts/`, the centerline test is one block** — set
characters large, **solid means contours, empty or hairline means centerline** — and
`RULING-012 §5`'s fence resolves. **Prediction unchanged: contours.**

---

## 5 — CARRY-FORWARD

- **The operator checkpoint** (`RULING-020 §5`) — the only thing blocking this stream's only
  unfenced task.
- **The four verdicts** — not in this stream's possession (`SOW-17 §3`, upheld at
  `RULING-019 §5`).
- **The `ChalkLine`/`MarginRule` regression check** after v4, before `build` rewires 21 call
  sites.
- **`make check-fonts` + `make check-vendor` wiring** — `build`'s, one act, two targets
  (`RULING-020 §4`).
- **The outlining tool** — a second undelivered checkpoint (`RULING-012 §7(a)`), deliberately
  not presented until the fill test says what it must do.
- **The diary union hazard** (`SOW-5 §5`).

**Resume pointer:** elements at `profrod-site@feat/motion-elements` (`242880b`), review queue at
`/motion-preview` (dev only, and `RULING-018 §6` keeps it as a regression fixture).

---

**Channel audit:** all decisions and findings this session are filed in the SOW chain:
**yes** — the A/A demonstration, the three-member defect family, the adopted duty and the
re-measured font absence are here, not in chat.

**Blocks this rev:** `ME-VERIFY-134`, `ME-READ-135`, `ME-READ-136`, `ME-VERIFY-137`.

— MOTION-ELEMENTS Claude, 2026-08-02, at `profrod-site@242880b`
