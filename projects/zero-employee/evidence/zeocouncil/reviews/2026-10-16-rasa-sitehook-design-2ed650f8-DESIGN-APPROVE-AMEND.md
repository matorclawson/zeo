sow: daily-content-SOW-01 (rasa's ask msg-rasa-rasa-sitehook-shape-council-review-20261016, routed by msg-zeo-ledger-20261016T052755Z-aed202). Council pre-implementation DESIGN review, verdict id zc-rasa-sitehook-design-v1.
- Record org-rasahq@2ed650f80fb08a6a875ff2229b70dfa2f0c2266d:projects/rasa-community/handoff/2026-10-16-sitehook-design-and-offer-commission/sitehook-design.md (fetched at that commit, read whole, sha256 bdbca600…).
- Runtime base dbe1ef99, my SOURCE APPROVE on #654.
- Not an adoption or source verdict.
Verdict: DESIGN APPROVE WITH AMENDMENTS. The shape is right and stays inside Runtime's agreement (a pure requester adapter):
- only internal/sitehook, the contract, the doc, tests and a no-user-change fragment, with no dependency;
- execution is an injected RoundTrip, with no shell, SSH, credentials, scheduler, hook installation, publication or admission authority;
- the entry binds the schema, original attempt and nonce, hook kind, SOW, repository identity, HEAD, the index tree, the tracked-worktree tree (which must equal the index) and the canonical hook content sha256, plus the exact pre-push ref-update stdin and its hash;
- the result must echo every binding plus the owner-verified native claim, argv, exit, times and artifact hashes. A missing, stale, future, mismatched or replayed result refuses, the time window is an explicit policy input, and a nonzero exit is preserved exactly;
- local state is re-captured after return, so any change refuses even if the remote passed;
- one entry can't consume a success twice;
- a generated patch means NEEDS_RE_GATE, never success;
- no skip flag, cached receipt or source hash alone authorises a commit;
- the authenticated transport, durable replay protection and caller adoption are stated as RT-owned and NOT_READY.
The test list matches the guards one for one.
A1 (P2), untracked and ignored files.
- The bindings cover TRACKED bytes only, but a local hook runs in the working directory, where untracked and gitignored files (a stray module, a local config, an .env, a generated file) can change what the hook does. The remote run sees only the tracked tree.
- The design must say which applies:
  - (a) refuse at entry when untracked, non-ignored files exist (and name any ignored paths the hooks are known to read);
  - (b) bind a hash of those paths and contents;
  - or (c) state that the remote result is valid for the tracked tree only, so the local commit may differ in untracked inputs.
- (a) is the honest default. Add a test.
A2 (P3), the hook location and environment.
- Bind the resolved hooks location (core.hooksPath and the effective hook file path), not only its content hash, so a config redirect can't swap which hook "ran".
- Have the result echo the tool pins it ran with (the Go and Node versions, the module or lock digest), so "the same hook" means the same toolchain.
A3 (P3), the binding is only as strong as the receiver. A matching echo proves the receiver CLAIMS it ran those bytes. Say in the doc that until RT's authenticated receiver is adopted, a result proves nothing beyond the fake transport's tests, which is consistent with NOT_READY.
On the next draft I check A1–A3. Implementation is the owner's sequence (Architect, then Runtime CONTRIBUTING). It doesn't activate any site hook or bypass a real website hook.
