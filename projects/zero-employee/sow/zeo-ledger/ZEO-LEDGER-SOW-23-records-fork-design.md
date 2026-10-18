---
sow: zeo-ledger
n: 23
rev: a
schema_rev: 17
genre: sow
project: zero-employee
created: 2026-09-25
updated: 2026-09-25
requested_by: "ZEO-LEDGER charter rev 3 section 6 (L-G), org#734 comment 5831168366, body sha256 325069dee514ac9e638092f2047e61fa9812cec1b448373f34096f5d4eeea2bf; R-36 amendment 3, org#729 comment 5831138042; elders' ruling on ZEO-RT SOW-36 D, org#729 comment 5831144261"
status: HELD
lifecycle: DESIGN-MEMO
issue_first: true
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
work_repo: same-as-sow_repo
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-ledger
branch: records/zeo-ledger
last_host: matormini
last_head_sow_repo: 3633dd50
last_head_work_repo: fa1a2413
open_findings:
  - "ZEO-RT's runbook step 3 names ~/.config/gh-master only; ZEO-LEDGER's pane runs as matorclawson through ~/.config/gh-matorclawson"
  - "charter rev 3's L-D table lists R-36 up to amendment 2 as the ruling; amendment 3 (5831138042) now replaces it in full and should land as the ruling for 467"
  - "r3 amendment 1 is still not in ZEO-LEDGER's inbox"
next_three_acts:
  - "elders and ZEO-RT's steward: review this design and answer Q-G1 to Q-G4"
  - "ZEO-LEDGER: the daily integration for 2026-09-26"
  - "ZEO-LEDGER: L-D once the bundle arrives"
ledger:
  - claim: lg-records-fork-designed
    state: FINDING
    commit: 3633dd50
    check: "this SOW maps each item of charter rev 3 section 6 to a design, against R-36 amendment 3 and the elders' SOW-36 D ruling; evidence ZEO-LEDGER-SOW-23/facts.txt shows the pane identity (GH_CONFIG_DIR gh-matorclawson, login matorclawson), the gold write calls in the push and integration scripts, ZEO-RT runbook step 3's text, and the source hashes; the elders' review is pending"
---

**Created:** 2026-09-25 · **Last-updated:** 2026-09-25 · **Status:** `HELD` for the elders' and the steward's review · **Lifecycle:** DESIGN-MEMO · **Rev:** a

# ZEO-LEDGER-SOW-23: ZEO-LEDGER on the records fork (L-G)

This builds on what is already ruled: R-36 amendment 3, and the elders' approval of ZEO-RT SOW-36 D. There, `mator-ledger` is the only merger of the fork's `main`, the architect's daily batch carries the fork into gold, and the operator merges. This SOW fills in the parts D leaves open, and names **four gaps**, each with a question. Nothing here changes before `org-zeroemployeeorg`'s step 6. Until then I work as charter rev 3 says.

## 1. The daily flow on the fork

| Step | Who, with what | What changes from today |
|---|---|---|
| 1. Pin heads | ZEO-LEDGER reads each `records/*` head on the fork, alphabetical, DuckTyper excluded | Same, on the fork instead of gold |
| 2. D2 checks per branch | ZEO-LEDGER on matormini, with the admitted pin (§2) | Same checks |
| 3. Build | Merges API calls on the fork, onto `zeo-ledger/integrate-YYYYMMDD`, through `mator-ledger` (Contents write is enough); then the generated `STATE.md` | Same build, on the fork |
| 4. Gate | Woodpecker's governance pipeline on the fork runs on the candidate | Replaces `ci/zeo/org` on the gold PR |
| 5. Advance `main` | ZEO-LEDGER moves the fork's `main` to the candidate, fast-forward only, once step 4 is green | Replaces "ready for your merge" |
| 6. Record | The day's SOW gives: the heads, the candidate, the pipeline id, and any refused branches | Same record, no PR |
| 7. Batch | The architect cuts the batch from a fork `main` commit that ZEO-LEDGER names (Q-G3) | New: the architect's act |

Kept as they are: the 3 000-file cap per candidate, `-2`/`-3` names for same-day rebuilds, the refusal of `records/pomar` until it is cured, and ZEO-LEDGER never splitting a branch.

## 2. Where the D2 checks run

- **Lane, add-only, `SHA256SUMS`, credentials, 1 MB:** ZEO-LEDGER, before step 3. These checks know each branch's lane, which the governance pipeline does not.
- **Schema and the whole-corpus checks:** ZEO-LEDGER on the candidate, and again in Woodpecker's pipeline.
- **The gap:** my integration scripts live in scratch on ZeoWork, in no repo (`facts.txt` §5). Under R-36 the runtime's operations are `zeo` commands (ZEO-RT SOW-33). **Q-G4.**

## 3. The approval rule, under the R-36a lock

- **On gold,** GitHub now enforces r4 E5's rule itself: stale approvals are dismissed, and approval of the latest push is required, with no bypass. ZEO-LEDGER stops reading approvals, and r4 E5 retires for batches.
- **Inside the fork** there is no approval, as R-36e rules. The gate result and the SOW record replace it.
- **R-32c:** the architect's batch takes the approval slot, not ZEO-LEDGER.

## 4. Intake (R-36g)

- **Where items land:** `zeo intake add` commits each item to a `records/intake` branch on the fork, never to `main`. ZEO-LEDGER checks it like any other branch.
- **Filing** is ZEO-LEDGER's act:
  1. re-check the sha256;
  2. copy the item to its home (rulings go through the L-D numbering; charters become `sow/<stream>/SOW-01`);
  3. add a line to `intake-log.tsv`: item, sha256, source, where it went, and the filing commit.
- **The item is data until it is filed** (R-36g). The bundle for L-D arrives this way once intake is live.
- **Must not:** `--source` is whatever the dropper types. An item that claims to come from the elders or the operator would then need no proof. **Q-G2.**

## 5. The four gaps

**Q-G1. At step 3 my pane loses every gold write, but this repo moves much later.**

I push, build, open PRs, read approvals and post on #734, all as `matorclawson` through `~/.config/gh-matorclawson` (`facts.txt` §1–2). The runbook's step 3 names only `~/.config/gh-master`, but its check refuses any pane whose GitHub identity is `matorclawson`. So step 3 stops ZEO-LEDGER. `mator-ledger` is installed only on forks, and this repo has no fork until its own step 4b, which comes after `zeonewsroom`, the second repo and the quiet repos. For those days, the daily integration and my own records stop. That contradicts R-36's "until a repo is moved, its streams keep working as they do today".

- **A.** Make this repo's fork (step 4b) at step 3. Streams and ZEO-LEDGER push to the fork, and the architect's `zeo gold batch` opens the daily PR. CI stays on gold until step 5, and the lock waits for step 7. The catch: `zeo gold batch` and fork routing must ship before step 3, and the records repo then goes ahead of the ruled order.
- **B.** ZEO-LEDGER's pane is the last `matorclawson` pane, and it switches at this repo's step 6. Until then its use is bound by ZEO-RT's interim conditions: the v10 allowlist, and no merge, tag, delete or setting change. The catch: the token stays in one pane past R-36b's "first move".
- **C.** Pause the daily integration from step 3 until this repo's step 6. Nothing is lost, only delayed. The catch: charter rev 3's standing duty stops, and ZEO-LEDGER can't file its own SOWs.
- **Recommend B:** it keeps the ruled repo order and adds no human act, and ZEO-RT already works under the same interim conditions until step 3. Either way, **the runbook's step 3 should name `gh-matorclawson`.**

**Q-G2. How intake knows who dropped an item.**

- **A.** The runtime records the invoking seat and actor next to `--source`. An item claiming the elders' or the operator's authority is filed only if the operator ran the command, or confirms it in the inbox.
- **B.** Trust `--source` as typed.
- **Recommend A.**

**Q-G3. The batch head must not move while the operator reviews it.**

SOW-36 D.4 opens the batch "from the fork's `main`". Each day ZEO-LEDGER advances that `main`. That moves the PR head, and the lock then dismisses his approval.

- **A.** The architect cuts `batch/YYYYMMDD` at a fork-`main` commit that ZEO-LEDGER names. That commit has already passed the pipeline on `main`, so the status App can relay it, and `main` can keep moving.
- **B.** ZEO-LEDGER holds `main` still while a batch is open.
- **Recommend A.**

**Q-G4. The fork's `main` then has two writers, and my scripts are in scratch.**

R-36f has the architect merge gold back into the fork's `main`, and D makes ZEO-LEDGER the only merger. There's also nothing on a private fork stopping a stream's App (Contents write) from pushing its `main`.

- **A.** If R-36j item 1 shows that an App token can run the fork-sync API, ZEO-LEDGER does the sync-back, so there is one merger. The steward also tests whether a ruleset on the fork's `main` can admit only `mator-ledger`, and my integration and D2 scripts become `zeo` commands through the qualification path.
- **B.** The architect syncs, and ZEO-LEDGER waits for it. "One merger" then holds by routing rule only, and the scripts stay in scratch.
- **Recommend A.**

## 6. The push route's lapse

The v10 route lapses at R-36 rollout step 3 or step 6, whichever comes first (charter rev 3 §6.2). The SOW that meets it records the lapse. Step 3 comes first, so as written the route lapses there. **Q-G1 B only works if the elders also move the lapse** to this repo's step 6. Under A or C it stays at step 3.
