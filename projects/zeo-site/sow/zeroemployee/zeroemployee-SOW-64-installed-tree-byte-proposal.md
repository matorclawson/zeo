---
sow: zeroemployee
project: zeo-site
rev: bl
n: 64
schema_rev: 17
created: 2026-10-15
updated: 2026-10-15
supersedes: bk
requested_by: "operator directive 2026-10-15, msg-architect-20261015T024557Z-1fd3b8"
status: FINDING
lifecycle: DESIGN-MEMO
sow_repo: rodriveracom/org-zeroemployeeorg
sow_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployee
work_repo: rodriveracom/org-zeroemployeeorg
work_worktree: /Volumes/AIPEMedia1/code/zeroemployeeorg/org-zeroemployee
branch: zeroemployee/shared-astro-foundation-20261014
work_branch: zeroemployee/shared-astro-foundation-20261014
last_host: Mac-mini.local
last_head_sow_repo: dd915bfe388cd1d8bb062e430a09c6ea035d9a6e
last_head_work_repo: dd915bfe388cd1d8bb062e430a09c6ea035d9a6e
issue_first: true
restaufwand: 8
abweichung: DISCOVERED-WORK
next_three_acts:
  - "Route immutable serialization proposal and independent vector evidence to ProfRod and Ledger for review, without claiming adoption."
  - "Finish unchanged-main ProfRod full gate already in flight; report original failures and final result, then fix runtime byte binding forward."
  - "Resume Rasa candidate whole gate against newly accepted main172275bd, keeping consumer/install/adoption evidence separate."
ledger:
  - claim: installed-tree-canonical-byte-proposal-reference-qualified
    state: FINDING
    commit: matorclawson/org-zeroemployeeorg@dd915bfe388cd1d8bb062e430a09c6ea035d9a6e
    gate: "Node24 node --test manifest-reference.test.mjs; independent Python3 compact JSON and framed SHA256 vectors"
    check: "8/8 tests pass: three independent exact-byte/digest vectors, order invariance, mode/content/target mutation sensitivity, noncanonical JSON and malformed entry refusals. Serialization reference only, no filesystem scanner or installed tree qualification."
---

# Exact installed-tree byte protocol proposed

ProfRod SOW320 correctly identified that SOW56v2 describes a deterministic method but never specifies canonical serialized bytes. Both p1 asks answered; v2 remains immutable and q89A4 must not invent a compatible digest. Added an independently reviewable proposal under evidence/zeroemployee/installed-tree-protocol-20261015-v1/protocol.md with reference encoder/verifier, three independent Python-generated vectors and eight Node24 behavior tests. No core or consumer source change.

The proposal defines raw-path unsigned-byte sorting, ASCII lowercase hex for arbitrary filename bytes, four-octal-digit lstat modes, exact per-type fields/key order, file byte counts/hash, raw and native-resolved relative symlink targets, canonical UTF8 compact JSON plus one LF, and domain/NUL/uint64be-length/bytes SHA256 framing. Plain manifest SHA256 and framed tree digest are distinct. Physical root identity belongs in the receipt; same hash from a different installation is insufficient. Future scanner must enforce no exclusions, unsafe-link/multilink/special-file refusal, native resolution and capture stability.

Reference tool validates supplied structure, canonical bytes and digest framing ONLY. It does not scan native paths, attest content hashes or target resolution, create a sealed installation or implement bundler witnessing. No actual consumer tree was tested. Protocol remains SOURCE PROPOSAL pending owner/Council acceptance; native scanner, adoption, public build configuration and actual owner-issued artifact stay separate future work. No install, service/path grant, release/tag/deploy, new compiler/dependency or production action. Qualified core remains98 and v2 approval is not transferred to this new proposal.

While these lightweight records tests ran, original unchanged-main ProfRod SOW63 full verify continued in its own source worktree. First run stopped at two default5000ms timeouts; focused eight tests pass with one worker. Second run with capped workers passes all1656tests and the main build, and is executing original publication acceptance builds. No timeout or source change, partial gate not relabeled full pass. Main full result and runtime byte-binding correction are next; accepted Rasa source event172275bd is now available. Remaining8 foundation integration/release/adoption units persist. All decisions filed in SOW chain: yes.
