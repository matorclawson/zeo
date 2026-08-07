---
sow: doctrine-recon
project: ducktyper
rev: e
n: 6
schema_rev: 17
created: 2026-08-07
updated: 2026-08-07
supersedes: d
status: FINDING
lifecycle: RECON
sow_repo: sovereignagents/org
sow_worktree: /Users/rodbot/code/sovereignagents/org
work_repo: same-as-sow_repo
work_worktree: /Users/rodbot/code/sovereignagents/org
branch: main
last_host: rodbot
last_head_sow_repo: 2aad681b9e0b2fb0007948ee2f91aaddb74b4f1b
last_head_work_repo: 2aad681b9e0b2fb0007948ee2f91aaddb74b4f1b
issue_first: true
ledger:
  - claim: defect1-tie-break-mechanism-confirmed-by-code-and-fixture
    state: FINDING
    commit: self
    check: "MECHANISM (textual): sow_lint/core.py locate_stream(), source repo /Users/rodbot/code/sovereignagents/sow-lint/src/sow_lint/core.py:1965-1984 (byte-identical region in the INSTALLED copy at lib/python3.14/site-packages/sow_lint/core.py:1789-1802, diffed and confirmed same-shape) - `mds = sorted(d.glob(\"*.md\"))` iterates filename-alphabetical, then `if n > best_n: best_n, best = n, (...)` uses STRICT greater-than, so on a tie the FIRST-SEEN (alphabetically-earliest filename) file permanently wins; a later, higher-rev, resting file with the same n: can never displace it. FALSIFIER Master's hypothesis had to clear: does the tool break ties on rev/updated/supersedes instead of first-seen? BEHAVIOUR (constructed fixture, not just reading): built a 23-file synthetic chain at /private/tmp/claude-501/.../scratchpad/fixture-tailselect-v2 mirroring editorial-recon's real shape (revs b-j with no n:, k-w tied at n:1, x the true tail at n:1 status:HELD supersedes:w updated:2026-07-23) and ran the actual installed `sow-lint --locate teststream <fixture>` - it reported latest=rev-k (RULING-REQUESTED), never rev-x. A second fixture (hud-recovery's real shape) independently reproduced the same first-seen selection with filenames that do NOT even encode the rev letter in sort position, confirming the tie-break is glob-order, not rev-string order. Hypothesis SURVIVED falsification; a rev-aware or updated-aware tie-break would have produced rev-x/rev-d and did not."
    gate: "none - recon, no code changed; reproduction commands are the check"
  - claim: defect1-blast-radius-two-of-fifty-five-streams-one-flips-triage
    state: FINDING
    commit: self
    check: "Corpus-wide scan (script at /private/tmp/claude-501/.../scratchpad/blast_radius.py, run against the live installed sow_lint over every projects/*/sow/*/ dir, 55 streams total): 2 streams have a tied max-n (editorial-recon n_tied=14, hud-recovery n_tied=3); both show tool-tail != true-tail. editorial-recon: tool says EDITORIAL-RECON-SOW-01-findings-rev-k.md (rev:k, RULING-REQUESTED) vs true tail (head of the supersedes chain among tied entries) EDITORIAL-RECON-SOW-01-findings-rev-x.md (rev:x, HELD) - confirmed live via `sow-lint --locate editorial-recon` and `sow-lint --triage` (editorial-recon appears in NEEDS MASTER, updated 2026-07-11). hud-recovery: tool says HUD-RECOVERY-SOW-01-locate-mainblock-modernization.md (rev:a, DRAFT) vs true tail (latest `updated:`, chain breaks on a missing rev-b file) HUD-RECOVERY-SOW-01-stream-closeout.md (rev:d, CLOSEOUT) - confirmed live via `sow-lint --locate hud-recovery`. Only editorial-recon's mismatch flips a RULING-REQUESTED read (see next claim); hud-recovery's flips DRAFT-vs-CLOSEOUT, i.e. the RESTING/still-working split reported by `sow-lint --restaufwand`-adjacent counts, not NEEDS MASTER."
    gate: "none - recon; script + two live --locate/--triage runs are the check"
  - claim: triage-needs-master-has-exactly-one-false-entry-editorial-recon
    state: FINDING
    commit: self
    check: "Live `sow-lint --triage` run 2026-08-07: NEEDS MASTER lists 6 streams (animated-variants, archive-arch, docs-sort, editorial-recon, props, quackverse-repo-hygiene). Cross-checked all 6 against their true tails by the same supersedes/updated walk used above: only editorial-recon's true tail (rev-x, HELD, 2026-07-23) is RESTING while the tool-reported tail (rev-k, RULING-REQUESTED, 2026-07-11) is WORKING - a false owed-ruling entry that has sat 27 days. The other 5 (animated-variants, archive-arch, docs-sort, props, quackverse-repo-hygiene) have NO tied n: in their chains (each stream's max-n is unique), so board_rows()/latest_rev_of() picks correctly for them and their NEEDS MASTER membership is genuine, not a tie-break artifact. hud-recovery does NOT appear in NEEDS MASTER (its false status is DRAFT, not RULING-REQUESTED) so it does not add to this count. NET: 1 of 6 NEEDS MASTER entries is false; the other 5 are real."
    gate: "none - recon; the two live --triage/--locate reads above are the check"
  - claim: defect2-diary-mechanism-confirmed-flat-path-assumption
    state: FINDING
    commit: self
    check: "MECHANISM: locate_stream(), source core.py:1986-1987 (installed core.py:1810-1811, byte-identical): `diary = root / \"learnings\" / stream; out[\"diary\"] = str(diary) if diary.is_dir() else None` - checks ONLY the flat org-root learnings/<stream>, never projects/<project>/learnings/<stream>. Corpus has FOUR learnings homes on disk (confirmed by `find projects -maxdepth 2 -type d -name learnings` -> projects/governance-layer/learnings, projects/ducktyper/learnings, plus the flat org-root learnings/ - matches rev-x's own body claim of four dirs against a skill specifying one). BEHAVIOUR: fixture test - created projects/testproj/learnings/teststream/ under the same scratch fixture used for defect 1 and re-ran `sow-lint --locate teststream <fixture>`; diary still reported '(absent - create on first paid lesson)' with the project-scoped diary present on disk, isolating the defect from defect 1's tie-break (same fixture, diary field alone flips false with no n: ties involved in this half of the test)."
    gate: "none - recon; fixture + code cite are the check"
  - claim: defect2-blast-radius-thirteen-of-fifty-five-streams
    state: FINDING
    commit: self
    check: "Enumerated every stream dir under projects/*/learnings/*/ (16 unique stream names: ducktyper has 14 - arch-sep, asset-additions, docs-sort, editorial-recon, guide-sweep, hud-recovery, master, notation-reconcile, repo-hygiene, sa-site, sfx-vault, speechbubble, spoken-bubble, voice-cast; governance-layer has 3 - archive-arch, ds-6, master) against the flat org-root learnings/ dir (5 subdirs: archive-arch, gov-master, master, repo-hygiene, sparring). 13 stream names exist ONLY under a project-scoped learnings/ path and are absent from the flat root, so `sow-lint --locate <stream>` misreports diary as absent for all 13: arch-sep, asset-additions, docs-sort, ds-6, editorial-recon, guide-sweep, hud-recovery, notation-reconcile, sa-site, sfx-vault, speechbubble, spoken-bubble, voice-cast. Confirmed live for two: `sow-lint --locate docs-sort` and `sow-lint --locate ds-6` both print 'diary (absent - create on first paid lesson)' while projects/ducktyper/learnings/docs-sort/ and projects/governance-layer/learnings/ds-6/ both hold real dated learnings files on disk. This projection (the diary field) does not feed --board or --triage's printed buckets - grep of cli.py shows the diary field is emitted only in the --locate branch - so this defect misleads a BOOTING STREAM about its own diary (risk: re-derives 'no paid lesson yet' or creates a duplicate flat-path diary), not the operator's board/triage worklist."
    gate: "none - recon; disk enumeration + two live --locate confirmations are the check"
---

# DOCTRINE-RECON SOW-06 — BOARD-TRUTH RECON: two independent tail/diary defects in sow-lint, measured against the live corpus

**Created:** 2026-08-07 · **Last-updated:** 2026-08-07 · **Status:** FINDING

> Chartered as BOARD-TRUTH RECON, reproducing (or falsifying) two defects Master already measured
> against editorial-recon, then measuring their blast radius across the whole `projects/*/sow/*/`
> corpus. This is RECON: the tool belongs to governance-layer/ds-6, not this stream, and per
> CLAUDE.md's circle-of-control rule a wart outside scope is RECORDED here, never fixed here. No
> tool source was edited; no SOW frontmatter was edited to route around either defect.

## Boot

`sow-lint --locate doctrine-recon` confirmed: chain dir `projects/ducktyper/sow/doctrine-recon/`,
6 files, latest n:5 rev:d status:CLOSEOUT, next n:6 — matches the spawn message exactly, no
disagreement to report. `sow-lint --inbox doctrine-recon`: 0 open, 0 answered, 0 resolved — clean.

## DEFECT 1 — tail selection breaks ties on filename-glob order, not on `rev:`/`supersedes:`

**Mechanism (textual).** `locate_stream()` in `sow_lint/core.py` (source repo
`/Users/rodbot/code/sovereignagents/sow-lint/src/sow_lint/core.py:1965-1984`; the installed copy
that `sow-lint` actually runs carries the identical function body at lines 1789-1802 — diffed the
two files directly, this region is byte-for-byte the same, the only drift between source and
installed is unrelated RULING-216 machinery further down the file):

```python
mds = sorted(d.glob("*.md"))          # alphabetical by filename
best, best_n, sows = None, -1, set()
for f in mds:
    ...
    n = int(fm.get("n"))
    ...
    if n > best_n:                     # STRICT greater-than: a TIE never updates
        best_n, best = n, (f.name, n, str(fm.get("rev","")), str(fm.get("status","")), ...)
```

Master's hypothesis was precise: revs b..j carry no `n:` (skipped by the `except (TypeError,
ValueError): continue` above this loop, not shown), rev-k is the first `*.md` in alphabetical
order that carries `n: 1`, and every later rev (l..x) also carries `n: 1` — so `n > best_n`
(`1 > 1`) is False every time after k, and k is stuck as `best` forever regardless of what any
later rev's `rev:`, `status:`, or `updated:` says.

**Falsifier and what would have proven it wrong.** If the tool instead broke ties on `rev:`
(alphabetically last), on `updated:` (most recent date), or by walking `supersedes:`, the fixture
below would report rev-x. It did not — the hypothesis survived the direct test.

**Behavioural proof (constructed fixture, isolated from the real corpus's other quirks).** Built a
23-file synthetic chain at `scratchpad/fixture-tailselect-v2/projects/testproj/sow/teststream/`
mirroring editorial-recon's exact shape: revs b–j with no `n:` field, k–w all carrying `n: 1`
(k alphabetically first), and a true tail x carrying `n: 1, rev: x, status: HELD, supersedes: w,
updated: 2026-07-23`. Ran the real installed `sow-lint --locate teststream <fixture-root>`:

```
latest      TESTSTREAM-SOW-01-findings-rev-k.md
            n:1 rev:k status:RULING-REQUESTED
```

— reproducing Master's exact observation on a fixture with no other confound. A second,
independent fixture reproducing hud-recovery's real shape (3 files, `n:1` tied across all three,
filenames that do NOT even encode the rev letter positionally) showed the same first-seen-wins
behaviour, which rules out "it's keying off the rev letter's ASCII value" as an alternative
mechanism — it is genuinely glob order.

**Blast radius (all 55 streams under `projects/*/sow/*/`).** Wrote a corpus-wide scanner
(`scratchpad/blast_radius.py`) that replicates `locate_stream()`'s exact tie-break against every
stream and independently derives a true tail (supersedes-chain head among tied entries, falling
back to latest `updated:` if the chain doesn't resolve to one head). Result: **2 of 55 streams**
have any tied max-`n` situation at all, and both of those 2 mismatch:

| stream | tool says latest | true tail | consequence |
|---|---|---|---|
| ducktyper/editorial-recon | rev-k, RULING-REQUESTED, 2026-07-11 | rev-x, HELD, 2026-07-23 | **false NEEDS-MASTER entry** |
| ducktyper/hud-recovery | rev-a, DRAFT | rev-d, CLOSEOUT | false RESTING/working-count split (not NEEDS MASTER — DRAFT isn't RULING-REQUESTED) |

Every other stream in the corpus has a unique max-`n`, so this specific defect does not touch them
— the earlier concern that "a board that lies about twenty [streams] is why this lane sat
unattended" does not hold for THIS defect: it is narrow (2 streams), but one of the two is exactly
the stream this recon was chartered to check, and it has sat mis-triaged for 27 days.

**Effect on `--triage` NEEDS MASTER, specifically.** `_triage()` builds its buckets from
`board_rows()`, which calls `latest_rev_of()` (`core.py:1570-1584`) — a second, independent
implementation of the SAME strict-`>`/first-seen-wins tie-break, over entries collected via
`sorted(root.rglob("*.md"))` (same alphabetical ordering as `locate_stream`). Live
`sow-lint --triage` run today lists 6 streams in NEEDS MASTER: animated-variants, archive-arch,
docs-sort, editorial-recon, props, quackverse-repo-hygiene. Checked all 6 against their true
tails: only editorial-recon has a tied-n chain: none of the other 5 have any n: collision, so
their inclusion is genuine. **Exactly 1 of 6 NEEDS MASTER entries is false: editorial-recon.**
It reports a ruling owed since 2026-07-11 when its true tail (rev-x, HELD,
`lifecycle: CLOSEOUT-RECORD`, 2026-07-23) rests and owes nothing.

## DEFECT 2 — diary detection assumes a flat `root/learnings/<stream>/` path that doesn't match the corpus layout

**Mechanism.** Same function, `core.py:1986-1987` (installed: 1810-1811):

```python
diary = root / "learnings" / stream
out["diary"] = str(diary) if diary.is_dir() else None
```

This checks exactly one path: `<org-root>/learnings/<stream>/`. The corpus has migrated to a
project-scoped layout — `find projects -maxdepth 2 -type d -name learnings` shows
`projects/governance-layer/learnings/` and `projects/ducktyper/learnings/` — plus the flat
`learnings/` at org root is STILL populated for a handful of streams. That's the four-homes
condition doctrine-recon's own rev-x already flagged in its body (F-item on the migration having
"deleted the old repo... a snapshot gap"), now specifically diagnosed as a diary-lookup bug:
`locate_stream` was never updated to look in `projects/<project>/learnings/<stream>/`, only the
pre-migration flat path.

**Behavioural proof, isolated from defect 1.** Reused the same scratch fixture, added
`projects/testproj/learnings/teststream/` with a dummy diary entry, and re-ran
`sow-lint --locate teststream <fixture-root>`: diary still printed
`(absent - create on first paid lesson)`. Same fixture, same stream, diary field alone is wrong —
this isolates defect 2 from defect 1 (the tail-selection mismatch in that fixture is a separate,
already-demonstrated fact).

**Blast radius.** Enumerated all `projects/*/learnings/*/` dirs: 16 unique stream names hold a
real project-scoped diary (14 under ducktyper, 3 under governance-layer, with `master` and
`repo-hygiene` and `archive-arch` also present at the flat root — those 3 are NOT misreported).
**13 stream names exist only under a project-scoped `learnings/` path and are absent from the flat
root**, so `--locate` misreports diary as absent for all 13: `arch-sep, asset-additions,
docs-sort, ds-6, editorial-recon, guide-sweep, hud-recovery, notation-reconcile, sa-site,
sfx-vault, speechbubble, spoken-bubble, voice-cast`. Confirmed live (not just fixture) for two —
`sow-lint --locate docs-sort` and `sow-lint --locate ds-6` — both print diary absent while
`projects/ducktyper/learnings/docs-sort/` and `projects/governance-layer/learnings/ds-6/` hold
real dated files.

**Does this reach `--board`/`--triage`?** No. `grep`-ing `cli.py` shows the `diary` field is only
ever printed inside the `--locate` branch (`if locate_stream_name: ... print(f"  diary ...")`) —
it is not folded into `board_rows()` or any triage bucket. So defect 2 does not add to the false
NEEDS-MASTER count measured under defect 1; its damage is narrower and different in kind: it
misleads a **booting stream reading its own `--locate` output** about whether it owes a diary
entry, which risks either a silently-skipped paid-lesson write or — worse — a fresh diary created
at the wrong (flat, pre-migration) path, adding a 5th home to the four already on disk.

## Blast-radius summary (the numbers Master asked for)

- **Streams scanned:** 55, every dir under `projects/*/sow/*/`.
- **Defect 1 (tail selection) affects 2 streams**: editorial-recon, hud-recovery.
- **Defect 1 changes the `--triage` NEEDS MASTER list by exactly 1 false entry**: editorial-recon
  (reports owed-since-2026-07-11; true tail rests since 2026-07-23). The other 5 NEEDS MASTER rows
  are genuine — this defect does not generalize past the 2 tied-n streams above.
- **Defect 2 (diary detection) affects 13 streams**: arch-sep, asset-additions, docs-sort, ds-6,
  editorial-recon, guide-sweep, hud-recovery, notation-reconcile, sa-site, sfx-vault, speechbubble,
  spoken-bubble, voice-cast. It does not touch `--board`/`--triage`'s printed buckets — only a
  stream's own `--locate` self-read.
- **Streams hit by BOTH defects:** editorial-recon, hud-recovery (2 of the 13 diary-misses are
  also tail-selection misses; the other 11 diary-misses have unique max-n and are tail-correct).

## What this is not

This is not a fix and does not propose one — DS-6 owns the tool. It is not a claim that the board
lies broadly: outside the 2 tied-n streams, tail selection is correct across the other 53; outside
the 13 flat-path-only streams, diary detection is correct. The finding is narrow and precise on
purpose, because the blast-radius number is what determines whether this is an urgent fix or a
backlog item, and an inflated count would misdirect DS-6's next session exactly the way editorial-
recon's false NEEDS-MASTER row misdirected this one.

## Reproduction artifacts (for DS-6 or Master to re-run, not committed — scratch)

- `scratchpad/fixture-tailselect-v2/` — 23-file synthetic chain reproducing defect 1 + defect 2
  behaviourally, isolated from the real corpus.
- `scratchpad/blast_radius.py` — corpus-wide scanner used for the defect-1 blast-radius table.
Both live under this session's scratchpad and are not part of the org repo; re-derivable from the
commands cited in the ledger above.

## Resume pointer

None owed by this stream. `doctrine-recon` returns to rest after filing (FINDING is a RESTING
status per the terminal-state rule). The two defects and their exact blast radius are Master's/
DS-6's to act on; nothing here is self-authorized as a fix, and no SOW frontmatter anywhere was
edited to route around either defect.
