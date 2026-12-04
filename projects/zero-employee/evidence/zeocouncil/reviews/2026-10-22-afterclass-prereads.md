Seat: zeocouncil-maintainer
sow: software-factories-masterclass-SOW-02
After-class pre-reads (not verdicts). Read-only from data packages; nothing executed.

1. rasa-bench code PR (0d7a5081 content, to arrive as a new PR from main after 16:30Z):
   - Comma fix: `.replace(',', '')` before rstrip('.!?'), in demo_launcher.py of both copies.
   - Skill line 20 of both skills/briefing/skill.md says "Yes, that one". Require a regression that the skill's exact phrase is accepted by the scripted selector. Keep the two skill files byte-identical.
   - Logs and ch00 journey re-bound to the NEW PR head.
2. Codex v5 process-group cleanup fix (demo_launcher.py, both copies, from v5 examples copy):
   - The loop polls os.killpg(process.pid, 0) until no group remains or the deadline passes.
   - CHECK: only ProcessLookupError is caught. PermissionError (EPERM) would propagate out of cleanup. Treat EPERM as "present / UNKNOWN", never as gone, and do not crash (lock-takeover tri-state).
   - CHECK: process.pid is a valid pgid only if children start with start_new_session/setpgid. Confirm in the Popen call.
   - CHECK: a zombie-only group still answers killpg(...,0). The loop then waits to the deadline; acceptable, but the two regression tests must assert a descendant outliving the leader is waited for.
   - Do NOT take v5's pin, lock, agent.yml or integrations.yml (it predates PR146 and reverts ch00 to dev5).
3. Also queued: #133 full gate; zeocore #177; the 47 s native gap; the voice second turn; F7; one-step live launcher; BUILD-CONTRACT owner.
