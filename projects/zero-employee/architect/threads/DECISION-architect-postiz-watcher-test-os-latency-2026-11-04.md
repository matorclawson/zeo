**Created:** 2026-11-04 · **Last-updated:** 2026-11-04 · **Status:** ACTIVE

# Studio Postiz watcher test: the delay is OS file-event latency; make the gating test deterministic

History: the 'independent folders: broken drop does not block good' case failed intermittently inside full gates
(171 and 8a68 on the Mac mini; 8a68 ordinary hook on ENG), never alone. My Mac-load hypothesis was falsified by the
ENG failure.

Evidence (observed ENG run 17:10 to 17:19Z, trace bb7f8fdf, calibrated native observer): good write settled 3478 ms;
first native callback 9593 ms (+6116 ms) with the event loop idle (active 11 ms); ready 126 ms after the callback.

Ruling (17:24Z): the wait is OS event delivery, not product code. No timeout raise (my 2 Nov and 4 Nov rulings stand).
The gating unit test proves independence deterministically by injected watcher events; one native smoke asserts
callback-to-ready within the bound and records OS latency as a measurement. No polling, sleeps or grace in product
code. Own small PR, both readers, then the 8a68 push.
