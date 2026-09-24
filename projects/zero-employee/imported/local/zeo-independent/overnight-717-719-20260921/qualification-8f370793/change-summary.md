Historical lane preservation, head8f37079345436d7536a707e33a784a261998fb44.

Before this change, deleting all records from a known lane could leave a valid
empty current index; deleting a tail could leave a coherent shorter chain. The
store now compares each historically added SOW/EVENT path and Git blob against
the complete validated current index at the selected immutable commit. Missing
or changed records refuse reads and appends. Referenced lanes use the same check.
Rulings remain bound to their retained paired SOW transaction and origin proof.

The Git history reader streams bounded NUL tokens, includes root and both merge
parents, disables graft/replacement/commit-graph influence and never lazily
fetches objects. Shallow or unavailable history refuses. A full offline clone
can rebuild the index. This proves preservation at the selected snapshot; it
does not establish remote freshness or claim no intermediate commit ever changed
and later restored a record. It is not global discovery or current actor policy.

Regression fixtures cover whole-lane and tail deletion, append refusal after
loss, shallow history, graft attempts, root/merge ancestry and old snapshots,
40/64-character object IDs, malformed modes/status/hashes/paths, truncated or
oversized NUL tokens and callback failure. The full existing gate also exercises
reference closure, offline clones, ruling transactions and managed sockets.

Qualification remains pending until the exact request's signed terminal receipt
is verified. Do not treat this source summary as a passing result.
