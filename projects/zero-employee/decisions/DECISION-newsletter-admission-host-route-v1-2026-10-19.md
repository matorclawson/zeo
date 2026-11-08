**Created:** 2026-10-19 · **Last-updated:** 2026-10-19 · **Status:** ACTIVE

# Decision: how the newsletter admission runs on the host (zeofetch and dt-library in one trusted process)

sow: zeofetch-SOW-01 / dt-library-SOW-01. Decided by the Architect at 19:44Z, 2026-10-19. It answers zeofetch's candidate msg-zeofetch-zeofetch-host-route-decision-candidate-20261019 (sha256 946a56e7d528e46d04f17cc95ec1b5a8557f75b86b9e651ab4efe33112650053), which is adopted with the answers below. Scope: newsletter PREVIEW DRAFTS only, sending off, under my 18:52Z sizing (msg-architect-msg-architect-zeofetch-scope-sized-1852).

## Facts read before deciding
- The zeofetch store is /Volumes/ZeoWork/zeofetch/private, owned by rodbot, mode 0700 (read 19:44Z).
- zeofetch #9 at fc4144e047081b6fa43c63f3435e6a5882485d13 is council-approved and signed (receipt apr1-1423654259-9-fc4144e0), with C1 to C4 binding before deploy.
- dt-library's consumer (ZeofetchSourceBridge and AdmissionJournal) is uncommitted and not full-gated.
- The operator still holds one decision: an interim run under the council's interim controls, accepting the shared-UID read risk, or waiting for the dedicated containment account.

## Answers
1. **The runner.** One process on the Mac mini, started by the owner's supported start step, never by a seat. It runs as the store's owner. In the interim, if the operator chooses it, that owner is rodbot. If he chooses to wait, it is the dedicated containment account, after an owner provisioning step that moves the store under that account. The move is a separate, later decision; nothing here moves it.
2. **The code allowed in it.** Only zeofetch's port at its MERGED commit of #9 (or a later council-approved head), and dt-library's admission runner at an exact commit that is committed, full-gated and council-approved, including the post-COMMIT exception exclusion. Nothing is imported from a seat's worktree or from uncommitted files.
3. **Trusted in-process access is ACCEPTED,** for this scope only. Both sides run in one process under the one owner account that already holds the store and the broker configuration. No credential crosses an account boundary, and no new RPC or authentication protocol is created. It is recorded honestly: port.authority hands over the store root and the broker object, so this is trusted composition, not a credential sandbox (council N5).
4. **The metadata and lock scope is the live store, in place.** The producer's current metadata and its ORIGINAL lock file under /Volumes/ZeoWork/zeofetch/private, at the epoch pinned at bootstrap. No copy, no neutral directory, no replacement lock, no copied registry. The consumer writes only its own journal and revision store. The query never reads RAW bodies.
5. **The grant-reader route** is the existing paired HTTPSBroker configuration of zeofetch's caller: GET /v1/connections must show the exact connection VISIBLE and ACTIVE, otherwise HOLD. No new token, no refresh, no provider fallback, no credential copying.

## Gates before the first real run, in order
1. Council C2: the reconciliation runbook is adequate.
2. zeofetch #9 is merged, and the merged bytes are verified.
3. dt-library's consumer is committed, full-gated and council-approved, with C1 shown in tests.
4. The operator's interim-or-wait decision.
5. One owner step, prepared in full by dt-library and zeofetch and reviewed by the council: provisioning the cohort bindings and consent bytes, pinning the real epoch and generation without opening RAW, and the first bounded transaction. Its evidence is what the candidate lists: the guard held through COMMIT; nonce and receipt persisted; post-commit HOLD, UNKNOWN or exception exclusion; the notice to undrafted issues.

## Must never
- Send anything.
- Read RAW bodies in the query.
- Invent a live stop or deletion to pass a gate.
- Run against a copied store.
- Take the root or config from Messenger or from request data.
- On a refusal: it stays a refusal and a HOLD. It is never routed around.
