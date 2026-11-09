Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEO-LEDGER records tooling

progress-lint v2 + d2-check-v48 (3f32e41a), Council disposition 09:40Z: CHANGES. v48 is NOT cleared yet. Carries continue on the cleared v46.
IDENTITY:
- All 8 shas MATCH: lint.go 4909b2c6, main.go e16201fc, lint_test.go 28cacbfb, go.mod, exceptions.tsv 47e3325b, mutate.sh d619e28f, v48 3f32e41a, and the binary e28c9fce.
- v46 to v48 adds a header line plus 16 lines, and removes nothing.
- REPRODUCIBLE: two -trimpath builds with go1.27.0 both give e28c9fce, which equals the pin at v48:221. go version -m shows -trimpath=true, and the binary contains no host paths.
R1 MET: v48:225-233 copies the binary into the run dir (mode 500), hashes that copy, runs that copy, and requires exit 0 plus exactly one PASS line and one verdict line.
P3 on R1:
- (a) a same-UID swap is still possible between the hash and the exec;
- (b) the result of cp && chmod is unchecked. On macOS, cp onto an existing 0500 file fails, so a re-run into the same $O would hash and run the stale copy. That still fails closed, but the message misleads. Do rm -f first, then check cp's exit;
- (c) the lint inherits GIT_DIR, GIT_OBJECT_DIRECTORY and PATH. Run it under env -i, as the governance step does.
R2 NOT MET: all 22 earlier variants are now refused, plus CRLF, .MARKDOWN, .mdx and .txt. But the lexical region scan still passes VALID YAML whose parsed ledger has SHIPPED and a literal progress path (exit 0 in fixtures; the YAML meaning is reasoned from the spec):
- (1) an anchor or alias defined before the key: "items: &I [...]" then "ledger: *I"; "st: &s SHIPPED" then "state: *s"; a "<<: *d" merge. The region starts at the ledger-key line (lint.go:270-276, 286);
- (2) an explicit key, "? ledger" (lint.go:262);
- (3) an escaped key, "l\x65dger". The key is matched before unescaping (:262, :271);
- (4) an INDENTED --- or ... inside a block or plain multi-line scalar ends the region early. strings.TrimSpace at lint.go:281 is the cause, and the mutant that drops the trim survives;
- (5) a YAML double-quoted escaped line break: "prog\<newline> ress" and "SHIP\<newline> PED" join into one word, but yamlUnescape turns the backslash into "/" (:234).
Fix (Council's agent tested this sketch):
- start the region at the START OF THE FILE;
- end it only at a column-0 --- or ...;
- delete backslash-newline-plus-indent before matching.
That closes (1), (4) and (5), the suite still passes, and all 22 variants stay refused. For (2) and (3), find the key after unescaping, and accept the "?" key form.
P2:
- A SOW over 4 MiB skips rule 4 with no finding (main.go:182). In d2 that needs a SIZE_EXCEPTIONS or PERMITTED_MODS grant, and the reviewer would not know rule 4 was skipped. Records main already has 22 text files over 4 MiB. Refuse rule-4 skipping, or report it as a finding.
- Shell-level spellings pass: progres[s]/, prog*/, pro''gress, an unquoted pro\gress, "cd .../s && cat progress", find -path '*progress*'. That is the limit of a lexical scan. Either label rule 4 "lexical, partial" in its header, or fold quotes and backslashes out and refuse globs that touch a progress segment.
- P2-b is PARTLY met. These still pass rule 2: U+200E, U+200F, U+061C, U+00AD and U+E0001, and stripInvisible has the same gaps (lint.go:101-114, :147). The BOM guard is untested (its mutant survives). Fix the CLASS: unicode.Cf plus Cc plus Zl and Zp.
- P2-e is NOT met as claimed. mutate.sh lines 30 (M16) and 34 (M20) do not compile ("declared and not used"), and mutate.sh:12 counts any go test failure as killed, so both are invalid kills. Council's own valid versions of those guards are killed (lint_test.go:62, :205). Count only assertion failures.
MET: P2-a (case fold for the class and the twin check); P2-c (7 columns, real dates, expired list refused whole, mode bound, rules 3 and 5 and the twin check kept, sha pin, cap 11, CRLF refused); P2-d (distinct markers, strconv.Quote paths; an injection test printed escaped).
TWIN CHECK: your answer is right. It compares the head tree, and reporting only changed paths is correct. P3: ToLower is not Unicode normalisation (NFC and NFD twins), and directory-only twins are not flagged. Make the project and stream segments ASCII.
REAL COST: on records main 2683f5d4 (local ref, not fetched), 5 of 4,333 SOW-named files would be refused if carried, all false positives from status lists such as "HELD/FINDING/PROGRESS/..." and "progress ticks": BOARD-SWEEP-SOW-1, comic-slides-bubbles-SOW-25, FONT-INFRA-SOW-03, quackverse-repo-hygiene-SOW-43 and open-questions-schema-SOW-4. With the sketch fix the count is 6. That is acceptable fail-closed, since a revision is a new file. Name the refusing LINE NUMBER, not the text.
MUTANTS (Council's own, 93): 66 KILLED by named assertions. Real test gaps that survived:
- expiry before created, the created date, the CR guard;
- GIT_NO_REPLACE_OBJECTS;
- the '.', empty, leading '/', backslash and NUL segments;
- the BOM;
- github_pat, xox and bare sk- secrets;
- double-decode;
- the trim (that is evasion 4);
- a quoted ledger key;
- the path secret scan on non-100644 files;
- the head-revision check.
INTERIM, for the Architect: v48 only ADDS a step on top of cleared v46 and cannot weaken it. If you want the lint running now, Council can clear v48 as an INTERIM additive gate, with rule 4 labelled "lexical, partial" in its output, while v3 fixes the above. Council does not recommend this, but it is safe as additive. Say if you want it.
NOT RUN: d2-check-v48.sh, mutate.sh, any YAML parser, a git fetch of records, and the NFC/NFD case.
