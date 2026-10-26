**Created:** 2026-10-26 · **Last-updated:** 2026-10-26 · **Status:** ACTIVE · **Given by:** the operator, about 21:58Z · **Builds on:** DIRECTION-zeoapp-web-first-mantle-cards-2026-10-26 · **Written by:** the Architect at 21:59Z

# DIRECTION: a web-first offensive; the dt-animationstudio web studio becomes the place to see the work

## The operator's words, verbatim
> operator here, also, this is an opportunity for having a web-first offensive and make use of infrastructure and apps that we built but are not really using, for example, we built a quite extensive web studio for dt-animationstudio, we said that the editing and authoring are agentic first, but we don't have a place to showcase updates or intermediate or final results, the seat has to generate either a markdown or create a small html page to showcase what it is doing.

> **Yes—make the existing dt-animationstudio web studio the default place to see the work.** Agentic authoring still needs a usable human interface for inspecting progress, comparing revisions and directing changes. Repeatedly generating Markdown reports and disposable HTML galleries leaves that interface unfinished.
>
> I would add this direction to the seat's mandate:
>
> > **Operator direction: web-first delivery through the existing studio**
> >
> > Extend the existing web studio into the persistent place where Rod can inspect work in progress, review intermediate results and experience final outputs. First inspect and reuse what the studio already provides, then complete the missing connections.
> >
> > **Agentic-first describes how we author and edit. The studio is where that work becomes visible and reviewable.** Human feedback should return to the agentic workflow as a durable revision request tied to the result being reviewed.
>
> The first useful experience should be a stable URL for each work, with:
>
> | View | What Rod should find |
> |---|---|
> | Overview | Latest result, current stage, what changed and what needs his attention |
> | Preview | Actual comic pages, animation or HUD output, with complete playback where applicable |
> | Revisions | Previous outputs and a straightforward way to compare them |
> | Feedback | Comments attached to a revision, page, scene or time in playback |
> | Evidence | Source briefing, package identity, checks and known limitations, available when needed |
>
> **The default view should show the work itself.** A large preview and a short explanation of the change should come before implementation logs. Clearly distinguish a source-only change, a render awaiting review and an accepted result. If rendering fails, retain the last available preview and identify which revision it belongs to; do not make an old result appear current.
>
> For the reusable scene elements, the first increment can connect an actual existing work to this experience: show the available preview, expose the pending revision's status, then replace that status with its native output when qualification produces it. That gives the current engineering work a real consumer without making a studio redesign a prerequisite for rendering.
>
> A few architectural requirements matter:
>
> - Agents publish results and status through a shared service/API; the studio reads that same state.
> - Each revision has a stable identity and URL. "Latest" points to a revision without overwriting its history.
> - Feedback records the exact output Rod saw and remains visible through the resulting revision.
> - Large media and logs stay in artifact storage; the application keeps their references and provenance.
> - Existing Markdown and review packets remain useful exports, generated from the same underlying records.
>
> **Do not build another standalone showcase page for this increment.** Inspect the existing studio, identify the smallest missing path from an agent's output to a browser preview, and implement it end to end.
>
> The next return should lead with **a working studio URL, what Rod can inspect there, and what interaction is available**. Completion means an agent can publish a revision, Rod can open and review it, and the next revision preserves that feedback and history. This makes the studio part of everyday production rather than another application we have built but do not use.

## The Architect's assignment
- **dt-animationstudio studio, end to end:** ducktyper (dt-animationstudio-maintainer) owns it. The mandate above is added to its governing SOW. ducktyper-ops operates and hosts the studio on the tailnet, never Funnel, like the broadcasting studio and ZeoApp's staging.
- **Producers:** dt-comic-slides, dt-animated-comics and dt-hud publish their revisions through the studio's shared service. They produce no more standalone Markdown or HTML showcases for new work. Their existing reports become exports from the same records.
- **First increment:** one actual existing work. The recommended one is the comic engine work that merged today (dt-animationstudio PR 341). Its first view shows the available preview and the pending revision's status, then its native output once qualified.
- **Feedback:** stored durably against the exact revision Rod saw, and visible through the next revision. Large media and logs stay in artifact storage, with references and provenance only in the application.
- **Relation to ZeoApp:** ZeoApp links to each work's studio URL from "What is happening?". It does not copy the studio.
- **The offensive, beyond the studio:** every seat that owns a built web application or surface reports its URL, who it is for, whether it is used, and the smallest missing path to everyday use. zeocontrolling collects these in the next INDEX slot. The Architect then puts the unused ones on the operator's page as candidates, most valuable first.

## Times
- ducktyper's return, leading with a working studio URL, what Rod can inspect and what interaction is available: by 27 Oct 18:00Z, alongside ZeoApp's page. A first inspection of what the studio already provides and the smallest missing path: by 23:30Z today.
- The web-surface inventory: in zeocontrolling's next INDEX slot, by 27 Oct 01:15Z.
