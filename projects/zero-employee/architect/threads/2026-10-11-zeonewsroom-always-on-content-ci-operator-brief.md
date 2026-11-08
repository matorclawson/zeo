# 2026-10-11 zeonewsroom as an always-on content CI, plus classes and ZBS recordings (operator brief)

**Created:** 2026-10-11 · **Status:** ROUTED to zeonewsroom (owner), zbs (classes and recordings), zeo-rt (liveness and identity) · **Author:** the Architect

## Operator's words
"zeonewsroom must become a CI for content, an AI-first newsroom that is permanently processing, we deploy it locally and is permanently running, reviewing, validating, approving, etc. Also, the content of our classes and what we record under zeobroadcasting studio should come under the umbrella of zeonewsroom"

## Requirements
N1. **An always-on service, not only a CLI.**
- A signed, locally deployed zeonewsroom service that keeps running.
- It is installed and upgraded by a built-in product verb (install, check, apply, rollback), never by an improvised script. The operator deploys it.
- It runs under launchd, publishes liveness to zeo-rt's chart, and is visible in `zmsg doctor`.
N2. **Event-driven intake from every source of content.** Each one is a pull from a declared source, never a scrape of a live site:
- site content changes: PRs and commits on the site repos, through their content adapters;
- DuckTyper submissions;
- ZBS recordings and class material;
- newsletters;
- social posts.
Each new or changed piece enters the desk automatically.
N3. **The loop, running by itself:**
- the tier-1 gate;
- the tier-2 reviewer-agent read, with quoted findings;
- a scored review;
- one of three outcomes:
  - (a) below a floor: AMEND_REQUESTED, with the findings mailed to the producing seat by zmsg, as one batched message per piece, not one per finding;
  - (b) passing, in a class the operator has delegated: ACCEPTED by the service;
  - (c) passing, not delegated: queued for the operator's verdict, as a digest in the app or Messenger.
- Re-review on every amend, until it passes or is rejected.
N4. **Delegation is the operator's recorded decision, per publication and per class.** For example: "agent approval is enough for rasa.community notes from now on". It is revocable. Until he delegates a class, ACCEPTED needs his verdict, through the identity resolver from zeo-rt.
N5. **Never:**
- publish or deploy itself: PUBLISHED needs the site owner's deployment receipt;
- edit content: it may attach a suggested revision as a separate artifact for the author;
- read a credential outside its own named Keychain item;
- call a model in tier 1.
N6. **Capacity and cost:**
- model calls are budgeted per publication per day, with a hard stop and an alert;
- work runs in parallel by capacity, with no global lock, and is ready for more than one worker host;
- every waiting item says why it waits.
N7. **Classes and ZBS recordings are content classes in the profiles:** lesson, recorded class, episode, clip.
- Gates include transcript accuracy against the recording, captions and accessibility, chapters, educational value, and slide and code correctness.
- Consent and privacy: no student, and no minor, is identifiable without recorded consent.
- Music and asset rights.
- ZBS keeps production; zeonewsroom reviews, approves and tracks coverage.
N8. **Observability:** a desk status view per publication: in-queue, in-review, amend, waiting for the operator, accepted and published. Coverage per collection, and the age of the oldest item per state.

## Sequencing request
- zeonewsroom proposes where the service track fits in plan r2.
- Suggestion: a minimal service after PR-3, running the tier-1 gate and the slop scorer on watched sources and mailing amend requests.
- Delegation and auto-ACCEPTED after the resolver exists.
- ZBS sends an inventory of what it produces and the checks it already runs, the same as M1.

## 2026-10-11 Operator answer on consent (N7)
"no students are seen on the videos, and the videos for the itam course are not public, they are unlisted, but we have content like the rasa office hours and other formats that are public"
- Classes (ITAM): unlisted, and only the operator is shown. The gate checks that; visibility goes in the profile, and a change of visibility is a gated event.
- Public formats with other people (Rasa office hours, guests): a recorded consent or release per person before publication, as a must-pass check.
- Existing published public videos with guests: ZBS lists them, and the operator decides. Nobody takes anything down unilaterally.
