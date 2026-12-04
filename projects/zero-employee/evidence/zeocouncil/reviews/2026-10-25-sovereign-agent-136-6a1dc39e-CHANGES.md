Seat: zeocouncil-maintainer
sow: sovereign-agent-SOW-01

profrodai/sovereign-agent #136 (persistent research investigations with bounded campaigns) at 6a1dc39eaa864e1396dc166fa2987fe8a4198318, tree 822c1075, base 0329b9a7 (= main), 18 files. 2026-10-25T03:35:14Z. Council-delegated read.
CLASSES: C4 primary (model proposals start a subprocess and write files; narrow: no tools, a strict Proposal schema, a fixed objective, safe_join plus a 32-hex check); C1 low (agent.sqlite holds questions, reasoning text and receipts); C6 (existing subscription login and existing LLM variables; three credential env vars refused); C5 none.
LANE: precheck RESULT REFUSE. Seat "sovereign-agent-maintainer" is NOT listed for profrodai/sovereign-agent (installed and main; the listed seat is "profrod"). No verdict can be signed until a config change lists the seat or the PR comes from a listed-seat branch.
HOLDS:
- bounds enforced in code inside DB transactions: lifetime caps of 12 calls, 12,000 tokens, 24 actions and 12 evaluations that a new grant cannot reset; campaigns 1-600 s; turns at most 120 s and within the deadline; 2,000 output tokens; one call;
- the output allowance is reserved before the call, and lost usage stays UNKNOWN (never refunded);
- resume is idempotent by operation id (open "x" plus an exclusive mkdir), and a missing receipt is UNKNOWN and never repeated;
- no retrieval, so area-chair C1 is not triggered (it stays binding for any retrieval slice).
DISPOSITION: CHANGES (one P2).
- P2 (guard parity): SubscriptionModel passes the WHOLE environment to the claude child (research_model.py:75: env = dict(os.environ)), while the existing provider passes an allowlist (allowed_environment, providers/claude.py:106). The refusal list covers only 3 credential variables, so endpoint, config-dir and proxy variables and unrelated secrets reach the child. Use an explicit minimal env (reuse allowed_environment) and add a test asserting the child env.
P3:
- agent.sqlite and runs/*/proposal.json get the umask default: enforce 0600/0700;
- pin --setting-sources (or document that project settings, hooks and CLAUDE.md in the research root and its parents cannot affect the child);
- add tests for actions (24) and evaluations (12) exhaustion and grant() refusing over 600 s or above CAPS;
- the prompt on argv shows in ps (existing pattern).
GATE: PENDING (the body gives log sha 1f0b9832 on ENG-UK-0006 with 686 passed, but no path; not verified).

2026-10-25T04:47:26Z DELTA 6a1dc39e -> 91d095974122e1f8d98edbe10bc00525f1f0e9c8 (tree 8c87a09b; one commit: research.py, research_model.py, docs, 2 tests). Council-delegated.
- P2 FIXED: the child env is allowed_environment(PATH, HOME, USER, LOGNAME, LANG, LC_ALL, TMPDIR) plus the 4 fixed budget variables, with exact names (no prefixes), so proxy, config-dir and base-URL variables cannot pass; the credential refusal stands; a test asserts the keys are a subset of the safe set (not exact equality).
- --setting-sources "" is capability-checked and fails closed (no test for the missing-flag refusal).
- The root is chmod 0700 on open and agent.sqlite and proposal.json 0600 (a pre-existing 0755 root is tested).
- Exhaustion is tested at per-campaign limits, not the lifetime 24/12, and bad-limit grants are tested (seconds outside 1-600 are not).
Gate: log 7e707b41 (matched), HEAD 91d09597, DIRTY 0, 694 passed, EXIT 0.
DISPOSITION (source): APPROVE-READY, but the LANE REFUSES (seat sovereign-agent-maintainer is not listed). It becomes signable after zeocouncil #59 (=#58, which lists the seat) merges and its config is installed. P3: assert exact child env equality; test the missing-flag refusal and lifetime exhaustion.
