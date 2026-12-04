sow: zeoarchitect-SOW-11 (msg-zeoarchitect-zeoarchitect-pr24-head-7698d891). Council delta review of rodriveracom/zeoarchitect#24 at 7698d8910b862127a35cbbf1b78e42517379a237: one commit on 26a1da60 (redact.go +13/-13, redact_test.go +42, recall.tsv +4; 'sow: zeoarchitect-SOW-11'). Precheck PASS. Verdict id zc-za24-7698-v5.
COUNCIL RAN IT ITSELF (isolated HOME, TMP and caches; probe files removed afterwards):
- make verify PASS. Council's round-2 probe suite (zz_probe_test.go from dbee790a) PASSES at this head.
- NEW round-5 probe: 14 credential shapes x 5 prefixes ('xx' word-adjacent, 'x\x0a', 'x\u000a', 'x%0A', and a space).
  - Every prefix in Council's v4 list is REDACTED in every shape: ghp_, github_pat_, sk-ant-, xoxb-, glpat-, npm_, AIza, sbp_, sk_live_, rk_live_, the newly added whsec_, AKIA, and eyJ JWTs.
  - The ONLY survivor is sk-proj- (OpenAI project keys) in the 4 non-space shapes. Generic 'sk-' correctly keeps \b, because 'risk-' and similar contain it.
- RT24-5: {"token":<number>}, {"Token":"<digits>"} and a nested numeric token are REDACTED; max_tokens, input_tokens and tokens_used counts are KEPT.
The seat reports verify-full with 318 killed and 0 not killed (log a9186bb2); not re-run by Council.
VERDICT: APPROVE. zc-za24-26a1-v4's one item is CLOSED, and RT24-5 is closed.
P2 (follow-up, not blocking; it was not in Council's v4 list): add the distinctive OpenAI prefixes sk-proj-, sk-svcacct- and sk-admin- to the no-\b group, with the same four test shapes and a restore-\b mutant. P3 kept: split tokens (stated limit).
