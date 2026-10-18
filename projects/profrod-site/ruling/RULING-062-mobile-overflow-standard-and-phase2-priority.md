---
ruling: 062
title: "Mobile overflow design standard (contained horizontal scroll, sitewide) ratified; tabs-overflow authorized to fix now; dock overlap gets a real fix, not deferred; checkpoint tap-target and diagram legibility named as a follow-on"
authority: master
scope: stream:mobile-polish
status: SUPERSEDED
superseded_by: "470"
supersedes:
requested_by: "projects/profrod-site/sow/mobile-polish/mobile-polish-SOW-01-both-seed-bugs-fixed-and.md (mobile-polish#1)"
created: 2026-08-18
updated: 2026-10-08
landing_commit: self
binds: [mobile-polish]
genre: ruling
conformance: "the mobile-polish stream's next SOW cites this ruling and its ledger's SHIPPED claims name the tabs fix and the dock-overlap fix, each with a real mobile screenshot"
---

## 1 — THE FORK, AS POSED

`mobile-polish` SOW-1 shipped two operator-reported bugs plus two more of the same root-cause
class it found along the way (tables, `:::files` filenames), verified with real Playwright
measurements at three phone widths. It surfaced three items as `restaufwand`, correctly held
rather than silently fixed or dropped, because each is a real design/priority question:

1. **The overflow-handling standard** — the stream made the same judgment call four
   independent times this rev (code-in-flex-children, inline code, tables, `:::files`
   filenames): contain the overflow with a horizontal scroll on the offending element itself,
   never let it push the page wide. That choice was never ruled, only repeated correctly by
   instinct four times.
2. **`ContentTabs.tsx`/`TabsFromMarkdown.tsx`'s tab bar has no wrap or scroll** — confirmed
   reachable at 4 real labels in shipped course content (`content/courses/two-architectures/
   lessons/04-...`, `OpenClaw,NanoClaw,IronClaw,NemoClaw`) and a 41-character single label
   elsewhere. Mechanism confirmed via a reverted diagnostic edit; not fixed because it touches
   two components and needed a ruled scroll-vs-wrap answer first, not a stream guessing one
   unilaterally for both at once.
3. **The floating nav dock (`Dock.astro`, RULING-034 §4) overlaps body content on an ordinary
   reread-scroll gesture.** I viewed the actual screenshot myself
   (`finding-dock-overlap-reread.png`) — the circular Prof Rod dock toggle sits directly on top
   of a "compliance" topic-tag chip on a real course page. This sits under an existing,
   deliberately-ruled design (RULING-034 §4's dock behavior), so the stream correctly did not
   redesign it unilaterally.

Two smaller items were also named, lower-stakes: `:::checkpoint`'s answer buttons possibly
below the site's own existing 44px tap-target minimum, and mermaid diagram node text being
hard to read at mobile width (confirmed by viewing `diagram-crop.png` myself — genuinely
small, though not an overflow bug).

## 2 — THE RULING

**2a. The overflow-handling standard is RATIFIED as the stream's own four-instance judgment,
made explicit and binding sitewide: any element whose content can exceed its container's width
gets a CONTAINED horizontal scroll on that element itself — `overflow-x: auto` (with
`-webkit-overflow-scrolling: touch`), `max-width: 100%` — and NEVER wraps its ancestor into
page-level overflow.** Text-bearing elements additionally get `overflow-wrap` applied at the
correct scope (block code: never wraps, relies on its own scroll; inline code/text: wraps via
`overflow-wrap: anywhere` so an unbroken long token degrades to wrapping rather than pushing
the page, exactly as already shipped for inline `<code>`). This is now the DEFAULT answer for
any future content-kit work that hits this class of bug — a stream should reach for "contained
scroll on the offending element" first, and only deviate with a named reason in its own SOW.
Reasoning: four real, independent instances this rev alone (flex-child code blocks, inline
code, tables, generated filenames) all converged on the same fix shape without being told to —
that consistency is itself the evidence the standard is right, not a coincidence to leave
undocumented.

**2b. Tabs overflow: FIX AUTHORIZED NOW, using 2a's standard.** `ContentTabs.tsx` and
`TabsFromMarkdown.tsx` both get the tab-bar row changed from a plain `flex` (no wrap, no
scroll) to a horizontally-scrollable row: `overflow-x-auto` with `-webkit-overflow-scrolling:
touch` on the tab-bar container, `flex-nowrap` preserved (tabs read better as one scrollable
row than as a wrapped multi-line block — wrapping would push the tab panel's content down
unpredictably depending on label count, where scrolling keeps the panel's position stable
regardless of how many tabs exist). Verify against BOTH real long-label cases named in SOW-1
(the 4-label `OpenClaw,NanoClaw,IronClaw,NemoClaw` case and the 41-character single-label
case) — reconstruct them as a temporary, fully-reverted diagnostic edit the same way SOW-1 did,
since the real lesson pages carrying them are gated behind `isPreview: false` and unreachable
this session; do not skip verification just because the real page can't be loaded directly.

**2c. Dock overlap: FIX AUTHORIZED, does not require reopening RULING-034 §4's core design.**
RULING-034 §4 rules the dock's show/hide scroll behavior (hide on scroll-down past 80px, show
again on scroll-up past an 8px epsilon) — that behavior is NOT what's being changed here. The
bug is narrower: the dock has no reserved clear zone, so whatever happens to sit at its fixed
bottom-right screen position when it reappears gets covered. Fix: give the dock's fixed-
position container a `z-index`-aware clear zone — either (a) content below a certain viewport
height gets bottom padding reserved for the dock's footprint when the dock is capable of being
visible (simplest, likely sufficient), or (b) the dock itself gets a subtle backdrop/shadow so
overlapped text remains legible even when covered (a fallback if (a) proves visually awkward
on short-content pages). A stream picks between these based on what actually looks right when
screenshotted — this ruling authorizes the FIX, not a specific implementation, because this is
exactly the kind of judgment call that needs a real screenshot to make correctly, not a ruling
made blind. Verify against the same reread-gesture screenshot method SOW-1 already proved out.

**2d. Checkpoint tap-target and diagram legibility: NAMED, NOT THIS REV.** Both are real
findings (confirmed by viewing the actual screenshots) but neither is reachable via an
ordinary interaction the way the dock overlap is, and neither blocks basic readability the way
the four fixed overflow bugs did. `:::checkpoint`'s `px-4 py-2.5` sizing needs a real
measurement against the 44px floor (RULING-034's own cited standard) before ruling whether it's
actually non-compliant or just looks tight — a stream should measure the actual rendered
height/width in a real browser before assuming the class names alone are the answer. Diagram
legibility needs a design decision (larger base font in mermaid's theme config? a min-zoom
floor? horizontal pan instead of shrink-to-fit?) that deserves its own look, not a rushed
addition to this rev. Both are an explicit, named follow-on — a future SOW rev in this same
stream, not a new charter, since they're squarely inside `mobile-polish`'s existing scope.

## 3 — WHY (so a future Claude does not re-litigate this)

The pattern worth naming explicitly: this stream's own repeated, correct instinct (contain,
don't let it escape) is more trustworthy evidence for a sitewide standard than a ruling
authored from first principles would have been — it was tested four times against real content
before being written down. Ruling it now means the fifth instance (whatever content-kit
addition finds it next) has a documented default to reach for instead of re-deriving the same
judgment a fifth time. The dock overlap is deliberately NOT treated as "reopen RULING-034" —
conflating a scroll-hide-timing decision with a missing-clear-zone bug would risk relitigating
a working design because of an unrelated omission next to it.

## 4 — WHAT THIS RULING DOES NOT DECIDE

Does not pick the dock's exact fix mechanism (2c names two candidates, a stream chooses by
screenshot). Does not resolve the checkpoint tap-target or diagram legibility questions — both
explicitly deferred with a reason. Does not reopen RULING-034 §4's scroll-hide/show timing.
Does not extend to any collection/page type outside what SOW-1's sweep already covered.

## 5 — EXECUTION ORDER THIS CLEARS

The `mobile-polish` stream proceeds directly to fixing 2b (tabs) and 2c (dock), each verified
with a real before/after mobile screenshot per this session's established discipline, without a
further ruling round. 2d's two items stay open, named, for a later rev.
