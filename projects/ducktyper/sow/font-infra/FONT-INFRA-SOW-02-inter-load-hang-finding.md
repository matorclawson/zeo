---
sow: font-infra
project: ducktyper
rev: b
n: 2
schema_rev: 12
created: 2026-07-13
updated: 2026-07-13
supersedes: a
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-font-infra
branch: fix/tweetspotlight-inter-fonts
last_host: riverar
last_head_sow_repo: 11efb3537a68cb705603fc8dce905aa4d992acfa
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180
issue_first: true
# FINDING. The charter blocker (delayRender "loading Inter for tweet card" times out,
# full HUD render aborts) REPRODUCES on a fresh worktree off current origin/main. But the
# charter's STATED CAUSE ("staticFile points at nonexistent files") is FALSIFIED: the Inter
# TTFs exist, are reachable, and hash-match the manifest; the .catch never fired, so
# FontFace.load() HANGS, it does not reject. Real cause: module-scope delayRender + raw
# FontFace load that never settles in Remotion's Puppeteer render env despite present fonts.
# The charter's three candidate fixes all target the (disproven) missing-file cause and
# would NOT fix this. Correct fix edits COMPONENT RENDER LOGIC (adopt @remotion/fonts /
# @remotion/google-fonts — already a declared dep — or a per-frame-safe in-component load),
# which is outside the charter's "font infrastructure" scope. ESCALATING to Master for a
# scope ruling before building (§7 corrected-scope, §D fork). No code landed.
ledger:
  - claim: "charter-blocker-reproduces — the full HUD render aborts on the tweet-card font delayRender timeout, on a fresh worktree off current origin/main (676924e9)"
    state: FINDING
    commit: 11efb3537a68cb705603fc8dce905aa4d992acfa
    check: "make hud-sm-shorts-render post=2026-07-04 format=9x16 quality=social -> ABORTS at frame 530/1558 with 'delayRender(\"loading Inter for tweet card\") not cleared after 28000ms'; make exit=2, no mp4. BEHAVIOR (the render aborts), captured full-log at /tmp/fi-render17.log:590."
    gate: "make hud-sm-shorts-render (render is the verdict, not file-presence)"
  - claim: "charter-cause-falsified — the missing-file cause is disproven; FontFace.load() hangs (never rejects) on files that exist, are reachable, and hash-match the manifest"
    state: FINDING
    commit: 11efb3537a68cb705603fc8dce905aa4d992acfa
    check: "grep -i 'fall back to serif|failed to load' /tmp/fi-render17.log -> EMPTY (rc=1): the .catch NEVER fired, so the promise HUNG, did not reject. Corroborated: shasum of packages/hud-sm-shorts/public/fonts/Inter-{Regular,Bold}.ttf == fonts.manifest pins (ed89da58…, 09563491…); the dir-level symlink resolves both. Present files cannot be the missing-file cause."
    gate: "none — this is a recon observation (behavior of the load path), proven by the absent-catch + hash-match, not a landed change"
---

# FONT-INFRA SOW-02 — TweetSpotlight Inter load HANGS (not missing) — RECON FINDING + scope escalation

> **Supersedes SOW-01 (the DRAFT charter, rev a).** The charter correctly identified a
> real blocker and correctly scoped it away from LLMaLS-HUD/ARCH-SEP. This finding confirms
> the blocker reproduces — and falsifies the charter's *stated cause*, which redirects the
> fix out of the charter's "font infrastructure" scope and into component render logic.
> That scope change is Master's ruling, not mine (§7, §D) — hence FINDING + escalation,
> no code landed.

## A. What reproduces (byte-grounded)
Fresh worktree `sovereignagents-font-infra` off live `origin/main` = `676924e9` (verified
ancestor, FI-PROV-02), full provision ritual green, baseline `make verify` **green**
(FI-PROV-10 — attributable-clean base). Render of the existing tweet-spotlight fixture:

```
make hud-sm-shorts-render post=2026-07-04 format=9x16 quality=social
→ Rendered 1..530/1558, then:
  An error occurred while rendering frame 530:
  Error  A delayRender() "loading Inter for tweet card" was called but not
         cleared after 28000ms.
  make exit=2, no mp4.   (/tmp/fi-render17.log:589-590)
```

The charter's failure mode is REAL and reproduces. `post=2026-07-04` is the
`tweet-spotlight`-format fixture (`content/daily-posts/2026-07-04-fixture-tweet-spotlight-karpathy.md`,
resolver keys on the post's `.date` field, FI-RECON-14/15) — it exercises the exact
TweetSpotlight component the charter named. The 07-12 render-proof post is not on main yet
(lives on the llmals-hud worktree pre-rebase); the committed fixture is a strictly more
conservative input and the claim is post-agnostic (it is about the font-load path, not the
post content).

## B. What is FALSIFIED — the charter's stated cause
Charter §A asserted: *"staticFile points at nonexistent files, FontFace.load never settles."*
The **nonexistent-files** half is disproven on current main:

1. **The plain TTFs exist and are reachable.** `find $SA_MEDIA_ROOT/fonts -iname 'Inter*'`
   (FI-PROV-06) shows `Inter-Regular.ttf` (325388 B, Jul 6) and `Inter-Bold.ttf` (330508 B,
   Jul 6) present **alongside** the optical-split faces. The dir-level symlink
   `packages/hud-sm-shorts/public/fonts -> $SA_MEDIA_ROOT/fonts` resolves both (FI-RECON-07 [2]).
2. **They are integrity-verified.** `shasum -a 256` of both == the `fonts.manifest` pins
   byte-for-byte (`ed89da58…` / `09563491…`, FI-RECON-08) — present AND correct, not corrupt.
3. **The load HANGS, it does not REJECT.** This is the load-bearing discriminator.
   TweetSpotlight's `.catch` (TweetSpotlight.tsx:59-63) logs `"Inter failed to load — card
   will fall back to serif"` and calls `continueRender` on rejection. That message is
   **ABSENT** from the full render log (`grep -i 'fall back to serif|failed to load'
   /tmp/fi-render17.log` → EMPTY, rc=1, FI-RECON-18 [1]). A missing/404 file would REJECT
   and fire the catch. It did not fire → `FontFace.load()` never settled → the promise
   **hung**. No 404 / `net::` / `ERR_` anywhere in the log (FI-RECON-18 [2]).

**Why SOW-11 saw "optical-split only":** history shows `c516ca70 "C1: link-fonts also links
hud Inter Regular/Bold from the vault"` then `8f2c0a88 "C2: fonts centralized to the media
vault — manifest + doctor pin integrity"` (FI-RECON-07 [5]). SOW-11's recon predated C1/C2
or ran under the retired per-file scaffold (the make output notes "C1's per-file scaffold
retired"), when plain Inter was genuinely unreachable. On current main it is present — so
the vault is no longer the problem, and the bug survived the vault fix because the vault was
never the whole cause.

## C. The real cause (hypothesis, evidenced — falsification stated)
**Hypothesis:** the load is a **module-scope side effect** (TweetSpotlight.tsx:49,
`if (typeof document !== "undefined") { const handle = delayRender(...) ... }`) using the
raw browser `FontFace` API. In Remotion's Puppeteer render environment this does not settle:
the `delayRender` handle is created once at bundle evaluation (its 28s clock starts ~18s
before frame 530, where the card mounts), and `FontFace.load()` against a `staticFile` URL
behaves differently headless than in the dev/browser context.

- **Direct evidence:** 530 frames render fine (files reachable); timeout is on the *named*
  handle; `.catch` never fired (hang, not reject); the load block is module-scope (:49).
- **What would prove it WRONG:** if the catch *had* fired (it did not) → would be a
  fetch/URL problem, not a settle problem. If moving the load in-component + Remotion-native
  still hangs → the mechanism is elsewhere (staticFile URL resolution under the render
  server itself). This is the confirming experiment, deferred until Master rules scope.
- **Blind spot (named, not yet closed):** I have not traced the exact bundle-eval timing of
  the module-scope handle vs. frame-530 mount, nor confirmed the render server serves
  `staticFile("fonts/…")` at the URL FontFace requests. Both are cheap to close *once the
  fix scope is ruled* — closing them now would be building against an unruled scope.

**`@remotion/google-fonts` is already a declared dependency** (`packages/hud-sm-shorts/package.json:19`,
FI-RECON-18 [5]) — the Remotion-native font path exists in the tree already; the fix likely
*removes* the hand-rolled FontFace block rather than adding infrastructure.

## D. Why this is an ESCALATION, not a build — the scope fork for Master
The charter scoped this as **render-pipeline font infrastructure** and offered three
candidate fixes: (1) add plain Inter to vault+manifest, (2) repoint to optical-split faces,
(3) a shared font-registry resolution. **All three target the missing-file cause and would
leave this bug intact** — the files are already present; nothing to add, repoint, or
resolve fixes a promise that hangs on files it can already reach.

The fix the bytes point to edits **`packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx`
component render logic** — swap the module-scope `delayRender`+`FontFace` for the
Remotion-native `@remotion/fonts`/`@remotion/google-fonts` load (or a per-frame-safe
in-component load with a properly-scoped handle). That is:
- **Outside the charter's stated scope** ("font infrastructure" — vault/manifest/link), and
- **Inside a component near LLMaLS-HUD and ARCH-SEP-4's surfaces** — the charter explicitly
  fenced this stream OFF the color-descriptor surface, and a component-logic edit is closer
  to that fence than the infra edit the charter imagined.

Per §7 (corrected-scope is Master's ruling, "SPLIT RECOMMENDED / escalate — never a
unilateral scope act") and §3 (assumption-delta: the cause changed, so the architectural
shape changed — do not glue a fix against the old cause), **I stop here and hand Master the
fork:**

> **Fork for Master.** The charter's infra fix targets a falsified cause. The real fix is a
> component-logic change in `TweetSpotlight.tsx` (Remotion-native font load). Options:
> **(a)** re-scope THIS stream to the component fix (fastest — I have the diagnosis and the
> worktree); **(b)** hand the component fix to LLMaLS-HUD or a component-owning stream and
> close font-infra as a completed recon; **(c)** something else. My lean: **(a)** — the
> component fix is small, self-contained, and I hold the byte-grounded diagnosis; but the
> scope call and the "does this touch ARCH-SEP's fence" judgment are yours.

## E. What did NOT happen (honesty ledger)
- **No code landed.** This is a recon finding; the branch `fix/tweetspotlight-inter-fonts`
  holds only the provision (worktree/.env/links) — zero source edits.
- **My recon lean was FALSIFIED and I am recording it as such.** Early recon (FI-RECON-07/08)
  leaned "already fixed by C1/C2 on main, the render will pass." The render (FI-RENDER-16/17)
  ruled against that lean — it aborts. Pre-registering both branches is why the falsification
  was clean; the render was the verdict and it overrode my prior.
- **One self-caught block bug:** FI-RENDER-16's exit line printed `EXIT 0` falsely — I wrote
  bash `${PIPESTATUS[0]}` in a zsh shell (the var is lowercase `pipestatus`), so it fell
  through to `tail`'s exit. The `make: *** Error 1` in the log was the ground truth; the
  instrument lied and I corrected to a redirect-to-file (FI-RENDER-17, honest `$?`). Banked:
  no bash-ism pipe-status reads in zsh blocks.

## F. Governance drift flagged (not designed around)
The SOW-authoring skill declares "Teaches CLAUDE.md Rev 11 · synced 2026-07-11" while
canonical CLAUDE.md is at **Rev 12**. By the skill's own staleness line it is STALE-SCHEMA.
The Rev 12 deltas (self-lint-before-file, §CHANNEL-DISCIPLINE, governance-docs-first) are
procedural and honored here; the schema *fields* are unchanged Rev 11→12, so authoring
against the skill's field guidance is still correct. Flagged for DOCS-SORT/Master to re-sync
the skill header — the §13 currency disease in the currency-enforcer's own corpus, which is
exactly the "governance-docs-first" case Rev 12 added.

## G. Resume pointer
Cursor **FONT-INFRA-SOW-02** (FINDING, awaiting Master's scope ruling — §D fork). State:
- Worktree `sovereignagents-font-infra` @ `676924e9`, branch `fix/tweetspotlight-inter-fonts`,
  provisioned + baseline-green, **zero source edits**.
- Diagnosis byte-locked: font files present+reachable+hash-correct; `FontFace.load()` hangs
  (catch never fires); module-scope `delayRender` in `TweetSpotlight.tsx:49` is the suspected
  mechanism; `@remotion/google-fonts` already a dep.
- **Next action is Master's ruling on the §D fork**, not a build. On ruling (a): confirm the
  module-scope-timing blind spot, swap to Remotion-native font load, re-render post=2026-07-04
  and prove it clears frame 530 (rc=0, mp4) — THAT render is the SHIPPED gate. On ruling (b):
  hand the diagnosis to the component owner, close font-infra.
- LLMaLS-HUD SOW-11 remains blocked; the unblock is a **component** fix, not vault/manifest.

FONT-INFRA-SOW-02
