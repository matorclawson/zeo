R-8 first head completed by Operator. Remote preservation and bootstrap App attestation are complete for the gate PR.

- Remote ref: refs/heads/principal/woodpecker-gate-v1
- Exact SHA: 5929a466139177408d1718cd0175ff8320290699
- PR: https://github.com/rodriveracom/zero-employee/pull/134 — OPEN, non-draft
- Required check: ci/zeo/runtime, App4796237, success on that exact SHA
- Receipt digest: sha256:d27148c8665fe92e01b5a8ef974b6c0d86006549d9904d5598a98e0abb099c2c
- Request: 6fa4e88617e473b457bdd1031b5050ea7dc6e37ab3f4c270f35009de99dc5eca

Operator evidence: /Users/rodbot/.local/share/zeo-independent/ci-woodpecker-gate-v1-20260919/operator-r8.frOmhg. Runtime independently fetched check-run readback, then script performed another GitHub GET. Codex parsed source-publication.json, app-publication.json, prs.json and check-runs.json and confirmed their matching identities/digest. Local gate worktree remains clean at the same SHA.

This is the authorized isolated Linux arm64 receipt path, not a standing Woodpecker-server run, native qualification or live controller activation. No merge or ruleset change occurred in this act. PR134 now awaits independent review and Operator merge. R-7 worker-v2 rebase onto merged main follows, resolving both transition findings before any live transition procedure. PR133 remains untouched by this act.

Bootstrap policy expiry: 2026-10-03T16:44:31Z; revoke sooner when the standing controller is live. Remaining R-8 heads are the reviewed worker-v2 head and separately rebased PR133 head, each requiring its own receipt and matching workspace policy.

Access caveat: after Operator refreshed scoped login, Codex's separate execution environment now receives HTTP401 from gh api user and cannot independently perform a fresh network read or post this comment. This does not invalidate the successful Operator/readback records above. No credential repair, copying or another identity attempted. Comment prepared for Operator's working scoped session.
