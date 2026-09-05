---
sow: single-asset-store
n: 6
schema_rev: 17
project: ducktyper
status: HANDOVER
lifecycle: HANDOVER
created: '2026-09-05'
updated: '2026-09-05'
genre: sow
done_when: 'the first consumable private DuckTyper asset release is an annotated, origin-durable tag on protected ducktyper-assets main; its archive, manifest, provenance, and exact hashes are published; any failed predecessor identity remains preserved and explicitly refused.'
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: rodriveracom/ducktyper-assets
requested_by: operator:2026-09-05-pr-2-merged
branch: principal/dtp1/ducktyper-assets-release-sow-20260905
last_head_sow_repo: f8eb6b7e827c067e627bfc1420b8b841d531fc99
last_head_work_repo: b72d40dc0e5891032252a16bcc7accb231b6c5f4
sow_worktree: /private/tmp/org-dtp1-ducktyper-assets-release-20260905
work_worktree: /private/tmp/ducktyper-assets-release-v010
---

# SOW-06: first consumable asset release published; contaminated predecessor preserved and refused

## Outcome

`assets/v0.1.1` is the first consumable DuckTyper asset release. It is an
annotated tag at the exact protected-main merge of Assets PR #2, is durable on
origin, and has a published private GitHub Release. The release contains a
deterministic archive, the repository manifest, and the Booster Jet TV
provenance receipt.

`assets/v0.1.0` is not consumable. Its tagger metadata was created under a
stale local Git configuration left by the earlier nested-fixture incident. The
tag is preserved as evidence and was neither deleted nor rewritten. No GitHub
Release was published for it. The forward repair removed the repository-local
fixture identity, verified the inherited Git identity, and minted v0.1.1 at the
same already-gated commit.

## Exact release identity

```text
repository             rodriveracom/ducktyper-assets (PRIVATE)
protected-main commit  b72d40dc0e5891032252a16bcc7accb231b6c5f4
reviewed PR head        94f6c2e765bb1def3359063b2619c6eb03649d8c
tag                     assets/v0.1.1
tag object              611f61ccccb86e7b59964e06273c36d768abc662
peeled commit           b72d40dc0e5891032252a16bcc7accb231b6c5f4
release                 https://github.com/rodriveracom/ducktyper-assets/releases/tag/assets/v0.1.1
archive SHA-256         965f1c0dd9fa4cee4189673b629c2804c3874ff41535c0e82e2f55abaa831eb8
manifest SHA-256        cfe637b2043f48809c5db63cf88d1b23bb18e7c46a51990e658224601d25cefa
provenance SHA-256      0b6f1b252ed53cf1d6c93390672c088e2814a7e69b7651ea19b42f52cb11c42c
SVG SHA-256             6f7901a022dc76fb79a7b262fd0cbd7646d5bfbc98b8b58aff9a2c69498204c9
```

The archive was produced with `git archive` from the annotated tag and
`gzip -n`, so gzip timestamps cannot introduce a second byte identity.
GitHub's release-asset API independently reports the same SHA-256 values for
all three uploaded artifacts.

## Gate evidence

- Assets PR #2 is `MERGED`; its exact head is an ancestor of protected main.
- Protected CI's `verify` check passed at the PR head.
- A fresh detached worktree at merge commit `b72d40dc...` ran `make verify`:
  asset validation passed and all 12 policy tests passed.
- `git cat-file -t refs/tags/assets/v0.1.1` reports `tag`.
- Local and remote tag-object/peeled-commit pairs agree.
- The GitHub repository reports `PRIVATE`; this release does not expand the
  private-use license into public source-SVG redistribution.

## Incident 1: stale fixture Git identity reached a tag

The repository-local configuration contained:

```text
user.name  Fixture
user.email fixture@example.test
```

That residue originated in the earlier nested Git fixture failure recorded in
SOW-04. The code fix prevented future nested processes from inheriting the
outer repository variables, but the already-written local configuration was
not part of the repair census. Consequently, the first annotated tag object
was created with fixture tagger metadata and pushed before the tag object was
inspected.

The release sequence failed closed at publication: inspection exposed the bad
tagger, no Release was created, and no consumer lock was written. The forward
repair was:

1. preserve `assets/v0.1.0` unchanged as evidence;
2. remove only the two repository-local fixture identity keys;
3. verify the inherited configured identity by origin;
4. create and push `assets/v0.1.1`;
5. inspect tag type, tagger, tag object, and peeled commit before publication.

Banked control: release certification must inspect tagger identity before
push, not merely prove that the object is annotated after push.

## Incident 2: malformed coordination message escaped its failed lint

During Packet B, a generated delivery envelope used an abbreviated org SHA in
`BOUND TO`. Envelope lint correctly refused it, but a newline-separated shell
block continued and posted the invalid message. It was immediately superseded
by canonical correction `msg_fd895...` on org issue #412. The message bytes
were not doctrine and did not affect repository state.

Banked control: issue delivery is conjunctive:
`zeo envelope lint <file> && gh issue comment ...`. A lint command and a
delivery command may not be newline-separated.

## Remaining seam

DuckTyper main still imports its tracked Booster SVG directly. A clean branch
at `fd9ffe3d...` now owns the next packet: pin the v0.1.1 tag object, commit,
manifest, archive, and asset digests; materialize one shared development view;
provide doctor and resolver checks; and copy locked bytes into a provisioned
production release view. The tracked runtime byte remains until the lock-backed
path renders identically and its refusal fixtures pass.

## Catch-up note

Master and Sparring remained paused by Operator direction. No peer verdict is
represented. On return, they should review the two incident controls, the
v0.1.1 identity conjunction, and the DuckTyper integration PR that follows
this filing.
