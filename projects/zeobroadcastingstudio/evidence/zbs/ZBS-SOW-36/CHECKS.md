# Thumbnail checks: what "native to YouTube" means here

These are the pass conditions for every thumbnail the studio makes, for **Rasa × Prof Rod** (the Agent Concepts series) and for **Prof Rod** (profrod.ai). Phase 2's pipeline runs every check on every variant and drops failures before the operator sees them.

The brief is org-zeroemployeeorg#735 comment 5849527827, Part B. Each check below says whether a machine checks it or a person does.

**Sources.** YouTube Help pages, fetched 2026-09-26 20:25Z. Copies with sha256 are in the stream records, ZBS-SOW-36.

| Short name | Page | URL | sha256 of the HTML |
|---|---|---|---|
| **H1** | "Add custom thumbnails on YouTube" | https://support.google.com/youtube/answer/72431 | `b4f7fb770642b620f65ac633f9e5cbb2cd215e7b30f031f75ac4efb9cc3c65a2` |
| **H2** | "Thumbnails policy" | https://support.google.com/youtube/answer/9229980 | `fae15205338f7e624c30f0082e23e393f3deb51bc9e2f9eac2f48cb62bed5de5` |

## 1. Size and format (machine)

**What H1 says:**
- "Have a resolution of 3840 x 2160 pixels for videos … with a minimum width of 640 pixels for videos."
- "Be uploaded in image formats such as JPG or PNG."
- Limits of "2 MB for video thumbnails" from mobile and "50MB" from desktop.
- "For videos, try to upload a thumbnail with an aspect ratio of 16:9."

**The brief assumed 1280×720.** H1 now asks for 3840×2160, so the master is **3840×2160, 16:9**. The master is PNG; the upload is JPG.

**Checks:**
- the width is 3840 and the height 2160;
- the uploaded file is **at most 2 MB**, the stricter mobile limit, so it can be replaced from any device;
- the format is JPG or PNG.

## 2. Legible at feed size (machine + person)

**Render sizes.** Every variant is also rendered at **320×180** and **168×94**, the size of a small suggested-video tile, and checked there.

**The words:**
- **At most three words,** with at most two lines.
- **Set by the template in a brand font, never in a generated image.**

**Size (machine).** The template knows the size of its own type. Each line's cap height is at least **12% of the frame height**. That is 259 px on the master, or about 11 px at 168×94.

**Backing (machine).** Text sits on a solid or near-solid backing. The template measures the contrast of text against its backing: **at least 4.5:1** (the WCAG ratio), computed from the actual colors.

**At 168×94 (person, at the pick).** The words must read at that size, and the one subject must be recognizable.

## 3. One subject (machine)

- **Exactly one person:** the pose cutout. At most one focal object besides him.
- **The subject's share of the frame:** the cutout's opaque area (alpha > 0.5) covers **at least 25%** of the frame.
  - This is a proposed starting figure.
  - ZBS measures the first set and proposes the final figure to the operator.
- **The face** falls inside the frame with no crop through the eyes or chin.

## 4. Safe zones (machine)

YouTube draws the video's length over the bottom-right corner, and a red progress bar along the bottom edge for watched videos.

- **Nothing important** (face, text, brand mark or focal object) goes in the **bottom-right 20% of the width × 18% of the height**.
- **No text** goes in the **bottom 4% of the height**.
- **The check:** the template's own boxes for face, text, mark and object must not intersect those zones.

## 5. Contrast (machine)

- **Subject against background:** the mean CIELAB lightness L\* inside the subject mask differs from the mean L\* in a band 40 px wide outside it by **at least 20**. Where it doesn't, the template adds a rim or shadow, and the check runs again.
- **Text against its backing:** at least 4.5:1, as in §2.

## 6. Brand (machine + person)

- **Agent Concepts:** the Rasa × Prof Rod pairing from the studio's brand kit.
  - The marks are the Rasa logo (`public/assets/rasa/`) and the Prof Rod head (`public/assets/profrod-head-transparent.png`), in the official pairing grammar (`PartnerLockup`).
  - Colors come from the concepts palette (`src/styles/rasa.css`, `.canvas.rasa.concepts`).
- **profrod.ai:** Prof Rod alone, in Prof Rod's palette and faces: Fraunces and Routed Gothic.
- **No other company's logo or mark.**
  - The template places only the brand marks above.
  - A generated layer is prompted with no logos and no text.
  - At the pick, a person confirms it has none.

## 7. Honesty (person, with machine help)

**What H2 says.** H2 lists "A thumbnail that misleads viewers to think they're about to view something that's not in the video" among what YouTube does not allow. The same page also forbids impersonation, including "using AI to copy the voice or likeness of an individual."

**Checks:**
- **The words name what the video teaches.** Machine help: the words must come from the episode's title or its search query (the episode YAML), or be approved by the operator.
- **No fake product UI, no invented numbers or quotes,** and no claim the video doesn't make.
- **Only the operator's likeness.** No other real person, Rasa staff included, unless that person has consented in writing to the operator.
- **Nothing in H2's list:** sexual content, violent or gory imagery, or vulgar language.

## Not checked by a machine yet

- **Whether a generated layer contains stray text or a logo.** A person checks this at the pick. An OCR check would need a new tool, and new tools go to the elders first (CLAUDE.md §8).
- **Click-through performance.** YouTube's own thumbnail testing, where the channel has it, is the operator's choice.
