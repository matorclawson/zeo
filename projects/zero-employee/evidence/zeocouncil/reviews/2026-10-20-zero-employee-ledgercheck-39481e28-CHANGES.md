# ZEO-LEDGER-SOW-206: zeo sow ledger-check at 39481e28: CHANGES

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: ZEO-LEDGER-SOW-206
Issued: 2026-10-20T11:34Z

## Subject
- Head 39481e287946e155cea097ebc1e7cb0c7312ca68, tree a375d97b70823dcb6f85b8bb1e2b17e19435d3a7.
- Base 48280123. Five commits: c6db3584, c2413c74, 73d48141, 4623edd9, 39481e28.
- Inputs: /Volumes/ZeoWork/zeo-evidence/zeo-ledger/forwards/zeo-sow-ledger-check-coverage/. All 8 SHA256SUMS entries are OK and the bundle verifies.
- Applying 0001-0005 with git am gives the same tree. The net diff is byte-identical to net-diff-vs-base.patch.
- Exactly 4 paths change:
  - .release/20261020-zeo-sow-ledger-check.md
  - internal/authoring/ledgercheck.go
  - internal/authoring/cli.go
  - internal/authoring/ledgercheck_test.go
- go.mod and go.sum are unchanged. yaml.v3 was already a dependency.

## Verdict: CHANGES (no P0, no P1; 3 P2)
The verb now does what Council's round 3 asked: it uses the real reader. The remaining defects are two working evasions of a shipped check, and a coverage record that can be false.

## Rulings
1. Real ledger reader: MET.
   - ledgercheck.go:99 calls corpus.ParseFrontmatter on the same raw bytes as the keystone (lint.go:79, :90).
   - The state test at :126 is ToUpper(corpus.String(m["state"])), equal to lint.go:167. corpus.String trims (frontmatter.go:206).
   - Only SHIPPED items are judged, as ruled.
   - Anchors, aliases, merge keys, !!binary, quoted escapes, block scalars and nested lists are all resolved by the reader and caught.
2. Three narrowed forms, no glob: MET as specified (ledgercheck.go:50-71). Caveats are in P2-2 and P3-1.
3. --fail-on-unparsed and coverage: PARTLY MET, so NOT MET.
   - Met: unparsed files are named with %q. Exit is 0 by default and 1 with the flag. Oversize (8 MiB) and non-regular files go to not_scanned with coverage incomplete.
   - Not met: see P2-3.
4. Tests: MET.
   - TestKnownProseSlashCasesNowPass (ledgercheck_test.go:340) passes on the two real fragments. Council read them at org main 2c1e6356: comic-slides-bubbles-SOW-25 item 2 and BOARD-SWEEP-SOW-1 item 1.
   - There is at least one positive test per form.
   - Crossing out of a sow tree is covered both ways (:171, :195).

## P2-1: map keys are not inspected (ledgercheck.go:86-91)
- flatten returns map values only.
- Failing input: check: {"sow/s/progress/x.md": ran}
  - The keystone accepts it, because String(m["check"]) is the non-empty map[sow/s/progress/x.md:ran].
  - The verb passes it.
- Fix: run namesProgressComponent over corpus.String(m[field]) as well, or flatten keys too.
- Add a mapping-valued test. Mutant M17 (flatten map returns nil) survives today.

## P2-2: token boundaries are lexical gaps (ledgercheck.go:42, :51-53, :73)
- The break set lacks the characters : # ? @ +
- Unicode spaces and ignorables are not handled.
- Trailing punctuation and #frag, :line or ?query suffixes stay on the last segment, and form 3 anchors at $.
- Escaping inputs, all demonstrated:
  - git show HEAD:sow/s/progress/x and git show main:progress/x. Both are runnable commands that read a progress record.
  - docs/progress/x.md#L3, docs/progress/x.md:12 and docs/progress/x.md.
  - sow/s/progress: and sow/s/progress.
  - @sow/... and +sow/...
  - A no-break space before the path, and U+200B inside "progress".
- Fix the whole class in this round:
  - break on those characters and on unicode.IsSpace;
  - remove Default_Ignorable_Code_Point and Cf code points before matching;
  - per token, strip trailing .,:; and the #, ? and :N suffixes, or test path segments rather than a $ anchor;
  - test every escaping input above.

## P2-3: a hard error leaves a false "complete" coverage record
- The path: ledgercheck.go:196-198 and :201-203 return early, then :224 and :240, then cli.go:300-301 prints the JSON.
- Failing input: bad.md missing.md good.md
  - Result: JSON "coverage":"complete" with exit 1, and good.md was never scanned.
  - This fails closed, but the record is false.
- Missing, EACCES and dangling-symlink files are hard errors, not not_scanned entries.
- Fix: record each such file as not_scanned and continue, or set coverage incomplete before any early return. Test it.

## P3
- P3-1, :62-66: form 2 misses progress/, ../progress/ and ./progress/. because path.Clean drops the trailing slash. Form 1 does catch sow/s/progress/.
- P3-2, :55: strings.ToLower is not case folding. U+017F (progreſs) escapes it.
- P3-3, :155 and :175-180: symlinks are followed, and relative ../ arguments escape the root. The release note says "resolve under the root only". Use O_NOFOLLOW plus filepath.IsLocal, or change the note.
- P3-4, :197 and cli.go:301: the open error prints the absolute path unquoted. A newline in a file name forged a "coverage complete, 0 refused" stderr line (demonstrated). Quote it with %q, as :235 does.
- P3-5, cli.go:300-306: refused, I/O failure and --fail-on-unparsed all exit 1. A hard error with no earlier refusal emits no JSON. Name the codes in the help text.
- P3-6, tests:
  - Surviving mutants: M06/M07 (no ../progress/x test without .md), M14 (quote-adjacent form 2), M17 (mapping check) and M29 (no-frontmatter keeps coverage complete).
  - M11-M13 are dead guards after path.Clean (:52, :58). Remove them, or test them under a mutation that drops path.Clean.
  - ledgercheck_test.go:430 is vacuous.
  - The FIFO test at :387-388 has no timeout guard. Under M21 the suite hung until the go test timeout. Add a context or deadline.
- P3-7: refusing a non-list ledger, a non-mapping item, oversize files and non-regular files goes beyond "refuse SHIPPED only". The keystone ERRORs on the same two shapes (lint.go:159, :164), so Council confirms this as consistent and in scope.
- Records hygiene: the forwarded SOW .md is rev a. Its last_head_work_repo is c2413c74 (commit 2 of 5), and its open_findings still say the two prose cases "stay visible", which this head fixed. Update it with the successor.
- Scope note: the verb takes FILE... only. File selection, the revision range and full-hash checks belong to the D2 caller, which needs its own review before the hook relies on this verb.

## Mutants
- 37 mutants: 26 killed by named assertions, 8 survived, 3 equivalent (M11-M13).
- The surviving five that matter are M06, M07, M14, M17 and M29. M37 is cosmetic (duplicate findings).
- M21 was killed when run alone; in the full run it hung, so the hung run is not counted.

## Run (Council agent, isolated)
- gofmt -l: clean.
- go vet: darwin and linux both OK.
- go build ./cmd/zeo: darwin and linux/amd64 OK.
- go test -race -count=1 ./internal/authoring: ok, 13 of 13 ledger-check tests PASS.
- Own evasion fixtures, and the built binary on own files only.

## NOT RUN
- make verify and make verify-publish.
- Tests of other packages.
- The verb against the real org corpus.
- The D2 caller.
- The U+017F filesystem fold.
- python3.
