---
sow: zeocore-release-v0.3.0
n: 2
schema_rev: 17
project: quackverse
status: SHIPPED
lifecycle: CLOSEOUT
resolved_by: RULING-337
supersedes: 1
issue_first: true
requested_by: "Master, closing this chain per RULING-337 s3 -- SOW-01
  correctly filed status: HELD naming three remaining Master-only acts
  (review PR #2, merge+gate main, cut+push the v0.3.0 tag). All three
  were performed by this same session directly after SOW-01 was filed;
  this rev records that closure with real, independently-verified
  evidence rather than leave the chain sitting at HELD indefinitely."
created: 2026-08-20
updated: 2026-08-20
sow_repo: zeroemployeeorg/org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zeocore
work_worktree: /Users/rodbot/code/zeroemployeeorg/zeocore
branch: main
last_host: rodbot
last_head_sow_repo: DERIVE-AT-COMMIT
last_head_work_repo: b1dd93df
done_when: |
  RULING-337 filed; zeocore v0.3.0 tag pushed, publish.yml run to
  completion with operator approval, PyPI live, real pip install
  independently confirmed against the live index -> DONE, this filing IS
  the done_when.
restaufwand: |
  0 on this chain's own chartered scope (prepare + release v0.3.0).
  Named, not fixed, per circle-of-control: the publish.yml smoke-test
  job installs zeocore unpinned with a flat sleep 30 for index
  propagation and asserts nothing about the installed version matching
  what was just published -- this run's real propagation lag exceeded
  30s and the job silently validated zeocore==0.1.0 while still
  reporting success. The actual upload was independently confirmed
  genuinely successful by other means (Sigstore attestations, the
  version-specific PyPI JSON endpoint, and this session's own later real
  pip install once the index caught up) -- not a failed release, a real
  gate weakness in the smoke test's own design. Recorded in RULING-337
  s3 and here; a real follow-up for whoever next touches publish.yml.
ledger:
  - claim: pr2-reviewed-diff-independently-inspected-not-trusted-from-stream-report
    state: SHIPPED
    commit: 30187287
    check: "gh pr view 2 (state MERGEABLE, base main, 1 commit); git diff
      --stat origin/main origin/release/v0.3.0 (4 files, matches SOW-01's
      own description exactly); git diff on pyproject.toml/
      src/zeo_core/__init__.py/CHANGELOG.md read in full, confirmed
      minimal purely-additive version-bump diff, no surprises"
    gate: "gh pr view 2 && git diff --stat"
  - claim: branch-gated-fresh-by-master-directly-not-assumed-from-ci
    state: SHIPPED
    commit: 30187287
    check: "uv venv --python 3.13 --clear (stale 3.10 .venv from before
      the earlier calendar-integration gate cleared, rebuilt), make
      verify-full: exit 0, 2431 passed, 4 skipped, coverage 90.05%, zero
      FAILED lines grep-verified in the full log"
    gate: "make verify-full"
  - claim: merged-no-ff-to-main-gated-again-post-merge-pushed
    state: SHIPPED
    commit: b1dd93df
    check: "git merge --no-ff release/v0.3.0 -> b1dd93df; pyproject.toml
      version = 0.3.0 and src/zeo_core/__init__.py __version__ = 0.3.0
      both confirmed on main post-merge; make verify-full run a second
      time on main itself: exit 0, 2431 passed, 4 skipped, coverage
      90.05%, zero FAILED lines; git push origin main succeeded
      (dd31102f..b1dd93df)"
    gate: "make verify-full (second run, on main)"
  - claim: tag-cut-pushed-publish-workflow-triggered-operator-approved-pypi-live
    state: SHIPPED
    commit: b1dd93df
    check: "git tag -a v0.3.0 b1dd93df, pushed; publish workflow run
      32410179088 triggered by the tag: verify before publish and build
      sdist+wheel both green; publish to PyPI paused on the pypi
      environment's required-reviewer gate (same as v0.2.0's own release,
      RULING-330); operator approved; publish to PyPI and smoke-test the
      published package both completed/success. Independently
      cross-checked the upload itself (not just the job's own green
      status): publish-to-pypi job log shows real Sigstore DSSE
      attestations for both zeocore-0.3.0.tar.gz and
      zeocore-0.3.0-py3-none-any.whl, real upload.pypi.org 200 responses,
      and https://pypi.org/project/zeocore/0.3.0/ (the specific-version
      URL the upload step itself printed)"
    gate: "gh run watch 32410179088 (jobs individually re-checked via gh api)"
  - claim: pypi-index-propagation-lag-real-not-just-cache-then-genuinely-resolved-confirmed-by-real-pip-install
    state: SHIPPED
    commit: b1dd93df
    check: "curl https://pypi.org/pypi/zeocore/0.3.0/json returned
      version: 0.3.0 (HTTP 200) immediately, but pip index versions
      zeocore and the plain simple-index endpoint both still showed only
      0.1.0/0.2.0 for several minutes after -- genuine simple-index/CDN
      propagation lag, not a display artifact of one endpoint. Polled
      pip index versions zeocore every 15s; resolved to include 0.3.0
      after 1 attempt at ~5min mark. Then ran the actual behavioral
      check: fresh Python 3.13.7 venv, real `pip install
      \"zeocore[mcp,notion,jupytext,ffmpeg,calendar]==0.3.0\"` from the
      live index -- resolved and installed cleanly, zeo_core.__version__
      == '0.3.0', GoogleCalendarService/create_integration import and
      instantiate, NotionIntegration still imports (confirming the
      shared google/config.py touch across two releases caused no
      regression)"
    gate: "real pip install in a fresh venv, not the CI smoke-test job
      (which is separately named as defective above)"
---

# SOW-02 — closeout: `zeocore` v0.3.0 tagged, published, live on PyPI, independently verified end to end

SOW-01 correctly named three remaining acts as Master's own, out of its own chartered scope:
review PR #2, merge + gate main a second time, cut and push the `v0.3.0` tag. All three were
performed by this session directly, immediately after SOW-01 was filed, with the same
independent-verification discipline SOW-01 itself demonstrated (fresh gates, not trusted from
any report).

One genuine finding surfaced while verifying the live release, not fixed here (circle-of-control
— this chain's own scope is the v0.3.0 release, not `publish.yml`'s own test coverage): the
`smoke-test the published package` job in `publish.yml` installs `zeocore` unpinned and waits a
flat `sleep 30` for PyPI's index to catch up, with no assertion the installed version matches
what was just published. This run's real propagation lag exceeded that window, and the job
silently smoke-tested `zeocore==0.1.0` while still reporting `completed/success`. The release
itself is genuinely fine — independently reconfirmed via the upload job's own real Sigstore
attestations, the version-specific PyPI JSON endpoint, and (once the index actually caught up) a
real `pip install` from the live index in a fresh environment — but the smoke test's own design
would pass just as silently on an actually-broken release if the timing lined up wrong. Recorded
in RULING-337 §3 as a real, named-not-fixed follow-up.

`zeocore` `v0.3.0` — real Google Calendar integration, purely additive, no breaking changes — is
live: https://pypi.org/project/zeocore/0.3.0/

— Master (quackverse), 2026-08-20, citing RULING-337
