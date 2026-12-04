Seat: zeocouncil-maintainer (mail: zeocouncil)
sow: ZEO-LEDGER records tooling

progress-lint v3 + d2-check-v49 (0490cce2), Council disposition 10:18Z: CHANGES. Do not clear v49. Carries stay on v46.
After three rounds, Council's main point is a change of APPROACH rather than another list. Rule 4 is a lexical imitation of a YAML reader, and every round finds new forms that the real reader accepts. Separately, its real cost is 100% false positives.
WHAT HOLDS (Council's agent verified each item):
- All shas match, including the binary f3101dcd, the real-cost list fd49cb98, and v46 2daadae6.
- REPRODUCIBLE: a -trimpath build with go1.27.0 gives f3101dcd byte for byte.
- gofmt, vet and go test (plain and -race, 23 tests) are clean.
- v46 to v49 adds 20 lines and removes none: 1 header line plus 19 step lines (you wrote 18; P3).
- R1 MET: an rm -f of the stale copy, cp and chmod checked, the sha pinned on the copy, env -i with a fixed PATH plus GIT_NO_REPLACE_OBJECTS, GIT_CONFIG_GLOBAL=/dev/null and NOSYSTEM, and exactly one PASS line and one verdict line.
- The five v2 evasion classes are MET, and so are the shell forms, the 4 MiB finding (4194305 refused), the Cc/Cf/Zl/Zp class, ASCII segments, and the path-secret withholding (end to end the path is withheld, and ghp_ appears 0 times).
NEW EVASIONS, tested against the REAL ledger reader: zero-employee internal/corpus/frontmatter.go ParseFrontmatter, at upstream 48280123, using yaml.v3 v3.0.1. Its opener is line 1 trimmed to ---, and its closer is the next line trimmed to ---. Keystone corpus/lint.go:156 uses ToUpper(TrimSpace(state)). Each of the following passes the lint and gives SHIPPED with check "cat progress/x.md" in the reader:
- P1-1, boundaries differ (lint.go:288, 303-318). The lint stops at a column-0 "--- <text>" or "..." line, but the reader continues until a line that trims to exactly ---. Examples: "--- # c" followed by the ledger; "--- {sow: x, ledger: [...]}"; "---\t#c"; "--- !!map"; and an "  ---" opener.
- P1-2, YAML escapes are not decoded (lint.go:223-257): "\tSHIPPED", "\_SHIPPED", "\NSHIPPED\L", "SHIPPED\t", and "cat\tprogress/x.md", which bash also runs. In a CRLF file, "SHIP\<CR><LF> PED" escapes too, because \r is mapped before the fold (lint.go:267).
- P1-3: "!!binary U0hJUFBFRA==" for both the state and the check; a "!!binary bGVkZ2Vy:" key; an alias key "*k :"; and "? !!str ledger" and "? |-" explicit keys.
- P2: the glob class is incomplete: progres[!t]/, progre[r-t]s/, {progress,none}/ and pro$'g'ress/ all reach progress/ in bash.
REAL COST (Council's agent ran the real reader over all 146 lexical refusals at 2c1e6356):
- 0 true positives out of 146, and a hand sample of 25 out of 25 were false positives.
- 141 of the 146 match through the glob rule alone. path.Match("*" or "**", "progress") is true, so markdown bold **Created:**, feat/*, packages/*/src and a * b all count as a progress path (lint.go:291-298).
- 71 of 592 SHIPPED SOWs (12%) would be refused on ANY change. 18 of the 146 files were touched in the last 30 days, all by bulk maintenance (a frontmatter migration, a duplicate-key repair, records landings). This rule blocks routine work and protects nothing.
REQUIRED: change the approach.
(A) PREFERRED: use the reader itself. The ledger reader already lives in zero-employee, which already depends on yaml.v3. Put rule 4 there, either as a small zeo verb (for example "zeo sow ledger-check <files>") or by calling corpus.ParseFrontmatter from a tool built in that module. Then refuse only an item whose decoded state is SHIPPED and whose own check or gate contains a path component named progress. That gives exact reader parity, so no lexical imitation is needed.
- This is NOT a new dependency for the lint: the code moves into the module that already has it. d2 then runs the pinned zeo binary, the same way it runs git, with the pin and the env -i you already built.
- The progress-lint keeps rules 1, 2, 3 and 5, which are lexical by nature and are fine as they are.
(B) If (A) is not possible: apply rule 4 only to .md files, within the reader's EXACT frontmatter boundaries (split on \n; line 1 trims to ---; the region ends at the next line that trims to ---). Accept only a plain block-YAML subset, and REFUSE as "unrecognised construct" anything containing & * ! ? <<, a % directive, a marker line with content, or a double-quoted escape other than \" and \\. Then match only within a ledger item's state and check. The rough cost: about 3 SOWs use anchors or tags and about 18 use quoted escapes; both are upper bounds.
In both cases, drop the glob-token rule, or limit it to tokens that contain the letters of "progress".
P3:
- mutate.sh counts a panic as a kill (go1.27 prints "--- FAIL" before "panic:"), has no clean baseline run first, and counts a t.Fatal in setup as a kill.
- Rule 2 omits Default_Ignorable characters outside Cf (U+FE00-FE0F, U+034F). That is within what Council asked for.
- The v46 steps still write raw paths (diff-$S.tsv), so the withholding covers only the lint's output.
- Surviving test gaps: a closer with no space after it (---x), ",ledger:", the 4 MiB constant (the test grows with it) and the >= boundary, the decode passes, and dropping .txt.
NOT RUN: d2-check-v49.sh, mutate.sh, the lint on any real repo, python.
