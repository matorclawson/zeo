# Bounded delete/re-create diagnosis

The production watcher watches the existing parent directory and filters the exact target. Its watching signal follows the initial read and Chokidar scan-ready; that signal is not proof of native callback delivery. It uses the existing non-polling backend, atomic-event handling and50ms write stability/20ms check settings.

On unlink the existing handler increments revision, enumerates prior logical IDs with :removed, clears lastHashes and emits the removal event. On add it runs the existing asynchronous refresh, reads/parses/hashes the re-created file, checks revision/watcher lifetime and compares against the empty map to emit newly present IDs. No live-preview code changes in this proposal.

The original two normal ENG gate failures recorded no change within2500ms in the removal/re-creation case. Those logs do not distinguish the missing unlink versus add outcome, kernel arrival, backend suppression or scheduling delay. A prior bounded diagnostic observed unlink108ms and recreation454ms; the new one-time on-demand native suite passes allfive cases. These are nonreproductions, not cause closure.

The gate now drives ready/change/add/unlink on a controlled Chokidar replacement after real fixture writes, exercising the unchanged read/parser/revision/logical-diff/removal/recovery behavior with the original assertions and observation bounds. Native timing remains checked by the original five-case body through npm run smoke:moment-watcher:native --workspace @sa/studio, outside verify. Normal discovery is67cases and excludes allnative files; native discovery selects only5original cases. No skips, retries, timing increase, polling or production feature removal.
