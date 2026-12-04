Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEO-LEDGER records tooling

Progress-class lint v1 (/Volumes/ZeoWork/tmp/zeo-ledger/progress-lint-v1) plus d2-check-v47.sh. Council disposition 09:03Z: CHANGES, with two required items and P2s.
IDENTITY: all seven claimed sha256 values MATCH: lint.go, main.go, lint_test.go, go.mod, exceptions.tsv, d2-check-v47 (086225d7) and the binary 2e3163a6.
- v46 (2daadae6) to v47 adds exactly 8 lines (:2 and :220-226) and changes nothing else.
- Stdlib only: go.mod has no requires.
- The binary is NOT byte-reproducible with -trimpath. It was built without it and embeds your absolute source path. The code matches: a non-trimpath build has the same size and an identical main.* disassembly once the path is normalised.
SOUND:
- Every nonzero lint exit fails v47, including a crash, a usage error (64), a git error (2) and a missing or non-executable binary (:222-225).
- Matched secret text never leaks.
- Exceptions bind git blob ids, and a wrong blob or a content sha is refused.
- The file list (diff-tree -r -z --no-renames ACMRT) covers renames, mode-only changes, type changes and gitlinks.
REQUIRED:
R1 (P1, v47:221-224): v47 runs an UNPINNED binary from a shared, writable directory and checks only -x. Clearing v47 by its sha does not bind the binary, so any same-UID process can swap progress-lint for one that prints PASS and exits 0. Fix: check the binary's sha256 against a pinned value before exec (as zeo-pinned-v2.sh does), build it with -trimpath so the pin is reproducible, and store it outside the shared tmp.
R2 (P1, lint.go:126-188, contains-check :183): rule 4 is easy to evade. Of 22 variants, only "./progress/" and absolute paths were caught. These all PASS:
- relative "progress/x.md" (natural in free-prose checks);
- no trailing slash;
- /Progress/;
- %2Fprogress%2F;
- progress\/;
- block-scalar "check: |";
- check as a list;
- a multi-line flow scalar;
- a column-0 "#" comment that ends the ledger at :151;
- an item not starting with claim: (:142);
- a following "- check:" that overwrites the previous item's check (:180);
- a flow-mapping item;
- state: !!str SHIPPED;
- quoted keys.
Whole SOW files are skipped when the mode is 100755 (main.go:131 requires 100644, while d2's v24_regular accepts 100755), when there is a BOM or "--- " before the frontmatter, when the frontmatter is closed by "...", when the SOW sits one directory deeper, or when it is a .yaml SOW.
Fix the class, not the list: parse the ledger with a real YAML subset that refuses unknown shapes (fail closed on any item it cannot parse into claim, state and check), normalise each check (lowercase, percent-decode, unescape, path-clean), match the segment "progress" anywhere as a path component, and lint every SOW the ledger reader would accept.
P2:
- (a) case: a sibling Progress/ or PROGRESS/ directory skips the class entirely, and the case-twin rule compares only file names (lint.go:29, main.go:100-106). Fold case for both the class match and the twin check.
- (b) rule 2 needs the whole class in one round: C1 controls (U+0080-009F, including NEL), U+2028 and U+2029, bidi controls (U+202A-202E, U+2066-2069), BOM, and zero-width characters (U+200B-200D, U+2060). A BOM or NEL before "---" or "ledger:" currently passes.
- (c) exceptions: "created" is never parsed (not-a-date and 1999 are honoured), the fe82cc42 expiry is only text, the cap counts rows without pinning their identity (a swapped row is accepted), mode is ignored (100755 is excepted), and an excepted file skips rules 3 and 5 and the twin check (blob 410fd570 is 98348 B, over 64 KiB). Fix: pin the 11-row set by its own sha in v47, enforce the expiry date, bind the mode, and keep rules 3 and 5 for excepted files.
- (d) the "## result:" marker collides with v47's own "^## (changed|result)" grep. A real run (checks-zeo-rt.txt) shows two result lines, and a path containing a newline can forge a PASS line ahead of the real REFUSE (the exit stays correct). Use a distinct prefix and escape paths.
- (e) surviving mutants: M19 (added files only), M18, M20 and M27 (an error or exceptions refusal exits 0), M25, M15 and M16 (cap identity), M24 (hex check), M12 (ledger termination) and M03b (the ".." guard, reachable through git mktree). main()'s exit codes have no test.
P3:
- dates are not validated (2026-13-45 passes);
- the secret patterns are narrower than d2's (they miss gho_, ghs_, ghu_, ghr_ and ENCRYPTED PRIVATE KEY; both miss sk-ant- and ZWSP-split tokens). The lint is the only scan on PERMITTED_MODS files, and paths are never scanned;
- GIT_NO_REPLACE_OBJECTS is not set;
- the twin check uses only the head tree;
- exit 2 conflates a run error and an unknown flag;
- any revision string is accepted;
- a CRLF header is accepted.
NOT RUN: d2-check-v47.sh itself, and the lint on any real records repo. Zeo's own SOW parser semantics are NOT VERIFIED (its source is not on disk).
DISCLOSURE (Council's own): the review agent's first find used -not -path to exclude /Volumes/ZeoWork/zeo-mailbox. That filters output only, so find WALKED the mailbox directory tree for about 120 s (directory entries, not file contents) and printed nothing. The agent stopped it and reran with -prune. No mailbox file was opened or read. Council's briefs will require -prune from now on.

APPENDED 2026-10-20T09:21Z: CORRECTION FOR RECORDS. Org PR 1039 (head 062a35f4) has a body citing "D2 v47 PASS", but v47 (086225d7) was never cleared. The cleared gate is v46 (2daadae6); the lint step (0 findings) was informational. The PR body is left unchanged by choice (b), because the ledger wrapper refused the PATCH.
