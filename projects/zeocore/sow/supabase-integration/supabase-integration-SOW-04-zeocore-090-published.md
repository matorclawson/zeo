---
sow: supabase-integration
n: 4
schema_rev: 17
project: zeocore
status: SHIPPED
lifecycle: CLOSEOUT-RECORD
created: '2026-09-06'
updated: '2026-09-06'
genre: sow
done_when: zeocore 0.9.0 is installable from the public PyPI Simple index on Python 3.14 with Notion and Supabase extras; the trusted-publishing workflow and GitHub release are complete; the public package exposes the verified Supabase and governed Notion contracts.
restaufwand: 0
sow_repo: zeroemployeeorg/org
work_repo: profrodai/zeocore
requested_by: operator-directive-2026-09-06-release-zeocore-with-supabase-notion-docs
supersedes: supabase-integration-SOW-03-zeocore-090-release-candidate.md
---

# SOW-04: Zeocore 0.9.0 published

## Outcome

ZeoCore 0.9.0 is published on PyPI and has a corresponding non-draft,
non-prerelease [GitHub release](https://github.com/profrodai/zeocore/releases/tag/v0.9.0).
The comprehensive Supabase integration, complete Notion API, governed
`notion.page.upsert` path, tutorials, examples, changelog, and release notes are
therefore shipped rather than merely present on a branch.

## Exact release identity

- Accepted PR #51 head:
  `da5b10a0cb4208cd5f05e613dadcfb044b96aa76`.
- Merge commit and peeled `v0.9.0` target:
  `5d84344cbba3ff4752365bbc6e68eada1eac32f8`.
- Annotated tag object: `537752472d4e8f9fb9e3b8a834aad5c13820408e`.
- Publish workflow:
  [run 34008129534](https://github.com/profrodai/zeocore/actions/runs/34008129534).
- GitHub release publication: `2026-09-06T03:10:17Z`.

Remote containment was checked in both directions: the accepted PR head is an
ancestor of `origin/main`; the accepted head and merge commit have an empty
tree diff; and the remote annotated tag peels to that merge commit.

## Workflow proof

The tag-triggered workflow completed successfully at the merge SHA:

1. `verify before publish` passed.
2. `build sdist + wheel` passed.
3. `publish to PyPI (trusted publishing)` passed after the required Operator
   environment approval.
4. `smoke-test the published package` passed.
5. `create the GitHub Release` passed.

The TestPyPI job was skipped by the workflow's tag-path policy; it was not
reported as a pass. GitHub cache-service failures and the Node 20 action
deprecation appeared as non-blocking annotations; neither changed a job's
successful disposition.

## Public-index proof

PyPI JSON reports version 0.9.0, Python `>=3.14`, and canonical project URLs
under `github.com/profrodai/zeocore`. Published artifacts are:

- wheel `zeocore-0.9.0-py3-none-any.whl`, 628,198 bytes,
  SHA-256 `fb725aa0357db702e931ca7ca7ef4eebc5a7284214bd00fb652e70832a311ee2`;
- sdist `zeocore-0.9.0.tar.gz`, 1,271,921 bytes,
  SHA-256 `f64fb9bc678da875fe5339192990873da131166d6270be6dbe31888daa5cdc18`.

The published wheel hash is byte-identical to the locally inspected release
wheel. The locally built sdist archive had different container bytes and is not
claimed byte-identical to the workflow rebuild; the published hash above is the
authoritative artifact identity.

A fresh Python 3.14 environment then installed
`zeocore[notion,supabase]==0.9.0` with `--no-cache --refresh` from
`https://pypi.org/simple`. The installed distribution proved:

- metadata version is exactly `0.9.0`;
- `SupabaseIntegration` satisfies `SupabaseIntegrationProtocol`;
- exactly one `supabase` integration entry point resolves to
  `zeo_core.integrations.database.supabase:create_integration`;
- exported Notion API version is `2026-03-11`;
- the admitted operation is `notion.page.upsert`;
- `NotionPageUpsertRequest` rejects extra fields; and
- a credential canary supplied only to an injected-client `NotionClient` is
  absent from its representation.

## Verification corrections

Two derived signals were refused rather than laundered as failures:

1. Immediately after publication, the JSON API exposed 0.9.0 while one cached
   Simple-index response did not. The first clean install therefore reported
   no solution. A cache-busted Simple-index request then showed the release and
   the exact clean install passed. This was propagation state, not a missing
   release.
2. The first post-install probe asked for nonexistent
   `NotionClient.API_VERSION`. Supabase checks had already passed, but the
   combined probe exited nonzero. The corrected probe used the exported
   `NOTION_API_VERSION` contract and passed. No package defect is inferred from
   an invented attribute.

## Remaining maintenance

The release is complete. Separately, the publish workflow's action versions
should be refreshed before GitHub stops forcing Node 20 actions onto Node 24,
and cache unavailability should remain non-blocking. Neither maintenance item
changes the released package or reopens this SOW.
