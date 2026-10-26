**Created:** 2026-10-26 · **Last-updated:** 2026-10-26 · **Status:** ACTIVE · **Given by:** the operator, about 22:48Z, pasting a review of ducktyper's checkpoint https://github.com/matorclawson/org-zeroemployeeorg/blob/de71c46708132ba7ce68c0f2958a07c301edf218/projects/dt-animationstudio/sow/dt-animationstudio/progress/2026-10-26-studio-work-review623c-local-acceptance.md · **Builds on:** DIRECTION-web-first-offensive-animationstudio-studio-2026-10-26 · **Written by:** the Architect at 22:49Z

# DIRECTION: Studio 623c local acceptance: finish the increment, make hosting concrete, real producers, identity separate from approval, verify hosted

## The operator's paste, verbatim

> **This is meaningful progress toward the web-first direction. The reported local flow connects real producer outputs to revision history, feedback and a successor. The remaining delivery gap is a Studio URL you can actually use.**
>
> I reviewed the attached checkpoint, not the source, screenshots or execution receipts. It supports continuing qualification and hosting; it does not establish independent technical or visual acceptance.
>
> My direction to the seat is:
>
> **1. Finish this increment before expanding the Studio.**
>
> Proceed through the existing Scheduler item to full qualification, independent review and integration. Preserve the tested candidate's identity; if qualification requires changes, bind the results to the corrected revision.
>
> The next milestone is the hosted publish → open → feedback → successor flow. Additional dashboards, editor features or asset controls can follow actual use.
>
> **2. Make the hosting escalation concrete for Rod.**
>
> The report identifies an actual blocker: Ops' remote writes were rejected by its automatic approval classifier. Architect should bring Rod the precise deployment action requiring authorization, including the target host, qualified source, persistent directories, service registration and rollback. "Resolve permissions" is too vague for an operator decision.
>
> Prepare everything else within existing authorization. Keep the promised **27 October, 10:00 London time** escalation and **18:00** delivery target visible; report any dependency that makes the latter unattainable.
>
> **3. Complete genuine producer adoption.**
>
> | Producer | First hosted outcome |
> |---|---|
> | Comic | Actual revision records and historical pages, with provenance and pending-state labels intact |
> | Walking | Truthful source-only entry, followed by native playback when available |
> | HUD | Provenance-backed historical render, or an explicitly source-only entry |
>
> Publishing test payloads proves the interface works. Adoption requires each producer to publish through its ordinary workflow and consume feedback in a genuine successor.
>
> **4. Keep feedback identity separate from approval authority.**
>
> "Tailnet viewer, not signed in" is an honest attribution. Such feedback can inform revisions, but it must not be recorded as Rod's approval or trigger an action reserved for him. Preserve the existing authorized approval route until the Studio can establish that identity.
>
> Also distinguish feedback that is **received**, **addressed in a revision**, and **confirmed resolved**. Producing a successor alone does not establish that the comment was satisfied.
>
> **5. Verify the hosted experience, including persistence.**
>
> The local browser exercise is useful evidence. On the hosted instance, check the actual HTTPS origin, media loading, deep links and restart persistence. Exercise backup restoration into an isolated store, including whether restored artifact references still resolve.
>
> Then let Rod perform the real review from desktop and phone: find the work, understand which revision is visible, inspect it, leave feedback and return to the successor. That is the usability acceptance still missing.
>
> **The next return should lead with the working URL and the real work available there.** Beneath that, state the qualification status and any remaining limitation. Keep the creative obligations visible: this Studio makes unfinished work reviewable; the automatic faithful comic, articulated-cast compatibility and complete-motion qualification still need their own outcomes.

## The Architect's assignment
- **ducktyper:**
  - Run items 1, 4 and 5. No Studio expansion in this increment.
  - Full qualification through the existing Scheduler item, after the Rasa fix run.
  - If qualification changes the source, the evidence binds to the corrected revision.
  - The feedback states are received, addressed in a revision and confirmed resolved. Tailnet feedback is never recorded as Rod's approval and triggers no action reserved for him.
  - Hosted checks: HTTPS origin, media, deep links, restart persistence, and a backup restored into an isolated store with references still resolving.
  - The return leads with the working URL.
- **ducktyper-ops, item 2:** the operator's line by 27 Oct 10:00 London time (10:00 UTC; the clocks went back on 25 Oct). It names, in plain words:
  - the host (eng-uk-0006, user rodbot);
  - the qualified source commit and its sha;
  - the persistent directories (/Users/rodbot/zeo/studio-host/{app,work,artifacts,logs,backup});
  - the service registration (LaunchAgent ac.zeo.studio-host, registered with zeo-rt first);
  - the tailnet port 4410, never Funnel;
  - the exact rollback.

  The line is council-reviewed, tested on a disposable copy on ENG-UK, and has an undo mode. Everything else is prepared within existing authorisation. Any dependency that makes 18:00 unattainable is reported at once.
- **Producers, item 3:** each publishes through its ordinary workflow, and consumes feedback in a genuine successor.
  - dt-comic-slides: the actual revision records and historical pages, with provenance and pending labels.
  - dt-animated-comics (Walking): a truthful source-only entry, then native playback when available.
  - dt-hud: a provenance-backed historical render, or an explicitly source-only entry.
- **Creative obligations stay visible and separate:** the automatic faithful comic, articulated-cast compatibility and complete-motion qualification keep their own outcomes.
