---
sow: zeo-release
project: zero-employee
rev: l
n: 12
schema_rev: 17
created: 2026-08-20
updated: 2026-08-20
supersedes: 11
requested_by: "operator directive 2026-08-20 (relayed by Master via
  AskUserQuestion), same as SOW-11: fold RULING-326/328/329 +
  triage-resolved-by-chain-walk#1 + help-status-vocabulary#1 into ONE
  release, v0.4.4. This rev closes that release out."
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: false
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
last_head_sow_repo: 628f83fbf6a2e6b06c1a8dcf27c2e21f7e28d81f
last_head_work_repo: 19c40a3eafcec8aef717c4e37f0b330c03c08627
restaufwand: 0
done_when: "gh run view 32423940694 --json conclusion shows
  conclusion=success (met) AND a fresh uv tool install zero-employee (no
  index override) resolves 0.4.4 (met) AND the DoD commands from
  docs/releasing.md s9 all match their documented expected behavior
  against that real install (met) - all three met, this rev records that."
ledger:
  - claim: "production-publish-completed-approved-by-operator-not-by-this-stream"
    state: SHIPPED
    commit: self
    check: "SOW-11 left run 32423940694 status=waiting, explicitly not
      self-approved. Between filing SOW-11 and this rev, re-checked `gh
      run list --workflow publish.yml` and found 32423940694 had flipped
      to status=completed, conclusion=success, with Publish to PyPI itself
      conclusion=success - approved by someone holding the pypi
      environment's reviewer credential (not this stream; this stream
      never called any approval API or UI action). Confirmed via `gh run
      view 32423940694 --json status,conclusion,jobs`."
    gate: "gh run view 32423940694 --json status,conclusion,jobs"
  - claim: "v0.4.4-genuinely-live-on-real-pypi"
    state: SHIPPED
    commit: self
    check: "curl https://pypi.org/pypi/zero-employee/0.4.4/json returned
      both artifacts (zero_employee-0.4.4-py3-none-any.whl,
      zero_employee-0.4.4.tar.gz), uploaded 2026-08-20T22:24:38Z /
      22:24:39Z. The aggregate .../pypi/zero-employee/json 'latest
      version' field lagged behind showing 0.4.3 for a short window after
      - the same propagation-lag class already documented in SOW-10/SOW-11
      for TestPyPI, now observed on real PyPI too - not treated as failure,
      re-checked and confirmed to resolve."
    gate: "curl https://pypi.org/pypi/zero-employee/0.4.4/json"
  - claim: "real-clean-machine-dod-passed-against-actual-production-install"
    state: SHIPPED
    commit: self
    check: "`uv tool uninstall zero-employee` then `uv tool install
      zero-employee --no-cache` (no index override - real PyPI only).
      First attempt resolved 0.4.3 (the same propagation-lag pattern);
      investigated via `curl pypi.org/simple/zero-employee/` showing only
      up through 0.4.3 in the raw simple index at that moment; re-checked
      after a short wait and reinstalled, resolved 0.4.4 correctly. Then
      all five DoD commands run for real: `zeo --version` -> 0.4.4; `zeo
      help status` -> real topic text printed (WORKING/RESTING sections,
      13 STATUS_ENUM values); `zeo --board` in an isolated `env -i`'d
      shell with no corpus on path -> exit 2, honest 'zeo: couldn't find a
      corpus...' message, no traceback; `ZEO_SOWS_ROOT=<real org corpus>
      zeo --board` -> exit 0, real board (159 streams, 8 projects); `zeo
      --help` -> exit 0."
    gate: "zeo --version && zeo help status && zeo --board (no corpus,
      expect exit 2) && ZEO_SOWS_ROOT=... zeo --board (expect exit 0) &&
      zeo --help (expect exit 0)"
  - claim: "out-of-band-0.4.3-publish-gate-gap-remains-flagged-for-master-not-resolved-by-this-stream"
    state: FINDING
    commit: self
    check: "SOW-11 section H documented that gh run 32422806017
      (operator's own workflow_dispatch, headSha dd2fe34) published to
      real PyPI as 0.4.3 without visibly stopping at the pypi environment's
      required-reviewer gate the way both the v0.4.3 and v0.4.4 tag-push
      runs correctly did. This stream does not have visibility into the
      pypi environment's own protection-rule configuration (whether
      workflow_dispatch is exempted, or whether the operator is a listed
      reviewer who approved instantly) and does not attempt to diagnose or
      change that configuration itself - out of this release stream's own
      scope, a governance/CI-configuration question for Master. Left as an
      open FINDING, not silently resolved or dropped."
    gate: "none - a scoped-out governance question, explicitly not
      actioned by this release stream"
---

# SOW — zeo-release · Rev l (n:12) · CLOSEOUT: v0.4.4 is live on real PyPI,
production DoD passed against the actual install

`v0.4.4` is shipped. `gh run 32423940694` (the `v0.4.4` tag-push production
publish) completed `success` — approved by an operator holding the `pypi`
environment's reviewer credential, not by this stream; this stream never
called any approval action and confirmed that fact before treating the
run's completion as legitimate. `curl
https://pypi.org/pypi/zero-employee/0.4.4/json` confirms both artifacts
genuinely live, uploaded `22:24:38Z`/`22:24:39Z`.

**Real clean-machine DoD run against the actual production install**
(`uv tool uninstall` → `uv tool install zero-employee --no-cache`, no
index override): after one retry past the same propagation-lag pattern
already documented for TestPyPI in SOW-10/SOW-11 — now also observed on
real PyPI's simple index — all five DoD commands passed:

- `zeo --version` → `0.4.4`
- `zeo help status` → real topic text
- `zeo --board` (no corpus) → exit 2, honest message, no traceback
- `ZEO_SOWS_ROOT=<real corpus> zeo --board` → exit 0, real board (159
  streams, 8 projects)
- `zeo --help` → exit 0

**Open item, deliberately not actioned by this stream**: SOW-11 §H's
out-of-band-publish finding (`gh run 32422806017` reached real PyPI
without visibly stopping at the `pypi` environment's required-reviewer
gate the way every tag-push run in this project's history has). This
remains an open FINDING for Master — whether the environment's protection
rules need tightening so a manual `workflow_dispatch` can't repeat an
unreviewed production publish. Not a release blocker (the code that
shipped was correct either way), but a governance gap worth Master's
attention.

`restaufwand: 0` — this closes `zeo-release`'s v0.4.4 release work. The
gate-gap question in §H is the one thing carried forward, explicitly to
Master, not to a future rev of this same release chain.

- zeo-release, 2026-08-20
