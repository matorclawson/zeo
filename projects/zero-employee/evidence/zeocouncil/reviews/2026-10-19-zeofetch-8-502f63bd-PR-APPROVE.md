sow: zeofetch-SOW-01 (msg-zeofetch-zeofetch-pr8-502f63b-c1-review-20261019). Council C1 exact-head review of rodriveracom/zeofetch#8 at 502f63bdae11cb276a597ec0da84ed38d92ba5a4 (tree f56616ce; base main cc470ebf = merged #7, 0 behind; 1 commit carrying 'sow: zeofetch-SOW-01'; 4 files: pair.py +71/-4, tests +113, mutation_check +8, docs +24). Python: static review. The owner's receipt is head- and tree-bound: refresh-c1-current-base-gate.json; Council checked the log sha256 980cc227: 'Ran 92 tests ... OK' and 40 KILLED by assertion, including refresh-generation-cannot-escape-unknown and refresh-generation-lock. Precheck PASS. Verdict id zc-zf8-502f-v1.
C1 REVIEW (credential rotation):
- Named generations make the SUPPORTED Broker refresh repeatable without resetting a completed journal: refresh --generation NAME, with NAME matching ^[a-z0-9][a-z0-9-]{0,63}$, so no path escape. Legacy unnamed refresh keeps its old journal and refusal behaviour.
- ONE lock for all generations: '<session>.refresh.lock' is opened with O_CREAT|O_RDWR|O_NOFOLLOW at mode 0600, must be a regular file owned by this uid with mode exactly 0600, then flock(LOCK_EX|LOCK_NB); busy means refused.
- Under the lock: symlinked journals are refused, and ANY other journal with started.json but no result.json refuses every new generation (the unknown outcome must be reconciled first).
- Repeating an unfinished name only finishes its retained candidate locally (no second remote call); a completed name refuses; started without a candidate is held for the owner.
- At most one remote POST per invocation, always with the CURRENT saved pair. The old refresh token is never printed. The candidate is digest-bound, and its device and origin are re-checked.
- Token files go through retain() (mkstemp 0600 in a 0700 dir, fsync, no-overwrite link, dir fsync), then the existing atomic _rotate.
- The CLI refuses --generation on any action except refresh.
No change to gmail.py, cache, recovery, transport, endpoints, permissions or dependencies.
VERDICT: APPROVE.
P3: add mutants for (a) the generation-name regex (the path-escape guard, which has a test but no mutant), (b) the lock's uid/mode/regular-file check, (c) the journal symlink refusals.
BINDING CONDITIONS: none. Live use still needs ops' fresh START permission per phase; the zc-zc167-act-v1 hold keeps feed 000011 inactive until contract 1.4.2 merges.
