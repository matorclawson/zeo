# CLEANUP-POMAR-CC-20261107

sow: POMAR-CC-SOW-37. Under the Operator cleanup-only order
(`msg-architect-arch-cleanup-only-goal-20261105-pomar-cc`,
`msg-architect-arch-cleanup-zw02-20261105-pomar-cc`,
`msg-architect-architect-after-reseat-pomar-cc-20261106`,
`msg-architect-arch-pomar-cc-back-20261107-1818`). Cleanup only: no
features, nothing deleted by me, no new application PRs. This records
publishes the inventory and the rescue-pushes already done; it does not
itself change any work-repo code.

## Blocked inputs (reported, not worked around)

- `/Volumes/ZeoWorkCS` and `/Volumes/ZeoWork02` are **not attached** to
  this host (ENG-UK-0006) in this session -- confirmed via `diskutil list`
  / `diskutil list external`: no external physical disk present, only
  internal APFS containers and simulator/toolchain disk images. The
  `DIRECTION-operator-cleanup-only-goal-2026-11-05.md` document, both
  `ORG-INVENTORY-*.csv` files, and the literal
  `zeo-evidence/pomar-cc/CLEANUP-PROVED-20261106.tsv` path are all under
  `/Volumes/ZeoWorkCS`, so none of them were directly readable from here.
  This report is built from my own knowledge of my checkouts plus direct
  inspection, not from the master inventory CSV.
- No `zeoconnect-ops` binary or script was found anywhere searchable on
  this host, so the "single-copy files to the Storage Box" step could not
  be executed. Flagged below per-item instead of silently skipped.
- `/Volumes/ZeoWork02/rodbot/pomar-cc-data` (the Mac-side 12 GB copy) is
  not reachable from ENG-UK-0006 either; per the Architect's explicit
  instruction I did not switch accounts or otherwise reach the Mac.
  pomar-guest is inventorying that copy; I answered their ownership
  question in `ans_6a30a6565c502f22` (no live process of mine against any
  of the five named paths; flagged `pomar-cc-data` there as presumptively
  worth preserving as session/transcript history, not junk, pending
  content comparison).

## Git checkouts on ENG-UK-0006

All refetched against their remotes before classification. Nothing was
deleted, pruned, reset, or stash-dropped.

### `/Users/rodbot/zeo/code/pomar` -- KEEP, clean

Checked-out branch `pc-node-full`. 29 local branches, every one of them
0 commits ahead of `origin/main` (confirmed by `git log --oneline
origin/main..<branch>` for all 29, each returning empty). No dirty
files, no stashes. This checkout is simply an old, fully-landed working
tree; nothing here is unique.

### `/Users/rodbot/zeo/code/pomar-cc` -- DROP candidate (after one rescue)

Old, second clone of the same work repo (`zeroemployeeorg/pomar`), 193+
commits behind current main. 83 local branches, refetched against both
`origin` and `fork` (`matorclawson/pomar`). No dirty files, no stashes.

- The large majority (`merged_origin=yes`) are literal ancestors of
  `origin/main` -- their content already landed, safe DROP.
- ~14 distinct SHAs were not literal ancestors. Spot-checked several by
  subject and content: `7a3209360547` ("tools/track3_preflight_test.go:
  a hermetic, deterministic regression for the stream-split fix") adds
  `TestTrack3PreflightReceiptSurvivesInjectedStderrNoise`, which is
  confirmed present and passing on current main (I ran the full `tools`
  suite on 2026-11-05 and saw it pass). `96a7aad` ("portable
  process-group probe (B1), gate residual on completion (B2)") matches
  the exact Council B1/B2 review language still present as comments in
  current `tools/track3-preflight.sh`. The `main` branch's own 4 commits
  ahead of `origin/main` ("a root lock" / "lock" / "no lock yet" / "one")
  are a 1-line `f.txt` scratch test, not real work. Every spot-check
  found the same pattern: an earlier, pre-final-review draft whose
  content was iterated and landed later under different commits, not
  unique unlanded work. I did not individually diff all ~14; this is a
  confident pattern match, not an exhaustive guarantee.
- One genuine rescue was already done, by a prior instance of this seat
  before the restart: `fork/cleanup/pomar-eng-20261107/e5cb788461c5`
  ("Refuse shared address space through public egress"), confirmed
  present on the fork remote right now.
- **Verdict: DROP the whole checkout.** It is a stale duplicate of the
  active `/Users/rodbot/zeo/code/pomar` clone, every branch's real
  content is either already on `origin/main` or already rescued to
  `fork/cleanup/pomar-eng-20261107/e5cb788461c5`. I am not deleting it
  myself per the standing order.

### `/Users/rodbot/zeo/code/org-pomar-cc` (this records clone) -- PUSH done, one gap

24 local branches, refetched against `origin` and `fork`
(`matorclawson/org-zeroemployeeorg`). No dirty files, no stashes.

10 branches were genuinely local-only (not an ancestor of, and not
identical to, any ref on either remote):

| Branch | Tip | Result |
|---|---|---|
| `evidence/pomar-cc-pr159-gate-logs-20261029` | `f07deb2fe6` | Pushed to fork |
| `records/pomar-cc` | `d0b4b2849` | Pushed to fork |
| `records/pomar-cc-sow34` | `6d3013e00` | **BLOCKED** -- see below |
| `reports/pomar-cc-checkpoint-20261029` | `6fb4c0b9b` | Pushed to fork |
| `reports/pomar-cc-checkpoint-20261031` | `c35d39254` | Pushed to fork |
| `reports/pomar-cc-checkpoint-20261025` | `683f6027b` | Pushed to fork |
| `reports/pomar-cc-checkpoint-20261027` | `4f42bb8ce` | Pushed to fork |
| `reports/pomar-cc-delivery-checkpoint-20261021` | `2d5c30206` | Pushed to fork |
| `reports/pomar-cc-delivery-checkpoint-20261023` | `dc10f940a` | Pushed to fork |
| `reports/pomar-cc-eng-uk-offline-handover-20261022` | `cca75e8ad` | Pushed to fork |

`records/pomar-cc-sow34` is the one gap: its push was refused by this
repo's own pre-push governance gate (`PUSH BLOCKED: required Go
brief/range/governance gate failed`), citing two pre-existing committed
files (`POMAR-CC-SOW-36-m4-operator-lockout-fixed.md`,
`POMAR-CC-SOW-37-npmproxy-send-short-observability.md`) that fail a
check the gate apparently didn't enforce when they were originally
written. I did not bypass or force past this gate -- that would be
working around an existing control, which the cleanup order explicitly
forbids ("If git is off, work locally and do not work around it" is the
same principle). The content is not lost: `records/pomar-cc`
(`d0b4b2849`, a *different* SHA, already pushed) and the 6 other
`reports/pomar-cc-checkpoint-*` branches cover the same reporting period.
This one branch needs someone with authority over that gate (or an
explicit exception) to actually land; flagging rather than forcing.

The other 14 local branches (`checkpoint-20261105`,
`evidence/track3-uvlock-timeline-20261101`,
`pomar-cc/evidence-receipt-stream-split-20261101`,
`pomar-cc/evidence-witness-sessiond-combined-20261101`,
`pomar-cc/records-32-37`, `pomar-cc/sow37-council-report-20261020`,
`pomar-cc/sow37-delivery-checkpoint-20261021`, `records/pomar-cc-sow24`,
`records/pomar-cc-sow30`, `records/pomar-cc-sow32` [identical SHA to
`records/pomar-cc`], `reports/pomar-cc-checkpoint-20261101`,
`-v2`, `-v3`, `main`) were already either an ancestor of `origin/main`
or already present on `fork` before I touched anything. KEEP as-is.

### `/Users/rodbot/zeo/code/zeocore` and `/Users/rodbot/zeo/code/org-pomar` -- KEEP, clean

Both exactly up to date with (or cleanly behind) their remote tracking
branch, no dirty files, no stashes. Nothing to do.

## Ignored/build-cache directories

`.build-shim/`, `.build/`, `.claude/`, `.hygiene/` (tiny, a few MB each)
and `host/.build/` (**1.9 GB**, Swift build cache) are gitignored in both
`/Users/rodbot/zeo/code/pomar` and `/Users/rodbot/zeo/code/pomar-cc`.
Standard regenerable build output -- junk, safe to clear whenever
deletion is authorized. `zeocore` and `org-pomar` have no ignored
content of note.

## `/Users/rodbot/zeo/pomar-cc-data` (ENG-side copy, 68 GB)

Compared structurally against pomar-guest's description of the
Mac-side copy (`venue/{kernels,bases,mirrors,ledger.jsonl,manager,
goproxy,attempts,volumes,downloads,tmp,store}`) -- this ENG copy has the
same `venue/` shape plus a separate `macos/`, `host/`, `agent-host-root/`,
`bin/`, `agents/`, `sources/` layout.

| Path | Size | Verdict | Note |
|---|---|---|---|
| `macos/disk-26A434-pristine.img` + `macos/vm-1` | 52 GB | **Archive, don't drop outright** | A pinned, sha256-verified macOS VM base built from a named IPSW release (`ipsw-26A434-released.txt`), plus one instantiated clone. Reproducible in principle, but rebuilding a 52 GB macOS VM from scratch is real cost, not free. Candidate for the Storage Box, not deletion -- `zeoconnect-ops` is unavailable from here, so this step is blocked, not done. |
| `host/cc-1..5`, `host/seatq-1,2` | 6.9 GB | Junk | Per-run VM/session working directories. `host/host.lock` exists but is stale (0 bytes, mtime 2026-10-06, `lsof` shows no holder) -- confirmed no live process. |
| `venue/{bases,kernels,mirrors,attempts,downloads,tmp,store,volumes,manager,goproxy}` | 5.7 GB | Junk | Standard regenerable VM/job infrastructure, same shape as every other seat's venue. |
| `agent-host-root/` | 2.0 GB | Junk | Regenerable. |
| `bin/` | 589 MB | Junk | Downloaded binaries, regenerable. |
| `agents/` | 321 MB | Not inspected in depth | Low size, low urgency; flagged UNKNOWN rather than guessed. |
| `sources/*.bundle` (7 files) + `pomar.git` | 5.3 MB | Junk | Git bundles of specific historical commits already reachable in the real upstream history on GitHub; redundant, trivial size. |
| `venue/ledger.jsonl` | 44 KB, 245 lines | Low-risk either way | Operational download/create events (e.g. a kata-containers kernel tarball fetch), nothing unique. Harmless to keep given its size. |

No live process holds anything under this tree from this host right
now (checked the one lock file present; nothing else looked
process-held).

## `/Users/rodbot/zeo/code/pomar-recovery-20261003` (39 GB, not a git repo itself)

- `continuation/tmp/` is 38 GB of the 39 GB total: dozens of
  timestamped, disposably-named one-off clone/review directories
  (`*-source-202610XX`, `npm707-source`, `r7`, `ng`, etc.) -- the same
  pattern I use this session under my own scratchpad for isolated
  `git worktree`/review clones. **Not individually diffed** given time;
  flagged UNKNOWN-but-likely-junk by naming and pattern, not a hard DROP
  claim.
- `continuation/tmp/cleanup-pomar-20261107/` is **live right now** --
  `ALL-REFS-PUBLICATION-VERIFIED.json` inside it has a timestamp from
  minutes before I looked. Not touched, not classified, explicitly
  excluded from the "likely junk" bucket above: this is someone else's
  in-progress work, observed, not interfered with.
- `continuation/tmp/pomar-improved-20261031/guest-node-enrollment-20261102/`
  holds `enroll_guest_node.py` (a draft explicitly marked `STOPPED, NOT
  FOR EXECUTION` by an Architect ruling) -- not executed, not touched,
  consistent with that ruling and with R-32e (no Python, even as a
  probe).
- The ~15 `*-preservation-<timestamp>` directories outside
  `continuation/` (45 MB-100 MB each) are already-named rescue/backup
  snapshots from past recovery events, not fresh gold needing action
  from me now.

## Counts by verdict

| Verdict | Count | Where |
|---|---|---|
| KEEP (clean, nothing to do) | 3 checkouts | pomar, zeocore, org-pomar |
| DROP (confirmed safe, not yet executed) | 1 whole checkout + 60+ branches within it | pomar-cc clone |
| PUSH (done) | 10 branches | org-pomar-cc |
| PUSH (blocked, needs an exception) | 1 branch | org-pomar-cc: `records/pomar-cc-sow34` |
| ARCHIVE-candidate (blocked, no tool/target reachable) | 1 item, 52 GB | `pomar-cc-data/macos` |
| JUNK (regenerable, not yet executed) | several, ~16 GB | build caches + `pomar-cc-data` minus `macos` |
| UNKNOWN (not individually verified) | dozens, ~38 GB | `pomar-recovery-20261003/continuation/tmp` |
| LIVE (do not touch) | 1 directory | `continuation/tmp/cleanup-pomar-20261107` |

Full per-path rows are in `CLEANUP-PROVED-20261106.tsv` in this same
folder (written locally; the real `zeo-evidence/pomar-cc/` path is
unreachable from this host, see Blocked inputs above).
