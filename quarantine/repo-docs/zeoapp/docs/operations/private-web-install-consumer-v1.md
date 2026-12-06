# App consumer of Root's private install port

sow: zeoapp-SOW-34 rev12

`app/ConversationWeb/private_install.py` consumes Root's exact interface at
`matorclawson/zeoruntime` 21043a9e60d6af288a92f994f8afb134f2969cb1,
`docs/operations/private-web-install-dispatch-v1.md` and
`internal/privatewebinstall/contract.go`. Source publication does not register
the reserved methods or admit a caller, policy, service or effect.

`InstallIntent` contains one caller-retained operation and the opaque Root-issued
manifest reference plus exact manifest/policy digests. `encode_request` permits
only the fixed install/status methods and closed six-key request. Install has
no caller attempt. `restore_intent` strictly validates the exact saved original.
`decode_result_for` checks the closed nine-key result, state/effect/health
consistency and original/digest/optional-attempt correlation. It preserves the
owner timestamp verbatim. PREPARED and UNKNOWN never expose installed health.

`PrivateInstallAdapter` takes an independently configured existing Operator
call: `call(method, *, params, operation_id) -> bounded_result_bytes`. That
transport must authenticate the enrolled Runtime and current authority, correlate
the outer Operator reply, enforce deadlines and bound its read to16KiB. There is
no new socket, HTTP endpoint, shell command, credential store or live binding.
No binding, or the transport's explicit `MethodUnavailable`, is setup_required.
Structural decoding does not authenticate a sender or verify a health receipt.

Before its single install invocation, the adapter calls `remember` with the
exact canonical original. The caller must acknowledge a durable transaction or
fsync and return None synchronously; a failed save, awaitable or deferred-save
handle prevents dispatch. The adapter does not implement that
caller store or claim deployed durability. A lost, malformed or foreign reply
is original_unknown. Retain the saved original, restore it after restart and
explicitly call status, optionally pinning the known Root-issued attempt.
There is no automatic install retry, replacement original, generic operation.get,
fallback endpoint or account switch. The current installer shell library remains
non-executable as an installer and still returns setup_required directly.

Only an authenticated, correlated INSTALLED_VERIFIED result with its closed
Root-produced health projection can supply a private origin for display. Root
still owns independently admitted policy/current-caller/service/effect checks,
protected registry, durable original, fixed actuator and independent health.
The configured transport and installed Runtime methods remain delivery work.

The maintained `make verify` includes `private-install-adapter-test`. Its
interrupted-response case uses the actual App adapter and a persisted/fsynced
fixture original, then a synthetic Operator channel with one synthetic Root
attempt and health result. That is a connected App state transition, not an
execution of Root's Go dispatcher, its policy, real installer or live service.
All candidate execution remains on ENG-UK as zeobuild. This patch changes no
Swift logic and is not native Ask Architect adoption or a usable web deployment.
