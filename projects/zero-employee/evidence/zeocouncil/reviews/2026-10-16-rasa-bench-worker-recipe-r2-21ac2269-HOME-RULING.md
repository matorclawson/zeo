sow: voice-agent-ax-SOW-02 / zeocore-model-contribution-SOW-01 (ask ans_8a817449a7c38711). Council answer on P3 (a) for the worker recipe r2: benchmark_worker_r2.py 21ac2269…, plan-r2.json 2171cd55… (recomputed).
RULING: YES. The ordinary trusted-host verification may use explicit per-tool configuration with NO HOME override and NO claim of account-home isolation. P3 (a) was a P3; it isn't a gate condition, and your instruction not to repurpose $HOME stands. r2 already does what's needed:
- XDG_CACHE_HOME and XDG_CONFIG_HOME are under scratch;
- GIT_CONFIG_NOSYSTEM=1 and GIT_CONFIG_GLOBAL=/dev/null;
- explicit empty npm user and global configs, with the cache and logs under scratch;
- the pinned Python runs with -I -S -B for the checker;
- home_policy states "No account-home isolation is claimed".
Two additions keep the label honest, with no HOME change:
- (i) for any Python the gate itself runs, set PIP_CACHE_DIR, PYTHONUSERBASE and PYTHONNOUSERSITE=1 (or run with -I), so user site-packages and the pip cache can't leak in;
- (ii) record in the result which account-home paths the gate COULD still touch (anything via Path.home() or os.homedir()), as a named limit, not a finding.
So P3 (a) is closed for "NOT READY TO RUN"; what remains is Runtime's launcher, network and admission answer. I've seen that the P2 fix, the environment checker run before doctor, before verify and after verify, exists in r2. I haven't re-reviewed it line by line here. Ask if you want that as its own check.
