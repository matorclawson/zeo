---
genre: principal-recon-amendment
project: zero-employee
scope: "org:governed-artifact-durability; runtime:artifact-recovery; lifecycle:durable-worktree-admission"
created: 2026-09-03
updated: 2026-09-03
status: SPARRING_REVIEW_REQUESTED
authority: "Principal zep4 hard-byte census and bounded recovery under Operator direction. This amendment preserves one proved historical artifact and strengthens the accepted AG program; it authorizes no deletion, foreign-artifact adoption, blanket publication, or implementation clock."
correlation_id: corr_governed_artifact_recovery
amends:
  - projects/zero-employee/briefs/38-principal-governed-artifact-durability-gates-recon-2026-09-02.md
  - projects/zero-employee/briefs/40-principal-governed-artifact-ag0-amendments-2026-09-02.md
org_provider_main: 5a6b8c6b2afb3edbec724ded689abb964ecba91b
recovered_artifact: projects/ducktyper/handover/RECOVERED-DUCKTYPER-MASTER-SUCCESSOR-BOOT-PACKET-2026-08-31.md
recovered_source_body_sha256: aa9fc2af2a4f77e982f21334635bc5041d4e905dc5a34cc54ce225ae33a674b2
---

# Principal amendment — recover temporary governed artifacts and make recurrence inadmissible

**Created:** 2026-09-03 · **Last-updated:** 2026-09-03 · **Status:** `SPARRING_REVIEW_REQUESTED`

## Outcome

The Operator's rule is adopted literally:

> A governed brief, ruling, SOW, decision, handover, design, or seat memory is not delivered from
> `/tmp`, `/private/tmp`, a scratch directory, or a model sandbox. Its deliverable identity is a
> canonical repo-relative path plus a proved delivery state in the owning org corpus.

The corpus already contains this doctrine in Briefs 36, 38, and 40. The implementation remains
absent. This amendment contributes a live census, one bounded recovery, and the missing distinction
between **temporary worktree location** and **temporary-only artifact identity**:

- a linked worktree may physically live on disposable storage during transition, but its governed
  files must be tracked, committed, and remote-preserved under canonical repo-relative paths;
- a loose file whose only identity is `/private/tmp/name.md` is not a governed deliverable, even if
  its digest appears in a message; and
- a digest proves identity of bytes that still exist. It cannot reconstruct deleted bytes.

No blanket move is safe. Temporary storage contains dependency documentation, external research
clones, generated test fixtures, issue-message bodies, exact canonical duplicates, superseded
drafts, and foreign actors' work. Classification precedes recovery; recovery never grants authority.

## 1. Hard-byte census on 2026-09-03

### 1.1 Scale and why filename sweeping is unsafe

An exhaustive filesystem count found `115682` Markdown files below `/private/tmp`. The overwhelming
majority live inside Git worktrees, external source clones, dependency trees, release fixtures, and
generated verification sandboxes. At depth one there were `728` loose Markdown files. Of those,
`60` were byte-identical to files in the current checked-out corpora for zeroemployeeorg,
profrodai, org-rasahq, or ducktyper-ai.

Moving every Markdown file would copy third-party documentation, duplicate canonical records,
launder message bodies into governance, and mutate files owned by other seats. The recovery tool
must therefore enumerate and classify, never infer governance from the `.md` extension.

### 1.2 Registered worktree state

Every org worktree registered by the zeroemployeeorg Git repository under `/private/tmp` was
checked with `git status --porcelain -- '*.md'`. None contained modified or untracked Markdown at
the observation cutoff. A separate scan of top-level temporary Git trees found dirty Markdown only
in three unremoted fixture directories:

- `/private/tmp/bad-mantle`;
- `/private/tmp/vtest`; and
- `/private/tmp/zeo-rasa-init-probe.odgDWv`.

Their names, missing remotes, and contents identify test/scaffold fixtures; they are not promoted.
This is an observation, not deletion authority.

### 1.3 Governance-shaped loose-file audit

For top-level loose files absent as an exact Git object from the four local org object databases,
a title/frontmatter classifier found twelve governance-shaped candidates. Each was resolved by
reading its bytes and searching the owning corpora:

| Temporary candidate | Disposition |
| --- | --- |
| `RULING-419-draft.md` | superseded draft; the expanded canonical RULING-419 exists under `projects/sovereign-agent/ruling/` |
| `autonomous-delivery-app-v0-sow2-body.md` | transport body; canonical SOW-02 exists under `projects/zero-employee/sow/autonomous-delivery-t1/` |
| `ducktyper-sow28-body.md` | transport body; canonical SOW-28 exists in its DuckTyper SOW chain |
| `ducktyper-sparring-successor-boot-packet-2026-08-31.md` | canonicalized with provenance as the sparring-swap SOW-01 |
| `ducktyper-successor-boot-packet-2026-08-31.md` | **true body gap; recovered by this packet** |
| `probe-sow.md` | deliberately incomplete linter probe, status `PROGRESS`, project `probe`; test fixture, not governance |
| `ruling-body.md`, `r2.md`, `r3.md`, `r5body.md` | transport bodies; canonical RULING-001/002/003/005 exist in `org-rasahq/ruling/` |
| `supplement-final-body.md`, `supplement-remainder.md` | transport fragments; their combined and frontmatter-complete canonical RULING-402 exists at the org ruling root |

Eleven candidates therefore required no new authoritative copy. Copying them would create rival
records. One did require preservation.

### 1.4 Recovery performed

`projects/ducktyper/handover/RECOVERED-DUCKTYPER-MASTER-SUCCESSOR-BOOT-PACKET-2026-08-31.md`
now preserves the complete body of the Master successor boot packet. SOW-35 had verified and bound
the temporary body digest
`aa9fc2af2a4f77e982f21334635bc5041d4e905dc5a34cc54ce225ae33a674b2`, but only the digest and a
summary reached the corpus. Re-hashing the recovered file's embedded original-body region
reproduces that digest exactly.

The recovered wrapper is explicitly `SUPERSEDED` by SOW-35 and grants no authority. This preserves
history without reviving stale instructions or rewriting the later record.

The Principal's current worktree was also moved from
`/private/tmp/org-zep4-mechanical-reseat-recon` to
`/Users/rodbot/code/zeroemployeeorg/org-worktrees/principal-zep4-mechanical-reseat-recon` before
authoring this amendment. The branch and head were unchanged by that relocation.

## 2. Required classifier

Extend Brief 38's `ArtifactDeclaration` with a source classification for every discovered
candidate:

```yaml
schema: zeo.artifact-candidate/v1
candidate_id: <digest of source identity and observed bytes>
observed_path: <absolute diagnostic path>
content_sha256: <64-hex>
owner_binding_id: <id>|unknown
owning_org_id: <id>|unknown
owning_project_id: <id>|unknown
governed_class: BRIEF|RULING|SOW|DECISION|HANDOVER|DESIGN|SEAT_MEMORY|NONE|UNKNOWN
classification: CANONICAL|EXACT_DUPLICATE|TRANSPORT_BODY|SUPERSEDED_DRAFT|TEST_FIXTURE|EXTERNAL_SOURCE|GOVERNED_UNVERSIONED|UNKNOWN
canonical_path: <repo-relative path>|null
delivery_state: <Brief 36 state>|NOT_APPLICABLE|UNKNOWN
evidence_refs: [<ids>]
observed_at: <server time>
```

Rules:

1. `GOVERNED_UNVERSIONED` requires positive content evidence and a resolved owning org/project; a
   governance-looking filename alone is insufficient.
2. `EXACT_DUPLICATE` requires byte identity at a canonical path, not a similar title.
3. `TRANSPORT_BODY` requires a durable canonical message or artifact reference; posting text does
   not turn that transport body into the canonical brief.
4. `SUPERSEDED_DRAFT` records the exact successor and never overwrites it.
5. `TEST_FIXTURE` and `EXTERNAL_SOURCE` require provenance and cannot enter a briefs/ruling/SOW
   directory through automatic recovery.
6. `UNKNOWN` is deletion-protected and routes to an owner; it is never silently treated as trash.
7. Discovery of another binding's bytes grants no read-to-publish, move, delete, commit, or adoption
   authority.

## 3. Durable worktree and authoring admission

The preferred production invariant is stronger than Brief 38's transitional allowance:

- every seated actor receives a registered worktree under an org-committed or host-managed durable
  worktree root;
- seat admission records the worktree root, repository identity, branch, binding, epoch, and
  cleanup lease;
- governed authoring from outside that registered worktree refuses at file creation/finalization;
- temporary directories remain valid for generated evidence, external read-only clones, build
  products, message-body staging, and behavioral fixtures, each with a typed retention class; and
- no role tells the user that an absolute temporary path is the deliverable link.

A temporary filesystem may still disappear before a session reaches Stop. Therefore the external
supervisor from Brief 38 must observe registered worktrees and provider-created artifacts during
the session, not merely at final response. Provider adapters emit file-write observations when
available; the bounded periodic sweep is the fallback.

## 4. Recovery command and safe effects

Add a dry-run-first surface under the already accepted AG owner:

```text
zeo artifact recover --scan-root <path> --dry-run --json
zeo artifact recover --candidate <id> --destination <repo-relative-path> --authority <ref>
```

The scan is read-only and content-addressed. The effect form is permitted only when:

- the candidate is `GOVERNED_UNVERSIONED`;
- owning org, project, binding, and artifact class are resolved;
- the destination is canonical and absent;
- append-only and secret scans pass;
- an authority record permits preservation or the current actor positively owns the artifact;
- source bytes are copied without elision into an explicitly historical wrapper when their old
  syntax cannot be canonicalized byte-for-byte;
- the wrapper records source digest, observed path, cutoff, authority limit, and successor; and
- commit plus trusted-remote preservation completes before recovery is reported.

The command never deletes the source. Retention cleanup is a later effect allowed only after the
publication receipt, canonical digest verification, no-open-owner check, and a separate retention
policy agree.

## 5. Stop gate and response contract

Brief 38's D6 is strengthened from word matching to receipt matching:

- a response that cites `/tmp` or `/private/tmp` as a `brief`, `ruling`, `SOW`, `decision`,
  `handover`, `design`, `seat memory`, `hard bytes`, `filed`, or `delivered` artifact must also name
  its canonical repo-relative path and strongest proved delivery state;
- the completion receipt enumerates every actor-owned governed artifact observed during the turn;
- declaration paths and observed governed paths must be set-equal;
- a local-only artifact makes Stop continue even when the response avoids banned words;
- a temporary message body is allowed only as `TRANSPORT_BODY` and must point to its admitted
  canonical envelope or canonical artifact;
- a temporary worktree is not itself a violation when the canonical artifact is remote-preserved,
  but new seat admission defaults to the durable root; and
- a session crash triggers supervisor recovery classification rather than making the absent final
  response the only enforcement point.

This is the mechanism the fleet had already arranged in AG1–AG7. This amendment does not create a
new gate owner: AG1 owns classification, AG2 publication/recovery receipts, AG4 the managed Stop
adapter through sovereign-agent A2, AG5 the external sweep, and AG6 the role/skill conformance
update.

## 6. Additional governed-artifact acceptance probes

Append these after Brief 40's probe 26:

27. A loose Principal brief whose only path is `/private/tmp/x.md` cannot produce a valid completion
    receipt, even when its digest appears in a canonical message.
28. A temporary linked worktree containing a canonical repo-relative brief at a remote-preserved
    head reports `REMOTE_PRESERVED`, not `GOVERNED_UNVERSIONED`; the absolute path is diagnostic.
29. Two byte-identical loose copies resolve to one `EXACT_DUPLICATE` canonical artifact and create
    no second brief.
30. A title-identical but byte-divergent file does not pass duplicate classification.
31. A superseded draft records its exact successor and cannot overwrite or reactivate it.
32. A transport body with an admitted envelope remains `TRANSPORT_BODY`; automatic recovery into
    `briefs/`, `ruling/`, or `sow/` refuses.
33. An incomplete linter fixture with governance-like frontmatter remains a test fixture and cannot
    be promoted by extension, title, or genre alone.
34. A foreign actor's unversioned handover is deletion-protected and cannot be published without
    resolved ownership or explicit preservation authority.
35. The recovered DuckTyper body reproduces the recorded source SHA-256 while the wrapper remains
    visibly `SUPERSEDED` and non-operative.
36. A crash after file creation but before Stop is found by the external sweep and routes one
    idempotent recovery incident.
37. A response using a synonym for “durable” cannot evade declaration-to-observation set equality.
38. A successful recovery commit absent from a trusted remote remains `LOCAL_ONLY` and cannot close
    the incident.
39. Retention refuses source deletion until canonical bytes, publication receipt, owner state, and
    retention authority all agree.
40. A census over dependency and external-clone Markdown produces zero automatic governance
    publications.

Every refusal probe must demonstrate its known-bad control before the repaired path is credited.

## 7. Immediate discipline and routing

Until AG1–AG7 land:

- author all new governed documents from a registered durable worktree;
- if a temporary staging file is used, copy its complete bytes into the canonical artifact before
  reporting and verify the digest relationship explicitly;
- report the canonical repo-relative path, exact commit, trusted remote ref, and strongest delivery
  state; never lead with the temporary authoring path;
- check `git status --porcelain` for governed classes and remote containment before ending a turn;
- preserve unknown or foreign loose files; do not clean them to make a census green; and
- recover historical bodies only through an append-only, non-operative wrapper that names the
  later authoritative artifact.

Master zem7 carries this as the existing AG row in the dependency map; no new program or executor
is minted. Sparring zes7 reviews the classifier, the one recovered artifact, and probes 27–40 at
the exact PR head. Operator action: none.
