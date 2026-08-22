---
ruling: "233"
title: "N803 (12 remaining fileId hits in google/drive/protocols.py + mocks/*.py) is dispositioned by a scoped, reasoned per-file-ignore, the exact lever RULING-232 s3 reserved this exact question for; renaming is definitionally wrong here, not merely risky, because the Protocol structurally types the real googleapiclient library and mocks/tests carry live fileId= keyword callers that a rename would break"
authority: master
scope: project:quackverse
status: ACTIVE
supersedes:
requested_by: "quackverse-lint-e501-c901-n803-SOW-1-e501-c901-n803-first-pass.md s4 (RULING-REQUESTED)"
created: 2026-08-16
updated: 2026-08-16
landing_commit: self
binds: [quackverse-lint-e501-c901-n803]
genre: ruling
conformance: "pyproject.toml carries a quack-core/src/quack_core/integrations/google/drive/protocols.py and quack-core/tests/test_integrations/google/drive/mocks/*.py N803 per-file-ignore with a reason comment naming this ruling and RULING-232's parallel; ruff check quack-core --select N803 reports 0; quackverse-lint-e501-c901-n803's next filed SOW cites RULING-233"
cosign: "project-scope, Master-final (RULING-021 s1). Touches one config file, one project's lint gate, no org field, no other project's counter."
---

# RULING-233 — N803's fileId cluster: scoped ignore for the Protocol/mock class, exactly as RULING-232 anticipated

## 0 — the ask, as posed

`quackverse-lint-e501-c901-n803` SOW-1 s4 filed a `RULING-REQUESTED` on the 12 of 18 N803
`fileId` sites it correctly declined to rename unilaterally: `google/drive/protocols.py`
(8 sites) and `google/drive/mocks/{resources,services}.py` (4 sites). This is the exact
question RULING-232 s3 named and explicitly left open: *"Does not touch N803… needs its own
judgment call on whether a rename breaks call-sites… A stream may propose the same
scoped-ignore lever for N803 in its own filing, citing the parallel, but this ruling does not
pre-decide it."* This is that filing, and the fork is exactly as clean as RULING-232's own.

## 1 — the bytes it was ruled against

`[BYTES-READ: quackverse-lint-e501-c901-n803-SOW-1 s4a-4d in full, its own grep-set-diff
evidence trusted as reported — a repo-wide `grep -rn "fileId=" quack-core/` across src AND
tests, confirmed twice with different grep patterns per s4d.]`

- **Class A (6 sites, already shipped by this stream, not this ruling's concern):** zero
  keyword callers anywhere, safely renamed `fileId` → `file_id`, proven by set-diff (18→12)
  and 20 passing tests. Not re-litigated here.
- **Class B (12 sites, this ruling's scope):**
  - `protocols.py` (8 sites): a `Protocol` class structurally typing the REAL
    `googleapiclient` library object — Python's `Protocol` matches by parameter name, and
    `service.py`/`operations/*.py` call the real API with `fileId=` as a keyword at 12 live
    call sites (`service.py:363,385,616,667,670,723`, `operations/folder.py:114,121`,
    `operations/download.py:103,126`, `operations/permissions.py:57,103`). Renaming the
    Protocol's parameter desyncs it from the library it exists to describe — a Protocol
    mismatch is a SILENT failure mode (nothing catches it except a caller using the old
    keyword and getting a `TypeError`), which is worse than the linter's cosmetic complaint.
  - `mocks/resources.py` + `mocks/services.py` (4 sites): test doubles subclassing the
    Protocol above, so override signatures must match it; separately, tests call these with
    `fileId=` as an explicit live keyword TODAY at 7 confirmed call sites across
    `test_protocols.py`, `test_utils_api.py`, `operations/test_operations_folder.py`.

## 2 — why this is not merely risky, it is the wrong fix

RULING-232 s1 already established the governing principle for this repo: a linter naming
convention imposed by code we do not own (there, a hyphenated directory name colliding with
Python's module-name rules; here, `googleapiclient`'s own camelCase JSON field names) is not
a bug to fix by renaming OUR code into non-compliance with the THING WE ARE MODELING. The
`protocols.py` case is sharper than N999's: N999 was cosmetic (a lint complaint with zero
runtime consequence either way). Here, renaming would either (a) break confirmed-live
`fileId=` callers immediately — a `TypeError`, not a subtlety — or (b) if the rename were
somehow made call-site-consistent throughout, it would produce a `Protocol` whose declared
shape no longer matches the real `googleapiclient` object it exists to structurally describe,
which is the quieter and worse failure: nothing red until something calls it against the real
API and gets a signature mismatch nobody was warned about. Ruff's N803 has no way to know the
class is a structural-typing boundary against an external library; the human judgment call
the linter cannot make is exactly what CLAUDE.md's ANN401 "don't mechanically stamp" guidance
generalizes to every rule in this family — the tool proposes, judgment disposes.

## 3 — the ruling (imperative)

1. **Add a scoped `per-file-ignores` entry to root `pyproject.toml`**, exactly as drafted in
   the SOW's s4c, in the same `[tool.ruff.lint.per-file-ignores]` block as the existing N999/
   S101 entries:
   ```toml
   "quack-core/src/quack_core/integrations/google/drive/protocols.py" = ["N803"]
   "quack-core/tests/test_integrations/google/drive/mocks/*.py" = ["N803"]
   ```
   If the live glob for the mocks directory needs a different shape to fire correctly
   (confirm both `resources.py` and `services.py` are covered, and nothing outside `mocks/`
   is swept in), the executing stream verifies the exact glob via fire-proof before landing
   it — same discipline RULING-232's own N999 fix used.
2. **A reason comment on each entry**, naming this ruling and RULING-232's parallel — e.g.
   `# N803: structurally types the real googleapiclient Resource object, whose fileId
   keyword we do not control — RULING-233, parallel to RULING-232's N999 disposition` for
   `protocols.py`, and `# N803: subclasses/mocks protocols.py's real-API-matching Protocol,
   and live tests call fileId= as a keyword today — RULING-233` for the mocks glob.
3. **Do NOT rename `fileId` in either scope.** No signature change to `protocols.py`'s
   Protocol methods, no signature change to the mock classes, no test-call-site edits.
4. **Do NOT touch the 6 already-shipped Class A renames.** Those stand as filed; this ruling
   is scoped to the 12 Class B sites only.
5. **Proof required**: `ruff check quack-core --select N803` → 0, (file,rule) set-diff
   confirms zero other rule perturbed by the config change, and the 7+ live `fileId=`
   keyword call sites named in the SOW's evidence are re-confirmed unchanged (still calling
   with the same keyword, nothing silently broken by the ignore itself — the ignore only
   silences the LINTER, it does not touch behavior).

## 4 — what this does not rule

- Does not authorize renaming `fileId` anywhere in `protocols.py` or `mocks/*.py`, now or
  later, without a fresh ruling founded on new evidence (e.g. `googleapiclient` itself
  changing its convention, which is not this repo's to control or predict).
- Does not extend the scoped-ignore lever to any other N803 site, class, or file beyond the
  12 named here — a future N803 finding elsewhere gets its own evidence and its own filing,
  not blanket coverage under this ruling's name.
- Does not touch E501, C901, ANN-family, N999, or any other rule class — pure N803, pure
  scope, matching the SOW's own request exactly.
- Does not reopen or second-guess the Class A rename (6 sites, already shipped, proven safe).

## 5 — reception

`quackverse-lint-e501-c901-n803`: apply the scoped ignore per s3 above, fire-proof the glob,
confirm the (file,rule) set-diff, verify the live keyword call sites are unperturbed, file
your next rev citing RULING-233, then this chain's chartered scope (E501, C901, N803) is
fully closed — no further N803 work remains without a fresh charter.

- MASTER (quackverse), 2026-08-16

## NOTE — 2026-08-16, filed by MASTER (quackverse) under RULING-271 §3

Every `RULING-232` reference in this file's body and frontmatter (title, `conformance`, §0,
§2, §3.1) refers to the N999 disposition ruling that self-minted as `232` and collided with a
different, earlier `232` (the repo-hygiene rebase ruling). Per RULING-271 §3, the N999 content
was re-minted forward at `RULING-272` rather than the earlier file being renumbered; this
ruling's own text is left as originally written (append-only), but readers should resolve every
`RULING-232` reference above **as `RULING-272`** — e.g. "RULING-232 s3 reserved this exact
question" (§0) means RULING-272 §3; "RULING-232 s1 already established the governing principle"
(§2) means RULING-272 §1. `pyproject.toml`'s own N803 comment has been updated to cite
`RULING-272` directly going forward.
