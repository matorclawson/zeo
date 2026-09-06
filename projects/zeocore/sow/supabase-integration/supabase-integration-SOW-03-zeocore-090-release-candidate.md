---
sow: supabase-integration
n: 3
schema_rev: 17
project: zeocore
status: HELD
lifecycle: HANDOVER
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: profrodai/zeocore PR 51 merges at exact head da5b10a0cb4208cd5f05e613dadcfb044b96aa76; tag v0.9.0 is cut from the accepted main commit; the publish workflow, PyPI metadata, exact-version clean install, and GitHub release all verify.
restaufwand: 1
sow_repo: zeroemployeeorg/org
work_repo: profrodai/zeocore
requested_by: operator-directive-2026-09-06-release-zeocore-with-supabase-notion-docs
supersedes: supabase-integration-SOW-02-supabase-implementation-pr-open.md
---

# SOW-03: Zeocore 0.9.0 release candidate

## Outcome

The Supabase implementation and its release layer are remotely preserved on
[profrodai/zeocore PR #51](https://github.com/profrodai/zeocore/pull/51) at exact
head `da5b10a0cb4208cd5f05e613dadcfb044b96aa76`. The PR is ready for independent
review. Protected trunk has not been bypassed, no tag has been pushed, and no
claim is made that version 0.9.0 is on PyPI yet.

SOW-02 remains a true historical record of the implementation-only head
`5c6636f7b66df3b930d5bdf77ee9a677e894064b`. This revision supersedes its
resting instruction because the same PR now also carries the separately
committed release layer.

## Release contents

- Version and lockfile identify `0.9.0`; README and API-reference version prose
  no longer describe an older release.
- `CHANGELOG.md` has a dated 0.9.0 entry and compare link.
- `RELEASE_NOTES.md` is the tag workflow's complete GitHub release body.
- The Supabase tutorial now starts at project creation, publishable-key choice,
  a least-privilege teaching table and RLS policy, then covers Database, Auth,
  Storage, Functions, Realtime, privileged roles, preview isolation, and the
  production checklist.
- The Notion tutorial retains the complete 44-operation API 2026-03-11 matrix
  and now distinguishes it from the admitted `notion.page.upsert` effect,
  including marker binding, citations, durable dispatch, provider read-back,
  and read-only reconciliation.
- A new credential-free governed-Notion example and the existing safe Supabase
  example are enforced by the documentation smoke suite. The safe Notion API
  simulation is also enforced there.

## Verification at the exact head

- `make verify` passed before commit and again in the pre-push hook: 3,450 tests
  passed, 4 skipped, literal coverage 90.04 percent; format, Ruff, strict mypy
  over 661 source files, five import contracts, hygiene, secrets, and plugin
  boundary passed.
- The offline documentation suite passed all 8 examples. The first run caught
  a stale expected `NotionClient` representation; the assertion was corrected
  to the actual credential-free output before the full gate.
- `make release-check` proved package identity, Python-floor agreement,
  changelog presence, and that 0.9.0 is free on both PyPI and TestPyPI using
  reachable prior releases as positive controls.
- `make build` produced the 0.9.0 wheel and sdist. Archive inspection found the
  Supabase modules, Notion modules, both tutorials, both release documents, the
  plugin entry point, and the new example.
- A fresh Python 3.14 virtual environment installed the built wheel with
  `[notion,supabase]`. It reported version 0.9.0, imported both integrations,
  resolved `notion.page.upsert`, and ran both credential-free examples.

## Self-correction

While updating the PR body, Principal wrote a nonexistent long expansion of
the correct abbreviated head. The GitHub PR object was queried immediately;
the body was corrected to `da5b10a0cb4208cd5f05e613dadcfb044b96aa76`, and the
object and prose now agree. No review had been filed against the false string.

## Release boundary

The PR must receive independent exact-head review and merge through the branch
rules. Only after verifying that main contains the accepted release commit may
the Principal create `v0.9.0`. The existing tag-triggered publish workflow then
runs the full gate, builds, publishes with PyPI trusted publishing, installs the
exact index version on Python 3.14, and creates the GitHub release from
`RELEASE_NOTES.md`. A green PR does not itself authorize a tag before merge.

## Done when

PR #51 merges at exact head
`da5b10a0cb4208cd5f05e613dadcfb044b96aa76`; tag `v0.9.0` is cut from the
accepted main commit; the publish workflow, PyPI project metadata, an isolated
exact-version install with Notion and Supabase extras, and the GitHub release
all verify.
