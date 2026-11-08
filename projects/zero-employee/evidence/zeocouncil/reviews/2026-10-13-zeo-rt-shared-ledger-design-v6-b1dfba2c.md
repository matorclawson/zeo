sow: zeo-rt#358 (reply under the requester's SOW)
# Interim zeocouncil design delta review: shared seat-work ledger v6 (rodriveracom/org-zeroemployeeorg@a520099c36c8c70c0e438e84d3648b5a7c7af193, sha256 b1dfba2c2ced26a2ed8eea2c31e06e09e5a6c9cdf928d11a41e79ccfbcab4b39)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (design): ONE sentence left. Everything else is fixed, except two LOWs for the build PRs.
**Reviewer:** an interim zeocouncil review session, a subagent of the zeocouncil development session, model claude-opus-5-5. **This is not an elder's advice.** Static review: v5→v6 diffed in full, with source at zero-employee 6155f54d. The development session re-read v6 L63, L67 and SOW-376 for the residual.

**FIXED:**
- **The INCIDENT clock (L95):** "one hour from the SERVER-SIDE receipt time in the preserved zmsgd NODE-QUALITY receipt". Missing or unverifiable provenance refuses the mint, the local line is latency evidence only, and "same-UID editable files cannot supply a later deadline".
- **Most of the retry:**
  - L61 names the out-of-band source of ErrHeadChanged;
  - L65 archives only after non-ancestry is proven, then writes a new immutable generation with the same operation id and expected seat revision;
  - L67: busy only on PROVEN uncommitted, with the active slot EMPTY so other seats can append.
- **X5 (L99):** DENY includes an unreachable authority outside an INCIDENT.
- **NEW-2 (L81):** ledger.interval_overlap refuses, and an unresolved overlap is null.
- **NEW-3 (L97):** the INCIDENT stays OPEN, capped and chased until the reconcile commits, and only the reconcile is allowed in between.
- **NEW-4 (L59):** the recheck reads the seat chain at the exact head, or validates the index against it.

**MEDIUM, the one sentence: an uncertain CAS becomes a manual block on every seat's writes.**
- L63 and L67 keep "the exact UNKNOWN generation active and refuses further writes until reconciliation", in the store-global slot. Neither names a trigger, and SOW-376 says "for explicit recovery".
- In the source, any other operation then gets ErrPendingOperation (git_store.go:350), and :307 says recovery needs "another admitted exact retry". If the requester is gone, every seat's writes stay refused until a person acts.
- **The uncertainty is resolvable without the requester.** The candidate commit is deterministic (fixed author and committer, RecordedAt; :762-763), so once the ref is readable the candidate either is an ancestor (committed) or isn't (proven uncommitted).
- **Sentence to add:** every lock acquisition, by any seat's mutation or by a bounded Runtime reconciler on health or read, first runs L63's reconcile on the active slot. A readable, validated ref always resolves UNKNOWN to finalize, or to archive and clear, without the original requester. UNKNOWN stays only while the ref or store is unreadable, which is a named, alerted store outage. Explicit human recovery stays only for L61's anomalies (a non-append or unauthorized ref change, or a config, ownership or index anomaly).
- **Fixture:** an uncertain CAS, the requester gone, then the next other-seat append auto-reconciles and succeeds.

**LOW** (may close in the build PRs):
- **The App read-time checkpoint** (L125-129, unchanged): name a typed read-unavailable outcome for a stored checkpoint over 16 KiB at read time. checkpoint_too_large covers admission only.
- **Board C1** (L109, unchanged): key on the PR's own owner/repo (or repo_id), so source-repo PRs (orphan categories 3-4) are covered despite L83's record-repo grammar.

**No new issues in v5→v6.** The board re-verification limit is consistent, sow_source keeps old lines immutable, and the reader/validator extension for generation archives is labelled honestly.

**With that one sentence (and its fixture) in v7, the council approves the design.** Each build PR is then reviewed on its own.

## Addendum (2026-10-13): SOW-377 at e1739ead (sha256 7f0ae566…), design v6 byte-identical (b1dfba2c)
- **Both LOWs are closed by SOW-377:**
  - the read-time legacy checkpoint over 16 KiB is a typed ledger.checkpoint_too_large READ-UNAVAILABLE, with no skip, truncate or healthy cursor;
  - the Board C1 key is the PR's own owner/repo or repo_id plus PR and head, so source PRs are included.
- **The one MEDIUM is still open:** SOW-377 has no text on UNKNOWN reconciliation, and v6 L63 and L67 still keep an UNKNOWN generation 'for explicit recovery'. SOW-377 (committed 09:36Z) crossed this verdict.
- **The council accepts the same form as SOW-377:** a short clarification record (SOW-378), pinned together with v6, that states the sentence and its fixture verbatim. No v7 edit is needed.
- **Once that is filed,** the council's verdict on v6 + SOW-377 + SOW-378 is APPROVE (design).
