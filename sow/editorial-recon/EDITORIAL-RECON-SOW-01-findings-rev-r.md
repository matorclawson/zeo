---
sow: editorial-recon
rev: r
n: 1
schema_rev: 13
project: editorial-recon
created: 2026-07-16
updated: 2026-07-16
supersedes: q
status: HELD                   # chosen wait on sequencing: the gate-CLI increment waits for EP 01's cold lint. Not BLOCKED — nothing obstructs.
lifecycle: DECISION-RECORD     # genre: records RULING-010 + Amendment 1 and this stream's acknowledgment. No code written this rev.
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-editorial-design
branch: feat/editorial-design-density-matrix
last_head_sow_repo: 597ee9e    # content-read at ED-CHAIN-03 [1], not carried from any note's SHA
last_head_work_repo: 30cddcff  # content-read at ED-VERIFY-02 [1]; supersedes rev-q's c74ac8c3 (rebased then merged)
last_host: riverar
issue_first: true
ledger:
  - claim: "MATRIX-DENSITY RULE IS MERGED TO TRUNK [SHIPPED — rev-q carried this as HELD in-flight; it has landed] — the rebase-then-no-ff shape RULING-010 A1 section 5 marked INFERRED is confirmed by content: c74ac8c3 rebased to 30cddcff, merged by 1d99e83c, trunk now at f23cf754. The stream's gating blocker is cleared. densityReport.ts +59 and densityReport.test.ts +56 on the density spine, nothing else touched"
    state: SHIPPED
    commit: 30cddcff
    check: "ED-VERIFY-02 [8]: git merge-base --is-ancestor 30cddcff origin/main from work_worktree -> rc=0. [5]: git branch -a --contains 1d99e83c -> main + origin/main + feat/sb-bubble-motion. [2]: git show --stat 30cddcff -> the two spine files only. [7]: local main == origin/main == f23cf754. The rule's own gate was green at rev-o (11 tests); this rev ran no gate and claims none"
  - claim: "RULING-010 + AMENDMENT 1 ACKNOWLEDGED — ANSWERED-UNACKNOWLEDGED CLOSES ON THIS REV [FINDING] — all three rev-q asks are ruled and this stream complies. (a) the sophisticated episode IS EP 01, operator-briefed, budget-blind; my lean 'not mine to author' is confirmed; I lint cold, afterward. (b) the gate-CLI increment is HELD, re-priced at EP 01's cold lint against my pre-registered readings. (c) budgets WAIT for the real corpus; they neither tighten now nor stand as decoration. Nothing here is re-litigated"
    state: FINDING
    commit: 597ee9e
    check: "ED-RULING-04 [1]: 597ee9e lands ruling/RULING-010-rev-q-calls.md (+48) and RULING-009 (+43), author Rod Rivera, 2026-07-16. [3]/[4]: the ruling read at bytes — lines 23-31 (call a), 33-37 (call b as issued), 39-44 (call c), 54-72 (Amendment 1). requested_by names this chain's rev-q at 6614627"
  - claim: "DISCREPANCY — CALL (b) IS ANSWERED TWICE IN THE SAME FILE, IN OPPOSITE DIRECTIONS [FINDING — surfaced, not designed around; I comply with the later] — Amendment 1 section 1 states asks (a) and (c) were answered as issued and (b) was 'the one open piece'. The bytes disagree: (b) was ALSO answered as issued, and answered PROCEEDS. Title line 3: 'gate-CLI proceeds'. Lines 33-37: 'raises rather than lowers its value ... It is the stream's next build increment on merged main ... sequencing within the stream's discretion'. Amendment 1 lines 65-72 reverses it: 'the gate-CLI increment is HELD, not killed ... RE-PRICED when EP 01 cold-lints'. These are not a clarification and a restatement — they are opposite instructions to this stream: build the increment now vs do not. GOVERNING: the later act, Amendment 1, status HELD. I am NOT treating the as-issued 'proceeds' as a license to build; a stream picking the reading it prefers from a two-reading record is the self-authorized scope call section 7 bans. FOR MASTER: per section 5 temporal validity the as-issued (b) lines want a dated valid_to pointing at Amendment 1 section 2, else a future Claude reading top-down hits 'proceeds' at the title and builds a gate this ruling has held"
    state: FINDING
    commit: 597ee9e
    check: "ED-RULING-04 [4]: ruling/RULING-010-rev-q-calls.md:3 (title 'gate-CLI proceeds'), :33-37 (as-issued call b, 'next build increment ... discretion'), :65-72 (Amendment 1, 'HELD ... RE-PRICED when EP 01 cold-lints'). Same file, same authority, 24h apart. Both read this rev; neither inferred"
  - claim: "EP 01 IS A FUTURE EPISODE, NOT THE EXISTING 001-memory-architecture [FINDING — the one thing the handoff note did not settle, resolved from bytes without a Master round-trip] — the distinction is decision-relevant: were EP 01 the existing 001, the cold lint would return reading 3 (never-fires) TODAY and re-price (b) immediately; because it is future, this stream holds. Confirmed at three independent sites, and the alternative is self-falsifying: under EP-01-equals-001 the cold lint has ALREADY run — rev-q's census compiled 001 among 29 IRs at 0 violations — and Amendment 1 accepts that same census as its pricing basis, so the ruling would be waiting on a result it already banks. Note rev-q never uses the term 'EP 01'; it enters the record at RULING-010"
    state: FINDING
    commit: 597ee9e
    check: "ED-RULING-04 [4]: RULING-010:26 EP 01 is 'briefed by the OPERATOR (the content act, tomorrow's integer)' — future. [5]: RULING-011:27 'the window closes the day EP 01 ships' — unshipped; RULING-011:224 an input 'routed to EP 01's brief' — unwritten; RULING-013:91 EP 01 among 'the standing three' — pending. [5] also: zero occurrences of EP 01 anywhere in sow/editorial-recon/, confirming the term originates at the ruling layer"
  - claim: "THE CENSUS-COMPILE DRIFT IS 18 GENERATED ARTIFACTS, NOT 1 [FINDING — widens RULING-010 A1 section 6 by an order of magnitude; strengthens the R7 gate amendment rather than changing it] — A1 section 6 records ONE drifted committed artifact (001-memory-architecture.actions.json) as the second sighting of session-record FINDING A. My worktree at the merged rule shows EIGHTEEN: 10 modified (001-memory-architecture plus fixtures 905, 908, 909, 910, 912, 913, 916, 920, 923) and 8 untracked (901, 902, 903, 904, 906, 907, 911, 914), all packages/assets/public/episodes/*.actions.json. So the free census compile's blast radius on committed generated artifacts is 18x what the record prices. A compile gate asserting staged artifacts unchanged would have caught eighteen, not one — the byte-identity-for-free argument is stronger than the record currently carries. NOT cleaned (git checkout -- would destroy the evidence Master's CLAUDE.md round is pricing), NOT chased (section 7 circle of control), NOT blocking (rev-r lands in sow_repo, a different repo)"
    state: FINDING
    commit: 30cddcff
    check: "ED-VERIFY-02 [1]: git status --short at 30cddcff in work_worktree -> 10 ' M' + 8 '??' lines, every one packages/assets/public/episodes/<id>.actions.json, enumerated above. Operator previously confirmed the symlink-into-.episode-cache/ cause for the 001 instance"
  - claim: "SELF-CORRECTION — I MISREAD git worktree list AND REASONED CONFIDENTLY FROM THE MISREADING [FINDING — named plainly, not buried] — from BOOT-01 I claimed a single SHA 'cannot be both an SB branch head and the trunk merge that carried my rule', and offered Master a transposed-SHA hypothesis. That is false. A branch head sits ON any commit it has not yet diverged from; git worktree list prints the checked-out COMMIT, not an exclusive claim on it. feat/sb-bubble-motion was branched from the merge and had not committed. Master's A1 section 5 stood; my skepticism was correct to RUN (it was marked INFERRED and cost one read-only block) but my inference from it was wrong. The instrument I misread was my own boot output — section 6's suspect-the-instrument applied to me, and the bytes corrected ME, not the note"
    state: FINDING
    commit: 30cddcff
    check: "ED-VERIFY-02 [5]: git branch -a --contains 1d99e83c -> feat/sb-bubble-motion AND main AND remotes/origin/main simultaneously. [4]: git cat-file -t 1d99e83c -> commit, subject 'merge editorial-design matrix-density rule 30cddcff to main'. The collision was mine, not the record's"
  - claim: "CHAIN HYGIENE — TWO RECORD-LAYER DRIFTS, RECORDED NOT CHASED [FINDING] — (1) rev-p is committed TWICE on the sows trunk (ec0515f and cb90120, byte-identical subjects), most likely a rebase artifact on the shared multi-stream main; harmless to the chain, flagged because section SHARED-MAIN exists around exactly this class. (2) There is no rev-a: the successor boot doc states the chain runs 'rev-a to rev-q', but disk shows the base is the unlettered EDITORIAL-RECON-SOW-01-findings.md (162 lines) and the lettered chain starts at rev-b. Repo wins; recorded so the next Claude does not hunt a file that never existed. Neither affects rev-r, whose supersedes: q is read off disk"
    state: FINDING
    commit: 597ee9e
    check: "ED-CHAIN-03 [7]: git log origin/main -- sow/editorial-recon/ -> ec0515f and cb90120 carry identical rev-p subjects. [2]: find sow/editorial-recon -type f -name '*.md' | sort -> 18 files; no *rev-a*; base is EDITORIAL-RECON-SOW-01-findings.md. [6]: wc -l confirms 162 lines"
---

# EDITORIAL-DESIGN — Rev R: RULING-010 Amendment 1 acknowledged; ANSWERED-UNACKNOWLEDGED closes; the matrix rule is merged (confirmed by content); call (b) was answered twice and I comply with the later (DECISION-RECORD)

> Rev R writes no code and ships no rule. Its whole job is to close the
> ANSWERED-UNACKNOWLEDGED state RULING-010 Amendment 1 names: the asks are ruled,
> this stream acknowledges, and the record now says so durably. The one live
> instruction — HOLD until EP 01 cold-lints — is in the resume pointer.

## A. What Master ruled, and what this stream does about each

**(a) The sophisticated episode is EP 01 — CLOSED.** Not a synthetic stream, not an
ambitious fixture: the operator's actual EP 01, briefed by the operator, authored
subject-first, budget-blind, with rev-q's palette gap map available as staging
*inspiration* and never as a quota. My rev-q lean — *not mine to author* — is
confirmed. Chartering an ambitious fixture would have been engineering manufacturing
its own content demand, the one law inverted; I proposed the non-circular shape and
Master ruled it onto the real content act. I lint cold, afterward.

**(b) The gate-CLI increment is HELD — not killed, not built.** A gate that is green
by construction is not bought. The census is accepted as the pricing basis. The
increment re-prices when EP 01 cold-lints, graded against the three readings rev-q
pre-registered *before the episode exists*. Those readings are frozen — I will not
add a fourth after the fact, and the pre-registration is now noted at the Master
layer as the standing expectation for any test someone pays authoring time to run
(second use of the ER2-DUCK-01 pattern that closed RULING-003 action 2).

**(c) Budgets wait for the real corpus — CLOSED.** They neither tighten toward
corpus-max now nor stand as decoration. Tightening against fixtures would encode
coverage-test shape as editorial taste — the fixture-contamination class RULING-003's
methodology amendment and RULING-005's seed doctrine both guard. The operator's
verdicts on real episodes are the calibration data; the budgets move on those, by a
recorded change, when they exist.

Also closed and needing nothing from me: the character/bubble density candidate is
**recorded, not chartered**, and correctly sequenced behind SB SOW-14's fixes A/B —
a rule authored now would lint geometry defects already being repaired and price its
budgets against a broken surface. `002`'s E305 is **already routed** to VOICE-CAST,
which explicitly carries "make 002 compile". I was right to record and not chase both.

## B. The merge is real — and the miscall I made getting there

rev-q carried the matrix rule as `HELD — in flight at Master Block 45`. It has landed.
Amendment 1 marked the `c74ac8c3` → `30cddcff` delta `[INFERRED]` and told me to
confirm by content before stacking. I did, and it confirms: `--is-ancestor 30cddcff
origin/main` → `rc=0`. Rebased, merged at `1d99e83c`, trunk at `f23cf754`.

> **The correction, stated plainly rather than as a footnote.** Getting there, I read
> `git worktree list`, saw `1d99e83c` as the checked-out head of `feat/sb-bubble-motion`,
> and told Master a single SHA "cannot be both an SB branch head and the trunk merge."
> That is simply false — a branch head sits on any commit it has not diverged from, and
> `worktree list` prints the checked-out commit, not an exclusive claim. `--contains`
> shows `1d99e83c` in `feat/sb-bubble-motion` *and* `main` *and* `origin/main` at once.
> Master's §5 stood; my transposition hypothesis was noise. The distinction worth keeping:
> running the check was right (it was marked `[INFERRED]`, and one read-only block is
> cheap), *inferring a conclusion from a half-read instrument* was not. §6 says suspect
> the instrument — this time the instrument was my own boot output, and the ground
> corrected me rather than the note.

The §SHARED-MAIN discipline is what made the confirmation cheap and the miscall
harmless: every SHA in this rev's frontmatter is content-read (`last_head_work_repo:
30cddcff` from ED-VERIFY-02 [1], `last_head_sow_repo: 597ee9e` from ED-CHAIN-03 [1]).
None is carried from the handoff note's picture of the trunk. That is the DOCS-SORT
hardcoded-SHA failure, not re-paid.

## C. Call (b) is answered twice, oppositely — surfaced, not designed around

RULING-010 answers (b) in **both** directions, in one file, 24 hours apart:

| where | what it says |
|---|---|
| `:3` (title) | *gate-CLI **proceeds*** |
| `:33–37` (as issued) | *raises rather than lowers its value* · *the stream's **next build increment** on merged main* · *sequencing within the stream's discretion* |
| `:65–72` (Amendment 1) | *the gate-CLI increment is **HELD**, not killed* · *RE-PRICED when EP 01 cold-lints* |

Amendment 1 §1 frames (b) as "the one open piece." The bytes say (b) was answered as
issued too — with the opposite instruction. These are not a ruling and its restatement;
they are *build the increment now* and *do not build it*, to the same stream.

**I comply with the later act: HELD.** A stream selecting the reading it prefers out of
a two-reading record is the self-authorized scope call §7 bans, wearing textual
exegesis as a costume. The later, reasoned act governs, and its reason is sound: a gate
green by construction is not bought.

> **For Master (§5 temporal validity, an edit only the ruling's author can make):** the
> as-issued (b) lines want a dated `valid_to: 2026-07-16 → Amendment 1 §2`, and the title
> is the sharpest edge — a future Claude reading RULING-010 top-down hits *"gate-CLI
> proceeds"* in the title and the frontmatter before it ever reaches Amendment 1 at line
> 54, and builds a gate this ruling has held. Append-don't-revert says the old line stays;
> it does not say it stays *undated*. This is the amendment pattern's blind spot, not this
> amendment's error.

## D. EP 01 is future — the one thing the handoff did not settle, settled from bytes

The successor boot handed me "EP 01" as a term rev-q never uses; it enters the record at
RULING-010. Two readings survived the handoff — EP 01 as the existing thin
`001-memory-architecture`, or EP 01 as a new operator-briefed episode — and they differ in
what I do *today*: under the first, the cold lint returns never-fires now and (b) re-prices
immediately; under the second, I hold.

The bytes say future, at three independent sites: *tomorrow's integer* (`RULING-010:26`),
*the window closes the day EP 01 ships* (`RULING-011:27`), and EP 01 among *the standing
three* still pending (`RULING-013:91`). And the alternative falsifies itself: if EP 01 were
`001`, the cold lint has **already run** — rev-q's census compiled `001` among 29 IRs at 0
violations, which *is* reading 3 — and Amendment 1 accepts that very census as its pricing
basis. The ruling would be waiting on a result it already banks.

Recorded because the reading is load-bearing for the hold, and because a fresh Claude
handed "EP 01" with no gloss will face the same fork. No Master round-trip was needed; the
record answered it.

## E. The drift is 18, not 1 — a free strengthening of the R7 amendment

Amendment 1 §6 records one drifted committed artifact (`001-memory-architecture.actions.json`)
as the second sighting of session-record FINDING A. My worktree shows **eighteen**: ten
modified, eight untracked, every one a `packages/assets/public/episodes/*.actions.json`. The
census compile's blast radius on committed generated artifacts is an order of magnitude wider
than the record prices.

This changes nothing about the R7 gate amendment's direction and strengthens its case: a
compile gate asserting staged artifacts unchanged catches eighteen, not one, and byte-identity
comes free. I have not cleaned it — `git checkout --` would destroy the evidence the CLAUDE.md
round is pricing. The dirt is the data.

## F. Channel audit (§13 / DOCS-SORT SOW-58 §3a)

All decisions, ruling-requests, and findings this session are filed in the SOW chain: **yes** —
this rev is the filing, with no exceptions. Nothing was decided in chat prose. The three items
that could have leaked (the (b) discrepancy, the EP 01 reading, the widened drift count) are
ledger entries above, each with the block-id and line-cited bytes a fresh Claude can re-run.

## RESUME POINTER

**State: HELD.** Nothing to build, nothing owed to Master, nothing owed to the operator's ears
or eyes. The matrix rule is merged (`30cddcff` in `origin/main`, `rc=0`); the density spine is
complete as designed; every rev-q ask is ruled and acknowledged here.

**The single trigger: EP 01 lands.** When the operator's briefed, budget-blind EP 01 compiles,
lint it **COLD** — no tuning first, no peeking at budgets, no authoring input from this stream —
and report what fires against the readings rev-q pre-registered and this rev freezes:

| reading | what it means |
|---|---|
| **fires** on content that reads fine | budgets are **wrong** — tune against the render, with real data |
| **fires** on genuinely cluttered content | the rule works — the gate-CLI's first honest proof, on real content |
| **does not fire** under ambitious authoring | budgets unreachable by design — tighten toward what good content uses |

Then, and only then, the gate-CLI increment re-prices against that outcome (Amendment 1 §2).
Do **not** build it before EP 01 cold-lints, whatever the as-issued title says (§C).

**Before you build on this rev:** the durability tripwire is `last_head_sow_repo: 597ee9e` and
`last_head_work_repo: 30cddcff` — confirm `origin/main` contains each from the matching worktree
before you trust a word above. Expect the work_worktree to be dirty with the 18 generated
artifacts of §E: that is recorded evidence, not your mess, and not yours to clean.

**Do not:** re-litigate (a), (b), or (c) — ruled. Rename the chain or jump to SOW-02 — that is
DS-5's migration act; sow-lint's `[b2-premigration]` WARN is expected and non-blocking. Chase
`002`/E305 (VOICE-CAST owns it), the SFX vault (RULING-008), or the bubble-density candidate
(sequenced behind SB fixes A/B).
