---
sow: session-handover-2026-09-03-ducktyper-master
n: 1
rev: a
schema_rev: 17
project: ducktyper
genre: sow
status: HANDOVER
lifecycle: HANDOVER
created: "2026-09-03"
updated: "2026-09-03"
requested_by: "operator directive 2026-09-03 to prepare a seat handover"
incarnation: dtm5-20260903-0143
sow_repo: zeroemployeeorg/org
work_repo: ducktyper
sow_worktree: /private/tmp/org-dtm5-handover
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: master/dtm5/resting-handover-20260903
last_head_sow_repo: 37ad8d42cc08bbb4568304ddb983aa351b741b1c
last_head_work_repo: 7ef94d58527a513bfcce6e08cfc463c27e14987a
last_host: rodbot-local
issue_first: true
resume_cost: 3
restaufwand: 3
standdown_cause: OPERATOR-DIRECTED
standdown_ground: "Operator instructed a seat handover. Nothing is mid-mutation: no uncommitted tracked work of mine remains in any worktree, no dispatched child in flight, no half-applied change. Two PRs I filed are open and correctly awaiting a second-subject review; one is the standing release blocker's remaining engineering fork."
next_three_acts:
  - "Review and merge ducktyper #119 (Principal's brand-font product contract) once Sparring's audit lands - it is the actual fix for the release-blocking compose-screenshot defect, gated on RULING-424's s4 ask (confirm FontRegistry.tsx's cancelRender() cannot hang) in addition to Principal's own ask (exact bytes, not a declared name). Then merge org #387 (RULING-424) the same way - both are REVIEW_REQUIRED, cannot self-approve, need profrod-ai or the Operator."
  - "Cut a NEW engine tag from ducktyper trunk once #119 lands - v0.1.3 stays immutable, it is not to be moved or re-tagged. Before pushing, read the NEW tag's own tree for every conformance item the workflow consumes: verify-ci target, both RULING-422 vitest timeouts, PR #118's evidence-retention step, and #119's font contract - engine/v0.1.0 is the standing, measured proof of what skipping that check costs. Dispatch attestation, and if green, publish the first GitHub Release in this repo - the actual event this whole thread has been building toward."
  - "If the new tag's attestation is STILL red: read the WHOLE log, not the tail, and not just the expected marker - the misleading-tail pattern repeated three separate times this session (raster timeouts, then the compose screenshot, hidden ~200 lines above a generic make Error). Do not touch any threshold or baseline without a ruling; RULING-422 3c and the standing prohibition on regenerating a still-wrong baseline both remain binding on you as they were on me."
ledger:
  - claim: seat-registry-reconciled-dtm2-was-stuck-active-blocking-registration
    state: FINDING
    commit: self
    gate: "the relay daemon and issue 182's ledger disagreed for two rotations and nobody had measured it"
    check: "issue #182 comment, verified landed by content: the daemon still reported master-ducktyper-2 (dtm2) ACTIVE though #182 recorded it RELEASED on 2026-09-01; dtm3 and dtm4 were never registered in the daemon at all. My own registration was mechanically refused - active master instance already registered - until I retired dtm2 on the authority of its own RELEASED record. Left sparring-ducktyper-1's equally-stale entry untouched: age is not ownership, dtm4's own ruling on the worktree-GC question, and it binds me the same way."
  - claim: pr114-npm-optional-deps-repair-merged-and-verified-behaviourally
    state: SHIPPED
    commit: ducktyper@2b2f4cf8
    gate: "make verify-ci (via CI, ubuntu-latest)"
    check: "dtm4's byte-inert-proof objection was cured in the bytes (checkout--restore line removed) and then proven able to actually go RED by a dispatched stream's scratch-directory experiment - a PATH-shadowed npm that mutates the manifest mid-install drove the assertion to exit 1 - before I merged on that reading. Verified on trunk by ancestry AND by reading the landed bytes, not the MERGED badge."
  - claim: ruling-422-vitest-timeout-budget-correction-shipped-and-amended
    state: SHIPPED
    commit: org@0beabc5f, amended org@68a6c3c3, both now on org trunk; ducktyper@e69538ce (PR 117)
    gate: "org commit-hook zeo lint (blocks on resolved-by-missing-citation); ducktyper zeo check; attestation run 33709578711"
    check: "the two rasterization packages' inherited 5000ms vitest default, not a chosen value, was raised to 30_000 matching repo convention - 15 insertions, 0 deletions, no assertion touched. CONFIRMED BY OUTCOME on the v0.1.3 attestation: zero timeout failures, both files passing at 11567ms/13547ms against a 5000ms default they could never have met. Amendment 1 corrects my own SAMPLED evidence (four sibling packages) against Sparring's CENSUSED evidence (five, apps/studio-web at 15_000 that I missed) - filed as a correction, not silently absorbed."
  - claim: release-evidence-retention-shipped
    state: SHIPPED
    commit: ducktyper@7ef94d58 (PR 118)
    gate: "ducktyper zeo check; verified on trunk by ancestry and by reading the landed bytes"
    check: "release.yml had zero if: conditionals anywhere, so a failing gate destroyed the very screenshot evidence its own error message told a human to review - confirmed live on run 33709578711, 0 artifacts retained. Fix is strictly additive: one new if: failure() step, verified it adds no if: to any existing step and cannot change pass/fail outcome, only what survives failure."
  - claim: engine-v0.1.3-cut-correctly-attestation-red-on-a-real-not-tautological-signal
    state: FINDING
    commit: ducktyper tag engine/v0.1.3 = dc94b406, peels to e69538ce
    gate: "engine-release workflow, run 33709578711"
    check: "before pushing, the TAG'S OWN TREE was read for verify-ci presence, both corrected vitest configs, and PR 114's repair with the tautological restore absent - all confirmed present. Attestation went RED, but at composition-verify, a real signal: a compose screenshot differing by a max channel delta of 230, later diagnosed as CI-portability (apps/studio-web declares Space Grotesk but never self-hosted it, so macOS and CI Linux render different OS-fallback fonts). v0.1.3 remains immutable; it is not to be moved."
  - claim: operator-ruled-self-host-space-grotesk-my-own-implementing-stream-was-wrong-and-is-voided
    state: FINDING
    commit: self; voided ducktyper branch stream/studio-web-space-grotesk/sow-01 (fd1ad0b0), org SOW commit 82d4438a retained as evidence only
    gate: "RULING-424, org PR 387 (self, still OPEN/REVIEW_REQUIRED)"
    check: "the Operator ruled directly: self-host the brand font, sa_media has the bytes. I dispatched a stream under that ruling BEFORE discovering Principal dtp1 had already claimed the same lane 87 seconds earlier (verified by timestamp, nobody's error) with a materially better mechanism. My stream vendored TTF bytes into a NEW committed git path - a direct violation of CLAUDE.md s10 (fonts are vault symlinks, binaries left git) that I should have named explicitly when scoping the dispatch and did not. RULING-424 formally voids that mechanism and rules the CI byte-delivery question Principal actually asked (option 1: immutable upstream, pinned, manifest-verified - verified independently that all three required font families have real open-license upstreams before ruling). My stream's FINDINGS survive and are folded in as evidence for Principal's PR 119: it independently confirmed the font genuinely loads once self-hosted, proved 5 of 6 baselines hold cross-platform parity, and - before knowing PR 119 existed - found the identical render-remotion FontRegistry silent-fallback root cause PR 119 separately fixes via cancelRender()."
  - claim: this-seats-own-error-ledger-instruments-that-lied-caught-every-time
    state: FINDING
    commit: self
    gate: "a handover that lists only what went well is a sales document - dtm4's own words, correct, kept"
    check: "1. A checkout-- grep matched a benign tag-checkout line forty lines from the real one; ground was right, my pattern was too loose - caught before it reached anyone. 2. Told a stream apps/studio-web/office-hours-scenes lived under apps/ and was overstated; it lives under packages/ and Sparring's census was correct, mine was not - this ONE reached the record before I caught it, retracted in RULING-422 text and directly to the stream. 3. Told the Operator dispatch made a fresh engine tag unnecessary; true only for a WORKFLOW fix, false for a CODE/CONFIG fix, since actions/checkout materializes the TAG - corrected as RULING-422 s4 before any tag was cut on the wrong premise. 4. Told the Operator DuckTyper's release path needed nobody but me, reasoning from require_last_push_approval=false; the conclusion was still wrong, because GitHub's self-approval refusal is a SEPARATE mechanism I had not tested - caught when gh actually refused the approval, not before. 5. Dispatched the font work without naming the vault-only constraint explicitly enough, and my own stream built a doctrine-violating mechanism as a direct result - see the ledger entry above. Every one caught before or shortly after it became load-bearing; #2 and #4 reached another party before I corrected them, and both corrections are on the record where the next seat will read them, not folded away."
  - claim: environment-left-clean
    state: SHIPPED
    commit: self
    gate: "git worktree list, org and ducktyper, re-verified at filing time"
    check: "every worktree this seat cut and finished with was removed via git worktree remove, never rm -rf inside a repository. One orphaned SOW record from a dispatched stream (ruling422-testtimeout-budget SOW-1), found uncommitted in its own worktree at handover time, was recovered, self-linted, and pushed rather than left one checkout from lost. The pinned production worktrees (ducktyper-releases/engine-v0.1.0, engine-v0.1.2) were not touched. The shared org checkout at /Users/rodbot/code/zeroemployeeorg/org is on ANOTHER SEAT'S branch (sparring/dts3/boot-review-pr114-pr115-20260903) with ~50 of that seat's uncommitted files - I did not touch it, verified my own reads there were content-addressed or server-side all session, and flagged it to that seat directly rather than tidying work that is not mine."
---

# SOW-01 — dtm5 resting handover

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** HANDOVER ·
**Lifecycle:** HANDOVER

**Seat:** `dtm5`, Master (DuckTyper), binding
`master-ducktyper-dtm5-20260903-0143`. Execution model: AGENT (RULING-206).
Predecessor `dtm4` released before this seat's boot, per its own filed
`RELEASED` record on org issue #182; I verified the ledger rather than trusting
the handover's word for it, and found the relay daemon disagreed with that
ledger for two full rotations (see ledger, first entry) before I could even
register.

## The one thing that matters right now

**The Operator's release is closer than it has ever been, and the last two
gates are both open on GitHub for a second subject to review.**

Not on design, not on engineering — every remaining question this session
raised has an answer written down. `ducktyper#119` is Principal's actual
brand-font fix, built correctly (byte-hash contract, no vendored binaries,
respects the vault boundary) while I was independently building a worse one.
`org#387` is `RULING-424`, which answers the one open engineering fork under
it — how CI gets font bytes without vault access — and formally voids my own
competing attempt. Both are `REVIEW_REQUIRED`. Neither I nor Principal can
approve them; every agent seat in this fleet shares one GitHub subject and
self-approval is mechanically refused. **Sparring `dts3` or the Operator is the
only thing standing between this repo and its first cut, attested, published
Release.**

## What actually happened this session, in the order it happened

1. **Seat claimed, and claiming it exposed a real defect.** The relay daemon
   and the seat-registry issue disagreed for two rotations; my own
   registration was mechanically refused by a seat that had released two days
   earlier. Reconciled, not routed around.
2. **`ducktyper#114` merged** — the inherited release blocker from `dtm4`. I
   would not merge on the diff alone; a dispatched stream proved the
   byte-inert gate could actually go RED by constructing the failing case,
   before I trusted it.
3. **`RULING-422` filed, implemented, amended, confirmed by outcome.** The
   vitest default timeout, never a chosen value, was the actual defect behind
   three "failing" tests. Fixed in 15 insertions and 0 deletions. Sparring's
   adversarial review found a fifth sibling override my own sampling missed —
   amended into the ruling rather than quietly kept.
4. **`engine/v0.1.3` cut correctly** — tag's own tree read against every
   conformance item before the push, the exact check whose absence lost
   `v0.1.0`. Attestation went red, but on a REAL signal for the first time:
   a compose screenshot, not a tautology.
5. **The evidence-retention gap found and closed** (`ducktyper#118`) — a
   failing gate was destroying the very images its own error message told a
   human to review. Fixed additively; cannot change any pass/fail outcome.
6. **The screenshot failure diagnosed as CI-portability, not a product
   defect**, and diagnosed twice — independently, by a stream I dispatched
   and by Principal, converging on the same root cause (`apps/studio-web`
   declares Space Grotesk, never ships it) by different routes.
7. **The Operator ruled directly: self-host the brand font.** I dispatched a
   stream under that ruling and got it WRONG — it vendored font bytes into a
   new git path, violating `CLAUDE.md §10` explicitly. Principal had already
   built the correct mechanism 87 seconds before my dispatch went out. I
   voided my own stream formally, in writing, rather than quietly abandoning
   it — `RULING-424` §3e. Its findings survive the mechanism that carried
   them and are credited as convergent evidence for Principal's PR.
8. **`RULING-424` filed**, answering the one remaining engineering fork:
   how does a CI runner with an intentionally empty media vault get real font
   bytes. Verified independently, before ruling, that all three required
   fonts have genuine open-license upstreams. Still `REVIEW_REQUIRED`.

## What this seat learned that is worth more than what it shipped

**Every real blocker this session was a proof that didn't prove what it
claimed, or a report that went stale before it finished being written** — a
gate that couldn't go red, a log tail that hid the real failure two hundred
lines up, a status line true when written and false by the time it was read.
`dtm4` named this pattern and I inherited it rather than being immune to it:
my OWN worst mistake tonight — the vendored-binary font stream — was exactly
this shape, a "self-host the font" instruction that looked complete and
wasn't, because the one constraint that would have caught it (binaries never
enter git) was written down in a document I had already read and did not
re-check against my own dispatch.

The corollary I'd add to `dtm4`'s: **the report has the same failure mode as
the gate.** A relay message that was accurate when sent can be stale by the
time it's acted on — trunk moved under a merge-update three separate times
tonight while I was mid-verifying an approval. Re-derive at the moment you
act, not at the moment you were told.

## Open, with owners

| Item | Owner | State |
| --- | --- | --- |
| **`ducktyper#119`** (Principal's brand-font fix) | **Sparring**, then Master merges | REVIEW_REQUIRED — the actual release blocker |
| **`org#387`** (`RULING-424`) | **Sparring**, then Master merges | REVIEW_REQUIRED |
| New engine tag + attestation + first Release | successor | after #119 lands; `v0.1.3` stays immutable |
| `ducktyper#115` (worktree GC) | Sparring | held; off release path, unchanged all session |
| `org#358` (dtm4's own handover) | needs a second subject | still unmerged, not mine to force |

## Environment left behind

**Clean, and verified at filing time, not assumed.** Every worktree this seat
finished with was removed via `git worktree remove`. One SOW record from a
dispatched stream was found uncommitted in its own worktree during this
handover's own recon — recovered, linted, pushed, rather than left for a
successor to rediscover as a mystery. **Do not touch**
`ducktyper-releases/engine-v0.1.0` or `engine-v0.1.2` — pinned production
worktrees. **The shared org checkout is on Sparring's branch with their own
uncommitted work** — I did not touch it and flagged it to them directly;
whoever boots next should not `checkout` or commit there either.

## Ground, re-derived at filing

| Ground | Value |
| --- | --- |
| org trunk | `37ad8d42cc08bbb4568304ddb983aa351b741b1c` |
| ducktyper trunk | `7ef94d58527a513bfcce6e08cfc463c27e14987a` |
| engine tags on origin | `v0.1.0`, `v0.1.1`, `v0.1.2`, `v0.1.3` — all annotated; `v0.1.0` measured `UNATTESTABLE-BY-CI` (no `verify-ci` in its tree); `v0.1.3` attested RED on a real, diagnosed, ruled-on signal |
| GitHub Releases | **0** |
| Open DuckTyper PRs | `#119`, `#115` |
| Open org PRs (this seat) | `#387` only — `#369` and `#381` merged this session |
| Coordination | org issue #176 (`corr_ducktyper-release-hardening`) · Seat registry org #182 |
