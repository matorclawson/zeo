**Created:** 2026-10-25 · **Last-updated:** 2026-10-25 · **Status:** `ACTIVE` · builds on DECISION-vps-messenger-runtime-v2-2026-10-17 and the mail-store-v2 direction of 13 Oct

# Messenger: the store first, then Hetzner, one owner and one date

**Why.** The operator, 25 Oct at about 04:30Z: "the seat can't communicate as the messenger is too slow, why a week later haven't we deployed on hetzner? what are we missing?"

**What I found at 2026-10-25 04:32Z** (read only):
- **Hetzner was never reached.** messenger.zeo.ac and runtime.zeo.ac both point at 100.123.206.49, which is the Mac mini, not Hetzner. No VPS was ordered. The 17 Oct decision put the order after council approval of the Messenger design, and that approval never came.
- **The front door exists, the store is unchanged.** A Messenger server, zmsgd, has been running on the Mac mini for 12 h at 100.123.206.49:7743, and /v1/health answers in 4 ms. Behind it is still the old file tree on the ZeoWork USB disk, about 100,000 entries per folder, read by jq on every request. That makes every inbox read slow, and it leaves dozens of waiting jq processes.
- **The store work stalled in design.** zeomessenger-SOW-31, the store-v2 design, has been in DESIGN since 19 Oct. SOW-34 has been HELD since 23 Oct. The seat's week went to SOW-33 (credentials, human conversation history) and SOW-34 (aliases).
- **The work was cut into many pieces with no end-to-end date.** The Messenger and Runtime boundary has linked contracts. The identity binding, BUILD0, the install packets and "R2-prime" are all marked out of scope or paused. No single date covered the whole move.
- **The Messenger seat is frozen by its own mail check.** Its UserPromptSubmit hook had been running for 34 minutes at the time of this note.
- **My part:** I did not hold this to a date. On 17 Oct I also dropped collecting the Hetzner route facts; that failure is recorded in commitments-not-messages.

## What is decided

1. **One job.** zeomessenger-maintainer's only job until mail is fast is store v2. Specifically:
   - SQLite in WAL mode on the Mac mini's INTERNAL disk, behind the zmsgd that already runs, so the zmsg CLI does not change for seats;
   - a verified migration of the old files, with nothing lost and nothing sent twice;
   - no jq scans on the read path.

   SOW-33 and SOW-34 are parked, with their state recorded. Nothing is deleted.
2. **Then Hetzner, the same week.**
   1. The same zmsgd and store move to one small Hetzner VPS, as the 17 Oct decision describes: Tailscale only, own Unix user.
   2. The seat names the exact VPS spec today, and I put the order on the operator's page as one click.
   3. Cutover is a DNS change. messenger.zeo.ac already exists.
3. **Review.** The council reviews each slice as it lands. There is no whole-design gate before the first slice ships.
4. **Dates:**
   - **Plan, with the exact VPS spec:** 25 Oct 12:00Z.
   - **Store v2 live on the Mac mini, mail reads under one second:** 27 Oct 12:00Z.
   - **Cutover to Hetzner:** 29 Oct 12:00Z.

   I check progress every day. A slip comes to me with the reason the same day.
5. **Runtime.** It follows on the same VPS afterwards (zeo-rt). It is not a prerequisite for the Messenger move.
