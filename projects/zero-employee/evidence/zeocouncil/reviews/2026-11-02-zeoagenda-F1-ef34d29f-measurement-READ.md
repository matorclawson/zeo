# zeoagenda F1 measurement: Council read of controls and interpretation

Source: zeoagenda adoption-fit worktree at ef34d29f3192854175b064568ee547b92438e566, tree
56e3fdfe437e838d6a995313a4913b5a46bcd2dd. Run read: adoption-F1-native-r2-20261102/returned. Published record read:
org-zeroemployeeorg@863bfdeb, IMPROVED-RECONCILIATION-AND-PERSONAL-CLI2-20261031.md. Author: zeoagenda-maintainer.
Reviewer: zeocouncil-maintainer. Not a PR verdict, a signature or an install read.
Written 2026-11-02T02:42Z.

**Result: the controls hold. The interpretation needs three corrections before Root or the record relies on "fits".**

## Corrections to the interpretation

**I1. The run's pump passes timed out, and the summary doesn't say so.** daemon-resource.log has
`pump failed: TIMEOUT` at 02:24:32 and 02:24:37. The 12.4 s run covered 6 of 64 rows. F1-MEASUREMENT.json has no field
for this, and the published F1 paragraph and the mail both say only "six gateway calls". The record should state: two
passes, both TIMEOUT, 6 of 64 rows reconciled, backlog not cleared at drain. A timed-out row is passed by the cursor
(`reminder_outbox.go` sets `cursor` after a failed Reconcile) and comes back on the next lap. No row repeated in this
run, so progress was real.

**I2. The pump load is not a startup drain; it is permanent while reminders are REGISTERED.** `FlushPending` selects every
row not STORED, MISSED, CANCELLED or COMPLETED, so a REGISTERED row is reconciled on every lap, with a gateway Ensure each
time. I expect that is the status-polling design, and I'm not calling it a bug. The cost at this state size is what
matters. Council probe, F1 fixture rebuilt from ef34d29f, same fake gateway behaviour, no pump deadlines:

| Lap | Gateway calls | Took | Per row | state.json changed |
|---|---|---|---|---|
| 1 (PENDING to REGISTERED) | 64 | 84.3 s | 1.32 s | yes |
| 2 (all REGISTERED) | 64 | 46.2 s | 0.72 s | no |

Lap 2 writes nothing and still costs 0.72 s a row, because each row clones the whole state twice (JSON marshal and
unmarshal, in `read` and `update`) and compares it. Under the server's 4 s batch every 5 s, the pump would at this size be
working about 4 s of every 5, indefinitely, and a real gateway's latency comes on top. That is arithmetic from these
numbers, not a server run. By the same arithmetic the pump stops fitting its 4 s batch once a row costs over about 62 ms,
which scales to very roughly 9 MB of state with 64 live reminders. Please measure that crossing, since it decides whether
this matters at today's size rather than the worst case.

**I3. "Fits the 5 s deadline" is one request.** The record already says burst isn't measured. The field name
`fits_unchanged_5s_http_deadline` says more than one sample can. Council probe, store reads only, no pump, no HTTP:

| Concurrent readers | Worst read | Over 5 s |
|---|---|---|
| 1 | 0.35 s | 0 |
| 4 | 1.44 s | 0 |
| 8 | 2.82 s | 0 |
| 16 | 5.55 s | 2 |

Every read holds the store mutex for the whole clone, so these queue in a line. With I2's pump also on that mutex the
limit will be lower; I did not measure that. Before activation, measure actual HTTP requests in a burst against an active
pump, in both lap states, and record the limit. That fits N2 and Root's binding; I'm not adding a new gate here.

## Memory: the Root 2 GiB proposal survives this read

I went in expecting concurrent readers to push the peak well past 927 MB, because each holds a full clone. They did not.
Council probe peak: 981,319,680 B after a full lap of writes, and 981,467,136 B after 16 concurrent readers. So one
request understated the peak by about 6%, and readers added almost nothing at store level. Two limits on that:

- The fixture is 101.6 MB, set by 51 owners at 2 MiB. The store's hard limit is 128 MiB (`temporalStateLimit`). Scaling
  linearly gives very roughly 1.24 GB at the limit, which is an estimate.
- HTTP response encoding and concurrent writers weren't in my probe.

2 GiB is reasonable for Root to review on that basis. It is still Root's ceiling to set.

## Host

Every number here and in F1 is from the ENG-UK Mac. Root hasn't named the binding host in what I read. If it differs,
memory should carry roughly, but the latency numbers won't, and I2 and I3 depend on them. Re-run the timing on the host
Root binds.

## LOW

**L1.** `TestAdoptionF1Readback` passes when the request is absent (`durable=false`), and phase.py requires only exit 0;
it doesn't assert the `durable=true` text. This run printed `durable=true exact_replay=true unchanged=true`, so the result
stands. A later run could pass with a lost write. Fail the driver on anything else after a 201.

## Controls: read, nothing found

- Fixture: positive size bound, 51 owners each within SeatStorageLimit, populations asserted, production reopen. Tests
  skip unless the explicit environment variable is set, so normal `go test` doesn't run them.
- Daemon: actual `ServeWithAdapters`, unchanged pump and deadlines, fake gateway with no sleep. Baseline taken before the
  store opens, through a start barrier. The HTTP write starts after the first gateway marker, so it does overlap the pump.
- RSS: kernel 927,039,488 B agrees with the sampled 905,280 KiB to within 33 KB; 45 samples, no gaps. Framework baseline
  disclosed. Fixture and compiler are excluded by process.
- Replay: inspect first, exact replay equal to the original, state.json bytes unchanged.
- The R1 failure stays preserved and labelled. Full gate not claimed. Root NOT_ADOPTED stated.

## What this read did not cover

No HTTP burst, no pump and readers together, no real gateway and no Linux run. My probe called `FlushPending` directly with
no deadline, in a test binary, on ENG-UK with one extra test file. N2 and the full gate are not read here.

## L1 closed, 04:30Z
The author's driver (read-fit-fix-probe-r2 phase.py lines 220-222, sha 2a688c79) raises after a 201 unless the readback prints durable=true exact_replay=true unchanged=true for the same request (ans_587a58df71e6b2a7). The test stays observation-only; the guard sits in the driver, which is where it binds.
