---
design: workspace-triple
project: zeocore
genre: design
created: 2026-08-31
status: DECIDED
decided_into: projects/zeocore/ruling/RULING-408-workspace-designs-decided.md
---

QUESTION: RULING-406 decision 1 ruled the typing HYBRID — `dict[str, object]` in transport, `dict[str, Any]` at the public boundary. Which shared leaf models get real types, and exactly where does the `Any` seam sit?

APPROACHES:
- name: A — no leaf models; every request body is `dict[str, Any]` at the boundary
  evidence: "Matches Calendar exactly. `calendar/protocols.py:252-268` passes `start`, `end`, `attendees` as `dict[str, Any]`, and its line-6 docstring claims the module avoids `Any` — so the file falsifies itself and the real convention is untyped bodies. Verified live from discovery 2026-08-28: the `Request` union carries 69 kinds in Sheets, 40 in Docs, 44 in Slides = 153 total."
  tradeoff: "Zero type safety on the highest-traffic surface. A caller building a 69-kind union gets no help from the type checker, and the mistakes are silent runtime 400s from Google rather than local errors."
- name: B — type the four shared leaves, leave request bodies open
  evidence: "`GridRange`, `Color`, `TextStyle`, `NumberFormat` recur across many of Sheets' 69 kinds and are small, stable, closed shapes. Typing only these keeps the `Any` seam at the request-kind level while making the parts a caller actually hand-builds checkable."
  tradeoff: "A partial guarantee is easy to misread as a total one. Requires a stated rule for which leaves qualify, or it becomes an arbitrary list that grows by taste."
- name: C — TypedDict per request kind
  evidence: "Maximal safety. Directly contradicted by scale: 153 request kinds across the three, and RULING-406 decision 6 ruled CURATED surface precisely because the full inventory could not be bounded — an argument that now cuts harder, since the inventory is measured rather than guessed."
  tradeoff: "153 TypedDicts is a second library. It also freezes against an API that revises: discovery `revision` reads 20260828 for all three, i.e. they move."

NOT DECIDING HERE: the escape-hatch signature RULING-406 decision 6 requires; whether `spreadsheets.values.*` (a separate, plainly-typed, non-batchUpdate surface — 10 of Sheets' 17 methods) is typed more strictly than the batchUpdate path; and whether Calendar is retro-fitted to whatever is chosen here.
