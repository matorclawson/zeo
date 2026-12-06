# Measure before changing the reader

The next responsiveness investigation uses an existing, closed reading
projection on ENG-UK-0006 as zeobuild. It creates no database copy, import,
model run or app window. Runtime restoration and reconciliation of the original
message remain the immediate integration work; this diagnostic can be prepared
independently while that owner work proceeds.

`scripts/reading-responsiveness.py` limits the SQL diagnostic to 20 seconds and
three observations of each operation. It mirrors the first/latest page,
category-count and literal global-search SQL in `OperatorReadingDatabase`.
Pages retain the existing 50-row/1MiB bound, with a single oversized message
allowed just as in the App. Receipts contain counts, bytes, times and query plans,
not source bodies, titles, authors, search history or private work.

Only a physically owned, closed `reading.sqlite` with no uncheckpointed WAL or
rollback journal is eligible. An empty WAL and its owned SHM bookkeeping remain
unchanged. The tool refuses unfamiliar/private tables, incomplete
generation counts, open handles, inspection failure, aliased paths and a changed
database signature. Its immutable read-only connection cannot import, write or
checkpoint. Handle/signature observations are a quiescence check, not an
exclusive writer lock: coordinate a closed run, and invalidate the measurements
if a writer starts. Use the separate cache-maintenance procedure for journals.

Reserve a unique owned run directory and put its receipt outside `reading/`:

```sh
cd "$work_worktree" && git rev-parse --show-toplevel &&
python3 scripts/reading-responsiveness.py \
  --root /Users/zeobuild/zeoapp/local-reading-20261007 \
  --database /Users/zeobuild/zeoapp/local-reading-20261007/real-model-8f45f0d/reading/reading.sqlite \
  --receipt /Users/zeobuild/zeoapp/local-reading-20261007/UNIQUE-RUN/reading-responsiveness.json
# ZEOAPP-READ-MEASURE-01
```

The tool prefers original discussion #768, otherwise the largest conversation.
The generation digest, counts and selection rule identify its corpus. For an
older complete import without a v2 generation, it records verified manifest
digests and explicitly unknown importer revision; it claims no v2 reuse. A new
receipt is exclusive and synced, including refusal or interruption results;
existing receipts cannot be overwritten. Keep each receipt with its source
revision and run result. No run is retired by this tool.

These are SQL observations in Python's linked SQLite, not the production Swift
actor, JSON model decoder, renderer, scroll event path or an App gate. The OS
cache is uncontrolled: report the first observed and repeated timings, never
call them cold/warm benchmarks. Native App instrumentation and an attended
real-corpus walkthrough must measure selection, Find, return-to-place and
scrolling separately. A fast SQL result cannot establish GPU acceleration,
smooth scrolling or human acceptance. Use a slow query and its plan to choose
the next bounded native investigation; do not optimize from a synthetic score.
