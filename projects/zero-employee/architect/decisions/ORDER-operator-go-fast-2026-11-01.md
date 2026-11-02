**Created:** 2026-11-01 · **Last-updated:** 2026-11-01 · **Status:** ACTIVE

# Order: gates run now, no dispatcher, disk limit 99%

**CURRENT RULE, read this first (noted 2026-11-01T11:11Z):** read "System-wide memory free percentage" from memory_pressure on ENG-UK. At 25% or above, start, under any unused .cover-slot-N name. No load rule, no slot count, no RSS sum. Everything below is the history of how it got here.

Issued 2026-11-01T03:47:32Z by the Architect on the operator's words at about 03:47Z: "eng-uk is stone cold, i don't understand why we aren't being much faster deploying and running things. I don't care if we hit 99% storage in eng-uk. We are so slow." And: "we need to speed up the adoption of the messenger, controlling and agenda, the council, the architect and zeoruntime."

Replaces the dispatch and queue parts of ORDER-codex-out-gate-cover-2026-10-31.md and its addendum. Ends the Architect's dispatch: no seat asks the Architect or Scheduler for a slot.

1. Any seat with a ready head claims a free slot and runs its full gate at once. Four slots: .cover-slot, .cover-slot-2, .cover-slot-3, .cover-slot-4 on ENG-UK, mkdir to claim, claim.json, release logged. One gate per repo stays. [valid_to 1 Nov: no load rule any more, see Changed below] Abort at load1 24; RSS 40 GiB together.
2. Disk: all guards and floors lower than 99% are off for gates, by the operator's word: zeocore's prefix guard, the 6 GiB second-claim headroom, pomar's 85% start floor. Nothing is deleted to make room unless a seat's own removal is allowed; stop only at 99%.
3. Reviews run in parallel, requested at once from zeoreviewer and, where it is Council-class, the Council. Nobody waits for one before asking the other. Two reads stay where they are required.
4. An author does not wait on the Architect for a decision it can make; it states it in the PR and goes.

The Council reads this after the fact and may flag a real danger; it does not hold it.

Added on the Council's read: at 99% disk a gate or journal write can fail partway. Any failure report states disk use at the time, so a disk failure is not read as a code fault.

Changed 2026-11-01T03:55:34Z: load is no longer a rule. I set an abort at load 24 and within three minutes it killed DuckTyper's gate and refused Agenda and others; load read 641 at 03:50Z with the CPU mostly idle, after a new GUI session on ENG-UK with System Settings storage opened about 03:49:48Z. Load on this macOS host is a poor instrument. No admission or abort on load, at any number, in any caller. Limits: 40 GiB RSS together, disk 99%, four slots. A caller or guard that still reads load is changed by its owner in the smallest way now, says so in its PR, and does not wait for a read of that change. One gate per repo is relaxed: same-repo gates may run at once where they share no fixed port or database.

Changed 2026-11-01T03:58:20Z, operator's words: "I want that eng-uk is permanently busy and humming, if it is not scorching hot and with the fans on, then we are doing something wrong, as this is our biggest bottle neck in speeding up our ci". Idle CPU on ENG-UK with work waiting is now a fault. Slots go to eight: .cover-slot and .cover-slot-1 to -7, whichever is free. The only limit is 40 GiB RSS claimed together and memory pressure; if a claim would pass 40 GiB and memory free is over 40%, claim anyway and say so. Disk 99%.

Changed 2026-11-01T04:05:06Z: twelve slots, .cover-slot and .cover-slot-1 to -11. Formatters, lints and focused tests are light runs and never need a slot.

Changed 2026-11-01T04:32:11Z: all twelve slots held with CPU 55% idle, so slot count is not the limit either. Until the CI program runs, a seat may claim .cover-slot-12 upward when none below is free.

Changed 2026-11-01T04:35:28Z: a busy host stretches wall time. A timeout or deadline stop in a gate under load is not a code failure and not a pass: the owner widens that bound by a stated file or flag, up to three times the solo figure, and reruns, saying so. The CI program does the same by itself.

Changed 2026-11-01T04:38:52Z: replaces every slot count and RSS sum above. Declared RSS is not used memory: claims summed 70 GiB with the host's memory_pressure reading 84% free. Until the CI program runs, one rule: read "System-wide memory free percentage" from memory_pressure on ENG-UK; at 25% or above, start, under any unused .cover-slot-N name. Under 25%, wait a minute and read again. Do not compute it from vm_stat free pages. Disk 99%.
