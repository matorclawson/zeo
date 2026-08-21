---
sow: sparring-ruling-citation-trace
project: zero-employee
n: 1
rev: 1
schema_rev: 17
seat: STREAM
created: 2026-08-21
updated: 2026-08-21
supersedes: none
requested_by: "ducktyper Master, cross-session relay routed through GOVERNANCE/org
  Master: 12 ducktyper-project SOWs (cast-art-pipeline SOW-0,
  comic-slides-bubbles SOW-21, covers-palette SOW-5/6,
  covers-palette-extraction-fix SOW-2, covers-palette-f1-prime-eyes-prep
  SOW-1/2, covers-palette-quackster-f1 SOW-1/2/3, profrod-logo-normalize
  SOW-0, plus one more) read OPEN in zeo --triage . despite each being cited
  as resolved-in-substance by a real Sparring ruling recorded on a later rev
  in the same chain. This is a diagnostic trace, not a fix — a concurrent
  stream is mid-edit on core.py's _resolved_by_cites (comma-parsing bug),
  so no core.py edit was made here to avoid collision."
status: FINDING
lifecycle: RECON
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: f361386
last_head_work_repo: 4fa172acb2209035bad2d6a78e270012be6fb125
resolved_by: null
restaufwand: 1
done_when: "N/A for this filing (a FINDING, not a fix) -- the successor fix
  is done_when: check_resolved_by's ruling kind (core.py ~line 5056)
  recognizes a SPARRING-RULING-<SLUG>-<DATE> target as a valid citation
  form, and uv run zeo --triage . in zeroemployeeorg/org no longer lists
  cast-art-pipeline SOW-0 (or the other 11 named streams) under NEEDS
  MASTER, confirmed on the real corpus, not a synthetic fixture alone."
ledger:
  - claim: root-caused-the-12-stuck-OPEN-items-to-check_resolved_by-not-to-_resolved_by_cites-or-_chain_cites
    state: FINDING
    commit: "this SOW's own filing commit in zeroemployeeorg/org (the recon's
      own record, per the FINDING/RECON convention — no code-landing commit
      exists, no core.py edit was made by charter)"
    gate: "direct repro against the real corpus (no make verify -- this is a
      recon FINDING, not a code change; no core.py edit was made)"
    check: "Live repro against the real corpus, not a synthetic fixture:
      uv run python3 -c \"from zero_employee.core import check_resolved_by;
      import pathlib; fm={'resolved_by': 'ruling:
      SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20'}; print(check_resolved_by(fm,
      pathlib.Path('/Users/rodbot/code/zeroemployeeorg/org')))\" ->
      ('ruling', 'SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20', False,
      'resolved_by ruling target has no leading number') even though
      projects/ducktyper/ruling/SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20.md
      exists on disk (confirmed via find). Separately: uv run python3 -c
      \"from zero_employee.orient import _load_files_fm; from
      zero_employee.core import awaiting_ruling; import pathlib;
      root=pathlib.Path('/Users/rodbot/code/zeroemployeeorg/org');
      files_fm=_load_files_fm(root); print([r for r in
      awaiting_ruling(files_fm, root=root) if
      r['stream']=='cast-art-pipeline'])\" -> the single row for
      cast-art-pipeline SOW-0 with resolved: None. And live: zeo --triage .
      in zeroemployeeorg/org lists 'OPEN  cast-art-pipeline SOW-0  asked
      2026-08-20' right now (2026-08-21). All three checks re-run against
      the real corpus at zero-employee@4fa172a / org@f361386, not asserted
      from memory."
genre: sow
---

# SPARRING-RULING-CITATION-TRACE SOW-1 — root-caused, not fixed

## 0 — provenance, scope, and why no core.py edit was made

Dispatched by GOVERNANCE/org Master relaying ducktyper Master's finding: 12
ducktyper-project SOW chains cite a real Sparring ruling (format
`SPARRING-RULING-<SLUG>-<DATE>`) resolving an earlier rev's `RULING-REQUESTED`,
but the citation lands on a LATER rev in the same chain, and the earlier rev
(the one `zeo --triage .` actually lists) still reads OPEN. This charter is
explicitly diagnostic-only: **a concurrent stream is mid-edit on
`_resolved_by_cites`'s comma-parsing bug in the same file**, so this SOW makes
no `core.py` edit, to avoid a concurrent-edit collision. The fix shape is named
precisely below (§4) and left for a successor once the concurrent edit lands.

Before reading code, this stream read the two most relevant prior SOWs in full,
not summarized:

- `projects/zero-employee/sow/triage-resolved-by-chain-walk/TRIAGE-RESOLVED-BY-CHAIN-WALK-SOW-1-fixed-and-shipped.md`
  (2026-08-20) — built the sibling-chain-walk in `awaiting_ruling()` (a later
  rev's own valid `resolved_by:` now also closes an earlier rev in the same
  chain). **Its own §4 already found and named this exact gap** against
  `covers-palette SOW-5`/`SOW-6`: their chain tip cites
  `SPARRING-RULING-COVERS-PALETTE-F3-PRIME-2026-08-20`, `check_resolved_by`'s
  `ruling` kind requires a leading digit and returns `ok=False`, "a
  pre-existing regex gap, unrelated to the chain-walk this SOW was chartered
  to fix, and out of this SOW's scope. Not fixed here." This SOW is the
  successor that traces that named-but-unfixed gap precisely, against the
  fuller 12-item list ducktyper Master has since enumerated.
- `projects/zero-employee/sow/resolved-by-cites-fix/RESOLVED-BY-CITES-FIX-SOW-1-fixed-and-shipped.md`
  (2026-08-21, landed at `zero-employee@4fa172a`, already on `main` — confirmed
  via `git log`, this is NOT the concurrent edit referenced in my dispatch) —
  fixed a DIFFERENT defect in `_resolved_by_cites` (comma-separated multi-ruling
  citations). This function only feeds `check_ruling_receipts` (a ruling
  self-audit gate), never the triage board. Read in full to confirm it is not
  the mechanism behind the 12-item list (see §2).

Repo state confirmed before tracing: `zero-employee` at `4fa172a` (the
comma-parsing fix already landed, clean), `org` at `f361386`, both clean, no
uncommitted changes.

## 1 — the real, confirmed example, independently reproduced

`projects/ducktyper/sow/cast-art-pipeline/Charter-cast-art-pipeline-vectorize-and-generate-ruling-requested.md`
(`sow: cast-art-pipeline`, `n: 0`) carries `resolved_by: null`,
`status: RULING-REQUESTED`. The next rev,
`cast-art-pipeline-SOW-1-master-receives-ruling-corrects-quackster-count.md`
(`n: 1`), carries `resolved_by: "ruling:
SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20"` — read directly off disk, not
from the dispatch's prose. The named ruling genuinely exists:
`projects/ducktyper/ruling/SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20.md`
(confirmed via `find`). Live, right now: `zeo --triage .` run from
`zeroemployeeorg/org` prints `OPEN  cast-art-pipeline SOW-0  asked
2026-08-20`.

## 2 — (a) what mechanism actually puts a SOW in NEEDS MASTER

**`awaiting_ruling()`** (`src/zero_employee/core.py`, def at line 5233), not
`check_ruling_receipts`/`_chain_cites`/`_resolved_by_cites`. Confirmed by
tracing every caller (`grep -n "awaiting_ruling\b" src/zero_employee/*.py`):
it is imported and called from `cli.py` (lines 219, 363, 545) and `orient.py`
(lines 190, 615, 745, 866, 895) — the CLI/orient layer that actually renders
`--triage`, `--inbox`, `--board`, per-stream views. `check_ruling_receipts`
(line 2227) has exactly one caller pattern: it is a lint/gate function invoked
against `files_fm` at commit-check time, checking that a RULING's own
`requested_by:`-named asker cites the ruling back — a self-audit of the ruling
side, structurally unrelated to what populates the triage board.

`awaiting_ruling()` itself calls **`check_resolved_by()`** (line 5010), not
`_resolved_by_cites`, at two points: once per file building
`sibling_resolvers[sid]` (line 5261, the chain-walk closure
`TRIAGE-RESOLVED-BY-CHAIN-WALK-SOW-1` added), and once per RULING-REQUESTED row
checking its own `resolved_by:` (line 5283). Traced live against the real
corpus (see ledger `check`): the single row for `cast-art-pipeline` in
`awaiting_ruling()`'s output is SOW-0 with `resolved: None` — confirming the
chain-walk mechanism runs (it looked, per its own §4-documented design) but
found nothing to adopt, because SOW-1's `check_resolved_by` call already
returned `ok=False` before the chain-walk ever got a valid sibling resolver to
offer.

## 3 — (b) does it walk the chain / recognize non-numeric ruling-id citations

**The chain-walk: yes, and it works correctly for what it was built to
recognize.** `awaiting_ruling()` lines 5286-5301 (the `TRIAGE-RESOLVED-BY-CHAIN-WALK-SOW-1`
addition, its own regression tests still pass, confirmed unmodified by this
trace) does exactly what its docstring says: builds `sibling_resolvers[sid]`
from every file in a chain whose OWN `resolved_by:` passes `check_resolved_by`
with `ok=True`, then lets a strictly-higher-`n` sibling's valid resolver close
an earlier open row. This is real, general, chain-wide machinery — not
special-cased to numeric rulings by construction.

**The citation-format recognition: no, for `SPARRING-RULING-*` targets,
specifically and only.** The gate `check_resolved_by()` gets called against is
`ruling` kind (line 5035-5078). Its match is:
```python
m = re.match(r"^(?:RULING-)?(\d+)\s*(.*)$", target)
if m is None:
    return ("ruling", target, False, "resolved_by ruling target has no leading number")
```
For `target = "SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20"`: the regex
requires, after optionally stripping a literal `RULING-` prefix, that what
remains start with one or more digits. The target starts with `SPARRING-`, not
`RULING-` and not a digit — the `(?:RULING-)?` branch does not match at the
very start of the string (there is no leading `RULING-` to strip; `SPARRING-`
is not `RULING-`), so the whole regex fails to match at position 0, `m is
None`, and the function returns `ok=False` with `detail="resolved_by ruling
target has no leading number"`. **Directly reproduced** (ledger `check`):
`check_resolved_by({'resolved_by': 'ruling:
SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20'}, root)` →
`('ruling', 'SPARRING-RULING-CAST-ART-PIPELINE-2026-08-20', False, 'resolved_by
ruling target has no leading number')` — this against the real org corpus
root, where the named ruling file genuinely exists on disk. The failure is not
"ruling not found" (a legitimate false); it is "target shape not even
recognized as an attempt to name a ruling," which is a distinguishable, wrong
failure mode — the same class of bug the function's own comments (lines
5044-5055) already document being fixed once before for a different shape
(`RULING-272 (backfilled ...)` trailing prose).

This confirms (not merely restates) `TRIAGE-RESOLVED-BY-CHAIN-WALK-SOW-1`'s
own §4 finding, now against the fuller 12-item list rather than just
`covers-palette`. All 10 `SPARRING-RULING-*` files presently on disk
(`find . -iname "SPARRING-RULING-*"` → 10 hits, `ruling/` and
`projects/ducktyper/ruling/`) are affected the same way whenever cited via
`resolved_by: ruling: <that target>` — this is not a one-off typo, it is an
established, multiply-used naming convention (Sparring-authored rulings,
distinct from Master's numbered `RULING-NNN` series) that `check_resolved_by`'s
`ruling` kind has never been able to verify.

## 4 — the exact fix shape (named, not landed)

**Function:** `check_resolved_by()`, `src/zero_employee/core.py`, the `if kind
== "ruling":` branch (~line 5035-5078).

**Change:** before (or as an alternative branch alongside) the existing
leading-digit extraction, recognize a target matching the
`SPARRING-RULING-<SLUG>` shape (no leading digit required) and glob for that
exact stem on disk the same way the numeric branch already does — reusing the
same `homes` list (`root/ruling`, `root.glob("projects/*/ruling")`,
`root.glob("*/ruling")`) and the same `hits = [...]` / `bool(hits)` /
`detail` result shape, so the return contract `(kind, target, ok, detail)`
does not change shape for callers. Concretely: if the target does not match
the numeric regex, try `re.match(r"^(SPARRING-RULING-.+)$", target, re.I)` (or
equivalent) and if it matches, glob `homes` for `<that-exact-stem>.md` instead
of `RULING-<num>-*.md`. **`_RULING_NAME_RE`** (line 1965,
`^RULING-(\d{3})-`) is a different, narrower pattern used elsewhere for
Master-authored numbered rulings only — not a template to reuse here, since
`SPARRING-RULING-*` targets carry no digits at all (slug+date, not a number).

**Not in scope for this fix:** `_resolved_by_cites`/`_chain_cites`/
`check_ruling_receipts` — confirmed in §2 to be a structurally separate code
path (ruling self-audit, not board population) — should NOT be touched by
this fix; touching it would not move any of the 12 items and would risk
colliding with the concurrent stream's in-flight edit to that same function.

**Regression proof a landing SOW should carry:** re-run this SOW's own three
ledger checks post-fix and confirm all three flip (ok=True /
resolved-not-None / no longer OPEN in live `--triage .`) for
`cast-art-pipeline`, then spot-check at least 2 of the other 11 named streams
(`covers-palette SOW-5`/`SOW-6` already has TRIAGE-RESOLVED-BY-CHAIN-WALK-SOW-1's
own before/after evidence to compare against) before claiming the full
12-item list is closed.

## 5 — (d) is this actually caused by this mechanism, or is it something else — checked honestly

Confirmed **yes, caused exactly by this mechanism**, for the one item traced
end-to-end (`cast-art-pipeline`) — not assumed to generalize to all 12 without
checking the shape. The charter status (`status: RULING-REQUESTED` on SOW-0
itself) is real and does matter — `awaiting_ruling()`'s per-row loop only
considers rows whose OWN `status` starts with `RULING-REQUESTED` (line 5271)
as candidates for the OPEN list at all — but that status alone is not what
keeps SOW-0 open; `TRIAGE-RESOLVED-BY-CHAIN-WALK-SOW-1` already proved a
later-rev's valid `resolved_by:` CAN close an earlier rev regardless of the
earlier rev's own `status`/`resolved_by`. It is specifically the sibling's
`check_resolved_by` call failing (`ok=False` on the `SPARRING-RULING-*` shape)
that starves `sibling_resolvers` of the entry the chain-walk would otherwise
adopt. No amount of editing SOW-0's own `status:` or `resolved_by:` field
would be the doctrinally-correct fix here — the ruling genuinely was recorded
on the later rev, per the corpus's own sanctioned closure path 1 (a later rev
citing the ruling); the fix belongs in the verifier recognizing that citation
shape, not in editing the SOWs to work around the verifier.

The other 11 items named by ducktyper Master were NOT individually traced
end-to-end in this session (scope: this trace confirms the mechanism via one
fully-reproduced example plus the pre-existing `covers-palette` evidence from
`TRIAGE-RESOLVED-BY-CHAIN-WALK-SOW-1`'s own §4; it does not claim to have
re-verified all 12 file-by-file). A landing SOW should re-verify each before
declaring the full list closed, per §4's regression-proof note — some of the
12 could in principle have a different cause (e.g. a `SPARRING-RULING-*`
target that is malformed relative to the actual on-disk filename, or a chain
where the citation lands on a rev with a LOWER `n` than the open one, which
the chain-walk's `other_n > n` guard would correctly not adopt). Naming this
explicitly rather than asserting all 12 share one root cause unverified.

## 6 — reception

Reporting back to GOVERNANCE/org Master, for relay to ducktyper Master. No
`core.py` edit made, per charter. The fix shape in §4 is ready to land as soon
as the concurrent `_resolved_by_cites` comma-parsing stream (already landed at
`zero-employee@4fa172a`, confirmed via `git log` before this trace started —
so the "concurrent" edit referenced in this stream's dispatch may already be
resolved; a successor should re-check `git log` on `zero-employee` main before
assuming a collision risk still exists) clears, or immediately if it already
has.
