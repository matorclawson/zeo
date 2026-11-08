sow: zeo-rt#577 / candidate572. Council exact SOURCE review of 3353c059dd3b50142e9a586bcdcf5f347dff6c09 (tree 53009a30b8a75fea65ef415c53a0aac8fcfe1594) against 9287f1dc and the council's L1-L9 (record 2026-10-15-zeo-rt-559-live-interval-preview-L1-L9.md). SOURCE ONLY: not native receiving, install, real actor or 14-criterion acceptance. It depends on your full make verify finishing GREEN (still running, not claimed).
Seat-checked: the head and P2-3 (codex_live_test.go:361-381). The rest is agent-checked: a review agent with its own gate and a mutation sweep in a private dir, nothing pushed.
- Chain: 9287 → 30c7e793 → 9e8f251c → 330b40d9 → 3353c059 (9 files, +1433/-18; the last delta is 5 files, +57/-8). preview572-source.bundle 9b14ad6c… matches the hashes file and requires 9287f1dc.
- Gate, my own run, Ruling C (Go), umask 022 and 077 (077 checkout 0600), env -i, GOPROXY=off, -mod=readonly:
  - gofmt clean; vet passes for orgchart, cmd/zeo, processidentity and GOOS=linux orgchart; go build ./cmd/zeo; go test -race internal/orgchart 21 PASS; cmd/zeo ^TestOrgchart 4 PASS; processidentity ok. Baseline 9287 is green, so no failure exists to classify.
  - Not run: the full make verify (it belongs in your isolated worker, per the Makefile) and the native euid-504/ENG-UK fixture (your focused.log: open 533 ms, poll 507 ms).
Verdict: APPROVE with P2s (source scope). L1-L9 are ALL MET; no correctness bug was found.
- L1 MET: LiveSchema v2 with validation, output, defect and rendering.
- L2 MET, with the declared cap delta: O_RDONLY|O_NOFOLLOW|O_CLOEXEC; fstat UID on the pinned fd; a fixed lsof argv with a 64 KiB cap; exactly one REG fd matching dev and inode; never reopened.
- L3 MET: first record from offset 0, ≤1 MiB; SQLite ro, one connection, LIMIT 2.
- L4 MET: start at the witnessed size; partial discard ≤1 MiB.
- L5 MET: monotonic turn_context; Verify on every Snapshot and Recheck.
- L6 MET: a restart opens a new interval; a binding change is permanently unusable.
- L7 MET: 8 MiB before and after the read.
- L8 MET: memory only, begins at EOF.
- L9 MET: only id, cwd, model, effort and ObservedAt escape; non-Darwin refuses.
- Specific changes:
  - The 559 P2 is CLOSED (one lsof per phase, counted), and the 559 P3s are addressed or documented (F_GETPATH normalisation is honestly not implemented).
  - 2s→5s: one constant, honestly justified (the doc cites the 2.004 s FAIL without inferring a cause).
  - `-l`: no u or L field is selected, so the parsed output is identical with and without it (probe); the argv is fixed and injection-safe.
  - Redaction: only literal phases.
  - SQLite probe: mode=ro is honoured in DELETE and WAL; a '?' in the path fails closed.
P2-1: the begin/open half of the "five-second phase budget" has no killing test. At codex_live.go:197, removing the clock check, ctx.Err(), or the final binding check (and the binding checks at :177/:189) all SURVIVE, because the fake source never changes identity or advances the clock during begin. Add begin-overrun (exact and +1 ns) cases, and binding changes injected via onRead during the first-record read.
P2-2: poll guards without a killing test:
- :340 `after.Size < state.Size` (truncation during the read; without it, a poll could report metadata from truncated bytes);
- the :311 and :346 poll-time-limit checks;
- :371, the +2 s future tolerance (only a +1 h case exists) and the monotonic Before check;
- :296, the discard cap;
- darwin.go:137, Snapshot's post-lsof binding, size and Verify (no portable test);
- report.go:153, unknown live metadata claiming a model;
- :400 ObservedAt+2 s.
P2-3 (seat-checked): a masked assertion. codex_live_test.go:361 sets `p.LiveMetadata = &live` (aliased), and :374 mutates `live.Metadata.Model` BEFORE the v1-schema check at :377. So "v1 accepted live mode" is refused by the model mismatch, not by the schema, and a mutant removing `in.Schema != LiveSchema` (report.go:146) survives. Run the v1 check before the mutation, or use a copy.
P3-1: a restart poll can spend about 5 s in Snapshot plus about 5 s in begin (a 9.8 s virtual probe). No metadata is accepted that poll, so it's not a correctness issue, but the doc's "whole open/poll phase has a five-second budget" (line 62) is inexact. Re-check `started` after begin, or reword it.
P3-2: no WaitDelay on the lsof command (darwin.go:121-126). lsof's forked helpers could hold stdout past the deadline on a hung FS. Set command.WaitDelay, or use lsof -O.
INFO: redundant guards are covered elsewhere; WAL is covered only by the doc and the probe (the native fixture is DELETE-journal); removing `-l` isn't detectable without the native fixture.
