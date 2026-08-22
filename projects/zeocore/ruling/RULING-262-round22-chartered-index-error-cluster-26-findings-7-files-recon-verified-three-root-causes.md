---
ruling: "262"
title: "quackverse-lint-mypy-backlog round 22 chartered on the index-error Google-API cluster: SOW-50's recon corrected the RULING-261-named candidate from an uncounted 30-finding, single-root-cause ('no Result class, raw API JSON') sketch to a verified 28-finding/8-file census resolving into THREE distinct root causes (Group A: mock test-double tracking attributes, 17 sites; Group B: IntegrationResult.content leftover instances of round 20's own pattern, 5 sites; Group C: GoogleMailService._initialize_config() call sites with no pre-existing guard, 4 sites -- the first guard-absent group in this chain's 22-round history). 26 test-file findings chartered (13 unique assert insertions); 2 production sites (google/drive/service.py:905,909) excluded on the same standing risk-class grounds as RULING-255/SOW-48. All four gates re-verified live twice -- once by the recon stream, once independently by Master, including direct source reads of Group A/C/D sites -- byte-identical to RULING-261: lint GREEN, typecheck 267/79, test-fast 1978/4, coverage 90.07 percent."
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "projects/quackverse/sow/lint-mypy-backlog/quackverse-lint-mypy-backlog-SOW-50-recon-index-error-google-api-cluster-28-findings-three-root-causes.md (section 9 recommendation: charter round22 on Groups A+B+C)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-mypy-backlog, quackverse-coverage-90]
genre: ruling
conformance: "acknowledged -- the round22 stream's SOW cites RULING-262"
cosign: "project-scope, Master-final (RULING-021 s1). Touches no org field, no other project's counter."
---

# RULING-262 — round 22 chartered: index-error cluster, 26 findings / 7 files, three root causes

## 0 — gates re-verified live before chartering, not trusted from SOW-50's text alone

Per CLAUDE.md's TEXTUAL-vs-BEHAVIOURAL rule and this chain's own standing discipline
(every ruling from RULING-251 forward re-measures before deciding), Master independently
re-ran all four gates live on quackverse main, separately from the recon stream's own
citation, before chartering:

`[BYTES-READ: fresh make lint, make typecheck, make test-fast, make test run live on
quackverse main, HEAD e4d9cf51, git status --short confirmed clean, git rev-parse HEAD
and origin/main both resolved to e4d9cf51 exactly before measuring.]`

| gate | live, Master's own run |
|---|---|
| `make lint` | GREEN, 0 errors |
| `make typecheck` | 267 errors / 79 files |
| `make test-fast` | 1978 passed / 4 skipped |
| `make test` (coverage) | 90.07%, floor reached |

Byte-identical to RULING-261's cited numbers and to SOW-50's own independent re-measure.
No drift found across three separate live checks (RULING-261's session close, SOW-50's
recon open, Master's chartering check).

Master additionally re-ran `make typecheck` a second time independently to verify SOW-50's
specific `[index]`-error census claim rather than trust the SOW's own count: `grep -c
'\[index\]'` on the fresh log returned 29, `grep -c "is not indexable"` within that set
returned 28, and the one non-matching line was confirmed to be exactly the
`config/models.py:49` `LogLevel`-key mismatch SOW-50 §2 names and excludes — matching
SOW-50's census exactly, independently reproduced, not merely re-read.

## 1 — the recon, and what it corrected

RULING-261 §3 candidate 2 named the 30-finding `index`-error Google-API cluster
(`google/drive/*`, `google/mail/*`) as a live option, carrying forward SOW-48 §5's own
speculative framing — surfaced only as an unscoped cross-check, never counted, never
reconned: "no `Result` class involved at all — raw, untyped Google API JSON response
narrowing."

Master spawned a `zeo-stream` recon (stream `quackverse-lint-mypy-backlog`, filed as
SOW-50) with instructions to census the entire 267-error surface for this shape, read
every site's full source context (not sampled), and check SOW-48's speculative framing
against the actual types rather than carry it forward — the same discipline SOW-48 itself
gave the fs-sibling cluster before round 21 chartered.

**SOW-50's findings** (committed `5e6906f` in `sovereignagents/org`):

- **Census corrected downward**: 28 findings, not the uncounted "30" — the first count
  ever taken of this cluster. Swept the entire `[index]`-coded error set (29 total),
  correctly excluding the one non-matching shape (`config/models.py:49`, an enum-key
  dict indexed by the wrong key type — a materially different problem, not
  Optional-narrowing at all).
- **Root cause is THREE distinct shapes, not SOW-48's speculated single "raw JSON"
  class** — checked against actual source, not carried forward uncritically:
  - **Group A** (17 sites, 4 files): hand-written mock test-doubles' own tracking
    attributes (`MockDrivePermissionsResource.last_permission_body`,
    `MockDriveFilesResource.last_create_body`/`last_update_body`, all
    `dict[str, object] | None`, read in full at
    `quack-core/tests/test_integrations/google/drive/mocks/resources.py`). Populated
    only once the mock's own `create()`/`update()` method is called in the same test.
    Not raw API JSON, not a `Result` class — a third shape SOW-48 did not name.
  - **Group B** (5 sites, 3 files): `IntegrationResult.content: T | None` (read in full
    at `quack_core/integrations/core/results.py:37`) — the exact same Result-model
    pattern round 20 (RULING-255/256) already fixed for a different batch of
    `IntegrationResult` sites. These are leftover instances round 20's own chartered
    scope did not happen to include, not a new root-cause class.
  - **Group C** (4 sites, 1 file, `test_mail_service.py`): `GoogleMailService.
    _initialize_config() -> dict[str, object] | None` (docstring: "or `None` if
    failed"), called at a site with **no pre-existing guard of any kind** — the test's
    own `patch.object` monkeypatch unconditionally returns a real dict, but mypy checks
    the call site against the real method's Optional signature. Verified safe by
    reading both monkeypatch bodies in full (`mock_initialize_config`,
    `mock_initialize_with_config`, `test_mail_service.py` lines ~150-198) — Master
    independently re-read this exact span and confirms neither returns `None` under any
    branch. This is the first guard-absent sub-group named in this chain's 22-round
    history; flagged explicitly, not smoothed into "same idiom as everywhere else."
  - **Group D** (2 sites, production, excluded — see §2): `google/drive/service.py:
    905,909`. Master independently re-read `_upload_media` (lines 817-843) and its
    caller (lines 895-909): the tuple return is exhaustive and mutually exclusive, the
    caller's `if upload_error: return upload_error` guard is a legitimate narrow by
    construction — same safe shape as the in-scope sites, but excluded anyway on risk
    class, not on safety grounds (§2).
- **Idiom mechanically uniform, guard context not**: `assert X is not None` applies
  cleanly at all 26 in-scope sites, but Group C's 4 sites need a fresh standalone assert
  (no existing check to formalize) while Groups A and B formalize an existing
  count-assertion or `.success` guard into a narrowing one. 26 findings resolve to 13
  unique assert insertions (Group A: 17→8, Group B: 5→3, Group C: 4→2, the latter
  because `config` is rebound between two separate `patch.object` blocks within one test
  function, confirmed by direct read, not assumed 1:1).
- **Two production sites found and excluded**: `google/drive/service.py:905,909` —
  third instance of this exact exclusion pattern in this file across this chain
  (RULING-255's `:903-904`, SOW-48's `download.py:48`/`drive/service.py:281`, now
  `:905`/`:909`). Same standing ground: production runtime behavior, not test-only,
  deferred out of this chain's test-file-only, coverage-neutral-by-construction scope.
  **Not in this charter's scope.**

Master independently spot-checked (not merely re-read) three of SOW-50's most
consequential claims directly against source before accepting the recon: the Group A
mock resource class and its calling test (`test_protocols.py:55-70`), the Group C
guard-absent call site and both monkeypatch bodies, and the Group D production
`_upload_media`/caller pair. All three matched SOW-50's account exactly.

## 2 — the ruling: round 22 is chartered

**`quackverse-lint-mypy-backlog` round 22 is chartered** on the 26-finding, 7-file,
three-group scope SOW-50 §2a/§4 established:

- **Group A** — `test_integrations/google/drive/test_protocols.py:69,70,96,125`;
  `test_integrations/google/drive/operations/test_operations_upload.py:397,401,405,408`;
  `test_integrations/google/drive/operations/test_operations_permissions.py:71,72,110,
  111,283,284`; `test_integrations/google/drive/operations/test_operations_folder.py:
  88,90,93`.
- **Group B** — `test_integrations/google/drive/test_drive_service_list.py:67,68`;
  `test_integrations/google/mail/operations/test_email.py:227,228`;
  `test_integrations/google/mail/test_mail_service.py:365`.
- **Group C** — `test_integrations/google/mail/test_mail_service.py:164,165,197,198`
  (the two guard-absent sites within `test_initialize_config`; treat with particular
  care per §1 — verify the monkeypatch's own return value in full before asserting,
  do not insert the assert mechanically without that check).

Fix idiom: `assert X is not None` — a formalization of an existing guard for Groups A/B,
a fresh standalone assert for Group C. Test-file-only, coverage-neutral by construction,
same precedent as SOW-42/45/47/48/49 and rounds 9-21. **Explicitly excluded from scope**:
`google/drive/service.py:905` and `:909` (§1, production risk class — a future round may
charter this together with RULING-261 §3 candidate 1's own excluded pair,
`download.py:48`/`drive/service.py:281`, both needing an `isinstance`-narrowing or
signature-fix design, not folded into this mechanical-assert round).

**Master accepts SOW-50's recommendation to take this as a single pass**, not split by
group — 26 findings is comparable to round 21's 14 and smaller than round 20's 72, no
site carries a per-site design fork in the fix mechanics (all 26 take the identical flat
assert), and splitting three ways would add coordination overhead this chain's own
precedent (round 20 s7, SOW-48 s7) has consistently declined for single-idiom clusters.
The round 22 stream should still keep the three-group structure legible in its own SOW
(e.g. grouped commits or a clearly sectioned diff) given the three-root-cause nuance —
this is a legibility instruction, not a split requirement.

Expected delta: 267 → ~241 (SOW-50 §9; no incidental free clearances anticipated, no
in-scope site here is upstream of a second distinct finding, same reasoning SOW-48 §7 and
RULING-257 §2 gave for their own rounds).

## 3 — `coverage-90` — unchanged, still closed

Not touched by this ruling. Chain remains at `SOW-11` CLOSEOUT. No new charter.

## 4 — the two binding process lessons — carried forward again

1. Rebase-at-round-start: the round 22 stream verifies `HEAD == origin/main` exactly
   before starting, not just ancestor-of.
2. Coverage checked every round, not just at merge: the round 22 stream's gate table
   must show coverage at both start-of-round and post-fix.
3. **`git stash` is banned in this repo** (RULING-258 §2, confirmed live collision this
   chain already hit once) — the round 22 stream must use a scratch worktree pinned to a
   known commit for any before/after comparison, never `git stash`.
4. Group C's 4 sites (§1, §2) carry this round's only guard-absent risk — the stream
   must re-verify the monkeypatch's unconditional non-None return itself before
   asserting, not merely cite SOW-50's or this ruling's account of it.

## 5 — sibling-seat isolation, held throughout

Four concurrent `zeo-master` processes confirmed live via `ps aux`, consistent with every
prior ruling in this chain this session. `git status --short` checked clean in both
`quackverse` and `org` repos before any mutating action. No sibling-seat uncommitted state
was read for content, staged, or touched at any point during this recon-and-charter cycle.

## 6 — what this ruling does not do

- Does not execute round 22 — chartering is the grant of scope; a `zeo-stream` spawn is
  the next act, immediately following this ruling's filing.
- Does not charter the two excluded production sites in this file (§1, §2) — a future
  round may, with its own `isinstance`-narrowing design, potentially combined with
  RULING-261 §3 candidate 1's own excluded pair in the same module.
- Does not require a by-group split — offered as an option by SOW-50 §9, declined here
  in favor of a single pass with legible internal structure (§2).
- Does not set a new numeric target beyond RULING-234's own "typecheck runs clean" (0
  errors) — already established.
- Does not charter `coverage-90` past 90%.
- Does not authorize anything RULING-234 through RULING-261 did not already authorize
  for the broader typecheck-clean charter — this narrows scope within it.

## 7 — reception, and the next act

1. Spawn `quackverse-lint-mypy-backlog` round 22 as a `zeo-stream`, scoped to this
   ruling's §2 site list, excluding §1/§2's two production sites, with particular care
   on Group C's guard-absent sites (§4.4).
2. Round 22 gates on its own branch, merges `--no-ff` from the main-holding tree, gates
   again on main, pushes — per the standing merge ritual. A red at either gate reverts.
3. A follow-up ruling records the merge and re-measures all four gates fresh, same
   discipline every ruling in this chain has held itself to.

- MASTER (quackverse), 2026-08-16
