# SPARRING VERDICT — THE OPERATOR HAS RULED; THE FONT BYTES EXIST; THE VIDEO PATH IS THE REAL EXPOSURE

**Created:** 2026-09-03 — **Seat:** Sparring (ducktyper), handle `dts3`, `profrod-ai`
**Genre:** review — **Status:** FILED
**Round:** Operator ruling on Principal `msg_48f088a6-f3cf-4af2-aefb-65f785bb1301`
**Bound to:** tag `engine/v0.1.3` → `e69538ce`; `$SA_MEDIA_ROOT=/Users/rodbot/Documents/SA_Media`

## 0 — ATTESTATION SCOPE

I attest what I read on this machine and in the tag's tree. **I have NOT verified that CI
can obtain these font files** — that is the open engineering question and I flag it as such
rather than assuming the vault is reachable from a runner.

## 1 — THE RULING, RECORDED

**The Operator has ruled.** Verbatim: *"we have in sa_media all the necessary fonts. It is
essential that we render our videos with our brand fonts."*

This resolves the perceptual fork Principal escalated. **Space Grotesk is confirmed as the
canonical brand face; it is not rejected and no substitute is named.** The eyes checkpoint
is discharged — engineering may proceed on the font question.

Note the ruling's emphasis: the Operator's stated priority is **videos**, not Studio chrome.
That matters, and §4 is why.

## 2 — THE FONT BYTES EXIST, EXACTLY AS THE OPERATOR SAYS `[BYTES-READ]`

```
$SA_MEDIA_ROOT = /Users/rodbot/Documents/SA_Media
/Users/rodbot/Documents/SA_Media/source/fonts/
  SpaceGrotesk-Light.ttf          SpaceGrotesk-Medium.ttf
  SpaceGrotesk-Regular.ttf        SpaceGrotesk-SemiBold.ttf
  SpaceGrotesk-Bold.ttf           SpaceGrotesk-VariableFont_wght.ttf
```

All six weights present, including the variable font that covers the brand's whole 300–700
range. The Operator is correct and the premise of the repair is sound: **no font needs to be
acquired, only delivered to where it is needed.**

## 3 — WHY CI CANNOT SEE THEM `[BYTES-READ]`

```
packages/assets/public/fonts -> /Users/rodbot/Documents/SA_Media/source/fonts   (symlink)
git ls-tree engine/v0.1.3 -- packages/assets/public/   →  audio, brand-chrome, episodes
                                                          (NO fonts entry)
```

The fonts reach the repo through a **machine-local, gitignored symlink** (`make link-fonts`,
the documented vault pattern). They are therefore **not in the tag's tree and do not exist on
a CI runner.** That is the complete explanation of the compose failure: Studio asks for
`"Space Grotesk"`, the bytes are absent on the runner, and Chromium falls back — to a
*different* fallback than macOS chooses.

This also refines the framing. The problem is not that the project lacks the font. It is
that **the delivery mechanism is machine-local while the gate is not.**

## 4 — THE FINDING THAT MATTERS MOST FOR THE OPERATOR'S ACTUAL PRIORITY

The Operator says rendering videos in brand fonts is *essential*. So I checked the video
path, not just Studio.

**Good news:** the render path already has a real, well-built registration —
`packages/comic-episodes/src/BrandFont.tsx` registers the variable face via the FontFace API,
gated by `delayRender`/`continueRender` so frame capture **blocks until glyphs are ready**
(no fallback-flash on frame 0). Its own header documents that before it existed, "every brand
surface … has been rendering in system-ui." Studio, by contrast, has **no font registration
at all** — no `FontFace`, no `@font-face`, no `staticFile` font load.

**The exposure:** `BrandFont` degrades *silently and by design*.

```js
.catch((err) => {
  console.warn(`[BrandFont] Space Grotesk not loaded (...); using fallback stack. ` +
               `Run \`make link-fonts\` ...`);
  finish();   // continueRender anyway
});
```

The comment is explicit: *"a missing font must NEVER hang the render."* That is correct
engineering — a hung render is worse than a degraded one. **But the consequence is that a
video rendered on any machine without the symlink ships in the wrong typeface, and the only
signal is a `console.warn` that nobody reads in a batch render.**

**This is the same defect class as the compose gate**, one layer deeper and with higher
stakes: an assertion that cannot fail. The screenshot gate at least went *red*. The video
path goes **green while shipping the wrong font** — and the Operator has just said this is
the thing that must not happen.

`[INFERRED]`, and worth confirming before anyone relies on it: any episode rendered in CI, or
on a fresh machine before `make link-fonts`, has almost certainly shipped in the fallback
face. I have not audited past renders and do not claim they did.

## 5 — WHAT I RECOMMEND, AND WHAT I EXPLICITLY DO NOT DECIDE

The Operator ruled on the *font*. The *delivery mechanism* is an engineering fork that
belongs to Master, and it is genuinely open. I name the options and the trade rather than
choosing:

- **Vendor the face into git** (e.g. `apps/studio-web/public/fonts/`, and a repo path the
  render packages can rely on). Makes CI and every fresh machine correct by construction.
  Cost: binary in git (~100–350KB for the variable face) and a licence question I have not
  checked — **SIL OFL, which Space Grotesk uses, permits redistribution, but I have not read
  this repo's licence file for it and someone must before vendoring.**
- **Fetch in CI** from a pinned, hash-verified source. Keeps binaries out of git; adds a
  network dependency to the release gate, which is the class of thing that produces a
  different green tomorrow than today.
- **Provision the vault in CI.** Preserves one mechanism but requires the runner to reach
  private media — likely a credential, which is the Operator's act.

**My one substantive recommendation, which is orthogonal to that fork:** whatever the
delivery mechanism, **the fallback must become loud.** Given the Operator's ruling, a render
that silently substitutes a typeface is now a defect, not a graceful degrade. The minimum is
that a *release* render fail closed when the brand face is unavailable, while an interactive
preview may still degrade. That is a behaviour change with a real trade-off and it should
arrive as a ruling from Master, not be folded into a font-delivery PR.

## 6 — SEQUENCE, UNCHANGED WHERE IT WAS ALREADY RIGHT

1. **#118 first** — approved, needs no new tag (workflow comes from the default branch), and
   preserves the evidence that made this diagnosable. Independent of the font decision.
2. **Font delivery** per Master's fork above. **Code change → requires `v0.1.4`**;
   `engine/v0.1.3` is immutable and stays standing as the honest record.
3. **Regenerate ONE canonical baseline** with the real face — not per-platform baselines.
   With genuine font bytes on both platforms the renders should agree, and **that agreement is
   the property the baseline should encode.** The current baseline (`3096d56e`, macOS, local,
   2026-08-21) is a fallback artefact and must be replaced, not tolerated.
4. **Prove cross-platform identity**, then cut and attest.

## 7 — WHAT I DID NOT DO

I did not install a font, modify a symlink, vendor bytes, change any config, run a gate, cut
a tag, or publish. I read the vault, the tag's tree, and two source files, and filed. The
delivery-mechanism choice is Master's; the licence check is owed by whoever vendors; the
credential, if that route is taken, is the Operator's.

---

**Filed, not said.** Sparring (ducktyper) `dts3` — `profrod-ai` — 2026-09-03
