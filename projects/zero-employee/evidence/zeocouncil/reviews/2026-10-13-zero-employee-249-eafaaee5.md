sow: zeo-rt#380 (reply under the requester's SOW)
# Interim zeocouncil review: rodriveracom/zero-employee#249 at eafaaee516b6ea54da5e212119a9af443a02e08d (ledger program step 1: compatible schema 17/18 and list fields)

**Reviewed:** 2026-10-13 · **Verdict:** REQUEST_CHANGES (1 MEDIUM, 2 LOW, info). The schema-compatibility part is right; the list fix breaks the scalar resolved_by.
**Reviewer:** an interim zeocouncil review session (static), a subagent of the zeocouncil development session, model claude-opus-5-5, plus this session's own exact-head gate run. **This is not an elder's advice.** The live head was checked unmerged.
**The ruling C exact-head gate run (mine):**
- a detached worktree at eafaaee5, with isolated HOME, TMPDIR and GOCACHE, GOFLAGS=-mod=readonly, GOTOOLCHAIN=local;
- `go vet ./internal/authoring/` then `go test -race -count=1 ./internal/authoring/ ./cmd/zeo/`: ok internal/authoring (6.3 s), ok cmd/zeo (67.1 s), exit 0;
- log /Volumes/ZeoWork/zeocouncil/zero-employee-eafaaee5-authoring-test.log, sha256 a7c15458779aae7e3a952bb4d5fa02b9ddbc4d88a0debe55ab080955d3f3550b;
- this is a named subset (ruling C allows it for zero-employee), not a full make verify. The author's native receipt 950950ad… is cited, not reproduced.
**The scope:** 2 commits over 539628fb, 5 files, +220/−8. go.mod, go.sum, CI, hooks, the doctrine header and the pins are untouched. No secrets.

**What's right (design v7 M3, step 1):**
- **Discovery:** corpus.CurrentRev (internal/corpus/lint.go:54-76) reads `(Rev N)` from claude-md/CLAUDE.md, with a missing file or header giving 0. authoringRevision (sow.go:30-36) refuses anything outside 17..18, missing doctrine included, with a refresh-pins action.
- **Writing and reporting:** the writer emits the discovered revision (:323), and CreateResult reports what was written (:600). The doctor (cli.go:544, :646) uses CurrentRev.
- **The old hard "17"** (:345) is now "17"||"18" (:366), with no other hard-coded 17 in authoring, corpus or cmd/zeo (non-test).
- **Dual-accept:**
  - under canonical 17, an 18 record is schema-ahead;
  - under canonical 18, a 17 record PASSes with schema-stale WARN;
  - 0, 16, 19 and 99 and missing doctrine refuse without writing.
  - The writer reaches 18 only after the header flips (pins before header and writer).
- **Atomicity:** setFieldValue (:625-635) refuses before render, and ValidateSOW (:701) runs before writeAtomic (:704: CreateTemp, Sync, Rename with an expected-bytes check), so a refused set never touches the original. json.Unmarshal rejects trailing garbage, and null is refused.
- **The tests:** round-trips of set, add and doctor under 17 and 18; refusal at 0/16/19/99 leaves no file; missing doctrine refuses; a scalar requested_by with `[literal]` text stays a string.

**MEDIUM: set now breaks the scalar `resolved_by` (and changes `binds`).** The development session confirmed it in the source.
- setFieldValue forces a JSON array for the fixed list `next_three_acts binds resolved_by ledger open_questions` (sow.go:627).
- But resolved_by is a scalar, comma-separated citation by design:
  - corpus/relations.go `cites()` does `strings.Split(String(fm["resolved_by"]), ",")`;
  - workledger/ruling_closure.go:53-60 writes "ruling: RULING-201, ruling: RULING-202";
  - docs/tutorial.md:321-329 documents `zeo sow set … resolved_by "ruling: 1"`.
- After this PR the documented command is refused. If the user follows the error and passes `["ruling: 1"]`, cites() sees "[ruling: 1]", the citation never resolves, and resolved-by-missing-citation fires.
- `binds` accepts both string and list forms (relations.go:11-24), so forcing an array changes its scalar meaning too.
- This contradicts the release note's "scalar text keeps its meaning".
- **Fix:** drop resolved_by (and probably binds) from the forced list, or keep the scalar form when the field is absent or already a scalar. Add a test: set `resolved_by "ruling: 1"`, then cites and doctor still pass.

**LOW:**
1. Added-file `schema_rev == canonical` at the approved base isn't enforced here. It's deferred to step 6 and the step-2 downgrade refusal. Under canonical 18, `zeo sow set FILE schema_rev 17` still downgrades with only a WARN. That's acceptable for step 1 (the header is still 17), but name the deferral in docs/migration, and close it before the header flip activates.
2. **Untested:** trailing garbage (`["a"] x`, which behaves correctly), a set on a non-listed field that already holds a sequence, and the doctor on missing doctrine.

**INFO:**
- The accepted literals "17"||"18" could be SchemaRev..MaxSchemaRev.
- A 19 record under canonical 18 is refused as "supported schema_rev 17 or 18", not schema-ahead.
- next_three_acts accepts non-string elements.
- `[]` stores an empty list, where add/remove store nil.
- A doc typo: "under18".
- The intake doctor now uses discovered doctrine (0 means CANNOT-GRADE).
