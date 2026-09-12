**Created:** 2026-09-12 · **Last-updated:** 2026-09-12 · **Status:** HANDOVER — source and synthetic qualification packet prepared; isolated execution and actual-data admission outstanding

# Additive archive custody instrument

This private Go instrument extends the already accepted runtime archive without rewriting either published ref or the accepted original-to-filtered mapping. It implements Principal's finite appendix commission and subsequent ruling that org input is an eleven-path synthetic snapshot, never full private org history. It is an instrument contribution under CLAUDE.md Rev 18, not an elders verdict or deployment completion claim.

Source is frozen at org `5646591e0f2352d2e28f3db5e30f1de4381f1e7a`. `git.go`, `rewrite.go` and `main_test.go` are byte-identical copies from `archive-filter-20260912-v1` at org base `1a1e70f836fda0764baa9b7c6a4ec6a1b00988fe`; `main.go` differs only in the final executable dispatch to `runAppendix`. The old implementation remains available to the inherited synthetic tests. Production uses the accepted mapping directly, and never runs the old replacement algorithm to regenerate it. All new implementation is standard-library Go. Archived programs, packages, app binaries and scripts are data and are never executed, mounted or installed by this tool.

## Exact scope and immutable inputs

| Binding | Expected identity |
| --- | --- |
| Accepted mapping | `a1df406d646524dbdaf23f778618e65246d49ddc5e90868c0dbcb7e0227e7252`; all 6,924 original rows retained unchanged |
| Accepted dated ref | `refs/heads/python-final-20260911` at `320291acafd9a8c73c89ebfaa84ee8a842d8f4bf` |
| Accepted landing ref | `refs/heads/archive-info` at `a1f04734e569d4eb7aee0ba7049e776003b74bc3` |
| Accepted complete stored closure | 6,969 objects, including the landing objects |
| Original dated base | `a3ce04bf8d3a5bd5c35a5e6a6076837535f0d2c8` |
| Original union | Base plus seven selected runtime refs: 7,330 objects, comprising 775 commits, 2,971 trees and 3,584 blobs |
| New original objects | Exactly 406: 27 commits, 131 trees and 248 blobs |
| Source selection reference | `f2a2179b0bba9fb5827a9586150ec8da5f4da819cfdb042e43ebfc0748f38ecd` |
| Source inventory reference | `7e48084b3e0b7a3037d9ad70a8980ecc0bdb87b7b8ac77cf6927eeca03431e1d` |
| Org synthetic input | Only `refs/heads/appendix-org-input-v1` at `6a765e0420431c318b9cd3775c0ac18e19edc126`; eleven exact paths and 23 closed objects |
| Original org provenance evidence | `60436a9f87a7e0a72404edd09e45f209fdd6bca2345aa38c00177261eca33810` |
| Historical app shell supplement | `dd16ef4d2d5149577a4dd1cfe217dba7987831995976e52e39fb04d3be1290d8`; all eight blobs already occur in the 406-object inventory |

`source-specification-unadmitted-v1.json` contains the complete seven source/output-ref pairs, 406 raw-object identities, three original org ref identities, eleven original artifact source-commit/path/mode/blob/byte/SHA identities and 68 regular archive-member records. Its digest is `8d13f8aaa5d366c55cd66df76b10006e5d43df17cc78843182a9a183082e4698`. Original compressed containers remain byte-identical, including their 45 PAX metadata members; regular-member inventory does not purport to rebuild or discard those headers.

The disclosure digest is deliberately empty in this unadmitted specification. Production refuses it. Principal must create a new immutable specification containing the independently reviewed actual-source disclosure digest, then admit that exact complete specification SHA. No source scope or provenance row may change silently while filling that field. The review must cover all new raw objects, both historical runtime binary blobs, the eleven org artifacts and decoded container contents. This tool does not parse a DMG or Mach-O file or independently judge whether unfamiliar material is publishable. Exact binary bytes are admitted through the same separately reviewed finite specification and disclosure binding as every other new object.

The caller-admitted specification SHA is the authority for this private operator workflow. No embedded key, external service, filename or generated inventory constitutes reviewer authorization. `selection_sha256` and `inventory_sha256` are provenance references: the tool does not receive those source documents and does not mechanically compare their contents. It instead compares every embedded finite object/ref/artifact row with the supplied Git data. The separately supplied original-org provenance file and disclosure file must exactly match their specification digests. Their semantic review remains Principal's admission responsibility; hashing a claim does not make the claim true.

## Preserved behavior and refusal boundaries

The runtime and accepted input repos must each have exactly their selected refs and complete closed stored object sets, with no extra unreachable objects. For every accepted map row the instrument verifies both original and filtered raw type, size, Git SHA-1 and SHA-256, and verifies full original-base coverage. Existing filtered object bytes, mapping rows and published refs are never recomputed or replaced. New original blobs are admitted unchanged, new trees use the copied child-OID rewriter, and new commits use the copied parent/tree rewriter. Ordered parents, empty commits, messages and author/committer metadata survive. Rewritten signature headers are explicitly removed with recorded header hashes; original provenance prevents signature-only commit collapse. Original signatures remain in separately restricted original custody.

The org input must be an explicit orphan with only the eleven admitted paths, correct modes and exact blobs. Original org commit ancestry was checked before input assembly and is preserved as externally verified provenance. A synthetic input cannot re-prove that original ancestry; the instrument does not claim it can. The output is a new path-scoped orphan carrying those eleven exact files plus `ORG-SOURCE-MANIFEST.json` and a disclosure README. The original org commits are not copied into the output object database.

The known opaque held-group guard derives values from the accepted original spans only in memory and emits generic errors without values or per-value hashes. Two previously classified common-word groups require source-specific contextual review. For the six `.tar.gz` org files, the instrument bounds expanded bytes and member count, checks gzip framing, refuses a second gzip stream, unsafe names, duplicate members, links and unsupported member types, checks exact regular-member identities, and rejects nonzero data after the tar terminator. It scans expanded bytes and members for known opaque held sequences. This bounded guard does not replace the independent review of nested encodings, unfamiliar binary formats or new credential-shaped material.

The executable has no remote, credential, push or archive-state API. Git runs through the copied fixed executable and clean environment with protocols, hooks, replacement objects and lazy fetching disabled. Inputs are treated as quiescent, caller-controlled custody with canonical paths and symlink refusal. This is not a defense against a hostile same-UID process concurrently replacing private files. All plan identity checks occur before export creation. Export creates a fresh local bare repo, writes individually hashed output objects, creates refs transactionally, runs strict fsck, re-reads every reachable object and refuses extra stored objects. `INCOMPLETE` remains on failure; `COMPLETE` binds the exact reviewed manifest only after validation. Reusing an existing output is refused.

## Qualification packet and exact commands

`qualification-commands-v1.json` carries eleven commands, each at most 7,067 bytes, within the controller's twenty-command and 8,192-byte limits. It embeds only the private instrument source archive, SHA-256 `f7d3ac74d0c47d53937f8b8c66d21e07b24811a1ad1a4cc17e66e00b0e282ec4`, 26,588 compressed bytes, from source `5646591e`. The command-packet digest is `f549b174c8eda4edcf30601e1ff9e4db2ad2e65e0c1c9f1e7eb08820da9b2451`.

Principal binds those commands to the admitted isolated source/envelope and image. The packet checks formatting, runs `go vet ./...` and `go test -race -count=1 ./...`, then builds the tool as an unprivileged user with module downloads disabled. It never runs an archived payload. The only received executable artifact is `build/archive-appendix-v1/archive-appendix`; its actual digest and build metadata come from the complete isolated log and independent artifact readback. No host candidate test/build/execution has occurred during preparation.

After that qualification and actual-data admission, use the same measured executable for both steps. The paths below are concrete worker-local allocation names; Principal's envelope assembly supplies them before invocation. The following are command arguments for review, not instructions to execute on the host:

```text
build/archive-appendix-v1/archive-appendix plan
  --runtime /tmp/archive-appendix-input/runtime.git
  --accepted /tmp/archive-appendix-input/accepted.git
  --org /tmp/archive-appendix-input/org.git
  --org-provenance /woodpecker/src/.archive-appendix-input-v1/org-provenance-v1.json
  --accepted-mapping /woodpecker/src/.archive-appendix-input-v1/accepted-mapping.json
  --spec /woodpecker/src/.archive-appendix-input-v1/source-specification-admitted-v1.json
  --spec-sha256 ADMITTED_SPEC_SHA256
  --disclosure /woodpecker/src/.archive-appendix-input-v1/disclosure-review-v1.md
  --output /tmp/archive-appendix-plan-v1.json
```

Export repeats the exact same input arguments with verb `export`, adds `--plan-sha256 REVIEWED_PLAN_SHA256`, and changes output to a new `/tmp/archive-appendix-export-v1`. Plan/export manifest identity includes the actual running executable digest; changing executable or specification requires new review. The exported artifact allowlist is `repository.git/**`, `manifest.json`, and `COMPLETE` under that exact successful export directory. An `INCOMPLETE` output is retained as failed evidence and is never transferable. Restricted original repos, source bundles, original mapping inverse material, source executable caches and temporary expanded files are excluded from archive transfer.

Before any remote write, independent acceptance must compare the full new manifest and exported object database with the admitted scope, verify both old refs and their entire reachable bytes unchanged, verify the seven new runtime tips, org snapshot and information ref, and complete source-specific disclosure review. Principal alone owns the separately authorized temporary unarchive, additive ref publication and final rearchive/readback. This document neither executes nor independently authorizes those actions.

## Evidence status

Static formatting and Git diff checks passed. Synthetic tests have been authored but not executed in this preparation session. They exercise actual fresh Git export and re-read, unchanged old mapping and landing, signature-only new siblings and ordered merge parents, org raw bytes and orphan identity, ref/inventory/hash/mode/unreachable-object refusals, bounded container framing/types, known opaque raw/decoded refusal, deterministic replanning, existing-output refusal, and CLI missing/tampered disclosure/provenance/plan refusal before export effects. Their positive expectations are explicit synthetic data; no original held literal enters the tests. Full isolated logs, exact source receipt, artifact readback, actual-data plan/output review and remote acceptance remain outstanding.
