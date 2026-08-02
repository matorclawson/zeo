---
sow: llmals-hud
n: 17
rev: a
schema_rev: 16
project: ducktyper
created: 2026-07-23
updated: 2026-07-23
supersedes: LLMALS-HUD-SOW-16-receipts-053-054.md
status: HELD              # RESTING (Rev 16 terminal-state) — the freshen is complete and nothing is owed; the three named triggers remain owned elsewhere
lifecycle: HANDOVER       # genre: the A3 execution record + resume pointer for the next seat
sow_repo: org
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/org
work_repo: ducktyper      # CORRECTED from SOW-16's `sovereignagents-llmals-hud` — that is my WORKTREE, not the repo. Content-addressed at LLMALS-HUD-FRESHEN-04 §5/§6 (see §D)
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud
branch: feat/llmals-hud
last_host: riverar
last_head_sow_repo: 2de0c12      # org main carrying RULING-058 Amendment A3 — the directive this SOW executes
last_head_work_repo: b64cbac0    # THE FRESHENED BASE (A3 step 4). Was 806465c7; fast-forwarded 19 commits, pushed to origin/feat/llmals-hud
issue_first: true
# FRESHEN EXECUTION RECORD. RULING-058 Amendment A3 (operator-directed, binds all-ducktyper-streams,
# names HELD streams — sb, llmals-hud — to execute AT WAKE) fired as this seat's trigger. It is a
# FOURTH trigger, not one of the three SOW-16 banked; it is real, so this SOW exists. All four A3
# steps executed in order and are ledgered below. No code authored, no scope built: the branch was
# brought current and re-proved. HELD is unchanged and terminal-state-conformant (HELD is RESTING).
ledger:
  - claim: "RULING-058 A3 FRESHEN steps 1-2 executed — branch brought current onto the merged trunk; zero unique commits made the directive's default merge a pure fast-forward, so no ledger-cited SHA was rewritten."
    state: SHIPPED
    commit: b64cbac0
    check: "cd /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud && git fetch origin && git merge-base --is-ancestor HEAD origin/main; echo $?  → 0. Also: git log --oneline HEAD..origin/main | wc -l → 0 AND git log --oneline origin/main..HEAD | wc -l → 0; git rev-parse --short origin/feat/llmals-hud → b64cbac0 (pushed, RULING-007 own-branch clearance). Pre-state proven at LLMALS-HUD-FRESHEN-04: 19 behind / 0 ahead, hence --ff-only asserted rather than assumed."
  - claim: "RULING-058 A3 FRESHEN step 3 executed — make verify-full green at FULL DEPTH on the freshened base, on a clean tree, with the eslint cache busted first (§10: it replays stale verdicts after a type-env change, and a 19-commit FF is one)."
    state: SHIPPED
    commit: b64cbac0
    gate: "make verify-full"
    check: "cd /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-llmals-hud && test -z \"$(git status --porcelain)\" && rm -rf node_modules/.cache/eslint && make verify-full > /tmp/llmals-hud-verify-1.log 2>&1; rc=$?  → rc=0, log tail '✓ verify-full complete: System is healthy' (2041 lines). Read by FULL-LOG ENUMERATION, not a marker filter: grep -ciE 'error|fail|✗' → 20, all 20 enumerated and benign (line 286 '✔ No ESLint warnings or errors'; the rest are test NAMES and deliberate failure-path stderr — the 'boom' mocks, 'ffmpeg exited 1' inside a test asserting failure tolerance). §10 type-starvation tell ABSENT in both causes: grep -c 'no-unsafe' → 0 AND grep -cE 'error TS[0-9]+' → 0."
---

> **Created:** 2026-07-23 · **Last-updated:** 2026-07-23 · **Status:** `HELD`

# SOW-17 — llmals-hud · the FRESHEN directive executed; gate green on b64cbac0; still HELD

## A. Why this rev exists

SOW-16 stood HELD on three named triggers, each owned elsewhere. This seat opened by verifying
that hold and preparing to stand down clean without filing. Mid-session the operator landed
**RULING-058 Amendment A3 — the FRESHEN directive** (org `2de0c12`, pushed), which binds every
ducktyper stream at its next contact and names HELD streams (sb, **llmals-hud**) to execute **at
wake, before any queue work**.

That is a **fourth trigger**, outside SOW-16's banked three. It fired, so this SOW exists. Had it
not fired, this seat would have filed nothing — the hold verification (§G) is recorded here only
because a filing became owed for an unrelated reason.

A3 was read **off disk to EOF** before it was obeyed, never from the paste that scrolled by
(LLMALS-HUD-FRESHEN-04): 68 lines, `status: AMENDED`, `scope: project:ducktyper`,
`binds: [master, all-ducktyper-streams]`, A3 the last appended act at line 67. [BYTES-READ]

## B. What executed, in A3's stated order

| A3 step | act | block-id |
|---|---|---|
| (1) fetch | `git fetch origin` against the live trunk | `LLMALS-HUD-FRESHEN-04/05` |
| (2) bring current | `git merge --ff-only origin/main` → `Updating 806465c7..b64cbac0` | `LLMALS-HUD-FRESHEN-05` |
| (3) re-prove | cache-bust + `make verify-full` full depth → rc=0 | `LLMALS-HUD-FRESHEN-06` |
| (4) record | this SOW: base hash + verdict in identity block and ledger | — |

**On `--ff-only` vs the directive's plain `merge`.** A3 defaults to merge-not-rebase *because a
rebase rewrites the branch SHAs a stream's ledger cites*. Recon (`FRESHEN-04` §7) measured
**19 behind / 0 ahead** — this branch carries no unique commits, the E2 port having merged to main
at SOW-13. With zero unique commits the directive's merge IS a fast-forward; `--ff-only` is
identical in effect and additionally **asserts** that reading, failing loudly had I misread rather
than quietly manufacturing a merge commit. A3's protected property holds either way: nothing of
mine was rewritten, and every SHA my chain cites is intact.

## C. How the green was read (the verdict is the gate run, not the exit code alone)

`rc=0` is authoritative, but 20 lines in a 2041-line log matched `error|fail|✗`, so they were
**enumerated rather than assumed benign** — a noisy instrument's first true positive is the one a
stream waves through. All 20 resolve to (a) ESLint's own success string, (b) test names containing
"error"/"fail", (c) stderr from tests that deliberately exercise failure paths. No nonzero-exit or
`npm ERR` phrasing anywhere. The §10 type-starvation tell is absent in **both** of its documented
causes (0 `no-unsafe`, 0 `error TS`), and the cache was busted before the run, so this is a real
green — not a cached verdict and not a type-starved one.

**Standing note for whoever reads this as precedent:** with 0 unique commits, `verify-full` in this
worktree gates **the trunk itself**. A red here would have been an *integration finding about
`b64cbac0`*, filed not fixed-around — not a finding about llmals-hud's work. It came back green.

**Certification depth — a reading offered, not a self-authorization.** §10 sets certification at
*twice* (variance check), but that rule sits under **merge** certification, which is Master's act
and was already performed on this trunk. A3 step 3 asks a stream to *re-prove*. This seat read one
green full-depth run as satisfying A3 for a stream with zero unique commits, and stated the reading
to the operator rather than deciding silently. If Master wants the variance run, it is one block.

## D. Identity correction (mine, named plainly, not buried)

SOW-16 carried `work_repo: sovereignagents-llmals-hud`. That string is my **worktree directory**,
not a repo. Content-addressed at `FRESHEN-04`: `git rev-parse --git-common-dir` from the worktree
resolves to `…/ducktyper/.git`, and all four ledger SHAs (`e459fdb8`, `5a5f5a82`, `4599628e`,
`b64cbac0`) are objects **there**. Corrected above to `work_repo: ducktyper`.

This also **closes SOW-16's carried unknown** — "the platform main-holding worktree is not under its
old `sovereignagents-platform` name; content-address it at resume." It is the `ducktyper` checkout.
Resolved by content, never by name-matching. The next seat inherits this as settled.

## E. Foreign observations — RECORDED and ROUTED, never touched (circle of control)

Three things noticed while executing. None is mine to fix; all three are flagged so they are not
lost to a transcript.

1. **A live second copy of a fleet-wide governance doc landed in the work repo.** The FF brought
   `docs/authoring/sow-authoring-SKILL.md` aboard. That is the **retired** platform path — the
   authoring skills moved to `org/authoring/` (RULING-016 §3), and Rev 14 compressed the body
   mentions of it for exactly this reason. `sow-lint`'s governance grading reads the `org` copy, so
   this one can rot unseen: a two-sources-of-truth hazard on a currency-graded doc. **For Master.**
2. **Stream tooling at the product-repo root:** `guide-sweep-edit-v1.py` / `-v2.py`. Adjacent to the
   Rev 15 instrument-home rule (proven instruments live at `org/tools/stream-instruments/`, never a
   work repo). Not asserting they are proof-instruments — flagging the shape. **For Master / guide-sweep.**
3. **RULING-058's own `updated:` did not bump.** Frontmatter reads `updated: 2026-07-22` while A3 is
   dated 2026-07-23; A3's closing line states that only `status` and `updated` mutate, and `status`
   was already `AMENDED` from A1/A2, leaving `updated` as the one field that should have moved.
   I never write in `ruling/`. **For ducktyper Master.**
4. *(observation, not a defect)* `@sa/image` build emits `dist/cover-bundle.js` at **63.6mb ⚠️**.
   Recorded because `@sa/image` is precisely the package trigger (b) waits on — a fact for that
   seat, not work for this one.

Also: `sow-lint` prints a `v0.4` banner while the installed tool is **v0.10.0** (`uv tool list`);
`--version` is not a flag (parsed as a path). Cosmetic, DS-5/DS-6's. **Recorded, not touched.**

## F. The three triggers — unchanged, none fired

(a) HUD gold-pairs eval — waits on the operator's batched sitting; corpus
`GOLD-PAIRS-KIT-hud-authoring.md`. (b) Cover-bake — waits on ARCH-SEP's `@sa/image` cover-design
conversion **and** a Master charter for the narrow `generateVideoCover` piece. (c) Real-model
authoring CLI — waits on explicit operator direction with creds.

**RULING-053 §2 still aims all three:** *templates engine, brand values descriptor-fed.* Brand
arrives via descriptor tokens through the `@sa/image` adapter; zero new leaks, so the work passes
DEP-LINT the day it lands. Nothing in this SOW touched a seam.

## G. Discipline ledger — what a gate or the bytes caught this session

- **A sow_repo/work_repo conflation, mine (`LLMALS-HUD-HELDCHECK-01`).** From `ducktyper` I read
  `git worktree list` showing `sovereignagents-llmals-hud` and concluded my SOWs lived there —
  then filed a **drift report against the boot doc's `org` path.** The boot doc was right. One
  instrument reading (a work_repo fact) was used as evidence about sow_repo; §15 draws exactly that
  line. Cost: one block. Corrected the next message off the bytes, not defended.
- **Litter, mine.** The wrong-root `sow-lint --board` wrote a derived `STATE.md` into the ducktyper
  work tree. Detected against boot block [4]'s clean baseline, removed, both trees verified clean
  (`LLMALS-HUD-STANDDOWN-03`).
- **Held, correctly, three times.** No SOW-17 was drafted while no trigger had fired; the block-id
  reminder was read as standing hygiene, not a wake signal; the diary question (below) was raised
  and left for the operator rather than self-authorized.

## H. Resume pointer (for the next seat)

You are **llmals-hud**, never bare `llmals` (RULING-054 §1); `SOW-phase-ls-*` in your shared dir
belongs to the language-server lane. Your chain stands at **SOW-17, HELD, freshened**. Branch
`feat/llmals-hud` = `b64cbac0` = `origin/main` = `origin/feat/llmals-hud`, gate green at full depth,
tree clean, **nothing owed**. Your work repo is `ducktyper` (§D — settled, do not re-derive).

First question of your seat remains **"which trigger fired?"**, and the answer may again be one not
on the list — A3 was. Verify the trunk live (`§SHARED-MAIN`: content-address, the trunk moves
between blocks and HEAD is almost never yours); if main has moved again, A3 binds you again at your
next contact. If nothing fired: confirm the hold in one read-only block and stand down without
filing. Next file is `n: 18`, a **new** file — this stream has paid twice for `cp`-ing a rev onto an
existing rev's name.

## I. Channel audit

**All decisions/ruling-requests this session are filed in the SOW chain: yes**, with one standing
exception, raised twice in chat and left to the operator rather than self-authorized: **a
`learnings/` diary entry for §G's sow_repo/work_repo conflation** (`kind: gotcha`, ground
`LLMALS-HUD-HELDCHECK-01`, one append). It is a textbook paid lesson and one that a *gate* could
catch — sow-lint could assert a SOW's `work_repo` resolves as a repo rather than a worktree dir. The
seat's brief was to stand down without filing, so this SOW does not create the diary entry; the
lesson is durable **here** in §G either way, and the operator's word makes it an entry.

Certification-depth reading (§C) and the four routed observations (§E) are stated in this file, not
left in chat.

---
Block-ids this session: `LLMALS-HUD-HELDCHECK-01/02`, `LLMALS-HUD-STANDDOWN-03`,
`LLMALS-HUD-FRESHEN-04/05/06/07`.
