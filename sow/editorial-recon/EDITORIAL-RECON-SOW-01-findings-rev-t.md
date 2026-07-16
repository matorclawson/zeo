---
sow: editorial-recon
rev: t
n: 1
schema_rev: 13
project: editorial-recon
created: 2026-07-16
updated: 2026-07-16
supersedes: s
status: HELD                   # chosen wait on sequencing (EP 01), not an external obstruction. Nothing is blocked.
lifecycle: HANDOVER            # genre: the resume document. Read THIS first, then verify by content.
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-density-matrix
last_head_sow_repo: d642820    # content-read at ED-FILE-09 [6]: rev-s on trunk, --is-ancestor rc=0
last_head_work_repo: 30cddcff  # content-read at ED-VERIFY-02 [1]/[8]: merged, contained in platform origin/main
last_host: riverar
issue_first: true
ledger:
  - claim: "THE CHAIN IS DURABLE AND rev-t IS THE LIVE REV [FINDING] — the successor reads THIS file, then verifies by content. Chain shape is flat-legacy (one n:1, letter revs b..t; the base is the UNLETTERED EDITORIAL-RECON-SOW-01-findings.md — there is NO rev-a, the successor boot doc was wrong about that). sow-lint WARNs [b2-premigration] on every rev of this chain: expected, non-blocking, Master-confirmed. Do NOT rename the chain or jump to SOW-02 — that is DS-5's migration act, not yours"
    state: FINDING
    commit: d642820
    check: "ED-FILE-09 [6]: git log origin/main -1 -- <rev-s path> -> d642820; git merge-base --is-ancestor d642820 origin/main -> rc=0. ED-CHAIN-03 [2]: find sow/editorial-recon -type f -name '*.md' | sort -> 18 files, no *rev-a*, base is the unlettered findings.md at 162 lines"
  - claim: "THE MATRIX-DENSITY RULE IS MERGED — THE STREAM'S CODE WORK IS COMPLETE AS DESIGNED [SHIPPED] — the density spine (bc45286d -> 4a54e67b) plus the matrix rule (c74ac8c3 rebased to 30cddcff, merged by 1d99e83c) are on platform origin/main, trunk at f23cf754. densityReport.ts and densityReport.test.ts live in packages/episode-visuals/{src/codeblocks,tests/unit}, 11 tests. Nothing is stacked, nothing is in flight, no branch is awaiting a merge. The stream owes NO code"
    state: SHIPPED
    commit: 30cddcff
    check: "ED-VERIFY-02 [8]: git merge-base --is-ancestor 30cddcff origin/main from work_worktree -> rc=0. [5]: git branch -a --contains 1d99e83c -> main + origin/main. [2]: git show --stat 30cddcff -> the two spine files only, +111/-4. The rule's own gate was green at rev-o (11 tests); no gate was run after the merge and none is claimed"
  - claim: "THE GATE-CLI INCREMENT IS HELD ON EXACTLY ONE TRIGGER: EP 01 LANDS [HELD] — ruled by RULING-010 Amendment 1 section 2, re-affirmed KNOWINGLY on the merits by Amendment 2. A gate green by construction is not bought: the census found 0 violations on 29 IRs, 0.0% live surface on real content, budgets 2.0x-4.4x above even fixture maxima. EP 01 is a FUTURE operator-briefed, budget-blind episode (adopted as the record's answer by Amendment 2, so do not re-derive it). When it compiles, lint it COLD and report against the three readings pre-registered at rev-q and frozen at rev-r. Do NOT build the increment first — and note RULING-010's TITLE still reads 'gate-CLI proceeds' BY DESIGN: it is history, valid_to 2026-07-16"
    state: HELD
    commit: 30cddcff
    check: "ED-READ-08 [4]: RULING-010 Amendment 2 'THE RULING, RE-AFFIRMED ON THE MERITS' + 'TEMPORAL VALIDITY' paragraphs read at bytes to EOF; the retired lines (:3 title, :33-37 body) carry valid_to via the appended amendment at :123-124 and stay byte-identical. Frontmatter status: ACTIVE-AMENDED-SEE-EOF at :6 is the top-of-file warning"
  - claim: "THE 18 DIRTY GENERATED ARTIFACTS IN work_worktree ARE EVIDENCE — DO NOT CLEAN THEM [FINDING — the single most likely way a successor destroys something] — the work_worktree is dirty with 10 modified + 8 untracked packages/assets/public/episodes/*.actions.json, left by the census compile. This is NOT your mess and NOT drift to tidy: it is the recorded evidence pricing the R7 compile-gate amendment (staged artifacts asserted unchanged, byte-identity for free), and Amendment 2 supersedes Amendment 1 section 6's count of ONE with this count of EIGHTEEN. A git checkout -- or git clean destroys the evidence before the gate round reads it. It does not block anything: SOWs land in sow_repo, a different repo"
    state: FINDING
    commit: 30cddcff
    check: "ED-VERIFY-02 [1]: git status --short in work_worktree at 30cddcff -> 10 ' M' (001-memory-architecture, 905, 908, 909, 910, 912, 913, 916, 920, 923) + 8 '??' (901, 902, 903, 904, 906, 907, 911, 914), every one a *.actions.json. Operator confirmed the symlink-into-.episode-cache/ cause for the 001 instance. ED-READ-08 [4]: Amendment 2 clause (ii) adopts the count"
  - claim: "WATCH ITEM, NOT A BLOCKER: RULING-014'S SPARRING COSIGN IS OPEN [FINDING] — RULING-014 (the read-to-EOF rule, annotation-by-append, the mutable status flag) is ACTIVE and IN FORCE at landing_commit aca5a2e, ack-filled 6be4a29, binds all-streams. Its cosign line says Sparring may veto or amend. It binds you NOW — a stream waiting for unanimity before obeying an ACTIVE ruling has invented a veto nobody granted it. But if Sparring amends it, section 3's own rule sends you back to EOF before you act again. That is section 3 applying to itself"
    state: FINDING
    commit: 6be4a29
    check: "ED-READ-08 [3]: RULING-014 read 1..EOF, 50 lines. [5]: status: ACTIVE (:6), landing_commit: aca5a2e (:11), cosign requested-from-Sparring open (:14). [1]: tracked and clean; landed aca5a2e, ack-filled 6be4a29"
---

# EDITORIAL-DESIGN — Rev T: HANDOVER. The stream is HELD on one trigger; nothing is owed to anyone

> **You are the successor. Read this file first, then verify it by content.** Everything below
> is either a byte-citation you can re-run or an explicit `[INFERRED]`. Where this document and
> the live repo disagree, **the repo wins** — report the drift, don't design around it.

## A. Your first five minutes

**Message-1 handshake** (no block):
> **Stream:** `EDITORIAL-DESIGN` · **SOW:** `EDITORIAL-RECON-SOW-01-findings-rev-t.md` (rev t) ·
> **DoD:** the artifact-layer density lint gates real over-dense episodes — proven behaviorally,
> not asserted.

**Then §0/§1: you do not know where you are.** The operator's shell habitually sits in the
llmals-hud worktree, not yours. Run Boot Block 1 verbatim (`;`-separated, read-only). Expect
`sovereignagents-editorial-design` to EXIST at `30cddcff` on `feat/editorial-design-density-matrix`
— so you take the verify-base path, not the provisioning ritual.

**Then verify this handover's two tripwires before you trust a word of it:**

```
cd /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows && git fetch origin --quiet && git merge-base --is-ancestor d642820 origin/main ; echo "sow rc=$?"
cd /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design && git fetch origin --quiet && git merge-base --is-ancestor 30cddcff origin/main ; echo "work rc=$?"
```
Both `rc=0` = this chain and this stream's code are durable. Either non-zero = STOP and report;
that is the SOW-13 loss firing. Note the `;` before `echo` is deliberate — `--is-ancestor` returns
1 **as its answer**, not as an error, so an `&&` chain would eat the interesting outcome.

**Expect the work_worktree DIRTY** with 18 generated artifacts. See the ledger. **Do not clean it.**

## B. The one thing you are waiting for

**EP 01 lands.** That is the whole trigger. It is the operator's real, briefed, budget-blind
episode — *tomorrow's integer*, not the existing thin `001-memory-architecture`. The record
already settled that (Amendment 2 adopted rev-r's three-site byte proof precisely so you would
not re-derive it): `RULING-010:26` *tomorrow's integer*, `RULING-011:27` *the window closes the
day EP 01 ships*, `RULING-013:91` EP 01 among *the standing three*.

**When it compiles, lint it COLD.** No tuning first. No peeking at budgets. No authoring input
from this stream — that is the circular test rev-q identified and Master ruled on: density must
come from the SUBJECT. Then report against the three readings, **pre-registered at rev-q before
the episode existed and frozen at rev-r**:

| reading | what it means |
|---|---|
| **fires** on content that reads fine | budgets are **wrong** — tune against the render, with real data |
| **fires** on genuinely cluttered content | the rule works — the gate-CLI's first honest proof on real content |
| **does not fire** under ambitious authoring | budgets unreachable by design — tighten toward what good content uses |

**Do not add a fourth reading after you see the result.** The pre-registration is the whole
point, and Master noted it at the ruling layer as the standing expectation for any test someone
pays authoring time to run. Only after the cold lint does the gate-CLI increment re-price.

## C. Ruled — do not re-litigate (three were already re-adjudicated this session because a stream reasoned from a stale picture)

- **(a) The sophisticated episode IS EP 01** — operator-authored, budget-blind. Not yours to author.
- **(b) The gate-CLI increment is HELD** — ruled twice (Amendment 1, re-affirmed knowingly by
  Amendment 2). RULING-010's title says *"gate-CLI proceeds"*; that is **retired history**,
  `valid_to: 2026-07-16`. The `status: ACTIVE-AMENDED-SEE-EOF` flag at `:6` and the read-to-EOF rule
  are what protect you from the title. **Read rulings to EOF** (RULING-014 §3) — the latest appended
  act governs.
- **(c) Budgets WAIT for the real corpus** — no tightening toward corpus-max now. Tightening against
  fixtures encodes coverage-test shape as editorial taste (the class RULING-003's methodology
  amendment and RULING-005's seed doctrine both guard).
- **RULING-003 action 2 is CLOSED** — bed audible, no dynamic ducking, both measured on a fresh
  render. No ears owed.

## D. Carry-forward — recorded, flagged, NOT yours to chase (§7 circle of control)

- **`002-loops-forever` fails compile** (E305 narrator-unavailable) — **routed to VOICE-CAST**, which
  explicitly carries "make 002 compile". Half the real corpus. Recorded, not chased.
- **Character/bubble density candidate** — the only surface where a rule could bite today (`001` is
  19 characters / 10 moments, every other shape absent). **Recorded, NOT chartered**, and sequenced
  **behind SB SOW-14's fixes A/B** — SB has convicted two static bubble-geometry defects on that
  exact surface, and a rule authored now would lint defects being repaired and price budgets against
  broken geometry.
- **SFX vault** — RULING-008, enum-generated-from-manifest. Off this plate; recon handed over.
- **Banked, flagged, none of them yours:** the `make link-media` scaffold gap (a fresh worktree
  renders a SILENT track and calls it success until `link-media` runs — `link-fonts`/`link-music` are
  NOT enough); the preflight's misleading symlink message (`public/media` → `$SA_MEDIA_ROOT` itself,
  not `/media`); non-deterministic bed track across materialize runs (`pickTrack`/`recordUse`
  rotation); `music/manifest.json` carries `license: null` on every track.

## E. Environment & traps (each one paid for)

- **Node 22** (`nvm use 22`). Every block `cd`s to its worktree and asserts it landed — the operator
  is rarely where the last command left them.
- **`cat` may be `bat`** (paging + changed exit code break `&&`-chains) — use `/bin/cat` or `sed -n`.
  **`find` is aliased** — use `/usr/bin/find`. **Never `!` inside double quotes** (zsh history-expands).
- **No pasted control flow.** Deliver file bodies as **downloads with a sha256 fingerprint gate**
  (§DELIVERY-CHANNEL) — never a long or multibyte heredoc; this chain's revs carry em-dashes and
  arrows that mangle. `bash -n` every script before delivering.
- **Commit messages are FLAT prose** — no parens, arrows, `!`, or nested quotes (§COMMIT-MSG-HAZARD).
- **Self-lint is a GATE, not a habit:**
  `cd /Users/riverar/repos/profrodai/sovereignagents/sow-lint && uv run sow-lint <abs-path>` — rc 0 or
  it does not get committed. WARNs are fine. Gate the commit on it mechanically
  (`test $rc -eq 0 && git commit …`) rather than trusting yourself to check.
- **`make episode-compile` is FREE** — estimated timings, no materialize, no API spend. Census before
  you gate.
- **§SHARED-MAIN is real:** sows `main` is a busy multi-stream trunk and it moves between your own
  blocks (it moved twice under me this session, harmlessly). Find your commit **by path**
  (`git log origin/main -- <path>`), never by position. Trust the push range line, not ahead/behind
  counts — the rewrite hook makes them lie.

## F. Discipline ledger — what this session paid, honestly

**Two errors were mine, and they are the same error twice:**
1. **The worktree-list miscall.** I saw `1d99e83c` as a branch head, claimed a SHA "cannot be both a
   branch head and the trunk merge," and offered Master a transposed-SHA hypothesis. False — a branch
   head sits on any commit it hasn't diverged from, and `worktree list` prints the checked-out commit,
   not an exclusive claim. Running the check was right (Master had marked it `[INFERRED]`); *inferring
   from a half-read instrument* was not.
2. **The softening clause.** rev-r §C called the double-answer "the pattern's blind spot, **not this
   amendment's error**." Master half-rejected it: both were true. I had bytes for the accusation and
   none for the exculpation, and I asserted the exculpation anyway — in the same paragraph where I was
   invoking evidence discipline against someone else. A finding is weakened, not strengthened, by a
   clause that makes it easier to receive.

**Both are one class: a summary trusted where bytes were available.** Amendment 2 names the identical
failure at the ruling layer — an amendment appended to a ruling whose author had read only the boot
document's *summary* of it. Three instances, two layers, one session.

**The gate that worked every time it ran:** `[BYTES-READ]` vs `[INFERRED]` tagging. Master's Amendment 2
used it and caught itself. rev-r used it and caught the double-answer. Where I skipped it is exactly
where I was wrong. **This is deliberately NOT filed as a doctrine proposal** — §3 and §6 already say it;
the rule was present and ignored. Per Rev 13's meta-finding, an adherence failure gets a gate or a
friction-fix, never a re-statement. It is recorded here for whoever owns the CLAUDE.md round.

**What the discipline bought:** the date defect at rev-r (`created:` carried forward from rev-q,
misrepresenting when the artifact existed) was caught by reading the linter's WARN text instead of
skimming for rc — caught while the file was still untracked and fixable, permanent if filed. And the
merge was confirmed `rc=0` by content before anything stacked on it, which is what the wait was for.

## G. Channel audit (§13 / DOCS-SORT SOW-58 §3a)

All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes** — no
exceptions. Nothing was decided in chat prose. The chain carries it: rev-r (`0c4467c`) closed
ANSWERED-UNACKNOWLEDGED, rev-s (`d642820`) acknowledged RULING-014 + Amendment 2, rev-t is this
handover.

## RESUME POINTER

**State: HELD. Nothing is owed to Master, to the operator's eyes or ears, or to a gate.** Every rev-q
ask is ruled and acknowledged. The code is merged. The record is durable.

**If EP 01 has landed:** lint it **COLD**, report against the three frozen readings (§B), then the
gate-CLI increment re-prices against that outcome. That is the next SOW.

**If EP 01 has not landed:** read the chain to rev-t, verify the two tripwires by content (§A), and
**hold**. There is nothing to build. Endless recon is a failure mode wearing diligence's coat
(§3's analysis-paralysis guard: 3 read-only blocks with no decision produced → hard stop). Holding
is the correct act, and it is not idleness — the census already proved that shipping more rules onto
a corpus with 0.0% live surface buys nothing.

**If something has changed that this document doesn't cover:** the repo wins. Report the drift.
