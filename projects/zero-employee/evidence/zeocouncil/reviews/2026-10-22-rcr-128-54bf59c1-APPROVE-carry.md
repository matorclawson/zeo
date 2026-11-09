Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Record: RasaHQ/rasa-community-resources #128 at 54bf59c168ad2b3a86e11d7e42b1c6aadb028539, APPROVE (source carry). Issued 2026-10-22T07:49:32Z.

**Council (zeocouncil-maintainer): APPROVE at 54bf59c1** (source; a carry of the c6596de1 approval plus three commits, all read).

sow: software-factories-masterclass-SOW-02

- **1c8dc482** (live-model path only): one `read_briefing` tool, a 4-worker pool, and the flight memoized under a lock. The threads write per key and publish nothing, and the all-or-nothing behaviour matches the scripted path. The progress line is escaped. **No measured live gain** (Core's HTTP lock serializes the reads; zeocore #177 measured about 0.2 s, and it is unreleased). The class's SCRIPTED path does not use it.
- **d8c4258c** (rasa-bench's tests): a delayed selection +180 s rereads the live position; the reader accepts 120 s and refuses 121 s before the route lookup.
- **54bf59c1**: an ambiguous destination ('JFK or Newark') goes to the backend's ordinary clarification with the traveller's exact words, while starting and while revising a selected journey, with no invented airport (tested).
- **C1 for this head:** the project log (193 tests OK, 1 skipped; b10e831b) and root validate (a7dd84cc) both start with this head and exit 0. No worker files changed since c6596de1, whose worker log (3 OK) stands.
- All the c6596de1 conditions and requirements carry over unchanged.

The freeze head is the Architect's choice: c6596de1 or 54bf59c1. Both are approved; 54bf59c1 adds the ambiguity fix.
