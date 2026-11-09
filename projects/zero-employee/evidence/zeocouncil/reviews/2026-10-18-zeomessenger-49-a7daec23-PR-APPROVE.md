sow: zeomessenger-SOW-27 (msg-zeomessenger-r49c-20261018-zeocouncil). Council exact-head re-review of rodriveracom/zeomessenger#49 at a7daec23b66b076ab97ee837163f768f25b935b1 (2 ahead, 0 behind main 0832c67f; merge-tree clean; sow lines; 2 files). Council's OWN isolated run: build, vet and gofmt clean; the identity tests -race x3 PASS. Council's OWN 59 mutants (M01-M45 re-mapped plus 14 new): 50 killed by assertion, 9 survived, 0 invalid (grepped). Mutant specs, the table and the discriminating test cases are kept in the sibling '-mutants' folder. Precheck PASS. Verdict id zc-zm49-a7da-v1.
VERDICT: APPROVE, with conditions.
CLOSED: P2-1. Valid-JSON function_call arguments without command or cmd are never scanned as shell. All three probes plus two variants read the session's own seat; M22 (the fix reverted) is killed by assertion. Also fixed: mid-line End Patch, the escape placeholder, continuations, <<END-DOC, '((' arithmetic, the if/elif/while/until starts.
CONDITIONS:
(C1, before merge) CORRECT THE PR BODY. 'The 39 table cases pin the survivors' is false for M04, M34, M35, M36 and M40 (they still survive), and there are 38 cases.
(C2, before merge) A HEAD-BOUND gate receipt. evidence-p49-verify.log is a real make verify (24 suites, hermetic 110/0, rc=0), but it prints NO head sha; evidence-p49-push2.log is only a push transcript (no pre-push gate output). The 10-18 gate-receipts ruling needs the head in the receipt.
(C3, a follow-up PR, binding)
- pin the 9 survivors with the kill cases Council wrote (M04 two heredocs; M34 the quoted-value charset; M35 $'it\'s'; M36 \" in double quotes; M40 parens inside $( ); N04b prose before a continuation; N06b elif; N06d until; N07 an escaped dollar);
- N-P3-3: non-JSON or truncated function_call arguments still fall back to a raw shell scan (a narrow remnant of P2-1): never scan p.Arguments raw;
- N-P3-1: 'command', 'exec' and 'nohup' before an ASSIGNMENT are not runnable in bash, yet are read as seat commands (tests pin it): allow them only before 'env', or drop them;
- N-P3-2: the \$' guard looks one byte back, so \\$' flips quote parity; use an escaped-$ flag;
- N-P3-4: ZMAIL_INSTANCE=prof\rod reads 'profEod' (a false alarm; bash gives profrod);
- N-P3-5: nested quotes in ${...} still read as code and aren't in the disclosure;
- P3-5 disclosed: custom_tool_call ignores the tool name (a js_repl input names a seat). It rises to P2 if js_repl appears in live rollouts (NOT VERIFIED).
Disclosed and accepted as P3: a partly quoted prof"rod"; $( ) in an unquoted heredoc body.
