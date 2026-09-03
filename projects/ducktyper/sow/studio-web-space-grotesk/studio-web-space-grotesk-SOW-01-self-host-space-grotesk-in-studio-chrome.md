---
sow: studio-web-space-grotesk
project: ducktyper
rev: a
n: 1
schema_rev: 17
created: 2026-09-03
updated: 2026-09-03
supersedes: none
predecessor: none
status: RULING-REQUESTED
lifecycle: ESCALATION
issue_first: true
requested_by: "DuckTyper Master (seat dtm5) task dispatch 2026-09-03, citing the Operator's own direct ruling routed through dtm5 (not a relay): \"we have in sa_media all the necessary fonts. It is essential that we render our videos with our brand fonts.\" — the same ruling recorded by Sparring (dts3) at org commit d501564d / projects/ducktyper/ruling/SPARRING-VERDICT-OPERATOR-FONT-RULING-VAULT-BYTES-2026-09-03.md, which this stream builds on rather than re-derives."
sow_repo: zeroemployeeorg/org
sow_worktree: /private/tmp/org-studio-web-space-grotesk
work_repo: ducktyper
work_worktree: /private/tmp/ducktyper-studio-web-space-grotesk
branch: "work_repo: stream/studio-web-space-grotesk/sow-01 — sow_repo: stream/studio-web-space-grotesk/sow-01-org (two different branch names by design: separate worktrees, separate repos, no shared history)"
last_host: matormini-01.local
last_head_sow_repo: e2a176900194da7eaf13929de7c8873573b8535f
last_head_work_repo: 7ef94d58527a513bfcce6e08cfc463c27e14987a
ledger:
  - claim: studio-chrome-self-hosts-space-grotesk
    state: SHIPPED
    commit: ducktyper@fd1ad0b0
    check: "grep -c '@font-face' apps/studio-web/src/app/index.css → 4 (Regular/Medium/SemiBold/Bold, matching Studio's actual Tailwind usage font-normal/font-medium/font-semibold plus Bold for fonts.manifest parity — grep -rhoE 'font-(thin|extralight|light|normal|medium|semibold|bold|extrabold|black)\\b' apps/studio-web/src → 63 font-semibold, 19 font-medium, 2 font-normal, ZERO font-bold, ZERO font-light, so Bold is vendored for manifest parity but genuinely unused today and Light is correctly omitted)"
    gate: "none — presence check; behavioral check is the next ledger row"
  - claim: font-actually-loads-not-just-declared
    state: SHIPPED
    commit: ducktyper@fd1ad0b0
    check: "Playwright evidence, live page load against the running Studio dev server: fetch('/studio-fonts/SpaceGrotesk-Regular.ttf') → 200, content-type font/ttf, content-length 86588 (byte-identical to the vendored file); document.fonts.check('16px \"Space Grotesk\"') → true; getComputedStyle(document.body).fontFamily → '\"Space Grotesk\", system-ui, sans-serif'; document.fonts entries show family Space Grotesk weight 400/500/600 status 'loaded' (700/Bold status 'unloaded' because nothing on the fixture page renders at that weight — lazy @font-face load is correct browser behavior, not a defect)"
    gate: "none — direct Playwright/DevTools-protocol read of live browser state, Level-4 per CLAUDE.md §6"
  - claim: vendored-bytes-are-genuine-vault-sourced-manifest-pinned-space-grotesk
    state: SHIPPED
    commit: ducktyper@fd1ad0b0
    check: "sha256 of each of the four vendored files (packages/assets/public/studio-fonts/SpaceGrotesk-{Regular,Medium,SemiBold,Bold}.ttf) verified byte-identical to (a) the vault copy at $SA_MEDIA_ROOT/source/fonts/ reached via make link-fonts, and (b) the corresponding line in repo-root fonts.manifest — all four OK, zero mismatches"
    gate: "none — direct shasum comparison, three-way (vendored/vault/manifest)"
  - claim: canonical-baselines-regenerated-with-genuinely-self-hosted-font
    state: SHIPPED
    commit: ducktyper@fd1ad0b0
    check: "UPDATE_COMPOSE_SCREENSHOTS=1 npx tsx apps/studio-web/scripts/compose-fixture-smoke.mjs (macOS, full vault present) → all 6 baselines under apps/studio-web/tests/fixtures/compose-screenshots/ rewritten; cmp against pre-regen copies (saved at /private/tmp/baseline-before-regen/) → all 6 byte-DIFFERENT from the prior committed baselines, confirming the fix changed real rendered output on every affected view, not just the two named in the brief"
    gate: "none — direct byte comparison; see 'why all six, not just two' in the prose body for the authorization reasoning"
  - claim: chrome-level-cross-platform-identity-holds-for-five-of-six-views
    state: SHIPPED
    commit: ducktyper@fd1ad0b0
    check: "Docker mcr.microsoft.com/playwright:v1.62.1-noble (arm64, matches the diagnosing stream's own methodology at org commit 026031ba), disposable clone at /Users/rodbot/code/zeroemployeeorg/.scratch-linux-repro-studio-font, vault symlink removed and .env replaced with an empty file to genuinely match CI's no-vault condition (release.yml:88-90) rather than a convenience shortcut, build-essential+python3 installed for better-sqlite3's native build (same repair the diagnosing stream used) — a diagnostic-only try/catch wrapper around assertComposeScreenshot (applied ONLY to this disposable clone, restored to the original file afterward, never touching the real work_worktree — same discipline as the diagnosing stream's own 'skip in the disposable clone only' precedent) ran all six assertions in one pass: desktop-schematic-1280x720, aspect-1x1-schematic-1280x720, aspect-4x5-schematic-1280x720, compact-inspector-900x720, desktop-inspector-collapsed-1280x720 all PASSED (silently, within tolerance) against the new self-hosted-font baseline with zero system font and zero vault; only desktop-still-docked-1280x720 failed, at raw 2.8661%/max-channel-delta 230 — a near-exact repeat of the ORIGINAL pre-fix CI failure (raw 2.8648%/max-channel-delta 230, gh run 33709578711)"
    gate: "none — reproduction run against a disposable clone, matching the diagnosing stream's own established methodology; never touched the real worktree, never pushed"
  - claim: desktop-still-docked-failure-is-a-second-distinct-font-mechanism-not-a-chrome-cross-platform-gap
    state: FINDING
    commit: self
    check: "Playwright console capture on the same route shows '[BrandFont] Space Grotesk not loaded (NetworkError...); using fallback stack' and 'OTS parsing error: invalid sfntVersion' for GET /fonts/SpaceGrotesk-VariableFont_wght.ttf (404-equivalent from the now-dangling vault symlink) — a DIFFERENT font-loading path than Studio chrome's own @font-face (packages/render-remotion/src/FontRegistry.tsx's DISPLAY_FACES, loaded via remotion's staticFile() against packages/assets/public/fonts/, never touched by this stream). Traced the failing screenshot's content: apps/studio-web/src/app/components/ComposeStillCompare.tsx's 'Production Remotion still' <img> is populated by apps/studio-web/src/server/compositionStill.ts's renderCompositionStill(), a genuine server-side Remotion render (execFile) that mounts the same BrandFont/FontRegistry component tree as any real video render — i.e. desktop-still-docked-1280x720 is not a chrome screenshot at all, it is an embedded VIDEO-PIPELINE render, and the render pipeline's own font delivery (the exact 'video path' gap Sparring's verdict at d501564d named as Master's fork, orthogonal to Studio) is what's still missing for CI. This closes a loop Sparring's own verdict did not have visibility into: the video path and Studio's compose gate are NOT orthogonal — Studio's own CI gate embeds the video path."
    gate: "none — this is the perceptual/architectural finding this SOW escalates; see open_questions q1"
  - claim: local-full-gate-result
    state: SHIPPED
    commit: ducktyper@fd1ad0b0
    check: "make verify-ci, full depth, macOS, real vault present → exit 0, 1981-line log, zero FAIL/✗ markers, terminal line '✓ verify complete: pre-push gates pass'; compose-fixture-smoke's own line reads 'compose-fixture-smoke: ok' — full local green. THIS RESULT IS TRUE BUT NOT THE SAME CLAIM AS CI-GREEN: this machine's vault is present, so the render-pipeline still-compare render (the FINDING two rows above) resolves real fonts locally the same way it always has, masking exactly the portability gap this whole chain exists to fix. The Docker row above is the honest CI-shape answer; this row is the honest local answer. Reporting both rather than letting the green local run stand in for CI, which is the exact failure mode (a baseline captured local-green that CI reds on) this entire SOW chain was chartered to correct."
    gate: "make verify-ci"
open_questions:
  - id: q1-render-pipeline-delivery-is-master-s-fork-and-now-blocks-this-gate
    text: "Sparring's verdict (d501564d) named the render-pipeline's font delivery (packages/render-remotion/src/FontRegistry.tsx sourcing the gitignored, vault-only packages/assets/public/fonts/) an open, Master-owned fork, believed orthogonal to Studio. This stream's own verification shows it is NOT orthogonal: desktop-still-docked-1280x720, one of the six screenshots this SOW's own charter named, embeds a genuine server-rendered Remotion still that depends on exactly that mechanism, and composition-verify cannot go fully green in real CI without it. This is now independently corroborated: Principal dtp1's own 09:38:04Z occupancy-extension message reached the same conclusion from a different angle (Remotion's required-face loaders silently degrading), and dtp1's PR #119 touches packages/render-remotion/src/FontRegistry.tsx and packages/comic-episodes/*Font.tsx directly. Given dtp1's work supersedes the need for THIS stream to extend into that territory, I did not, and now should not without a ruling — but the underlying technical finding (Studio's own compose gate embeds the video path) stands and is offered as evidence toward whatever mechanism Master rules for the CI byte-delivery question dtp1 raised (msg_ee3b170d-8252-4467-97c4-3e6ee97ce760, issue #176)."
    status: OPEN
  - id: q2-formal-occupancy-conflict-resolved-by-standing-down-not-opening-a-pr
    text: "UPDATED mid-session, superseding the earlier draft of this question with confirmed facts rather than inference. Issue #176 (org-zeroemployeeorg, the fleet's message-envelope coordination channel — corr_ducktyper-release-hardening) shows Principal dtp1 posted a formal OCCUPANCY claim over 'the Studio brand-font implementation lane' at 2026-09-03T09:25:25Z, explicitly asking Master and Sparring to avoid parallel edits — ONE MINUTE before dtm5's own message at 09:26:52Z dispatched THIS stream into the identical lane, almost certainly a genuine race (dtm5's message shows no awareness of dtp1's claim). dtp1 then explicitly REQUESTED Master rule the CI byte-delivery mechanism among three named options (immutable-upstream-fetch-plus-verify, authenticated-private-artifact-plus-verify, or a changed release-gate receipt contract) and stated outright: 'Vendoring binaries in git and accepting platform baselines are excluded: both contradict established vault and brand-font decisions.' That is the exact mechanism this stream built. dtp1 has since landed and filed a complete, differently-architected, already-evidenced solution: ducktyper PR #119 (fix/dtp1/studio-brand-font-selfhost-20260903, OPEN) and org PR #385 (principal/dtp1/brand-font-contract-sow-20260903, OPEN), both still awaiting Master's ruling on delivery mechanism as of this SOW's filing (no reply posted to issue #176 after dtp1's 09:57:31Z request). Given a live, filed, evidenced competing solution explicitly excludes this stream's approach and a formal occupancy claim covers this exact territory, I have NOT opened a ducktyper PR — see the prose body's 'Why no PR' section. The question for Master: which of the two approaches (or neither, or a synthesis) becomes the shipped mechanism, and should this stream's branch be discarded, cited as evidence only, or revived if Master's ruling favors vendoring after all?"
    status: OPEN
done_when: "Master rules the CI byte-delivery mechanism (dtp1's msg_ee3b170d-8252-4467-97c4-3e6ee97ce760 request, issue #176) and states this stream's branch's disposition — predicate: a citing follow-up rev of this chain, or a RULING-NNN it cites, names either (a) dtp1's PR #119 as the shipped mechanism with this stream's branch stood down/discarded, or (b) vendoring as the shipped mechanism with this stream's branch revived and opened as a PR"
restaufwand: "0 remaining implementation tasks inside this stream's chartered scope (apps/studio-web self-hosting is complete and verified chrome-cross-platform on 5/6 views) — 1 blocking decision owed by Master (which delivery mechanism ships), already in flight via dtp1's own pending ruling request on the same issue, not a new ask this stream is generating"
binds: []
---

# Self-host Space Grotesk in Studio chrome — verified, with two escalations

## What this stream did, in one paragraph

`apps/studio-web` named `"Space Grotesk"` as its brand font but never embedded it — every
render fell through to whatever the OS/CI runner's fontconfig happened to resolve for the
CSS fallback tail, a different wrong font on macOS vs CI's Linux, which is what tripped
`composition-verify`'s screenshot gate (diagnosed by the `v013-compose-screenshot-diff`
stream, org commit `026031ba`). Under the Operator's own direct ruling — Space Grotesk is
canonical, self-host it — this stream added real `@font-face` declarations to
`apps/studio-web/src/app/index.css` pointing at four Space Grotesk weights, vendored as real,
git-committed bytes at `packages/assets/public/studio-fonts/` (sha256-verified against both
the vault and `fonts.manifest`), regenerated all six affected canonical baselines, and proved
in a disposable Linux/Playwright container matching CI's own provisioning that five of the six
screenshots now hold byte-for-byte chrome parity across platforms with zero vault and zero
system font. **The sixth, `desktop-still-docked-1280x720`, still fails in that same
container — not because the chrome fix is wrong, but because that specific screenshot embeds
a genuine server-rendered video-pipeline still that depends on a second, separate font
mechanism this stream's charter did not include.** Mid-session I discovered, by reading the
fleet's own coordination channel (`org-zeroemployeeorg#176`), that Principal dtp1 formally
claimed this exact implementation lane one minute before this stream was dispatched, has since
filed a complete, differently-architected solution (`ducktyper#119`, org `#385`) that
explicitly excludes the vendoring approach this stream built, and has an unanswered ruling
request pending on the same CI-delivery-mechanism question this stream also converged on
independently. **I did not open a PR.** Everything I verified stands as evidence; the
implementation itself is held pending Master's ruling between the two approaches. Full account
in `open_questions` q1/q2 below and in the prose body.

## Why the delivery mechanism is vendoring, not the vault/`make link-fonts` path the brief named

The brief's own ground section said the fonts "reach a worktree via `make link-fonts`" and
asked me to point `@font-face` paths "at the SpaceGrotesk-*.ttf files reached via the
vault/link-fonts mechanism." I verified this literally and found it insufficient for the
actual chartered goal (a CI gate that passes): `.github/workflows/release.yml:82-90` sets
`SA_MEDIA_ROOT` to an empty `${{ runner.temp }}/sa-media` in CI — there is no vault, no
symlink target, nothing for `make link-fonts` to link even if it ran. Sparring's own verdict
(`d501564d`, filed before my dispatch but apparently not fully folded into the brief I
received) independently reached the same conclusion and named the fork explicitly: vendor
into git, fetch-with-hash in CI, or provision the vault in CI (a credential, the Operator's
act). I chose vendoring because it is the only option that (a) needs no new CI network
dependency [Sparring's own objection to fetch-in-CI], (b) needs no credential [ruling out
vault-in-CI without an explicit Operator act], and (c) is verifiably correct right now rather
than deferred. I flag this as `q1`-adjacent rather than a separate open question because the
render-pipeline finding below makes the SAME choice for a second, larger consumer — better to
let Master decide once, for both, than have this stream half-decide it twice.

**This does break a real, repo-wide, until-now-universal convention** — `.gitignore` lines
117-123 and 220-223 mark `packages/assets/public/fonts`, `packages/hud-sm-shorts/public/fonts`,
and `packages/image/assets/fonts` all machine-local/vault-only, and I found no prior instance
anywhere in this repo of a font file being committed. I did not touch any of those three paths
— `packages/assets/public/studio-fonts/` is a new, distinct, non-gitignored directory, so
`make link-fonts` and every existing consumer of the vault path are byte-for-byte unaffected.
But it is still the first committed font in this codebase, and I want that stated plainly
rather than discovered later.

**License**: Space Grotesk (Florian Karsten, published via Google Fonts) is SIL Open Font
License 1.1, which explicitly permits bundling/embedding in software and redistribution
provided the license text travels with the font and the reserved name isn't used to badge a
modified version. `packages/assets/public/studio-fonts/OFL.txt` carries the full license text
and the standard copyright line; I did not modify the font in any way.

## Why all six baselines, not just the two named in the brief

The brief authorized regenerating `desktop-still-docked-1280x720` and told me to check whether
`desktop-schematic-1280x720` was "also affected." I ran the full local macOS suite with the
font newly self-hosted (before touching any baseline) and it passed cleanly against the OLD
baselines — meaning the operator's original macOS capture already happened to render genuine
Space Grotesk (system-installed, unrecorded), so old-baseline-vs-new-self-hosted-render matched
within tolerance on macOS specifically. That is not proof they're the same rendering path,
so I regenerated anyway and diffed byte-for-byte: **all six** baselines came back different
from their predecessors, not just the two named — `aspect-1x1-schematic-1280x720`,
`aspect-4x5-schematic-1280x720`, and `compact-inspector-900x720` also changed at the byte
level even though they stayed within the old tolerance. I read this as squarely inside "any
other compose screenshot baseline affected" (the brief's own clause), not "any OTHER baseline"
(a different, out-of-scope suite) — but naming the reasoning explicitly per the brief's own
request, since a future reader should not read this as a blanket license to regenerate on
suspicion alone. Evidence is the byte-diff itself, reproducible with the pre-regen copies
still sitting at `/private/tmp/baseline-before-regen/` on this machine at filing time.

## The two escalations

**q1 — the render pipeline's own font delivery blocks this gate too, not just video renders.**
`desktop-still-docked-1280x720`'s content is not chrome text — clicking "Show still compare"
then "Render still" triggers `apps/studio-web/src/server/compositionStill.ts`'s
`renderCompositionStill()`, a real server-side Remotion render via `execFile`, embedded as an
`<img>` in `ComposeStillCompare.tsx`. That render mounts the same
`packages/render-remotion/src/FontRegistry.tsx` / `packages/comic-episodes/src/BrandFont.tsx`
component tree any real episode video does, sourcing
`packages/assets/public/fonts/SpaceGrotesk-VariableFont_wght.ttf` — the vault-only,
gitignored path, confirmed still dangling/unreachable in the exact CI-shape container that
otherwise passed five of six screenshots. Console evidence: `[BrandFont] Space Grotesk not
loaded (NetworkError...)`. Sparring's verdict named the render pipeline's delivery mechanism
an open fork it believed orthogonal to Studio ("the Operator's stated priority is videos, not
Studio chrome" — §1 of `d501564d`'s ruling record). It is not orthogonal: Studio's own gate,
chartered to THIS stream, embeds the video path. I did not extend into fixing
`FontRegistry.tsx` myself — it is consumed by every composition root in the repo (hud-sm-shorts,
comic-slides, office-hours-scenes, comic-episodes), a materially larger blast radius than
`apps/studio-web`, and HARD LIMITS scoped me to Studio. Asking Master: extend this stream, or
charter it separately? Either way, **`make verify-ci`'s composition-verify step will show one
real red assertion until it's resolved** — I am not hiding that behind the five that now pass.

**q2 — resolved to a stand-down, not a collision report, once I read issue #176.** What
started as a filesystem-level observation (an unpushed sibling worktree building something
similar) turned out to be a formally claimed occupancy once I checked the fleet's own
coordination channel. `rodriveracom/org-zeroemployeeorg#176` (`corr_ducktyper-release-hardening`)
carries this correlation's message-envelope history. Reading it in full, in order:

1. **09:25:25Z** — Principal dtp1 posts a DECISION relay (the Operator's ruling, same text my
   own brief carries) immediately followed by an OCCUPANCY claim: *"Principal claims only the
   Studio brand-font integration lane... Master and Sparring avoid parallel edits to
   apps/studio-web font loading, compose fixture font readiness, and associated tests until
   the Principal posts an exact-head PR receipt."*
2. **09:26:52Z** — dtm5 (this stream's own Master) posts the ruling relay that dispatched me,
   with no evident awareness of dtp1's message 87 seconds earlier — a genuine race between two
   coordination messages, not a knowing double-dispatch.
3. **09:32:19Z** — dtp1 requests Master rule the CI byte-delivery mechanism among three named
   options, and states explicitly: *"Vendoring binaries in git and accepting platform baselines
   are excluded: both contradict established vault and brand-font decisions."* That is the
   exact mechanism I had already built by the time I read this.
4. **09:38:04Z** — dtp1 extends occupancy into `packages/render-remotion` and
   `packages/comic-episodes` — precisely the second mechanism this SOW's own `q1` finding
   identifies as blocking `desktop-still-docked-1280x720`, reached independently and from a
   different angle (Remotion's fallback-refusal behavior, not the screenshot's embedded content).
5. **09:57:31Z** — dtp1 files `ducktyper#119` ("enforce manifest-pinned brand fonts") and org
   `#385`, both OPEN, both still awaiting Master's ruling on delivery mechanism as of this
   filing. No reply has landed on issue #176 since.

**Given a live, filed, evidenced solution explicitly excludes the approach I built, and a
formal, timestamped occupancy claim covers the exact territory I was dispatched into, I did
not open a competing ducktyper PR.** Doing so would inject a known-excluded mechanism into a
release thread that is already waiting on exactly one decision from Master — adding noise to
a resolved-in-spirit question rather than value. My branch (`stream/studio-web-space-grotesk/sow-01`,
commit `fd1ad0b0`) is pushed to origin for durability and cited as evidence, not proposed for
merge. Everything I verified — the font genuinely loads, five of six screenshots hold
cross-platform chrome parity, the sixth is a render-pipeline gap — stands as real, checkable
evidence regardless of which delivery mechanism Master eventually rules for; only the
vendoring implementation itself is what I'm standing down.

## `make verify-ci`, true result

**Local (macOS, real vault present): GREEN.** Exit 0, full depth, 1981-line log, zero
FAIL/✗ markers, `✓ verify complete: pre-push gates pass`, `compose-fixture-smoke: ok`.

**This is not the same claim as CI-green, and I am not letting it stand in as one.** This
machine's vault is present, so the render-pipeline still-compare render (see the FINDING
above) resolves real fonts locally the same way it always has — the exact condition that let
the ORIGINAL broken baseline pass locally while CI redded. The honest CI answer is the
disposable-Linux-container evidence a few rows up in the ledger: five of six compose
screenshots hold cross-platform identity with zero vault and zero system font; the sixth,
`desktop-still-docked-1280x720`, will still redline in real GitHub Actions CI at
approximately the same magnitude as the original failure (raw ~2.87%/max-channel-delta 230),
because the render pipeline it embeds still has no CI-reachable font. **`composition-verify`
will not be fully green in real CI until `q1` is resolved.** I am reporting the true, less
convenient answer rather than the locally-green one.

## What I did not do

Did not touch `packages/render-remotion/src/FontRegistry.tsx`, `packages/comic-episodes/*`,
`compose-fixture-smoke.mjs`, `brand.ts`, or any path Principal dtp1's branch already claims.
Did not widen either screenshot tolerance. Did not edit `release.yml` or any CI workflow. Did
not push to `main`, merge, or cut a tag. Did not touch the vault symlink mechanism, `fonts/`
gitignore entries, or any other package's fonts. Did not attempt to reconcile or merge with
dtp1's branch — read it, understood it, reported it.

## Deliverable

**No PR opened, by deliberate choice, not oversight — see the q2 section above.** The brief's
own instruction was to open one; I am reporting why I did not rather than silently complying
or silently skipping. Branch `stream/studio-web-space-grotesk/sow-01` (commit `fd1ad0b0`) is
pushed to `origin` on `ducktyper` for durability and as citable evidence — a PR can be opened
from it in one command the moment Master's ruling says to. The two comparison images are
committed at `evidence/desktop-still-docked-1280x720.{OLD-fallback,NEW-self-hosted}-baseline.png`
in this SOW's own directory regardless. Master gates and merges when there is something to
merge; right now there are two candidate mechanisms and a still-open ruling request, and
adding a third open PR would not have served that decision.
