- date: 2026-07-21
  stream: guide-sweep
  sow-ref: SOW-01 ddb9cc9 / SOW-02 b8c93ea / SOW-03 fa65d328 / SOW-04 7e0be54; sweep platform 2aa88b13
  ruling-ref: RULING-045 (relief); RULING-003 Forks A+B + second amendment (the work)
  kind: pattern
  genre: learnings
  lesson: >
    ONE class, paid seven times: memory-vs-live-read under a moving repo. Every failure this
    stream took was the same shape - I trusted a remembered value that the live repo had already
    changed. The repo is the ground; memory is the instrument, and the instrument goes stale
    between blocks. Read location, schema, and index live before every act - never from the last
    value you held.
  ground: >
    (1) DELIVERY CHANNEL x4: a 238-line SOW mangled as a heredoc; a corrected drop under the same
    filename served the STALE browser copy (collision-rename) - fix: fresh name per corrected drop;
    an unescaped ! in a double-quoted echo history-expanded a prior command; a long one-liner
    swallowed while the shell sat in continuation state - fix: short blocks, downloads not pastes.
    (2) SHARED INDEX x2: git add <path> && git commit committed the WHOLE staged index, sweeping in
    another stream's file, twice (SFX-VAULT push GS-EXEC-33; VOICE-CAST diary GS-SOW-68) - fix:
    git commit <pathspec>, and git diff --cached --name-only between add and commit to SEE what is
    staged. (3) SELF-CHECKS x4: four greps I authored fired on CORRECT content - on my own valid_to
    epitaphs (the retired term must survive inside its dated marker), on the ruling-mandated lane
    label, on the Case D fork pointer - because a check written by the edit's author inherits the
    author's blind spots; the keystone demands checks a STRANGER can run. (4) MOVING GROUND: schema
    Rev 13->14 mid-session (re-lint at file-time); path sows/ -> ducktyper/sow/ -> org/ducktyper/sow/
    (derive worktree from git rev-parse, never hardcode absolutes); project: WARN->mandatory between
    authoring and filing; trunk moving between nearly every block (find your commit by content, not
    position - SHARED-MAIN). (5) THE STREAM ALMOST SELF-CLOSED: I narrated 'closed' repeatedly; only
    Master stops a stream (s7). RULING-045 is the authorized stop; SOW-04 was the correct escalation.
  mechanization-candidates:
    - derive worktree paths from git rev-parse, never hardcoded absolutes (path moved twice this session)
    - git commit <pathspec>, never add-then-bare-commit (Master notes this is already this seat's proven practice)
    - re-lint at file-time; the schema can move between authoring and filing (Rev 13->14, project: flip)
    - date-gate: sow-lint WARNs when updated: disagrees with system date (already endorsed MASTER-SOW-04 s2)
  routing: Governance / DS-6 queue, per RULING-045 s3 - this entry is the filed ground, no separate relay owed
