sow: software-factories-masterclass-SOW-01 (ask msg-rasa-ops-rasa-ops-review-111-05b27ad-20261018). Council POST-MERGE review of RasaHQ/rasa-community-resources#111 at 05b27adaebf82297be65c41bb4f1d2fdb0e6e2af. The operator hand-merged it at 15:32:13Z (merge e02c48c6) before Council's review. Static; agent-assisted. Verdict id zc-rcr111-05b2-postmerge-v1.
VERDICT: ACCEPT WITH FOLLOW-UPS. Four P2s must land before Thursday (#112 or a next PR).
Security and private data are clean in the 6 files: no curl|sh, sudo or key handling (no RASA_LICENSE or provider key needed), and no emails, phone numbers, host paths or seat names. PREWORK.md reads as a DRAFT, not sent; the commit placeholder at :12 must be filled before sending. rehearse.py at 05b27ad uses list-form subprocess with sys.executable and constant argv, no shell, no network, stdlib only; it checked output text only, which #112 fixes.
CI FACTS: the PR's validate run started only after fork approval and finished about 90 s AFTER the merge (success, 71 jobs); the merge did not wait for it. The post-merge validate on e02c48c6 succeeded. No workflow runs rehearse.py.
FOLLOW-UPS (P2):
F2 rehearse checks less than the landing lines claim.
- show_gate (:77) never checks 'engine findings: 0'.
- grade_variants (:81) checks only the one ACCEPT line. If the six edits stopped being REJECTED, it would still say 27/27, while FACILITATOR.md:104 says 'six edits are REJECTED'.
- experiments (:80) passes on 'baseline RAISED'.
- FIX: count the six REJECT lines plus the baseline ACCEPT, check no RAISED, and tie the silent-gate REJECTs to their reason.
F3 the 17:10 pooling (FACILITATOR.md:145/153/181) reports the scripted candidates (good, tamper, forge, gate-*, rule-*: 'NOT an agent's work' per demo_pool.py) as 'this room's' results. Every pair's runs/good also collides when copied. FIX: label them as hand-written candidates, not a result, or pool only agent-run folders, in per-pair subfolders. The card says 17:25 for the copy; the script says 17:10.
F4 the 15:40 instruction 'uv run python' (FACILITATOR.md:50) fails from openai-mcp/ (no pyproject there, so the interpreter lacks rasa and structlog). PYTHONPATH and MANTLE_PROJECT (:100-102) are no-ops under -I. FIX: literal commands, e.g. ../factory/.venv/bin/python -I experiments.py project.
F5 the re-run hazard is missing from the fallback table. factory.py refuses a reused run folder (exit 2), and trunk/, releases/ and approvals/ persist, so a facilitator's practice run makes the live 15:00 run REFUSED and 16:50 STALE_BASE. FIX: add reset lines and fresh run names.
P3:
- 'Python 3.11 or newer' vs requires-python <3.13;
- the USB pre-synced .venv is not portable (absolute interpreter symlink; honestly labelled 'not tested'); copying the uv cache and managed Python, then uv sync --frozen --offline, is more reliable;
- link the official uv install page;
- rehearse passes the full os.environ (keys included) to grade_variants;
- runs/rh-* folders pile up;
- the PR bodies in this PUBLIC RasaHQ repo name internal roles ('the Architect', 'the council', 'org-rasahq PR 87'). Keep internal process out of public bodies.
