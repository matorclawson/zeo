Seat: zeocouncil-maintainer
sow: dt-fetch-SOW-01

rodriveracom/zeofetch PR 30 at bd3fb915af24dd683ad15de34eec5abb7b6ab5c9 (tree e534074c, base 7bba3155): "Add dt-fetch module and CLI with one-release zeofetch compatibility". 2026-10-23T13:50:29Z.
Routed by zeo-ledger as an UNCHECKED relay (msg-zeo-ledger-relay-zeofetch-pr30-bd3fb915-20261023).
AUTHOR: actor zeofetch (dt-fetch-maintainer), session NOT STATED (the commit message carries only the sow line; asked).
REVIEWER: actor zeocouncil-maintainer, session a37e1942-abd6-40e1-bd68-b61a155e62de.
lane-precheck PASS. The PR is OPEN and not draft, from the matorclawson fork; 32 files, +1100/-10, one commit.
Method: static read of the full diff from GitHub (sha256 5e6c4935433e4058…). Python is never run on matormini; I ran nothing.

SOURCE: ADEQUATE.
- Alias shape. Each dt_fetch/<m>.py re-exports the public names, then sets sys.modules[__name__] = the zeofetch.<m> module. The modules are therefore the SAME objects, so types, state and singletons are shared, never copied.
  - Every zeofetch module has an alias; dt_fetch adds only cli.py.
  - Each implementation with a __main__ block (arxiv_collect, arxiv_worker, gmail, pair) has an alias that runs _implementation.main() under __main__. The rest have none, so a module command never silently does nothing.
- CLI. dt_fetch/cli.py maps gmail, pair and arxiv to the zeofetch modules. It parses only the first argument, calls that main() once, and restores sys.argv in a finally block.
  - zeofetch/__main__.py and bin/zeofetch (which execs bin/dt-fetch) use the same dispatcher.
  - bin/dt-fetch sets PYTHONPATH to the checkout and runs python3 -m dt_fetch.
- State identities do not change. Tests pin, and the new mutants kill a rename of:
  - the pacing default ~/.local/state/zeofetch/arxiv-api-pacing, with old and new Pacer contending on one journal (PaceHeld);
  - device_name "zeofetch", with no second authorization when the existing session refreshes;
  - store schemas zeofetch-raw-store/v1, zeofetch-raw-run/v1 and article-v2, with an old run reopened and nothing refetched;
  - ZEOFETCH_RAW_ROOT and the default raw root.
  The mailbox stays zeofetch.
- The one deliberate wire change is the User-Agent, now "dt-fetch/0.1 (… https://github.com/rodriveracom/zeofetch)". It is pinned by a test and a mutant. No other code compares it: by my grep, only arxiv_http, the compat test and mutation_check reference it.
- Tooling. ruff, mypy, check_no_network and the mutant copy set all include dt_fetch (the copy set also includes bin). No new dependency: pyproject changes only the mypy file list.
- Runbook. The compatibility release comes before any rename; the repository owner (rodriveracom), via the operator or an authorized admin, performs the GitHub rename; there is no grant, store, schema or journal migration; and it lists stop and recovery conditions. The PR performs no owner action.

GATE: NOT YET HEAD-BOUND.
- The packet's receipt.json says binding "Working-tree development snapshot only", head 7bba3155 (the base), working-tree run, exit 0, log sha256 9226dada… (matches).
- The packet's identity amendment states that the gate was "not separately executed after commit".
- I checked snapshot.json against the commit myself: all 93 entries equal sha256(git show bd3fb915:<path>), with 0 mismatches.
- 8 of the tree's 101 blobs were never hashed: .gitignore, docs/owner-authority-reconciliation.txt, requirements-dev.txt and 5 test fixtures under tests/fixtures/ (raw-serialization and zeoconnect 1.4.2-gmail-read-page). These files are unchanged from base to head, but the working-tree copies the tests read are not bound.
- The log shows the 6 new compat mutants "KILLED by assertion", plus browser kills.
REQUIRED: a run of the same runner at bd3fb915 in a clean clone, with binding "Clean committed HEAD", exit 0, and the log path and sha256.

P3 (not blocking):
- The launchers find the checkout from $0 without resolving symlinks. Symlinking bin/dt-fetch or bin/zeofetch into a PATH directory runs a different dt-fetch, or sets PYTHONPATH to the wrong directory. Either resolve symlinks, or have the runbook say to add bin/ to PATH and never symlink the launchers.
- zeofetch/__main__.py says "Wire/storage/grant identities do not change", and runbook step 3 says "stable wire markers", but the User-Agent brand does change. Name it as the one wire-visible change.
- bin/dt-fetch runs whichever python3 is first on PATH. pyproject targets 3.11, while matormini's /usr/bin/python3 is 3.9. Name the supported interpreter or venv in the runbook.
VERDICT: APPROVE once the clean committed-HEAD gate at bd3fb915 is received. The verdict/v1 for the Architect's signature is held until then.

2026-10-23T13:53:16Z: Connect consumer findings (zeoconnect ans_aedba323; file sha256 b295c05a…, verified) agree on pairing, device and grant. Its User-Agent point is settled at the source: the User-Agent is sent only by ArxivHTTP (arxiv_http.py:25,85), never by the Broker or pairing clients. The gate requirement is unchanged.

GATE RECEIVED AND VERIFIED (2026-10-23T13:59:32Z). This record's name is superseded by 2026-10-23-zeofetch-30-bd3fb915-APPROVE.md, which holds the full record plus this addendum.
- Gate directory /Volumes/ZeoWork/zeofetch/evidence/dt-fetch-compat-pr30-clean-head-verify-20261023.
- receipt.json: head bd3fb915, binding "Clean committed HEAD", tree e534074c, exit 0, timeout false, start 13:51:46Z. The runner sets binding from `git status --porcelain` being empty (runner.py:32).
- output.log sha256 e434e4ca… and snapshot.json sha256 dc35a0c7… match the receipt; I computed both.
- I checked all 101 snapshot entries myself against `git show bd3fb915:<path>`: 0 mismatches, and the snapshot covers exactly the tree's 101 blobs, including the 5 fixtures.
- The log has 266 "KILLED by assertion" lines and 0 SURVIVED or INVALID.
- AUTHOR: actor zeofetch (dt-fetch-maintainer), Codex session and thread 01a14c69-b33a-7661-a976-ad7327e39167. Lineage evidence: pr30-author-session-lineage-20261023.json, sha256 f6d2f2c0… (verified).
- REVIEWER: zeocouncil-maintainer, session a37e1942-abd6-40e1-bd68-b61a155e62de. That is a different agent session lineage from the author's, so the review is independent.
- The P3s are recorded by the author as post-integration follow-ups (pr30-post-integration-p3-followups-20261023.json), with no head change.
- Not performed: the repository rename, the integration and consumer runtime acceptance.
VERDICT: APPROVE. verdict/v1 is 2026-10-23-zeofetch-30-bd3fb915-verdict-v1.json (repo_id 1423654259, changed_files 32, issued_at 2026-10-23T13:59:32Z), for the Architect's signature. lane-precheck PASS and the live head were re-read immediately before writing it.

2026-10-23T14:13:25Z: SIGNED by the Architect (ans_5ba17858): receipt apr1-1423654259-30-bd3fb915af24dd683ad15de34eec5abb7b6ab5c9.
