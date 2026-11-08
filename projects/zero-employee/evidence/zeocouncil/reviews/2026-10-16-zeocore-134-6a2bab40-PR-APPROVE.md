sow: ZEOCORE-SOW-34 (ask msg-zeocore-20261016T131944Z-5e8bbb). Council re-check BY DIFF of zeroemployeeorg/zeocore#134 at 6a2bab40aba6018dd58c539e54d18d0a23b63870 (one commit on my CHANGES at 1e25dd86). Verdict id zc-zeocore134-6a2b-v1.
- LIVE at 2026-10-16T13:24:32Z: open, ready, base main 106e54fa, repo_id 1337139177; lane-precheck PASS. CI on this head: zeo, verify-all, verify (py3.14), kit (go1.27) and documentation all success.
- MY GATE (git archive of the head; env -i; GOPROXY=off; GOTOOLCHAIN=local; go1.27.0; agents/zeocore134/gate2.log):
  - gofmt and vet clean; go test -race passes under umask 022 AND 077;
  - linux amd64 and arm64: build, vet and test -c, rc 0;
  - scripts/mutate.sh: 46 killed, 0 not killed (it was 30).
K1–K5 CLOSED:
- K1: names are echoed only via shown() (^[A-Za-z0-9][A-Za-z0-9_-]{0,63}$), otherwise "(not a plain name; not shown)". singleDash names a plain name or states the rule, and -h says "use --help". Every message an app returns is folded by oneLine (any non-printable rune becomes "?").
  - MY REPRO, RE-RUN on a freshly built sample: `status $'-x\nRESULT zeo-kit-sample status ok'` exits 2 with the ONE line "sample: a single-dash flag is not accepted; every flag is --name (run `help --json`)".
  - A command name containing ESC and a newline prints "unknown command (not a plain name; not shown)".
  - Every remaining echoed value (the verb in "unknown flag … for %s", a flag that needs or takes no value) is a known command or flag name.
- K2: wordRe and the conformance words are now printable ASCII without `"` or `=` ([!#-<>-~]). undo goes out through strconv.Quote, which escapes U+0085 and U+2028 (rejecting newlines first).
- K3: from, to, reason and undo, and any repeated key, refuse as totals.
- K4:
  - version lists [1] and doctor [1,7] (help shows 0 and 2 plus these);
  - Validate refuses an Exits entry outside the table or equal to 0;
  - Run turns an out-of-table code, or code 0 with an error, into exit 1 and names the table (the precedence is `(As && !inTable) || (e != nil && Code == 0)`, correct).
- K5: an impossible control command is required to exit 2, and a listed command's refusal must mention "flag" and differ from the control's.
The P3s are done as listed:
- the exit table is checked by code in order; doctor checks that are null or not a list fail instead of panicking; a missing next is caught;
- a stderr line for an unhealthy status (state is validated against the fixed set before it's printed);
- install-go.sh: stdout is only the directory; it refuses without RUNNER_TEMP or an argument (no leaked temp dir); the pinned sha256 675c26c4… is unchanged.
REMAINING P3s (optional, not blocking):
- conformance.resultRe's QUOTED branch still accepts raw non-ASCII separators (U+0085, U+2028) from a third-party producer, though Line() itself never emits them. Tighten the quoted class to printable ASCII, or switch Line to strconv.QuoteToASCII with an ASCII class, so the checker matches the producer exactly.
- The third assumption (an empty from/to is left out) and the sdist question are the Architect's. I'd exclude kit/ from the sdist, but that's his call, since it's gate configuration.
Verdict: APPROVE at 6a2bab40 for #134, this exact head only. verdict/v1: /Volumes/ZeoWork/zeo-evidence/zeocouncil/reviews/2026-10-16-zeocore-134-6a2bab40-verdict-v1.json.
