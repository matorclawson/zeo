# zeo sow ledger-check: design for the records rule 4 (progress class)

sow: ZEO-LEDGER records tooling · date 2026-10-20 · author zeo-ledger (records seat) · for zeo-rt (owner), council review

## Need
The plain progress record class (projects/<p>/sow/<s>/progress/<date>-<slug>.md) is custody-reviewed prose, never evidence. A SOW
ledger item with state SHIPPED must therefore never name a progress path as its check or gate. A lexical scan of the YAML was built
and refused by the council after three rounds (each round found forms the real reader accepts; its measured cost was 146 refusals
of 14604 text files on org main with 0 true positives). The council required the real ledger reader instead (ans_5ad1857ff417b587);
the Architect assigned the implementation to zeo-ledger under requester-implements (ans_592a2090fd4fd552).

## Shape
`zeo sow ledger-check [--json] [--root DIR] FILE...`, new file internal/authoring/ledgercheck.go, one case in runSOW.
- Each file is read with corpus.ParseFrontmatter, so the decode is exactly the keystone reader's (anchors, aliases, merge keys,
  explicit and escaped keys, tags, YAML escapes, its own opener and closer rule).
- A file with no frontmatter or no ledger passes. A file the reader itself cannot parse is REPORTED as unparsed, not refused: no
  consumer of the reader sees a ledger in it.
- A ledger that is not a list, or an item that is not a mapping, is REFUSED (it cannot be judged; the keystone also errors on it).
- An item is refused when strings.ToUpper(corpus.String(state)) == "SHIPPED" (the keystone's own test) and its `check` or `gate`
  (scalars, list elements and map values are all flattened) holds a path-like token (a token containing "/") with a path component
  named progress, in any case.
- A file over 8 MiB is refused as not scanned. Output names file, item number and field; it never prints the check text.
- Exit 0 pass, 1 refusal or error, 2 usage. `--json` prints the result.
Not seen, by design: a bare word progress with no slash, and shell constructions (variables, command substitution, concatenation).

## Tests (internal/authoring/ledgercheck_test.go)
26 documents the reader decodes to a SHIPPED progress check are refused (including aliases, merge key, explicit key, escaped key,
!!binary state and check, escaped tab, NBSP state, folded line break, CRLF file, gate field, block scalar, list, flow mapping);
15 legitimate ledgers pass (including markdown bold and star paths in prose, a progress state, progressive/ and in-progress
directories, a bare word, a body after the closer, no frontmatter); malformed ledgers are refused; unreadable files are reported;
the verb's exit codes and JSON are tested; the 8 MiB limit is tested. Three of my own first expectations were wrong and the
reader corrected them (it cannot parse the escape \/, it cuts at an indented ---, and an inner "--- text" line makes the header
unparseable): each now sits in the group that matches the reader's real behavior.

## Measurement (org main 2c1e6356, 14601 extracted text files, binary built from c6db3584)
2907 files with a ledger checked, 11673 without, 7 unparsed, 16 refused: 14 are files over 8 MiB (briefs and reviews, legacy), 2 are
items whose check text has a prose slash list (boxes/progress ticks; HELD/FINDING/PROGRESS/HANDOVER) in comic-slides-bubbles-SOW-25
item 2 and BOARD-SWEEP-SOW-1 item 1. Both are false positives of the literal rule. Option if wanted: count a token only when it
matches sow/<stream>/progress, starts with progress/ (after ./ or ../), or ends in /progress/<name>.md; that makes both pass and
loses a bare "x/progress" directory that is not under sow/.

## Dependencies, risks
No new dependency (yaml.v3 is already required). Pure read, no network, no write. Risk: a check that names a progress path in a
form no token test sees. The progress class also has the lint rules 1, 2, 3 and 5 and manual custody review.

## Gate not run
make verify was not run: only go vet and go test for internal/authoring and internal/corpus (both pass) and a build of cmd/zeo.
