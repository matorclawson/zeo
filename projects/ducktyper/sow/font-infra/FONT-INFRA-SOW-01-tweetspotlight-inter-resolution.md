---
sow: font-infra
project: ducktyper
rev: a
created: 2026-07-12
updated: 2026-07-12
supersedes: none
schema_rev: 12
status: DRAFT
lifecycle: DESIGN-MEMO
sow_repo: sovereignagents-sows
sow_worktree: /Users/riverar/repos/profrodai/sovereignagents/sovereignagents-sows
work_repo: sovereignagents-platform
work_worktree: TBD-provision-fresh-off-origin-main
branch: fix/tweetspotlight-inter-fonts
last_host: riverar
last_head_work_repo: 676924e902fe4b44ee008954a2fbca3e9be41180
issue_first: true
# CHARTER. A fresh Claude fixes the TweetSpotlight Inter font-load bug that blocks the
# full HUD render (LLMaLS-HUD SOW-11 found it, byte-grounded; NOT their scope, NOT
# ARCH-SEP-4's color scope — it is render-pipeline font infrastructure). Fresh branch
# off current origin/main (676924e9, carries all merged fixes). Lands BEFORE the stream
# rebases so all streams pick it up. Gate is a RENDER past frame 585, not file-presence.
ledger:
  - claim: "tweetspotlight-inter-resolves — the full HUD render passes the frame-585 tweet-card font load"
    state: PLANNED
    check: "make hud-sm-shorts-render post=2026-07-12 format=9x16 quality=social -> render passes frame 585 (previously aborted there on FontFace timeout); rc=0, mp4 produced. BEHAVIOR (it renders), not presence (the file exists)."
    gate: "make hud-sm-shorts-render past frame 585"
---

# FONT-INFRA SOW-01 - TweetSpotlight Inter font-load resolution (charter)

> LLMaLS-HUD SOW-11 found the blocker byte-grounded and correctly did not touch it
> (foreign component, circle of control). It is render-pipeline font infrastructure,
> not the color-descriptor surface ARCH-SEP-4 owns. A fresh Claude fixes it on a fresh
> branch off current origin/main, gated by an actual render past the failing frame.

## A. The bug (byte-grounded, from LLMaLS-HUD SOW-11)
packages/hud-sm-shorts/src/templates/TweetSpotlight.tsx:50-69, at MODULE scope, calls
delayRender then loads FontFace Inter from staticFile("fonts/Inter-Regular.ttf") and
Inter-Bold.ttf. The linked vault (SA_MEDIA_ROOT/fonts via make link-fonts) has Inter
ONLY as optical-split faces (Inter_18pt-Regular.ttf, Inter_24pt-Bold.ttf, ...) and NO
plain Inter-Regular.ttf / Inter-Bold.ttf. So staticFile points at nonexistent files,
FontFace.load never settles, the module-level delayRender holds to its 28s timeout, and
the full render aborts at frame 585/1786. The still (frame 45) rendered fine because the
tweet card was not on that frame; the full render hits it.

## B. Boot + provision (fresh Claude, fresh branch)
1. Section 0/1 boot - identity handshake, Boot Block. You do NOT know a worktree exists.
2. Provision a FRESH worktree off current origin/main (verify origin/main is 676924e9 or
   later, live-read - the trunk is busy): git worktree add a new dir -b
   fix/tweetspotlight-inter-fonts origin/main. Do NOT reuse any existing feature branch
   (SEAM-2's branch is font-adjacent; LLMaLS-HUD's worktree is the render target - stay
   off both). Run the full worktree ritual (dedup .env, npm ci, make link-fonts
   link-media link-compiled, type-producers) - a fresh worktree has no fonts until
   link-fonts.
3. Re-baseline make verify green before touching anything (attributable-clean base).

## C. Recon before fix (read the bytes)
- Read TweetSpotlight.tsx:43-69 in full - the comment claims the TTFs are "the SAME
  pinned TTFs @sa/image feeds Resvg (copied from packages/image/assets/fonts)"; verify
  whether that path actually has plain Inter-Regular.ttf or is itself the vault symlink.
- find $SA_MEDIA_ROOT/fonts -iname 'Inter*' - enumerate what Inter faces the vault
  actually has (LLMaLS-HUD reports optical-split only).
- grep the repo for other staticFile("fonts/Inter-...") or plain-name font loads - if
  TweetSpotlight is not the only component with this assumption, the fix scope widens
  (record what you find; a shared resolution may be warranted).
- Check fonts.manifest at repo root - it is the source of truth for what the vault
  carries; a component requesting a name not in the manifest is the bug class.

## D. The fix (ARCHITECTURAL - pick with recon, escalate if it widens)
Candidates (choose per recon, do not glue):
1. Add pinned Inter-Regular.ttf + Inter-Bold.ttf to the vault + fonts.manifest (the
   manifest becomes the contract; make link-fonts carries them). Cleanest if other
   components also want the plain names.
2. Point TweetSpotlight (and any sibling found in recon) at the optical-split faces that
   exist (Inter_18pt-Regular.ttf etc). Smaller if TweetSpotlight is the only offender.
3. A shared font-registry resolution that maps a logical name to whatever the vault
   carries. Larger; only if recon shows many offenders (escalate scope to Master first).
If the fix touches fonts.manifest or the vault, that is infra shared with other packages
- confirm it does not break existing font loads (make verify must stay green repo-wide
for the font-touching packages).

## E. The gate (BEHAVIOR, not presence)
The claim is SHIPPED only when make hud-sm-shorts-render post=2026-07-12 format=9x16
quality=social RENDERS PAST FRAME 585 (rc=0, mp4 produced). A grep that the file now
exists, or a still that never hit the tweet card, is PRESENCE - it does not prove the
render clears the font load. The render is the verdict. (You may need the LLMaLS-HUD
provider-authored post 2026-07-12-llmals-render-proof.md as the render input - it is in
content/daily-posts on the llmals-hud worktree / will be on main after its rebase; if
absent, author a minimal tweet-card-bearing post to exercise the path.)

## F. Land + merge (Master's clearance)
On gate green: commit single-concern (flat message, section COMMIT-MSG-HAZARD), push
fix/tweetspotlight-inter-fonts with git push -u origin (explicit, never bare - the
start-point-upstream footgun), bring the commit to Master. Master merges to main via a
MASTER-MERGE block (verified ancestor-check on origin) BEFORE the stream rebases, so all
streams pick up the font fix when they rebase.

## G. Scope / not-yours
- Do NOT touch the color descriptor surface (ARCH-SEP-4's - roles/sites/comic slice).
- Do NOT touch any other feature branch. Fresh branch only.
- If the fix widens to many components / a registry, escalate to Master before building
  (scope-reduction and scope-expansion are both Master's call, not unilateral).

## H. Resume pointer
Cursor FONT-INFRA-01 (DRAFT charter). Fresh Claude: boot, provision fresh off
origin/main 676924e9, recon the Inter load + vault + manifest + other offenders, pick
the fix per recon, gate on a render past frame 585, merge before the rebases. This
unblocks LLMaLS-HUD SOW-11 (its full render + operator verdict) and lands on main for
all streams to pick up.

FONT-INFRA-SOW-01
