# RULING-225: INTAKE RESOLUTION SWEEP AND STATE RECONCILIATION
**Created:** 2026-08-08 - **Status:** LANDED, ORG-SCOPE

## 1 - THE DISCREPANCY
An audit of `intake/` revealed six items remaining marked `status: OPEN` despite their underlying requirements having been fully addressed, chartered, or ruled on in recent sessions. Leaving completed intake items marked OPEN pollutes board triage and violates RULING-220's disclosure requirement.

## 2 - THE RESOLUTION TABLE
The following intake items are formally recorded as resolved/chartered, and their headers updated on disk:

1. **`2026-08-07-per-seat-worktrees.md`**
   - **Resolved By:** `RULING-221-the-migration-took-the-worktrees-away.md`
   - **Status:** CHARTERED / RESOLVED

2. **`2026-08-07-stable-artifact-identity.md`**
   - **Resolved By:** `RULING-216-detect-and-survive-the-collision.md` and `RULING-218`
   - **Status:** CHARTERED / RESOLVED

3. **`2026-08-07-stream-occupancy.md`**
   - **Resolved By:** `RULING-221-the-migration-took-the-worktrees-away.md`
   - **Status:** CHARTERED / RESOLVED

4. **`2026-08-07-zeo-session-and-digest.md`**
   - **Resolved By:** `DS6-CHARTER-03-the-unbuilt-rulings-register.md` / `ds-6-SOW-20`
   - **Status:** CHARTERED / SHIPPED

5. **`2026-08-07-unattended-sessions.md`**
   - **Resolved By:** `RULING-223` / DUAL-COMPATIBILITY Whitelist Config (`.agents/config.json`)
   - **Status:** RESOLVED

6. **`2026-08-07-zeo-release.md`**
   - **Resolved By:** `ZEO-RELEASE-CHARTER-01-pypi-publish.md`
   - **Status:** CHARTERED

## 3 - DISCIPLINE
No intake item may be marked `status: OPEN` if a landed ruling or active charter addresses its core `WHAT` and `WHY`. Seats performing board triage MUST verify `intake/` headers against `ruling/` before spawning duplicate streams.

