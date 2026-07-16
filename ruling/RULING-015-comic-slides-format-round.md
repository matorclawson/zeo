---
ruling: 015
title: "The comic-slides format round - comic slides are the reader-paced evidence lane; canonical output is stills carousels with the video variant HELD as derivative - B-prime"
authority: sparring
scope: org
status: ACTIVE-PENDING-OPERATOR-RATIFICATION
supersedes:
requested_by: ruling/MASTER-TO-SPARRING-comic-slides-format-round.md
created: 2026-07-16
updated: 2026-07-16
landing_commit: PENDING-ACK
binds: [all-streams, master, sparring]
genre: ruling
ratification: R1 and R4 await the operator's word; on ratification status mutates to ACTIVE (mutable-four edit); on veto Sparring re-rounds
filing_note: body below is Sparring's text VERBATIM; frontmatter added by Master for filing conformance
---

# SPARRING RULING — THE COMIC-SLIDES FORMAT ROUND
**Created:** 2026-07-16 · **Status:** ACTIVE pending operator ratification of R1/R4 · **authority:** sparring · **scope:** program:motion-grammar + editorial · **genre:** ruling · **landing_required: true**
**requested_by:** MASTER-TO-SPARRING-comic-slides-format-round (rev-r §A, operator's framing)
*The editorial core (R1, R4) is taste — the operator ratifies or vetoes; the engineering consequences (R5–R9) follow mechanically from it.*

---

## R1 — The format's job: comic slides are the READER-PACED EVIDENCE LANE (operator ratifies)
The story only this format does: **the edge-case autopsy the reader studies at their own speed.** Video paces the viewer; panels hand pacing to the reader — the cut between panels does the comedic and forensic work, the deadpan panel is one you sit on, the Five-Question Gate is a thing you re-read, and the punchline panel gets screenshot and quoted. The canon already assigned the content (the receipt lane: what actually happens when agents do the work; the pairing rule; "every one of them happened") — this ruling assigns the *medium that content was always shaped like*. Publication surfaces: LinkedIn carousels/documents (the operator's strongest feed, where reader-paced objects are prime inventory), Instagram carousels, and profrod.ai's "The Comics" section rendering them swipeable. Ratios: 1x1 and 4x5 (the stills path's existing outputs).

## R2 — The distinctness test (dissolves the talking-HUD blur, two axes)
**Axis 1 — Rod-presence:** Rod the human appears or narrates → HUD or episode. The cast dramatizes without him → comic. **Axis 2 — pacing:** the artifact controls time (video) → HUD/episode. The reader controls time (panels) → comic. **Axis 3 (tiebreak) — shelf life:** perishable commentary/updates → HUD; evergreen question → episode; evergreen incident → comic. A narrated talking-head HUD with an animated character interjecting is unambiguously a HUD under axis 1, whatever it borrows visually from the cast.

## R3 — Not a hierarchy: a portfolio with a feeding order
| | Comic episodes | Comic slides | HUDs |
|---|---|---|---|
| Job | Ask the question | Receipt the incident | Report / argue, in Rod's voice |
| Pacing | Viewer-paced video | Reader-paced panels | Viewer-paced video |
| Cast | Full cast + Rod feed | Cast only, no Rod-human | Rod + optional cast interjection |
| Shelf | Evergreen flagship | Evergreen evidence | Mostly perishable |
| Feed slot | YouTube / video feeds | Carousel / document feeds | Video feeds, daily |
| Feeding | Questions → episodes | Incidents → comics (paired to episodes per the pairing rule) | News, takes, updates → HUDs |

## R4 — Option B, with the carve-out: B-PRIME (operator ratifies)
**Canonical output NOW: multi-panel stills carousels (option B).** The animated-slides video variant is **HELD as a DERIVATIVE, not sunset** — the DVM engine exists and is paid for; a future animated-teaser cut FROM a carousel's source (promoting the carousel in video feeds) is a plausible derivative when cadence data justifies pricing it. Holding the video variant costs almost nothing because anything panel-grid-video could do in a video feed, episodes do better — small panels on a phone are illegible video but excellent swipes. The LLMaLS three-format charter stands UNAMENDED: its slides output is the carousel's source yaml, which is a simpler target than video, not a deferred one.

## R5 — Audio-stage charter: DISSOLVED
Stills need no audio. The SafeAudio wiring retires as dead code with a dated `valid_to` pointing at this ruling; the charter revives only if the R4 held video variant ever does, priced then. (The two-streams-convicted engineering hole was real — and the cheapest fix for a hole is ruling that nothing needs to pass through it.)

## R6 — Render-output lint: video paths only, with the exemption RECORDED
R-MG1 gains a scope note: **it binds VIDEO outputs.** The slides stills path is exempt *by format ruling* — record the exemption in the lint charter explicitly, so a future auditor finds "silent by design, ruled 2026-07-16" instead of an unpriced risk. A carousel is not a silent video; it is a different medium.

## R7 — @sa/image cover charter: INCLUDE slides (answer for ARCH-SEP session 7 unit 2)
A carousel's first panel IS its scroll-stopper — covers matter MORE for a swipe object than for a video with a platform-generated thumbnail. Scope the charter episodes + HUDs + slides covers.

## R8 — Case D convergence: still waits for EDITORIAL-RECON, but the QUESTION is now sharpened
Under B-prime the fork may invert: moments is a TIME-structured DSL; a carousel is PANEL-structured, not time-structured. The question EDITORIAL-RECON's cold-lint data must answer is no longer "when do slides migrate onto moments" but **"does slides converge onto moments at all, or remain a sibling panel-DSL sharing primitives (characters, backgrounds, brand tokens) under the one-substrate IR?"** Do not pre-rule; the schema freeze stands until the data lands.

## R9 — Cadence note (the pricing that made B easy but didn't decide it)
Carousels ship from the live stills path THIS WEEK at zero new engineering, and the Five-Question Gate is already the template — which makes comics the cheapest evergreen object in the whole portfolio. But the ruling rests on R1, not R9: the format's job matched the stills medium before the cost did. When the editorial answer and the cheap answer agree, ship; when they diverge, this org ships the editorial answer — recorded here so the precedent reads correctly later.

---

*Summary: the comics were never underfunded videos — they were carousels wearing a video costume. Let the reader hold the clock, keep the cast off camera and Rod out of frame, retire the audio hole by ruling it unnecessary, cover the first panel like it's the whole ad, and hand EDITORIAL-RECON a better question than the one we had.*
— Sparring, 2026-07-16
