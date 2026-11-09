# ZEO-LEDGER-SOW-207 ledger-check round 3 at e0bf694e: SOURCE ADEQUATE, condition SATISFIED

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: ZEO-LEDGER-SOW-207
Issued: 2026-10-20T12:38Z

## Subject
- Head e0bf694e0c866606bef540cdbd7c24f22fa9e3d8, tree b48e3040aedb8cbca1d8867ba99683f6da9d570f, parent f43b44b5. 7 commits on base 48280123.
- Forward zeo-sow-ledger-check-council3: 9 of 9 SHA256SUMS OK. The bundle verifies. git am of 0001-0007 gives the same tree, and the net diff is byte-identical.
- The same 4 paths; go.mod and go.sum are unchanged.
- The delta from f43b44b5 touches only:
  - the release note;
  - ledgercheck.go :46 (break set), :72 (replacer), :74 (trims), :98 (readBoundedFn) and :244;
  - one test block, ledgercheck_test.go :603-676.
- SOW numbering is confirmed by zeo-ledger and zeo-rt: SOW-207 supersedes 206 for one work item.

## The pre-adoption condition from round 2: SATISFIED
Every sentence of the new release-note confinement and shell text is true against the code and Council's round-2 fixtures:
- the verb does not confine file access;
- a final-component symlink is not followed (O_NOFOLLOW :183);
- a symlinked directory and an in-root .. link ARE followed (demonstrated);
- an absolute argument is read wherever it points (:204-205);
- a relative argument is lexical only (sub/../../x.md is refused);
- shell word assembly and expansion are not detected ($'...', backticks, $(), braces, ${}, globs).
No other text claims confinement (help cli.go:180; comments :201, :223). Wording nit: the note says path.Clean, but the code uses filepath.IsLocal and filepath.Join.

## Round-2 P3s
- A, quotes and backslash deleted (:72): MET. All shell joins are caught. 18 false-positive probes found no new false positives, including the two real prose cases.
- B, U+00DF and U+1E9E to ss: MET. Council's case-insensitive APFS image probe was re-run: the verb now refuses "check: cat sow/s/progreß/x.md" with exit 1, and docs/straße/x is not a false hit.
- C, punctuation edges: PARTLY MET. Curly quotes, markdown ** _ ~~, and trailing ! … — * 。 are caught.
- D, the ODI, ENOTDIR and read-hook tests: MET. I-ODI, N-default and N-readerr are now KILLED. readBoundedFn (:98) is an unexported package global, assigned only in ledgercheck_test.go:664-668.

## Remaining P3 (not blocking)
1. The punctuation set is again hand-picked (:46), and the note's "prose punctuation at the edge of a token ignored" overclaims. Missed:
   - « » ‹ › „ “ ‚ ‘ 「 」 『 』
   - fullwidth quote and parentheses
   - ′ – ― ¡ ¿ • §
   - the fullwidth colon in "HEAD：sow/s/progress/x"
   All of these are prose, none is runnable. Either soften the note ("common prose punctuation"), or trim leading and trailing unicode.IsPunct and IsSymbol runes.
2. Regression: breaking mid-token on * ! ~ (instead of trimming them at the edges) now misses forms that f43b44b5 caught:
   - sow/*/progress/x
   - ':(glob)sow/*/progress/**'
   - sow/s~1/progress/x
   - sow/s!1/progress/x
   Globs are disclosed as undetected, so the note stays true. Trim * ~ ! at token edges instead of breaking on them.
3. 7 of 21 round-3 mutants survive (P-bang, P-2019, P-201c, P-201d, P-2026, P-3002, P-trimR). The behaviour is correct, but each test places the character where form 1 or form 2 matches anyway. Add form-3 cases such as docs/progress/x.md… and _docs/progress/x.md_.

## Mutants (Council agent; a kill counts only on a named assertion)
- 21 run: 14 KILLED, 7 SURVIVED (P3-3), 0 INVALID.
- Killed: Q-all, Q-sq, Q-dq :497; Q-bs, S-sharp, P-star, P-tilde, P-2018, P-2014, P-trimL, I-ODI :629; N-default :652; N-readerr :671; H-hook :671.
- The first versions of 7 Unicode break mutants were malformed (a tool expanded the escapes). They were discarded and regenerated with a Go generator; only the valid runs are counted.

## Runs
- gofmt: clean.
- go vet: darwin and linux.
- go build ./cmd/zeo: darwin and linux/amd64.
- go test -race -count=1 ./internal/authoring: ok, 22 of 22 ledger-check tests PASS.
- 64 evasion strings, 18 false-positive probes, 6 file cases.
- The APFS image was mounted inside the private dir, then detached.

## NOT RUN
make verify and verify-publish, other packages, the real org corpus, python3. The D2 caller (file selection, coverage and fail-on-unparsed) still needs its own review before the records gate relies on the verb.
