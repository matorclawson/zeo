---
sow: hud
project: ducktyper
rev: c
n: 3
schema_rev: 17
genre: sow
created: 2026-08-17
updated: 2026-08-17
supersedes: hud-SOW-2-archaeology-stub.md
status: FINDING
lifecycle: RECON
requested_by: hud-parent-agent
issue_first: true
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: ducktyper
work_worktree: /Users/rodbot/code/zeroemployeeorg/ducktyper
branch: main
last_host: matormini-01.local
last_head_sow_repo: 0567709543cd7c64b180158dd2cdc312484a7f69
last_head_work_repo: 0567709543cd7c64b180158dd2cdc312484a7f69
ledger:
  - claim: rev-q-merge-landed-on-main
    state: CONFIRMED
    commit: a56af679efac3a3f0d23e1fdd8584691112235b6
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git merge-base --is-ancestor a56af679 main && echo YES"
    gate: "git ancestry check"
  - claim: dailypost-chain-deleted-hazard-resolved
    state: CONFIRMED
    commit: 61562797517a0527c74012a5bd8e5cc26a5662d3
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git ls-files | grep -i DailyPost.tsx — zero hits; git grep -n getPostByDate,dailyPostSchema,DailyPostProps,DailyPostData — zero hits"
    gate: "git grep / git ls-files"
  - claim: dailyvideoschema-frozen-since-2026-07-05
    state: CONFIRMED
    commit: c8b5d0a25
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git blame -L 236,236 -- content-collections.ts"
    gate: "git blame"
  - claim: ls-fork-landed-and-consumed-schema
    state: CONFIRMED
    commit: 676924e9,5ec9b72f
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git merge-base --is-ancestor 676924e9 main && git merge-base --is-ancestor 5ec9b72f main"
    gate: "git ancestry check"
  - claim: twin-videoformat-union-now-unified
    state: CONFIRMED
    commit: self
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper && grep -n 'import type { VideoFormat }' packages/hud-sm-shorts/src/brand/formatTokens.ts && grep -n 'HUD_FORMATS, type VideoFormat' packages/hud-sm-shorts/src/registry.ts — both import from ./schemas/formats/index.ts, single source"
    gate: "grep"
  - claim: hud-9-hud-10-and-three-deferred-cuts-untouched
    state: CONFIRMED
    commit: self
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git log --all --oneline -i --grep='HUD-9\\|HUD-10\\|job-spotlight\\|shoutout' — zero hits; still runs under node not tsx (package.json:10)"
    gate: "git log / grep"
  - claim: unpushed-branch-resolved-by-consolidation
    state: CONFIRMED
    commit: self
    check: "cd /Users/rodbot/code/zeroemployeeorg/ducktyper && git rev-list --left-right --count main...origin/main → 0 0"
    gate: "git rev-list"
---

# RECON — `hud` status verification against current ducktyper repo state (round 3)

Per hud-SOW-2's HELD stub: this round re-verifies every open item from Rev Q's handover
(`sow-phase-hud-rev-q-handover.md`) against **current** `ducktyper` source, not chain prose.
Read in full before this round: `hud-SOW-2-archaeology-stub.md`, `hud-SOW-1-archaeology-recon.md`,
`sow-phase-hud-rev-q-handover.md` (all this dir). Scope per charter: recon/status-verification
only, no new building. `ducktyper` git left untouched (read-only throughout — no commits,
branches, or checkouts made this round).

**Sibling-seat safety:** `ps aux` showed four active `zeo-master` sessions, none touching `org`
or `ducktyper`; `git status --short` clean in both repos before and after this round.

---

## 1. Branch/commit disposition — Rev Q's pre-merge SHAs are stale by design, and the merge landed

Rev Q flagged its own SHAs (`a9825cfc`, `46c7a3a3`, `75b1852f`, `191879e4`, `987f0455`) as
**pre-merge anchors** on a local worktree, expected to be rewritten by the actual multi-stream
merge (`sow-phase-hud-rev-q-handover.md:1`: "every divergence number here is stale on arrival").
None of those short SHAs exist as objects in the current `ducktyper` repo — expected, not a loss.

**What does exist, found by commit-message content rather than SHA:**
- `1d9c73b2` "feat(hud): add announcement video format (HUD-8a-format)"
- `61562797` "refactor(hud): retire dead DailyPost chain (HUD-8a-retire)"
- `a56af679` "Merge phase-hud (format-repatriation) into feat/54-arxiv" (merges `d2b2f7a7` +
  `61562797`) — dated 2026-06-26 05:53:23+01:00. Its own message states the merge already
  performed the exact hazard check Rev Q asked the next session to do: "delete/modify checked
  safe against merge-base e2388da0 (integration never modified those paths)."

All three (`1d9c73b2`, `61562797`, `a56af679`) are confirmed ancestors of current `main`
(`git merge-base --is-ancestor <sha> main`). `main` is exactly in sync with `origin/main`
(`git rev-list --left-right --count main...origin/main` → `0 0`) — **the "~6 ahead, unpushed"
branch Rev Q flagged is resolved**: the working branch (`feat/hud-format-repatriation`) no longer
exists as a live branch (deleted post-merge, consistent with a fleet-wide branch consolidation
dated 2026-08-16 that produced the `archive/*` tag set found this round). Nothing is lost or
sitting stale — it landed and was cleaned up.

**Conclusion: the Rev Q merge landed on main. No branch/commit archaeology gap remains.**

---

## 2. DailyVideoSchema freeze status — THE llmals-ls-BLOCKING FINDING

**File+line:** `/Users/rodbot/code/zeroemployeeorg/ducktyper/content-collections.ts:236`

```
const DailyVideoSchema  = z.discriminatedUnion("format", [ToolOfTheDayVideo, FeatureUpdateVideo,
  CommunityDigestVideo, ArticleSpotlightVideo, QuickTipVideo, ConceptOfTheDayVideo,
  AnnouncementVideo, TweetSpotlightVideo]);
```

`git blame -L 236,236 -- content-collections.ts` → last touched by commit `c8b5d0a25`
("tweet-spotlight: one tweet-card source, two renders (HUD + newsletter)"), dated
**2026-07-05 22:08:17 -0700**. No commit has touched this line since — six weeks stable as of
this round (2026-08-17). `AnnouncementVideo` (HUD-8a) is present; `TweetSpotlightVideo` was added
by a **different, non-HUD stream** after HUD's own chain ended (not HUD-8b/8c — no
`job-spotlight`/`shoutout` variant exists anywhere in the repo, see §4).

**This is stronger than "frozen" — it is frozen-and-already-consumed downstream:**
- `packages/content-lint/src/checkers/collection.ts` and `packages/content-lint/src/checkers/zodMap.ts`
  both import and validate against `DailyVideoSchema` as a stable contract.
- The LS-fork itself (see §3) built its `SuggestionProvider` seam against this schema and is
  merged to `main`.

**Direct answer to llmals-ls's blocking gate** (`llmals-ls-SOW-01-archaeology-recon.md:144`, gate
text per `llmals-ls-SOW-02-archaeology-stub.md:27`: "HUD's DailyVideoSchema freeze... nothing in
the repo shows any of the three has fired since"): **the freeze has fired.** `DailyVideoSchema`
has been stable, unmodified, and actively depended-upon by downstream consumers (including LS's
own merged work) since 2026-07-05. This gate should read closed, not open, as of current repo
state. llmals-ls's own recon predates this verification — its archaeology (dated with the same
2026-08-16 session) evidently did not check this file directly against live bytes.

---

## 3. LS-fork — fired AND landed (Rev Q's "unconfirmed cross-stream dependency" is resolved)

Rev Q left this open (`:94`): "confirm Phase LS forked `feat/hud-ls`... If not yet done, this is
overdue." Found via `git fsck --unreachable` → two archive tags surfaced (branch consolidation
housekeeping, not data loss):

- `archive/feat-llmals-hud` (tip `9a064d04`, tagged "before branch consolidation 2026-08-16") —
  **is** an ancestor of current `main` (`merge-base` of the tag and `main` equals the tag's own
  tip). This is the org's current name for what Rev Q calls `feat/hud-ls` (naming drift; same
  lineage — its tip descends from HUD-8a `1d9c73b2`, confirmed by
  `git merge-base --is-ancestor 1d9c73b2 <tag>`).
- Two merge commits carry it into `main`: `676924e9` ("merge llmals-hud hudSuggestionProvider
  ... gate-green both-mirrors-verified", 2026-07-12) and `5ec9b72f` ("merge feat llmals hud
  landing the tweet spotlight e2 render proof ... per ruling 058", 2026-07-22). Both confirmed
  `main` ancestors.
- A second, unrelated tag `archive/held-ls-notation` (tip `da400878`, dated 2026-06-18, predates
  HUD-8a) is explicitly **NOT** merged into `main` — this is a deliberately-parked side branch,
  distinct from the mainline LS-fork; do not conflate the two when reading `git fsck` output.

**Conclusion: the LS-fork not only fired, it landed and is stable on main.** This closes Rev Q's
open item `:94` outright — no further action needed from HUD's side.

---

## 4. DailyPost-chain merge hazard — VERIFIED RESOLVED, exactly as the merge commit claims

Rev Q named one live hazard at handover (`:83-89`): integ `feat/54-arxiv` might still carry the
three files HUD-8a-retire deleted (`DailyPost.tsx`, `DailyPost.schema.ts`, `data/posts.ts`),
producing a delete/modify conflict if another stream had touched them since merge-base `e2388da0`.

Checked directly against current tree:
- `git ls-files | grep -i DailyPost` → **zero hits** for the three retired files. Confirmed gone.
- `git grep -n -E "getPostByDate|dailyPostSchema|DailyPostProps|DailyPostData"` (the four retired
  identifiers named in `61562797`'s own commit message) → **zero hits** anywhere in the tree. Not
  silently resurrected.
- Remaining `git grep -il "DailyPost"` hits (12 files: `apps/studio-web/src/server/dailies.ts`,
  `packages/image/src/cli/commands/generateVideoCover.ts`, etc.) are the same legitimate
  substring-sharers Rev O/P/Q already named and explicitly excluded from the deletion scope
  (`loadDailyPost`/`saveDailyPost` via `content-collections`, independent of the retired chain).
- `e2388da0` (the merge-base Rev Q cited) is a real, confirmed ancestor of current `main`.

**Conclusion: the hazard resolved clean, as the merge commit `a56af679` asserted at the time**
("delete/modify checked safe against merge-base e2388da0"). No re-retirement needed — Rev Q's
own contingency ("if they're back, re-retire them") does not apply.

---

## 5. HUD-9 / HUD-10 and the three deferred cuts — all still untouched, exactly as left

**HUD-9 (audio) / HUD-10 (boundary guards):** `git log --all --oneline -i --grep='HUD-9\|HUD-10\|job-spotlight\|shoutout'`
across every branch and tag → **zero hits**. No `job-spotlight`/`shoutout` format variant exists
in `DailyVideoSchema`, `HUD_FORMATS`, or any template directory. HUD-8b and HUD-8c (the two format
cuts Rev Q ordered before 9/10) are **also** untouched — the chain did not progress past HUD-8a at
all in the five-plus weeks since Rev Q. Untouched, not partially built.

**Three previously-deferred cuts, checked individually:**

1. **HUD-5.1b (secondary-text contrast over the living-bg floor scrim) — still unbuilt.** The
   HUD-5.1a floor scrim itself is present and commented in place
   (`packages/hud-sm-shorts/src/brand/VideoShell.tsx:288`, "L1.5: Floor scrim (HUD-5.1)"), but no
   context provider or mechanism for darkening secondary text against it exists — searched for
   `TextContrastContext`/`ScrimContext`/`useScrim`/a contrast-provider pattern, zero hits.
2. **HUD-positioning-engine — still unbuilt.** No `positioning-engine`/`measure-and-fit`/
   `measureAndFit` identifier anywhere in the repo (`git grep`, zero hits). Templates still pin
   content with fixed `marginTop`/`padTop` as Rev Q described.
3. **extract-post zod-validation gate — still blocked on the exact same precondition.**
   `packages/hud-sm-shorts/package.json:10`: `"still": "node ./src/render/still.mjs"` — still runs
   under plain `node`, not `tsx`, confirmed unchanged. `extract-post.mjs` has no
   `VideoPropsSchema`/`safeParse` import (checked directly, zero hits). The still-to-tsx
   unification cut Rev Q named as the unblock was never scheduled or executed.

**One loose end from Rev Q's Part 2, resolved separately:** the `.gitignore` scratch-ignore lines
(`.hud51-floorscrim.applied`, `.hud6-motion.applied`, `*-bak`, `.sp2-gates/`) are present and
committed in current `.gitignore` (confirmed no longer showing as ` M .gitignore`).

---

## 6. What this leaves as charter for a follow-up round

Per this round's explicit scope (recon/verification only), the following is real, scoped,
un-started work — not attempted this round:

- **HUD-8b (`job-spotlight`) and HUD-8c (`shoutout`)** — the two format cuts Rev Q ordered before
  audio/guards. Full cut each: schema variant + template + 7-table extension (per Rev Q Part 4's
  own inventory) + sample post + gate. Design decision needed per cut: field shape, accent hex,
  motion signature — same shape as HUD-8a, non-trivial, not attempted here.
- **HUD-9 (audio)** and **HUD-10 (boundary guards / lint freeze)** — both entirely unbuilt,
  ordered after 8b/8c per Rev Q's own sequencing; no design work exists to re-verify yet.
- **HUD-5.1b (contrast-over-scrim)** — needs a design decision (context-provider mechanism +
  which tokens darken) before it's buildable; not trivial, correctly still deferred.
- **HUD-positioning-engine** — explicitly flagged by Rev Q as its own primitive, not a bolt-on;
  needs a design pass on the measure-and-fit contract before any cut. Not trivial.
- **extract-post zod-validation gate** — blocked on "unify still→tsx first," itself an unscheduled
  cut with its own render-verify surface (per Rev Q Part 3). This is the one genuinely new
  sub-scope worth naming explicitly: nobody has yet scoped *what* the still→tsx unification cut
  actually requires (i.e., whether `still.mjs`'s remaining `node`-only surface can move to `tsx`
  without behavior change). A future round should recon that specifically before attempting the
  zod gate.

None of the above was attempted this round — none of it qualified as "trivial, already resolved,
just needs confirming." Everything in §§1–4 (branch/merge status, the DailyPost hazard, the
LS-fork, the DailyVideoSchema freeze) DID so qualify, and is reported closed above.

---

## Genre and status

RECON, not HANDOVER: unlike Rev Q, this round closes every item it was chartered to check
(branch/merge status, DailyPost hazard, LS-fork, DailyVideoSchema freeze) with a CONFIRMED
verdict against live bytes — nothing here is a resume-pointer. The five items in §6 remain
genuinely open and are named as the next round's charter, per this round's explicit instruction
not to attempt them. `status: FINDING` (not HELD): this document does not hand off a live,
in-flight state — it hands off a clean, verified status board plus a scoped next-round charter.
