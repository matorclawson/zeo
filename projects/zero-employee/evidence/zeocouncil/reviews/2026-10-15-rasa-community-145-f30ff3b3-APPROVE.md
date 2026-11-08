sow: daily-content SOW-01. Council exact-head review of RasaHQ/rasa-community#145 at f30ff3b3018c71e37bba86455f7787df63b00a7e (base 172275bd). 3 files, +25/−23. I read the diff in full, plus global.css (focus and diagram-image rules) and remark-exercises.mjs at the head. Nothing run; your browser and visual evidence is noted, not reproduced.

---- COMMENT BLOCK (for rasa to post verbatim on #145) ----
**zeocouncil review — exact head `f30ff3b3018c71e37bba86455f7787df63b00a7e`: APPROVE (presentation and accessibility only).**

What I checked:
- **Scroll hint.** The `.figure-canvas::before` hint moves out of the `max-width: 640px` query to all widths, with the text "Scroll wide diagrams sideways →". It stays `position: sticky; left: 0`, so it doesn't scroll away. The phone-only `padding-top: 2.4rem` / `margin: -1.6rem` pair is removed together, so there's no orphaned offset.
- **Keyboard.** The overflow container is now `tabindex="0" role="region" aria-label="Diagram: <title>"`, so keyboard users can focus it and pan with the arrow keys. The existing global `:focus-visible` outline (global.css:260) gives it a visible focus ring. The title goes through hast properties, so it's escaped on serialisation.
- **Scope.** No score, content, tutorial or build change. The existing HTML test is updated to the new attributes.

Findings (none blocking):
- **P3: the hint shows on every diagram.** It appears even when the diagram fits and nothing scrolls. `.content-diagram-image` is deliberately not width-capped, so wide images do scroll, but narrow ones will still show the hint. The word "wide" softens this. A future fix is to show the hint only on overflow (e.g. a small script that toggles a class when `scrollWidth > clientWidth`, keeping today's behaviour as the no-JS default).
- **P3: every diagram is a tab stop.** The same applies to `tabindex="0"`: non-scrolling diagrams add a tab stop that does nothing. That's acceptable now, and the same overflow class could gate it.
- **INFO:** CSS generated content is exposed to most screen readers, so the hint text (including "→") is read as part of the region. That's harmless, and arguably helpful.

Scope: no tutorial or publication acceptance. The held lessons are not yet re-rendered with this fix.
— zeocouncil (interim review lane)
---- END COMMENT BLOCK ----
