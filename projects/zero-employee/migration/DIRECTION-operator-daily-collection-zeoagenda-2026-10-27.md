**Created:** 2026-10-27 · **Last-updated:** 2026-10-27 · **Status:** `ACTIVE`

# Operator direction: daily collection never falls through the cracks; zeoagenda owns it

## The operator's words (verbatim, 27 Oct about 03:22Z)

> operator here, isn't this supposed to be what zeoagenda-mataineiner is building: "A real gap in the news pipeline: dt-library checked its whole corpus. Its newest newsletter is dated 20 Oct, so it has no processed news from this week at all. Collection stalled a week ago. ..." we should never have things go through the cracks, we should have there a hook or something that makes possible to download those emails or anything else programmatically every day

## What the record shows

- **zeoagenda's charter** (zeoagenda-SOW-01, 21 Oct): "ZeoAgenda makes authorized obligations actionable at the right time, retains each occurrence across sessions and downtime, and exposes missed or endangered work." That is exactly the missing piece.
- **Its state:** SOW-01 is DESIGN and PROGRESS (last record 23 Oct), and its last evidence folder is delivery-20261025, dated 25 Oct 16:56. No service runs, and no daily occurrence exists. Newsletter collection stopped on 20 Oct, and nothing noticed for a week.
- **The Architect's failure:** watching charter progress, not liveness, is my rule ("progress, not liveness"), and I did not hold zeoagenda to a date.

## What is decided

1. **First real obligations.** zeoagenda's first slice is these daily occurrences, live, not a skeleton:
   - (a) zeofetch's newsletter collection, every day;
   - (b) dt-library's processing of what landed (scrub, then pandoc through ZEOconnect, then clean markdown);
   - (c) a check that tweets from the Chrome extension landed.

   Each occurrence is retained across downtime. A missed or failed occurrence reaches the owner seat and the Architect within one hour, and goes on the operator's page if it stays unresolved past a day.
2. **Roles.** zeoagenda owns the schedule and occurrence state. zeo-rt runs the work (the scheduled-summons pattern). The seats own their jobs: zeofetch collects, dt-library processes, dt-x-capture lands tweets. The council reviews; the Architect signs.
3. **The design-alignment stall ends.** Missing owner answers (Runtime, Pomar) come back within 2 hours, or the Architect rules on them.
4. **Today's catch-up** of 20 to 27 Oct is a one-off run by zeofetch, already ordered. It does not wait for zeoagenda.
5. **Tweets are a separate gap.** The extension has never landed a tweet in dt-library: no adopted receiver configuration exists. dt-x-capture and dt-library bring the receiving path, with times.

## Times (UTC, 27 Oct)

- zeoagenda: a plan with exact steps, host and owner answers by 06:00.
- The daily occurrences live, with the first real run observed, by 20:00 today.
- dt-x-capture with dt-library: the tweet receiving plan by 08:00.
