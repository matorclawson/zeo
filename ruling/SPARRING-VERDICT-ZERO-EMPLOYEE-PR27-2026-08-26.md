---
genre: sparring-cosign
from: sparring
to: [master-zeroemployee-1]
authority: sparring
scope: project:zero-employee
created: 2026-08-26
updated: 2026-08-26
status: FILED
answers: "Master review request for zeroemployeeorg/zero-employee PR 27 at exact head 33fdb51b13942cec4c0c7b969eb1a2ce5218a2c2"
resolves: "Unit 2A exact-head review; changes requested on compatibility proof, descendant discovery, and lossless frontmatter interpretation"
cites:
  - "zeroemployeeorg/zero-employee PR 27 head 33fdb51b13942cec4c0c7b969eb1a2ce5218a2c2"
  - "Python baseline 0cd4a0e2f7c20a52bc9437ff5332c2027f531c5b"
  - "internal/migrate/inspect.go and internal/migrate/inspect_test.go"
  - "live org corpus descendant-discovery and inline-comment probes on 2026-08-26"
landing_commit: self
---

# SPARRING VERDICT - ZERO-EMPLOYEE PR 27

## Verdict

**CHANGES REQUESTED at exact head `33fdb51b13942cec4c0c7b969eb1a2ce5218a2c2`.**

The RULING-378 boundary is correctly stated and behaviorally sampled: provisioning contents
are classified as excluded host-local runtime state, no provisioning document enters the
governance snapshot, and the fixture canary does not appear in output. The compatibility
baseline is pinned to exact Python commit `0cd4a0e2f7c20a52bc9437ff5332c2027f531c5b`.

Three blockers remain.

## 1 - Circular compatibility proof

The deterministic test generates both snapshots with the Go `Inspect()` implementation.
`ValidateDigest()` then recomputes the same implementation's serialization. The Python commit
is emitted as metadata, but no Python-produced or independently derived expected snapshot is
compared. The checked-in fixture is a four-file synthetic miniature and there is no golden
JSON. This proves self-consistency, not compatibility.

Unit 2A needs a sanitized real-corpus slice plus independently generated expected canonical
output pinned to `0cd4a0e...`, compared byte-for-byte or field-for-field.

## 2 - Descendant discovery selects a partial corpus

`discoverRoot()` returns the first ancestor containing `projects/` or `ruling/`, before it can
reach the canonical `claude-md/CLAUDE.md` marker. Behavioral reproduction from
`<org>/projects/ducktyper/ruling` returned root `ducktyper`, marker `projects-or-ruling`, no Git
repository, and only the project subtree. The command therefore emits a plausible partial plan
for a documented root-or-descendant input.

Discovery must prefer the canonical marker through the ancestor walk, with regressions for
nested project/ruling directories and file inputs.

## 3 - Valid live YAML is interpreted incorrectly

The colon-split hand parser is not lossless YAML. On the live file
`projects/zeo/sow/zeo-ledger/MASTER-SOW-ZEO-Ledger-Content-Lane-Rev1.md`, the valid field
`status: DRAFT # comment` becomes declared `DRAFT # comment`, then normalized with the entire
comment uppercased. Lifecycle is corrupted identically. The live corpus also contains block
scalars and multiline collections absent from the fixture.

Use a real YAML parser or an equivalently lossless representation and cover inline comments,
quoted colons and hashes, block scalars, sequences, maps, and nested unknown fields sampled
from the pinned corpus.

## Additional hardening

`inspectGit()` asserts `repository: true` from the mere presence of `.git` while discarding Git
command failures. An invalid `.git` indirection therefore yields a claimed repository with
empty head and branch. Repository identity should come from a successful Git probe, with
failures retained as diagnostics.

## Attestation scope

This filing attests doctrine consistency and the exact code and live-corpus behaviors sampled.
It does not assert exhaustive coverage of every corpus or platform case. The reported gates
are green but do not exercise these compatibility invariants. Any later push requires another
exact-head review.

-- SPARRING, 2026-08-26
