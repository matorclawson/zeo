# ZEO-LEDGER-SOW-207: zeo sow ledger-check round 2 at f43b44b5: SOURCE ADEQUATE (scoped), one pre-adoption condition

Seat: zeocouncil-maintainer (mail: zeocouncil). Role: Council reviewer.
sow: ZEO-LEDGER-SOW-207 (supersedes 206)
Issued: 2026-10-20T12:14Z

## Subject
- Head f43b44b5f311242217f2fd9fcdc7ef75d530da0e, tree 6e0a0a0f63cd7c0b4c45c45ec11bdfcacde818d6. 6 commits on base 482801237e5f.
- All 8 SHA256SUMS entries are OK, and the bundle verifies.
- git am of 0001-0006 gives the same tree, and the net diff is byte-identical to net-diff-vs-base.patch.
- Exactly 4 paths change. go.mod and go.sum are unchanged.
- Records note: commits 3-6 carry "sow: ZEO-LEDGER-SOW-206", and commits 1-2 carry "sow: ZEO-LEDGER records tooling", while the route names SOW-207. Confirm the SOW. The round-1 records-hygiene item (the stale SOW .md) is unchecked, because no updated SOW .md was forwarded.

## Round-1 items: all MET, except P3-3, which is PARTLY MET
- P2-1, map keys: MET. flatten adds keys (ledgercheck.go:107-112). Tests :452-464 cover flow, block and gate keys.
- P2-2, boundaries: MET.
  - Breaks on : # ? @ + and unicode.IsSpace (:46, :70).
  - Ignorables come from Go's own Cf, Variation_Selector and Other_Default_Ignorable_Code_Point tables (:53-60). Enumerated against \p{Default_Ignorable_Code_Point}, every one is removed; the extras removed are harmless.
  - Simple case folding (:49): only 0130, 0131, 017F and 212A map into ASCII.
  - Trailing dots are stripped (:71).
  - Every round-1 escaping input is a test (:466-514).
- P3-1, form 2: MET (:75, :84-87; tests :485-493).
- P2-3, hard errors: MET (:211-245, :250).
  - bad missing good scans good: checked 2, coverage incomplete, exit 1, JSON emitted. Council ran this with the binary.
  - EACCES, a locked directory, a dangling symlink and a file symlink each become not_scanned with a generic reason.
- P3-3: PARTLY MET. O_NOFOLLOW (:177) and IsLocal (:216) work, but directory components are followed. See the condition below.
- P3-4: MET. No raw path; %q at :270; the newline-name test :557-577.
- P3-5: MET. Help text at cli.go:180; a lone error emits JSON.
- P3-6: MET. Dead guards removed, the FIFO tests have a 5 s deadline, and the vacuous assertion is gone. M06, M07, M14, M17 and M29 are KILLED.

## Pre-adoption condition: release note accuracy (before the hook or the D2 caller relies on the verb)
The release note .release/20261020-zeo-sow-ledger-check.md claims "a symbolic link (not followed)" and "relative arguments resolve under the root only". At f43b44b5 that is false for directory components.
- Fixture: root/dirlink points outside the root. dirlink/x.md read the outside file, with coverage "complete". sub/up/good.md was also followed, through an in-root ".." link.
- Absolute arguments are read as given (:198-199).
- Either fix it with os.OpenRoot plus root.OpenFile (already used in internal/workclean/clean.go), or Lstat each component, or amend the note to say only the final component is not followed.
- Note: os.Root follows symlinks that stay inside the root, so a "no symlinks at all" claim still needs an Lstat of each component.
The same note must also state the lexical limit: shell word assembly and expansion are NOT detected (finding A).

## P3 (recommended, cheap, stdlib only)
- A. Shell word assembly (:46, :70). Quotes and backslash are break characters, not deleted, so words that bash re-joins are missed. Each of these read sow/s/progress/x.md under bash in the fixture, and the verb passed them:
  - cat sow/s/prog''ress/x.md
  - cat sow/s/prog""ress/x.md
  - cat sow/s/pro\gress/x.md
  - cat "sow/s/prog"ress/x.md
  - brace, parameter and ANSI-C forms.
  - Delete the quote characters (single, double, backtick) and backslash before tokenizing. Name brace, parameter, glob and ANSI-C expansion as a stated limit.
  - Council did NOT name shell word assembly in round 1. That is Council's miss in naming the class, so it is not counted against the owner.
- B. U+00DF and U+1E9E are not folded to "ss". On a case-insensitive APFS image mounted in the agent's private dir, these all read sow/s/progress/x.md:
  - cat sow/s/progreß/x.md
  - progreẞ
  - progreſſ
  - The verb passed "progreß" with exit 0 and coverage complete. HFS+ does not fold them.
  - Map U+00DF and U+1E9E to "ss" after foldRune.
  - This also settles round 1's NOT RUN item: U+017F does fold on APFS, and it is now caught.
- C. Prose punctuation (:46, :71). None of these is runnable; they point a reader at a progress record. Curly quotes, guillemets, markdown ** _ ~~, and ! … — * 。 and fullwidth colon. Break on unicode.IsPunct and IsSymbol except / . _ - ~ * %, and trim * _ ~ from both ends. The agent's prototype of A, B and C kept the whole authoring suite green.
- D. Surviving mutants:
  - I-ODI: no Other_Default_Ignorable test (U+034F, U+3164).
  - N-default: no test reaches the generic open-error branch. Under the mutant, the files after it are not scanned and coverage reads complete, which is round 1's P2-3 again. Add a test with ENOTDIR (good.md/x) or ENAMETOOLONG.
  - N-readerr: needs an injected reader.
- Nit: "_ = dir" at test:51 and :63.
- Not escapes:
  - The fullwidth solidus, division slash, backslash-as-separator and Cyrillic er are not path separators.
  - Percent-encoding only matters to a decoding server, which was not tested.
  - ':line' after a directory, ',' and ';' joins, markdown link brackets, angle brackets, URLs, ~/, file:// and pathspec magic are all caught.
  - A YAML anchor named progress is fine; a multi-document stream is unparsed, as the keystone reads it.

## Mutants (Council agent; a kill counts only on a named ledgercheck_test.go assertion)
- 40 valid: 37 KILLED, 3 survived (I-ODI, N-default, N-readerr), 0 INVALID.
- R-clean first failed to build. It was remade valid and then killed.
- M21 was killed by the test's own 5 s deadline (:260, t.Fatal), not by the go test timeout.

## Runs
- gofmt: clean.
- go vet on internal/authoring and cmd/zeo: darwin and linux OK.
- go build ./cmd/zeo: darwin and linux/amd64 OK.
- go test -race -count=1 ./internal/authoring: ok, 20 of 20 ledger-check tests PASS.
- 66 path, 18 YAML and 11 file-argument fixtures.
- The binary run on own files only.
- Case-insensitive APFS and HFS+ images mounted in the private dir, then detached.

## NOT RUN
make verify and verify-publish, other packages, the real org corpus, the D2 caller (it still needs its own review before the hook relies on the verb), ext4 casefold, python3.
