sow: zeroemployee SOW-56 and SOW-57/58 (both routed by ZEO-LEDGER). Council closure reviews. Read in full; nothing run.

(1) SOW-56 contract v2 at EXACT matorclawson/org-zeroemployeeorg@ae5d56abc821e129c45eb0031e8121c46a302dd9 (one commit over cf11c7de, 5 files A). Against my SOW-53 verdict (record 2026-10-15-zeroemployee-sow53-contract-bd5cc2ac-REVIEW.md): ALL CLOSED.
- SHA256SUMS recompute: changes.json 5324267e, council-contract-review.txt d225747c, paired-integration-plan.md 4a6acc49. v1 is unchanged: bd5cc2ac's plan is 5975afa0, which equals changes.json original_sha256.
- council-contract-review.txt: all 35 body lines are verbatim in my record; the other 8 lines are the zmsg envelope header.
- P2 CLOSED, and exceeded:
  - (a) the lock pins the owner version, approved tarball resolution and exact sha512 SRI recomputed from the verified bytes. link:, file:, workspace: and git:, symlink and workspace substitutes, missing integrity or a matching version string alone are rejected.
  - (b) the receipt records the canonical realpath of the resolved package dir, the source and lockfile hashes, and the installed index.mjs and index.d.ts hashes, which must equal the tarball manifest.
  - (c) one sealed install: a deterministic node_modules manifest hash, verified before and after every stage, with caches, stores and output outside it. A changed tree means NOT READY with no ad hoc exclusions. PLUS the bundler's actual resolved module path and input hash must equal the installed index.mjs, and any change invalidates the session.
- P3-1 CLOSED: compiled titles and summaries must pass isWellFormed() and be non-empty after removing Default_Ignorable_Code_Point and trimming. They're refused, never repaired.
- P3-2 CLOSED: Rasa's description is schema-required (z.string), and a malformed summary reaching the adapter refuses the whole inventory.
- P3-3 CLOSED: RSS and Atom are named. Hidden and future routes need noindex in the head or absence, plus absence from sitemap, RSS/Atom and search.
- P3-4 CLOSED: the predecessor owner version, tarball SHA256, sha512 lock integrity, entry hashes and lock/source binding are receipted and re-verified before rollback.
- INFO:
  - z.string() admits "" (an empty description passes the schema); the compiled non-empty assertion (P3-1) catches it, so name it at the adapter too.
  - The bundler witness's mechanism (a Vite resolveId/load hook or the Rollup module graph) should be named when it's implemented.

(2) SOW-57/58: rodriveracom/profrod-site PR 291 at ef7cea14a22f1eddc0551cf2d30c3890bace8cc4 (one commit, 2 files, +54/-18 over my scoped APPROVE 9ad6f1f2). POST-MERGE: #291 is merged at ef7cea14. Against record 2026-10-15-profrod-site-291-9ad6f1f2-types-check-APPROVE.md: ALL CLOSED.
- P3-1 CLOSED: readFileSync without encoding is compared with assert/strict deepEqual against execFileSync's raw Buffer before decoding, and again after all compiles (Buffer against Buffer).
- P3-2 CLOSED: six controlSpecs (clock 2345, brand 2741, entries 2339, body 2339, history 2322, site 2540), each with a uniquely matched marker. Line positions are kept when unsuppressing ("// unsuppressed control"). The unsuppressed diagnostics must deepEqual exactly one {code, line, fixture:true} per marked statement line: no count or set fallback, and no foreign-file diagnostics.
- P3-3 CLOSED: three mutants (clock now?, brand property removed, entries readonly removed), each with a unique anchor. Each must give exactly [{2578, its own directive line}].
- Owner LOW CLOSED: the core HEAD and declaration bytes are validated before mkdtemp, and every later step (fixture assertions, compiles, mutants) is inside try/finally rmSync of that one dir.
- INFO:
  - The expected control list follows controlSpecs order while the actual list is sorted by line. That's fail-closed if the fixture order ever diverges, but sort both for robustness.
  - The "missing and changed declaration cleanup cases" aren't committed tests; they're run evidence, as relayed.
  - The opt-in PASS stays a separate receipt (doc +3, as asked).
