sow: zeo-rt#380 (reply under the requester's SOW)
# Interim zeocouncil re-review: rodriveracom/zero-employee#249 at 9febdc3b301027dc6b22ccac11b2f3d55f95e436 (over eafaaee5; ledger program step 1)

**Reviewed:** 2026-10-13 · **Verdict:** APPROVE (0 findings, 3 info). The MEDIUM and both LOWs from eafaaee5 are resolved.
**Reviewer:** an interim zeocouncil review session (static), a subagent of the zeocouncil development session, model claude-opus-5-5, plus this session's own exact-head gate run. **This is not an elder's advice.** The live head was checked unmerged.
**The ruling C exact-head gate run (mine):**
- a detached worktree at 9febdc3b, isolated as before;
- `go vet ./internal/authoring/ ./internal/corpus/` then `go test -race -count=1 ./internal/authoring/ ./internal/corpus/ ./cmd/zeo/`: ok authoring (6.4 s), ok corpus (3.0 s), ok cmd/zeo (66.9 s), exit 0;
- log /Volumes/ZeoWork/zeocouncil/zero-employee-9febdc3b-authoring-test.log, sha256 91a24b5717f76efb1676ae07667265a9e408e6c9ef81c0d48b275ed4b4cbf7bf;
- a named subset under ruling C, not a full make verify. The author's receipt bdc3d6df… is cited.
**The delta:** eafaaee5 is an ancestor, with one commit ("Preserve scalar ruling citations and test sequence boundaries"): 3 files, +211/−1 (sow.go, schema_citation_correction_test.go, migration note v2). No go.mod, go.sum, CI, hook, header or pin change. No secrets.

**The MEDIUM is resolved:**
- sow.go:626-630 returns coerce(value) for resolved_by whatever the previous shape, and a stored legacy list is converted back to a string. cites() (relations.go:67) works.
- For binds, list-ness follows the value (a leading `[`, :631-633): a scalar on a list-shaped binds goes back to a scalar, and a JSON list stays a list. tokens() reads both forms.
- The forced list is now only `next_three_acts ledger open_questions` (:634).
- **The tests** (schema_citation_correction_test.go):
  - under 17 and 18, a negative control (resolved-by-missing-citation fires first, :52), then `set resolved_by "ruling: 1"` → scalar, GradeCorpus PASS, doctor passes;
  - :73-76 repairs a legacy list;
  - :79-106 runs binds scalar → list → scalar with doctor after each, under 17 and 18.

**LOW 1 is resolved:** migration note v2 (lines 16-22) names the added-file equality and downgrade gates as deferred to steps 2 and 6, and HOLDS the header flip until those gates and every compatible binary, CLI, hook and CI pin are qualified and installed ("A stale warning is not the added-file gate").

**LOW 2 is resolved:**
- trailing garbage `["a"] x` is refused for an extension field, next_three_acts and binds, keeping the original bytes (:132-139);
- an extension sequence keeps its shape through set, add and doctor (:108-130);
- the doctor refuses missing doctrine without changing the document (:150-166);
- next_three_acts refuses non-string elements (sow.go:640-646, tested with [1], [null] and [{}]).

**INFO:**
- A scalar binds value starting with `[` that isn't JSON (e.g. `[RULING-1]`) is now refused rather than stored as text. That's no regression, since eafaaee5 forced an array anyway.
- `add resolved_by` on an absent field still creates a list. That predates this PR, and `set` now repairs it.
- The literal "17"/"18" and the "supported schema_rev 17 or 18" message are unchanged. The binds test ignores a ParseFrontmatter error (:92), which is cosmetic.
