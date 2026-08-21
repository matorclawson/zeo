---
sow: zeocore-release-v0.4.0
project: zeocore
n: 2
rev: 1
schema_rev: 17
seat: MASTER
created: 2026-08-21
updated: 2026-08-21
supersedes: 1
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
requested_by: zeocore-release-v0.4.0#1
resolved_by: "commit: zeocore@332adda3"
done_when: "N/A -- terminal state, this filing IS the closure record"
restaufwand: 0
genre: sow
ledger:
  - claim: v0-4-0-published-to-pypi-and-the-security-fix-verified-behaviourally-in-the-shipped-artifact
    state: SHIPPED
    commit: "zeocore@332adda3 (tag v0.4.0 -> a868d5f3)"
    check: "Operator cut and pushed the tag; GitHub Actions trusted
      publishing ran (run 32523838461, all jobs success: verify -> build ->
      publish to PyPI -> smoke-test; TestPyPI correctly skipped). MASTER did
      NOT accept 'success' as proof of publication -- the first PyPI JSON
      read returned latest=0.3.0 with 0.4.0 absent, which would have looked
      like a silent no-op. Re-checked against three endpoints: JSON API now
      latest=0.4.0, /pypi/zeocore/0.4.0/json -> HTTP 200, and the simple
      index (authoritative for installers) lists both
      zeocore-0.4.0-py3-none-any.whl and zeocore-0.4.0.tar.gz with
      provenance. The first read was a stale cache, not a failed upload --
      the publish log shows both artifacts uploaded to
      upload.pypi.org/legacy/ with in-toto attestations.
      Then verified from the SHIPPED ARTIFACT, not the repo: clean venv,
      uv pip install --no-cache zeocore==0.4.0 -> version 0.4.0, imports
      clean. _atomic_write's signature carries mode: int | None = None.
      BEHAVIOURAL probe against the installed package under umask 022: a
      pre-existing 0644 file written with mode=0o600 -> 0o600 (the real
      defect, fixed), and a default write of a pre-existing 0644 file ->
      0o644 (preserve semantics intact, general infra unchanged)."
    gate: "make verify green twice before the merge (branch and main),
      2449 passed / coverage 90.04%; the Publish workflow re-ran make verify
      independently in CI before uploading; post-publish behavioural probe
      run against the PyPI-installed wheel in a clean venv."
---

# SOW — zeocore-release-v0.4.0, Rev 2 (published, and verified from PyPI rather than from the repo)

## What this filing does

Closes the 0.4.0 release. The operator cut and pushed `v0.4.0`; GitHub Actions trusted publishing
uploaded both artifacts. zeocore 0.4.0 is live on PyPI.

## Why this record exists rather than a one-line "shipped"

**A green workflow is not proof of publication, and this release nearly demonstrated why.** The
Publish run reported every job successful, yet the first PyPI JSON read came back
`latest: 0.3.0` with 0.4.0 absent — the exact signature of an upload that succeeded locally and
no-op'd remotely. Accepting the green check would have recorded a false SHIPPED; accepting the
first JSON read would have raised a false alarm.

The resolution was to check the thing itself from more than one angle: the version-specific
endpoint returned HTTP 200 and the **simple index** — what installers actually resolve against —
listed both artifacts with provenance. The publish log confirmed both uploads with in-toto
attestations. The first read was a cache lag.

## The check that actually mattered

A release of a security fix is only real if the fix is in the bytes users download. Verified in a
clean venv against the PyPI wheel, not the working tree:

    pre-existing mode: 0o644
    after 0600 write : 0o600   <- the real defect, fixed
    default preserve : 0o644   <- general-purpose infra unchanged

This is the RULING-356 §4 defect (`_atomic_write` preserved a loose mode forever and never
tightened) confirmed fixed **in the shipped artifact**. TEXTUAL evidence — a signature carrying
`mode: int | None = None` — was collected too, but it proves only that the parameter exists; the
probe above is what proves it works.

## Follow-ups, named not fixed

- `examples/http_adapter_usage.py` still embeds a sample YAML with literal `auth_token` /
  `hmac_secret` values — the shape RULING-356 rules against. Pre-existing, dead (imports
  `quack_core`, absent from this repo), and **not packaged into the wheel** (`packages =
  ["src/zeo_core"]`, confirmed: the wheel's 259 files contain no `examples/`), so it never
  reaches a PyPI user. Repo-only wart; deletion offered to the operator.
- The env writeback (`llms/config.py:228-273`) and typed secret models remain open per
  RULING-356 §5, both recorded in the 0.4.0 CHANGELOG under "Named, not fixed".

## Channel audit

`RULING-356` governs the substance; this filing records the publication and its verification.
Publication itself was the operator's act — trusted publishing runs under their OIDC environment
binding, and no seat in this relay holds or needs that credential.

— MASTER (CTO), 2026-08-21
