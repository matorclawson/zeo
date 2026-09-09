# Development failures and corrections

Created 2026-09-09. No failure was waived.

- First compile: reused `persisted` variable needed assignment instead of redeclaration; corrected before tests.
- Newly asynchronous Codex observer invalidated the old synchronous fixture assumption; fixture now waits for explicit completion and closes its worker.
- Replay fixture initially gave successor the predecessor worktree; real plan validation refused it. Fixture now supplies a distinct checkout.
- Attention test initially wrote corruption outside the actual lifecycle root. Corrected to the real Store.Root, then verified the full handler response.
- Real executor recovery fixture initially assumed the test repository had main. It now explicitly creates main at the fixture base and makes a real merge commit. All three crash-point tests passed after correction.
- Persisted resume regression exposed REQUEST_RECORDED→HELD as an illegal state transition. The runtime now uses REFUSED at that boundary and HELD at later nonterminal states, before dispatch; no FSM bypass.
- Full working-tree gate passed, then the final affected packages passed with race and count=1. These are development evidence; a separate exact-clean-head full gate supplies the final claim.
