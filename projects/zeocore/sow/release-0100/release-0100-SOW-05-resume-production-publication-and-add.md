---
sow: release-0100
n: 5
schema_rev: 17
project: zeocore
status: FINDING
lifecycle: HANDOVER
created: '2026-09-09'
updated: '2026-09-09'
genre: sow
done_when: Versioned release passes full gates, TestPyPI and PyPI exact-version smoke
  checks, tag and GitHub release exist, and maintained resources migrate and pass
  their full gate
restaufwand: 1
sow_repo: example-org/org
work_repo: example-org/zeocore
requested_by: operator new PyPI release and full sovereign-agent-resources update
  2026-09-09
---

**Created:** 2026-09-09 · **Last-updated:** 2026-09-09 · **Status:** FINDING

Operator accepted PR63, merged at c5b0de9753512bb422334ffc685c4e67a56b0f0a, with a tree identical to qualified cbb875e4. Main CI34302034672 passed. Production PyPI0.10.0 returned404 while0.9.0 positive control returned200. Annotated tag publication is now authorized and initiated through the existing Actions trusted publisher; require both exact-version smoke and GitHub release before claiming completion. SOW04 acceptance hold is resolved.

Operator additionally requests Zeocreator-equivalent MkDocs documentation and gh-pages publication. Read the actual Creator mkdocs.yml, docs workflow and styles. Adopt Material light/dark, search, structured learning/account-track navigation and strict builds, with generated docstring reference and a gh-pages deployment workflow. The existing Zeocore docs extra is Google Docs and must retain its meaning. Use an isolated documentation dependency group with verified registry packages mkdocs1.6.1, mkdocs-material9.7.7 and mkdocstrings-python2.0.8; these are established upstream projects verified against PyPI metadata and official documentation, not guessed package names. Publication is explicitly authorized. Protected-main changes still use a reviewable PR without self-approval or bypass; initial generated gh-pages publication can occur independently of that source acceptance.

Resources main now1190216 incorporates Supabase PR14. Prepared changes preserved in stash bdfb58432a54ee52e094ef54c5f75d7992d6ef22 before fast-forward; resolved only the index and Supabase documentation conflicts, preserving merged implementation bytes and all prepared additions. After real publication, use make migrate only, then all ten installed-version and behavioral checks. Preserve the immutable Creator0.9 transitive contract. Full-catalog scope was explicitly requested and overrides the ordinary one-resource change policy.
