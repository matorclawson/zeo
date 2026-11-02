**Created:** 2026-10-28 · **Last-updated:** 2026-10-28 · **Status:** `ACTIVE` · Amends DIRECTION-operator-hetzner-now-2026-10-28.md (the whole-volume copy) and the Architect's 21:48Z recommendation on how profrod.ai sign-ups reach Loops.

# Operator direction: ZeoWork is legacy; recurring jobs are designed together

At about 03:10Z on 28 Oct the operator wrote:

> "regarding this point: 'One decision for the profrod.ai newsletter: how do new sign-ups reach Loops?', this needs to be programmatic, and i assume for that we have zeoagenda? why should it be zeoconnect? zeoconnect is a router and gate keeper, but why should it be responsible for recurring tasks? We could think on centralizing logic there, but we should discuss it with all the seats involves: zeoagenda, zeoconnect, zeoruntime, the council, you, etc. Regarding zeowork, the easiest is to assume that everything inside zeowork is legacy and just leave it there and ignore it and start working with zeowork2 and hetzner"

## Binding points

1. **ZeoWork is legacy.** Nothing is bulk-copied from it. It stays mounted and read-only in practice; no new work, clone, gate, store or record is created on it. New work goes to ZeoWorkCS (the case-sensitive volume on the ZeoWork02 drive) or to Hetzner. A seat that needs something from ZeoWork copies only that, into its own folder on ZeoWorkCS, and says so in its next report.
2. **The bulk rsync stops.** The mail store already on ZeoWorkCS stays as it is. The volume rename is no longer needed.
3. **profrod.ai sign-ups to Loops must be programmatic.** The Architect's recommendation that ZEOconnect run it is withdrawn. ZEOconnect is the router and gatekeeper; recurring tasks belong elsewhere, most likely zeoagenda. The design is agreed together by zeoagenda, zeoconnect, zeo-rt (zeoruntime), the council and the Architect, and the operator decides on that proposal.

## Owners and times (UTC, 28 Oct)

- **zeo-rt:** stop the bulk rsync now; confirm what is on ZeoWorkCS.
- **zeoagenda:** writes the joint proposal for recurring jobs (who schedules, who executes, how ZEOconnect gates the Loops writes, how standing permission is granted), with zeoconnect, zeo-rt and the council's comments folded in, by 12:00. The Architect puts it on the operator's page.
- **Every seat:** from now on, new work on ZeoWorkCS or Hetzner only.
