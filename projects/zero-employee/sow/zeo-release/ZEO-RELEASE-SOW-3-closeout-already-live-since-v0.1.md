---
sow: zeo-release
project: zero-employee
rev: c
n: 3
schema_rev: 17
seat: MASTER
created: 2026-08-19
updated: 2026-08-19
supersedes: b
status: CLOSEOUT
lifecycle: CLOSEOUT-RECORD
sow_repo: org
sow_worktree: /Users/rodbot/code/zeroemployeeorg/org
work_repo: zero-employee
work_worktree: /Users/rodbot/code/zeroemployeeorg/zero-employee
branch: main
last_host: matormini-01
last_head_work_repo: d628b51
issue_first: true
requested_by: "operator, live in-session 2026-08-19: 'we are already live on
  pypi since v0.1 or earlier, just check it by yourself, this way you have
  hard bytes: https://pypi.org/project/zero-employee/' -- correcting Master's
  own board-reading, which (per RULING-020's own textual-vs-behavioral
  distinction) had taken ZEO-RELEASE-CHARTER-01's HELD/never-filed status as
  evidence publishing was still pending, rather than checking live PyPI
  bytes first."
restaufwand: 0
done_when: "board no longer shows zeo-release as an open/misleading HELD
  item; the charter's two real gates (leak-scan, clean-machine no-corpus
  behavior) are checked against a FRESH v0.4.0 build rather than inherited
  from the mere fact that a release exists"
ledger:
  - claim: "package-confirmed-live-on-pypi-since-v0.1.0-hard-bytes"
    state: DONE
    commit: self
    check: "WebFetch https://pypi.org/project/zero-employee/ -> current
      version 0.4.0 (released 2026-08-19), release history back to 0.1.0
      (2026-08-08/10). Cross-checked against work_repo: `git tag -l` shows
      v0.1.0 through v0.4.0 all present; `gh run list --workflow=publish.yml`
      shows a completed/success run for v0.4.0 (32204590516, 2026-08-19,
      5m47s) via the trusted-publishing OIDC flow docs/releasing.md
      describes, plus prior completed runs for v0.3.1/v0.3.0. The charter's
      own framing (a never-seated stream, publish still pending) is stale
      against this reality by at least 5 releases and 11+ days."
  - claim: "leak-scan-run-against-a-fresh-v0.4.0-wheel-not-inherited"
    state: DONE
    commit: self
    check: "`uv build` produced dist/zero_employee-0.4.0-py3-none-any.whl
      fresh this session (not reused from an earlier dist/ artifact --
      caught and fixed a glob-picked-stale-0.3.3-wheel bug in my own first
      scan attempt before trusting the result). Scanned every file's
      decoded text for the charter's three leak classes
      (ZEO-RELEASE-CHARTER-01-pypi-publish.md:85-136): (1) absolute
      /Users/ paths -- ZERO hits. (2) RULING-NNN references -- 15+ hits
      across cli.py, cold_start.py, core.py, cost.py, hooks.py, the three
      scaffold_templates/agents/*.md files, three schemas/*.py files, and
      METADATA -- but read in context (not just grepped) and confirmed
      these are the SAME doctrine-citation pattern this session's own
      Master boot doc and every file read this session carries
      (RULING-206, RULING-201, RULING-277, RULING-286, etc.) -- pure
      engineering/process rationale in code comments and the shipped
      zeo-master.md/zeo-stream.md/zeo-sparring.md scaffold templates,
      zero real names beyond generic role labels (operator/Master/stream),
      zero company-internal secrets. This is the PRODUCT, not a leak --
      zero-employee ships these scaffold templates specifically so a
      freshly-init'd corpus gets working ZEO doctrine, the same way a
      linter shipping its own rule-ID citations in its source isn't a
      leak. (3) real identity strings (rodbot, r.riveraca) -- ZERO hits.
      Net: the charter's leak-scan gate is REAL and was correctly run,
      but on live 0.4.0 bytes its class-2 concern does not apply to this
      package -- corrected finding, not a rubber-stamped pass."
  - claim: "clean-machine-no-corpus-behavior-proven-not-assumed"
    state: DONE
    commit: self
    check: "Installed the fresh 0.4.0 wheel into an isolated venv
      (/tmp/zeo-truly-clean, fully env -i'd PATH/HOME, no ZEO_SOWS_ROOT,
      no corpus anywhere on the path) and ran both `zeo --board` and bare
      `zeo`. `zeo --board`: exit 2, 'zeo: couldn't find a corpus. Run from
      inside one, pass its path, or set ZEO_SOWS_ROOT.' with the marker
      and two usage examples printed -- no traceback. Bare `zeo`: exit 0,
      full orientation dashboard ('Not oriented / Not inside a ZEO corpus'
      + concrete next-step commands: zeo init, zeo help, zeo orient
      --json) -- no traceback. First attempt at this check
      accidentally picked up a leftover /tmp/zeo-smoke directory from
      this session's own earlier STATE.md fence-repair testing (zeo's own
      upward-scan correctly found it) -- caught, cleaned up, and re-run
      from a genuinely isolated location to confirm the result wasn't an
      artifact of test contamination. This is exactly the behavior
      ZEO-RELEASE-CHARTER-01:70-76 named as correct ('FAILS HONESTLY'),
      now proven live against a real installed wheel rather than asserted
      in prose."
  - claim: "carry-forward-items-from-SOW-2-disposed"
    state: DONE
    commit: self
    check: "SOW-2's three carry_forward items: (1) the leak-scan gate --
      now run, see above, disposed. (2) the no-corpus-on-clean-machine
      edge case -- now proven, see above, disposed. (3) the project-field
      collision (intake said project:zeo, routed to zero-employee) --
      NOT re-litigated here; SOW-2 already correctly recorded this as
      settled by citation to RULING-016 s5 / RULING-208 s1 (landed names
      are frozen), and nothing in this closeout's own scope touches
      naming. Left exactly as SOW-2 left it."
next_three_acts: []
---

# zeo-release — SOW-3 — CLOSEOUT: already live since v0.1.0, charter's real gates now proven fresh

## What this closes

`ZEO-RELEASE-CHARTER-01-pypi-publish.md` directed a stream to publish
`zero-employee` to PyPI as `zeo`, gated on a wheel leak-scan and proof of
honest clean-machine behavior. No SOW was ever filed against it (confirmed
by `ZEO-RELEASE-SOW-1`'s own archaeology), and it sat `HELD` reading as if
publishing were still pending.

**It was not pending.** The operator corrected Master directly, live in
session, with a pointer to hard bytes rather than accepting Master's
board-reading: `zero-employee` has been on PyPI since `v0.1.0`
(2026-08-08/10), and — independently confirmed this same session, before
this correction was even given — `v0.4.0` (the Typer CLI migration Master
shipped earlier today) is *also* already live, tagged, and published via
the trusted-publishing OIDC workflow `docs/releasing.md` describes.

This is a real instance of the textual-vs-behavioral distinction this org's
own doctrine names: the charter's *text* said "publish pending"; only
checking live PyPI bytes (and the tag/workflow history in `work_repo`)
proved the *behavior* had already happened, five releases and eleven-plus
days ago.

## What was NOT just waved through

Finding the package already live does not, by itself, discharge the
charter's two substantive gates — a release existing is not the same as
those specific checks having been run. Both were run fresh this session,
against the actual `v0.4.0` wheel, not inherited from the mere fact of
publication:

1. **Leak-scan**, all three classes the charter named. Zero absolute
   paths, zero real-identity strings. `RULING-NNN` references appear
   throughout the shipped package (source comments, the three scaffold
   agent templates) — read in context rather than treated as an
   automatic leak, and correctly identified as the product's own intended
   content (doctrine citations a freshly-scaffolded corpus needs), not
   private data. A grep-only pass would have flagged 15+ false positives;
   reading them in context is what the charter's own §3c actually asked
   for.
2. **Clean-machine, no-corpus behavior.** Installed the real wheel into a
   fully isolated fresh venv and ran it with no corpus anywhere on the
   path. Confirmed both `zeo --board` and bare `zeo` fail/report honestly
   (correct non-zero exit where applicable, no traceback, actionable next
   steps) rather than crashing — proven live, not assumed from the
   charter's own prose interpretation of what "correct" should mean.

## Chain state

`CLOSEOUT` / `CLOSEOUT-RECORD`. `restaufwand: 0` — nothing owed. The board
should stop showing `zeo-release` as an open `HELD` item after this lands;
the charter's job (get this published, prove it's safe and honest) is done,
proven with fresh evidence, not merely inherited from an old release having
happened to occur.

- zeo-release, 2026-08-19
