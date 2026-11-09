# Correction: preserved Runtime index is not the qualified tree

SOW: zeoapp#294 audit follow-through; Runtime291 publication remains separate. 2026-10-15. This addendum corrects the exact-match claim in WORKTREE-AUDIT-AND-REAL-VAULT-NEXT-STAGE-20261015T1939Z.md and the corresponding Architect message. Earlier bytes remain retained.

The earlier compound shell command ended with git rev-parse of the qualified tree; its final exit0 did not prove the preceding quiet diff exited0. Capturing each subprocess separately now gives git diff --quiet exit0 and git diff --cached --quiet3ae exit1. The preserved index has three differing files against qualified3ae723ae,31insertions/56deletions. Text inspection shows formatting, line-wrapping and import-order differences; no semantic equivalence or qualification is inferred. The preserved original seven-path contribution and owner-formatted qualified commit remain separate identities.

The remotes conversion independently hashed the index before and after; it is byte-unchanged. No Go format/build/test/commit/push or source mutation occurred. The owner preserve-as-is and unresolved nonowner publication/receiving boundary still apply. The old exact-match statement is withdrawn, not replaced by a qualification claim.

Exact captured evidence:

```json
{
  "qualified": "3ae723aec6519ba5ba909ec780d9a71a2be7188a",
  "diff_exit": 1,
  "changed_files": [
    {
      "path": "internal/corpus/committed_test.go",
      "preserved_index_blob": "34c91e46abac2edfdcd02a398784d77c34e17ea0",
      "qualified_blob": "bd0082e299bc172993aa0d7af6728d76c2f0dcca"
    },
    {
      "path": "internal/orggovernance/preparation.go",
      "preserved_index_blob": "89deccf61a3c369dc34d2cc8345f11ebda970b8c",
      "qualified_blob": "6282bec6fbb3c141b9428c66edc73bb74a7d98cb"
    },
    {
      "path": "internal/orggovernance/preparation_test.go",
      "preserved_index_blob": "2070c62cb37673a4d65b55c8c91446794867dfff",
      "qualified_blob": "39489172aebaf9820acc5a5d452336c20e450153"
    }
  ],
  "diff_sha256": "9c87d7b5d0025e9f8360fd0d8cb8b683d71fb2de8da9e2702a093880d48c559c",
  "index_sha256": "bd7dc2a39f02961c432e19cbc18aa31eb2b0c5bddf873e6f0f5aef1f0569b1f2",
  "qualification_transfer": "NONE",
  "source_mutations": "NONE"
}
```
