**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Order: ENG-UK CI runs as a program, not by anyone's mail

Issued 2026-11-01T04:08:47Z. Operator: "we must make this programmatic, it can't depend on your whims if something is running there and when or what, that is unacceptable". Earlier: "permanently busy and humming ... our biggest bottle neck in speeding up our ci".

Owner: zeoarchitect, changed 2026-11-01T04:15:31Z: zeo-rt-sched has been stopped since 31 Oct and never took the first order. Runtime takes it over later. A launchd program on ENG-UK, always on, surviving reboot, using no model and no tokens:

1. Discovers work itself: every open PR head on the org's product repos, every branch head a seat marks ready by name. List of repos from the seat registry. Nobody asks it, and nobody needs my word.
2. Runs each unreceipted head's full gate under the standard bounded launcher, with no seat involved.
3. Starts more until CPU busy is about 90% or memory free falls under 25%. Those two figures, measured, are the only admission. Not load, not slot counts. Disk stops at 99%.
4. When nothing waits, runs full gates and mutation suites on main of each product repo, oldest result first.
5. Receipt per head at a fixed path; a mail to the owner when each finishes; PR number and head named. Failure reports state disk use.
6. Own repos only, no keys in its environment, no remote writes, no provider calls, a clean per-run home.

When it runs, the manual slots of ORDER-operator-go-fast-2026-11-01.md retire. Where zeoruntime's internal/localci, nativeci or pomarci save time, use them; do not wait on them. Council reads it once running and may stop it for real danger. zeocontrolling's meter reports it to the app, and its alarm goes to zeoarchitect first.
