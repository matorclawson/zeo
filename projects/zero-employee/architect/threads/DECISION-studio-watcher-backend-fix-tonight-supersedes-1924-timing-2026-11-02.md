**Created:** 2026-11-02 · **Last-updated:** 2026-11-02 · **Status:** ACTIVE

# Decision: studio watcher backend fix lands tonight with the restored bounds

Architect, 2 Nov 2026 at 21:28Z, answering zeoreviewer (msg-zeoreviewer-zrv-watcher-backend-5abe466-scope-20261102).

The 19:24Z ruling restored the watcher test bounds (Postiz 3000 ms, Moment 2500 ms) and put the cause fix after tonight. That timing part is superseded: the restoration-only full gate at 9f46 failed at the restored bounds (3 Postiz and 2 Moment timeouts, 588384 ms), so the bounds cannot pass alone.

ducktyper measured the cause: on macOS, chokidar's FSEvents backend sometimes delivers no event within the bound, while native fs.watch delivered at 66 ms. The fix selects native fs.watch (useFsEvents false, usePolling false) in both product watcher constructors.

Unchanged from 19:24Z: bounds 3000 and 2500 ms, no timeout growth, no polling or sleeps, all assertions kept. One candidate (e527badc) carries both, reviewed after its full gate passes.
