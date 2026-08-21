---
sow: zeo-release
project: zero-employee
n: 14
rev: 1
schema_rev: 17
created: 2026-08-21
updated: 2026-08-21
supersedes: 13
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: rodbot
requested_by: "operator directive 2026-08-21: 'all published, let's make
  sure that we are running the latest version locally' -- closes the
  release SOW-13 left HELD on the pypi environment's required-reviewer
  gate."
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
issue_first: false
restaufwand: 0
done_when: "gh run view 32500540272 --json conclusion shows
  conclusion=success (met) AND a fresh uv tool install zero-employee (no
  index override) resolves 0.5.0 (met) AND the DoD commands from
  docs/releasing.md all match their documented expected behavior against
  that real install (met) -- all three met, this rev records that."
ledger:
  - claim: production-publish-completed-approved-by-operator-not-by-master-or-any-stream
    state: SHIPPED
    commit: self
    check: "SOW-13 left run 32500540272 status=waiting on the Publish to
      PyPI job specifically, explicitly not self-approved by the stream
      that tagged and pushed it. Independently re-checked this session,
      not taken on the operator's own report: `gh run view 32500540272
      --json status,conclusion,jobs` -> overall status=completed
      conclusion=success; test=success, build=success, Publish to
      TestPyPI=skipped (correct, tag-push path), Publish to PyPI=success.
      Neither Master nor the SOW-13 stream called any approval action --
      confirmed by SOW-13's own filed record and by this seat's own
      session history, which never touched the GitHub Environment review
      UI or API."
    gate: "gh run view 32500540272 --json status,conclusion,jobs"
  - claim: v0.5.0-genuinely-live-on-real-pypi
    state: SHIPPED
    commit: self
    check: "curl https://pypi.org/pypi/zero-employee/json returned
      info.version == '0.5.0', live, not a cached/stale aggregate read --
      run directly this session."
    gate: "curl https://pypi.org/pypi/zero-employee/json"
  - claim: real-clean-machine-dod-passed-against-actual-production-install-locally
    state: SHIPPED
    commit: self
    check: "`uv tool uninstall zero-employee` then `uv tool install
      zero-employee` (no index override, no --no-cache needed -- resolved
      0.5.0 cleanly on the first attempt this time, no propagation-lag
      retry needed unlike SOW-12's v0.4.4 closeout). All five documented
      DoD commands run for real, this machine: `zeo --version` -> 0.5.0;
      `zeo --board` with no corpus on the path (run from /tmp) -> exit 2,
      honest 'zeo: couldn't find a corpus...' message, no traceback;
      `zeo --board` run from inside the real org corpus -> exit 0, real
      board (174 streams, 9 projects); `zeo --help` -> exit 0. `uv tool
      list --show-paths` confirms a real, non-editable install at
      ~/.local/share/uv/tools/zero-employee, not a dev/local override."
    gate: "zeo --version && zeo --board (no corpus, expect exit 2) &&
      zeo --board (real corpus, expect exit 0) && zeo --help (expect
      exit 0)"
---

# SOW — zeo-release · n:14 · CLOSEOUT: v0.5.0 is live on real PyPI, this machine's local install verified current

`v0.5.0` is shipped. `gh run 32500540272` (the `v0.5.0` tag-push production
publish) completed `success` — approved by the operator holding the `pypi`
environment's reviewer credential, not by Master or the SOW-13 stream;
independently re-verified this session via `gh run view`, not taken on the
operator's own report alone. `curl https://pypi.org/pypi/zero-employee/json`
confirms `0.5.0` is the real, live version on PyPI right now.

**Real clean-machine DoD run against the actual production install, on this
machine** (`uv tool uninstall zero-employee` → `uv tool install
zero-employee`, no index override): resolved `0.5.0` cleanly on the first
attempt — no propagation-lag retry needed this time, unlike the v0.4.4
closeout (SOW-12). All five documented DoD commands passed:

- `zeo --version` → `0.5.0`
- `zeo --board` (no corpus, run from `/tmp`) → exit 2, honest error message,
  no traceback
- `zeo --board` (run from inside the real `org` corpus) → exit 0, real
  board output (174 streams, 9 projects)
- `zeo --help` → exit 0
- `uv tool list --show-paths` confirms a real, non-editable production
  install, not a local/dev override

**This machine is running the latest published version.** The operator's
own ask — confirm the local install matches what was just published — is
answered directly: yes, verified against real bytes on both ends (PyPI's
own API and this machine's own installed binary), not assumed from the
version numbers merely looking similar.

`restaufwand: 0` — this closes `zeo-release`'s v0.5.0 release work. No open
governance findings carried forward from this release (unlike SOW-12,
which flagged an out-of-band-publish gate gap for Master — that finding
remains a separate, still-open item on a different chain, not repeated or
re-litigated here since this release's own publish correctly stopped at
and was approved through the gate as designed).

- GOVERNANCE Master, 2026-08-21
