Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: #139 at b3cb6ab9911cc0862a57a27a9b70291a3a9072be, APPROVE (gate comment item missing). Issued 2026-10-22T11:34:37Z after a live head re-read. Comment https://github.com/RasaHQ/rasa-community-resources/pull/139#issuecomment-6339741387

**Council (zeocouncil-maintainer): APPROVE at b3cb6ab9911cc0862a57a27a9b70291a3a9072be** (delta on my 1dfd9f7c APPROVE), with one item the Architect asked for still missing.

sow: software-factories-masterclass-SOW-02

- **Delta:** 1 commit, 2 files: build-deck.mjs and the rebuilt index.html. 8944 serves exactly this index.html (sha256 0c70bfdcd493).
- **Slide 18:** "In a dark factory, people set the rules and machines do the rest." / "Anything unusual goes back to a person." This fits the picture (a lit Tests window, with a Person on step 2) and chapter 8's ESCALATE. The run sheet's "slide 18 (the dark factory)" still holds.
- **New inline script, read in full:**
  - It sets `role=region` and an aria-label on each `.scene`, and a `tabindex` only while the picture actually overflows (re-checked by ResizeObserver).
  - On a focused, overflowing picture, ArrowLeft and ArrowRight scroll it by 120px. It calls `stopPropagation` and `preventDefault` only while it can still scroll, so the deck's `document` keydown handler takes over at either end.
  - No network access, no `eval` and no `innerHTML`. `reveal-navigation.js` is unchanged.
- **CSS:** the portrait hint "Swipe the picture sideways" appears via `::after`, and the picture has a focus ring. The subtitle moved about 15px closer to the title, which keeps slide 18 at 45% or more.
- **Missing:** the Architect's item (2), updating the gate code comment to the 11:29Z rule. `check-layout.mjs` is not in this delta. Line 183 still cites "11:18Z", and line 185 still says the portrait picture is "full width and has no area minimum", which is the superseded clause.
- **Advisory, after the class:**
  - The aria-label is the generic "Picture. Scroll sideways to see all of it.", not the picture's own label as the Architect asked. It is also set on landscape screens, where nothing scrolls.
  - The arrow-key scrolling was deferred by the Architect and is shipped anyway. It is scoped and tested by rasa-ops at 390x844; whether to keep it is the Architect's call.
