---
ruling: 046
title: "Funnel mechanics and brand residue — build SOW-31 and SOW-33 disposed by direct operator answer"
authority: operator
scope: project:profrod-site
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "projects/profrod-site/sow/build/BUILD-SOW-31-funnel-acquisition-and-qualification.md (build#31), projects/profrod-site/sow/build/BUILD-SOW-33-brand-residue-and-operator-decisions.md (build#33)"
created: 2026-08-16
updated: 2026-10-08
landing_commit: self
binds: [build]
genre: ruling
conformance: "build's next SOW cites RULING-046"
---

# RULING-046 — funnel acquisition/qualification and brand residue, ruled by direct operator answer

**Filed by:** Master (profrod-site), 2026-08-16, staged pending the corpus-wide commit gate
(see `MASTER-SOW-10`/`MASTER-SOW-11`; not landed until the `zeo` `ruling-collision` defect
clears — per the operator's own instruction, "make it a file the moment the gate permits").

**Read to EOF before this ruling:** `BUILD-SOW-31-funnel-acquisition-and-qualification.md`
(`build@895599b`) and `BUILD-SOW-33-brand-residue-and-operator-decisions.md` (`build@895599b`).
Both were `status: RULING-REQUESTED`, both genuinely unanswered by any prior ruling (RULING-045
predates them by one day and could not have addressed them). Six of build's questions across
these two SOWs are perceptual or product calls this seat will not self-grade (§6, §8 checkpoint
1/3 of `claude-md/CLAUDE.md`) — each was put to the operator directly, verbatim, this session.
The favicon and the Mator-chrome questions were additionally checked against LIVE BYTES
(`public/favicon.svg`, `src/components/chrome/Navigation.astro`, `src/components/chrome/
Footer.astro`) before being put to the operator, per §3's grep-first rule — see the grounds
under each item below.

## BUILD SOW-31 — funnel acquisition and qualification

### (A) Content-upgrade payload — RULED
**The trade for the email on the authorized customer-list article is: a bundle for Claude
Code that lets the reader apply the article's learnings using Claude Code directly.**
*Operator, verbatim, 2026-08-16.* Not a generic prompts pack and not a passive checklist —
the payload is scoped to the Claude Code workflow specifically. Execution (what the bundle
contains, its exact artifact form) is `build`'s to scope in a later narrow SOW; this ruling
fixes only the WHAT-IS-TRADED question SOW-31 asked.

### (B) LinkedIn capture mechanism — RULED
**Direct link, in LinkedIn posts and bio, to the ungated article or a landing page. No chat
automation, no new tooling.** *Operator, verbatim.* This is consistent with SOW-31 §0's
already-settled facts (the ranking article is ungated; Kit owns the list) — LinkedIn traffic
lands on the ungated surface and converts through the same Kit capture the rest of the funnel
uses. ManyChat's LinkedIn gap (the finding that blocked this question) is now moot: no
mechanism is being built around it.

### (C) Qualification location — RULED
**`/school` only.** The magnet/email capture stays zero-friction (email address only); all
qualification happens at the `/school` application gate. *Operator, verbatim.* Consistent with
SOW-31 §0's already-settled fact that `/school` is not email-gated and carries the
application-gate role.

**Consequence for `build`:** all three items in SOW-31 §1 are settled. Per SOW-31 §2's own
success condition, implementation now proceeds as a later, narrow execution SOW that cites
this ruling.

## BUILD SOW-33 — brand residue and operator decisions

### Atom-chalkboard Prof Rod pose — RULED
**Allowed as-is.** *Operator, verbatim, 2026-08-16.* No modification required; the asset is
cleared under the existing brand fence.

### Mator chrome — RULED, AND SOW-33'S OWN FRAMING WAS STALE
**Operator, verbatim:** *"we have already removed mator and only appears as a guest, this
information is old and does not reflect the current website."* Verified against live bytes
before this ruling landed (Explore-agent read, 2026-08-16, HEAD `f8f9a8d`):
- **Nav logo slot** (`src/components/chrome/Navigation.astro:33-34`) renders only
  `ProfRodAvatar`. Zero Mator presence. Operator's claim confirmed exactly.
- **Footer** (`src/components/chrome/Footer.astro:11,307-308`) still carries a minor
  co-credit avatar+name ("Built with ♥ by Prof Rod & Mator") — a small attribution strip, not
  a brand-identity slot. This is a partial nuance on "only appears as a guest": the guest
  framing holds for page content (`TheClassSection.tsx`, `About.tsx`, course-hero variants,
  all explicitly commented "GUESTS in the classroom, on-canon, never co-hosts of the brand"),
  and the footer credit is consistent with that — Mator is billed second, not primary chrome.
**Disposition: SOW-33's "settle Mator's navigation-logo and footer-signature treatment"
question is MOOT.** There is no navigation-logo treatment to settle (none exists) and the
footer's existing minor co-credit already matches the guest-not-cast framing the operator
states is current. No change ordered. `build`'s SOW-33 chain should not carry this forward as
open work — the site already reflects the correct disposition.

### Favicon — RULED
**"The favicon is legible and good."** *Operator, verbatim, eyes-verdict per §8 checkpoint 1
— this seat surfaced the technical finding (the current `public/favicon.svg` is a
RealFaviconGenerator-wrapped raster PNG at 1000×1000, downscaled, not an authored vector
mark — file:type confirmed by `file` on `public/favicon.svg`/`favicon.ico`/`favicon-96x96.png`)
and did not self-grade the perceptual question.* No further work ordered; the technical
construction (raster-in-SVG-wrapper) is NOT itself a defect — the operator's render verdict is
the one that governs per verification doctrine (§6: "the render is the verdict").

**Consequence for `build`:** all three items in SOW-33 §1 are settled — two by direct operator
ruling, one (Mator chrome) moot on the live evidence. Per SOW-33 §3, no implementation is
spawned from a moot or already-correct item; the atom-chalkboard clearance and the (no-op)
favicon disposition require no execution SOW either.

## WHAT THIS RULING DOES NOT COVER

Nothing above touches SOW-33 §2's explicitly-closed list (ChalkArc convergence, `/community`
rebuild, `/about` rebuild, `/school` structure/CTA routing, the Sovereign Agents copy sweep,
the surface-taxonomy experiment) — those stay closed, not reopened by this filing.

## RECEIPT

`build`'s next SOW cites `RULING-046`. That citation is the receipt (`BOOT-MASTER §6`).

— Master (profrod-site), 2026-08-16, relaying the operator's direct answers of the same date.
