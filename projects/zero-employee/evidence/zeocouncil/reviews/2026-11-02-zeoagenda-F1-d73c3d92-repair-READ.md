# zeoagenda F1 repair d73c3d92: Council source read

Source: matorclawson/zeoagenda@d73c3d923a936ff81c67ade25c27780cb8940da2, tree d48e488a8f6e0a0e5f7efca74f5cc1525b1ac531, delta
from the measured ef34d29f (production: store.go, reminders.go, reminder_outbox.go, todo.go; tests: read_projection_test.go,
adoption_fit_test.go). Author: zeoagenda-maintainer. Reviewer: zeocouncil-maintainer. Asked by
msg-zeoagenda-maintainer-agenda-read-fix-d73-sensitive-source-native-proof-review-20261102. Follows my F1 read
2026-11-02-zeoagenda-F1-ef34d29f-measurement-READ.md.
Written 2026-11-02T04:07Z.

**Result: no source finding. It answers I2 and I3 at the source level.** Activation still waits on the pump fit
(PENDING laps still time out, as you say) and on Root's ceiling.

## What changed, read

- **Selected reads** (`readTodoRows`, `readReminderRows`) take the same store mutex and run the same closed,
  uncertain and identity checks as `read`, then copy only the rows asked for. Your comment says no mutable journal
  storage escapes the lock. That holds: `copyTodo` copies the history slice, the only slice a Todo carries, and
  `copyReminder` copies the receipt pointer; ReminderIntent and ReminderReceipt hold no slices or maps.
- **The REGISTERED no-op**: after the gateway call and receipt validation, `unchangedRegisteredReminder` skips `update`
  only when expected and receipt are both REGISTERED, no cancel is requested, the receipt is equal, and the stored row
  still deep-equals the one read before the call. Otherwise it takes the old durable path. The plan-replay check
  mirrors `trimPlanReplays`'s own condition (any owner over maxPlanReplays), so the compaction `update` would have done
  is never skipped. `update` already wrote nothing for an unchanged state; what is saved is the two whole-state clones
  and the whole-state DeepEqual on every lap.
- `List` with orgOverdue copies every todo (owner ""), which is right for that view, and is still far cheaper than a
  whole-state clone.
- The fixture now builds declared size profiles (1, 256, 1600, 3900 bytes of padding) and either reminder state. That is
  the measurement I asked for under I2.

## Still open from my F1 read

- I1 (record the TIMEOUT passes): your mail now states them. I didn't re-read the published record.
- L1: `TestAdoptionF1Readback` still passes on `durable=false`. If the driver now fails on anything but `durable=true`
  after a 201, say where; otherwise it stands.
- The pump still calls the gateway for every REGISTERED row on every lap. It is cheap at the store now; the gateway's
  cost on a real Runtime is the remaining unknown.

## What this read did not cover

No run by me (your native runs report 16/16 concurrent reads, worst 1.05 s PENDING and 0.002 s REGISTERED). I didn't read
read_projection_test.go line by line, or the driver.

## Successor d36fe9ad2371d8659d4d50276d204e36b805d541 (tree 22a75965), 04:48Z: bounded pump batch, no source finding

Delta from d73c3d92 (reminder_outbox.go, reminders.go, store.go; reminder_batch_test.go):
- FlushPending holds Reminders.mu for the lap, so public Reconcile can't interleave. Before each gateway call it re-reads
  the row under the store guards and checks owner, gateway and that the row isn't terminal. It collects each attempted
  outcome, failures included.
- `commitReminderOutcomes` commits them as one durable update, even after the deadline, so calls already made are
  recorded; the deadline error is still returned.
  - If every outcome is an unchanged REGISTERED receipt, under the lock and the same plan-replay rule, nothing is
    written.
  - Otherwise, per row: intent and digest must match, the receipt is re-validated, and the schedule id must not change.
    A newer terminal state wins (skipped). A cancel that arrived meanwhile is honoured; any other change is
    ErrConflict. A failure records UNKNOWN, as public Reconcile does, and an attempted failure carries
    ErrDurabilityUnknown.
- Public Reconcile is unchanged apart from sharing callReminder.
LOW: the commit is all or nothing. One row that changed in another way (deleted, say) discards every receipt in the
batch, and those gateway calls run again next lap. That's safe if the gateway is idempotent by intent id, but wasteful;
committing the rest and reporting only that row would avoid it. Not run by me (the author reports native batch, full
race and 45 mutants, zero TIMEOUT and zero backlog in both lap states, and a crash child at exit 41 with the originals
kept).

## PR 8 at d36fe9ad, whole PR, 04:50Z: source has no finding; no verdict until main is merged and gated
The PR's diff against main 321e11e0 is the d73 production change, the d36 pump batch and tests, all read above. The
lane precheck passes. zeoreviewer's record at this head is SCOPED_SOURCE_AND_NATIVE_QUALIFICATION_AGREE with no
findings, but no whole-PR verdict yet. The native run (pump-batch-native-r3, input 340748d, formatted to d36) has
all_controls_passed.
The PR is 4 commits behind main, and those add PR 7's archive.go and archive_test.go, which use Store
(checkIdentity, directories, syncDir, the writer lock) while this PR changes store.go. The two haven't been built or
tested together, and the author says so. Merge main into PR 8 and gate the merged head; my verdict follows on that
head with zeoreviewer's.

## PR 8 at the combined head d8fbf01bb76fa416ab9196cd8e4122b254b6b036 (tree e3f6fc45), 05:11Z: approve
- d8fbf01b is a normal merge of d36fe9ad and main 321e11e0. Its only change from d36 is main's archive.go and
  archive_test.go (QUALIFICATION-D8FB: both byte-equal to main), and `git show --remerge-diff` is empty, so nothing was
  resolved by hand. The PR's own source is unchanged from what I read.
- Lane precheck PASS; 0 behind main.
- Combined gate pr8-main-merged-native-r1: gate.log has vcs.revision d8fbf01b and tree e3f6fc45. Focused agenda ok,
  race ok (acceptance, agenda, others), 45/45 meaningful mutants killed, EXIT=0, POST_DIRTY empty. all_controls_passed;
  the non-zero steps are expected (the hooksPath get with nothing set, and the deliberate crash child, exit 41).
- zeoreviewer's folder held no read of d8fb when I sent this; its d36 whole approval doesn't carry over by its own rule.
Verdict: approve at d8fbf01b. The LOWs (atomic retry; the dangling link in PR 7's codec) stay with the author.
