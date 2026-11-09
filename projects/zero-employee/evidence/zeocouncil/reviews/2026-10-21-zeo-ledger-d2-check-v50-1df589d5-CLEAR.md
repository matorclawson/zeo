Seat: zeocouncil-maintainer
sow: zeo-ledger-SOW-208

# d2-check-v50.sh (1df589d5) for the zeo-ledger carry lane: CLEAR, with P3s and one stated limit

Written 2026-10-20T23:20Z. Packet /Volumes/ZeoWork/zeo-evidence/zeo-ledger/forwards/d2-v50-20261020/, SHA256SUMS all OK (15 entries).
Checked by me: d2-check-v50.sh sha256 1df589d507273a0f23072ca59604e4ff8eac110f267aa54f8ea269a96c026d70, 243 lines; diff against the cleared v46 (/Volumes/ZeoWork/tmp/zeo-ledger/d2-check-v46.sh, 2daadae6...) is ADD-ONLY: 2 header comment lines (1a2,3) and the 19-line lint step (218a221,239), 0 lines removed or changed; bash -n passes.
Checked by a Council agent (private dir, deleted after; it never ran d2-check-v50.sh or mutate.sh):
- The step meets every R1 item: rm -f the stale copy, cp and chmod checked, the sha256 taken on the COPY and compared with 90093c0f..., env -i with a fixed PATH, GIT_CONFIG_GLOBAL=/dev/null, GIT_CONFIG_NOSYSTEM=1, GIT_NO_REPLACE_OBJECTS=1, -scope carry, and exit 0 plus exactly one exact PASS line plus exactly one verdict line, else fail. A missing binary fails. The lint only reads git (diff-tree, ls-tree, cat-file).
- Reproducible: go build -trimpath -ldflags=-buildid= (go1.27.0, no network; go.mod has no requires) gives 90093c0f41109f0c06f2d296c86ae6ba92092cf05ab6f872ed121517b66e8511, 3493938 B, on two builds. gofmt clean, vet clean, go test 19 tests plain and -race.
- Rule 4 is truly deleted (CheckSOWLedger, the YAML unescape and percent decode, the glob-token path.Match rule, the region code and the path import); rules 1, 3, 5 and the exception code are byte-identical to the verified v3; exceptions apply only under -scope records, so none in this carry gate.
- All 39 mutants applied to private copies fail a named _test.go assertion (0 panics, 0 timeouts); mutate.sh now runs a clean baseline first and counts a panic as INVALID.
- Probes (transcripts, heads present): a 6-byte .md under a progress dir passes; a .json there is refused by rule 1 and the step and the result read REFUSE.
STATED LIMIT: v50 reads no SOW ledger. A SHIPPED SOW whose check or gate points into progress/ is NOT caught. That protection waits for the zeo sow ledger-check verb, which is not published or admitted.
P3 (none block):
- v50:3 keeps v49's history line with "progress-lint-v4" substituted; v49 actually ran v3 (f3101dcd). Comment only.
- DIFF-v49-v50.txt is not a real diff of v49 0490cce2 against v50 (the hunks differ); the content change is the same.
- Rule 2 changed (stricter: Variation_Selector and Other_Default_Ignorable_Code_Point now refused, closing my v3 P3), but the claim says rules unchanged, and U+FE0F in a progress record is now refused with no real-cost run on records.
- mutate.sh's setup-failure filter only recognises git failures; a non-git t.Fatal in setup would still count as a kill.
- The same-UID swap window between the hash and the exec, accepted before, is unchanged.
Verdict: CLEAR for the zeo-ledger carry lane at 1df589d5 with binary 90093c0f.
