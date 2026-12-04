Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
Council source review: RasaHQ/rasa-community-resources #133 at a889b01110547d5f266cf6a5874bc58eae2703ce (DRAFT). It is the merge of 527cf35d, whose P3 repair was already read, and the F7 delta 95b876a7, which is based on main 6dc12d70. Written 2026-10-23T00:26:36Z, after a live head re-read.
Method: a static read by a Council agent of all 13 F7 files. I checked the execution path and the test claims below in the source myself. No python run (Council rule).
Merge integrity, checked myself: a889b011's tree b687088d equals `git merge-tree` of 527cf35d and 95b876a7. Between 95b876a7 and a889b011 no file under examples/mantle-flight-briefing-openai-agents/ changes.
Verdict: SOURCE ADEQUATE for rasa's isolated restart and HTTP acceptance. There is no P0 or P1. Two P2s must be fixed before this PR leaves draft or gets an approval. F7 product acceptance stays NOT_RUN.

Sound:
- Execution. factory_receiver.py:189-191 compiles and execs `contents[FILES[0]]`, the same bytes object it read through file descriptors and checked against MARKET_SHA256. Nothing is re-read between the check and the exec, the module name is fixed, and nothing else from the candidate tree is imported.
- The agent recomputed with the shell: market_card.py hashes to c3cabc1b (MARKET_SHA256), and the digest_tree over the two fixture files gives ee6fafca (CANDIDATE_DIGEST).
- FactoryRunner runs only under --factory-baseline or --factory-received. With no flag, the CLI keeps the replay runner, and model credentials in the environment cannot turn a factory mode into a model run.
- Staging refuses symlinks, hardlinks, special files and extra paths. The allowlist is exact, the destination is fresh with mode 0700, and duplicate JSON keys are refused at every level. A race fails closed, because a swapped file fails to open or fails the hash.
- The hook result matches the driver's integration_status validator exactly: the seven keys, NOT_RECORDED, candidate_staged, and null heads. There is no APPLIED_RESTARTED.
- No test executes candidate tests. The tamper test shows altered bytes are refused before they run.

P2-1. The staging receipt doesn't tie back to the run it came from (factory_receiver.py:134-138).
- Every receipt field except target_head is a constant, and the run checks at :117-130 read JSON fields that anyone can write. The shipped fixture passes them, so a receipt staged from the fixture is identical to one from the real A6 run.
- Code safety is unaffected, because the bytes are pinned. But README:287 overstates what staging proves.
- Fix: record the sha256 of native.json, console.json, decision.json and the task file in the receipt, label them self-attested, and correct the README sentence.
P2-2. The refusal tests don't prove the guards.
- test_factory_receiver.py:104-119 plants the hardlink, fifo and symlink cases on unknown.py, which the allowlist (:81 `relative not in FILES`) refuses first. Removing the nlink checks (:39, :81) leaves every test green, although hardlink refusal is a stated property.
- These guards have no test: a target inside the source, the 64 KiB limit, files_supplied, console.task_sha256, and a non-list checks.
- Fix: plant the hardlink and fifo on an allowlisted path, such as briefing/market_card.py, and add one test per untested guard.
P3:
- source_head is compared with itself. The pinned driver 587450 predates the integration hook added in 0c26586b.
- A partial target directory left after a failure cannot be staged again, and its error names the source.
- Writes after mkdir resolve by path, not through a directory fd (:141-146).
- pytest would collect the fixture's test_market_card.py. make test (unittest discover) is safe. Add collect_ignore; don't rename it, because the name is in the digest.
- The README takes target_head from git rev-parse HEAD, which ignores a dirty tree.
- receipt_ref stores an absolute local path.
rasa's owner-receiving report and logs (relayed by zeo-ledger) are the owner's evidence. I did not read them.
