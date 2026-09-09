---
sow: runtime-app-interoperability
n: 3
schema_rev: 17
project: zeocore
status: BLOCKED
lifecycle: ESCALATION
created: '2026-09-10'
updated: '2026-09-10'
genre: sow
done_when: Unrestricted Core gate passes and Runtime jointly freezes and proves the
  real application binding
restaufwand: 1
sow_repo: rodriveracom/org-zeroemployeeorg
work_repo: profrodai/zeocore
requested_by: operator directive 2026-09-09 to execute issue668 continued 2026-09-10
---

**Created:** 2026-09-10 · **Last-updated:** 2026-09-10 · **Status:** BLOCKED

# Executable Core host candidate and retained registry repairs

This revision advances SOW-02 from architecture ratification to an implemented, reviewable Core candidate. It records execution under the Operator's instruction to consume the elder comments and proceed, continued after the tmux/SSH disconnect. It does not countersign for Runtime or claim interoperability acceptance. The Core worktree is intact; the Mini did not reboot according to the Operator.

The two latest elder comments were read: ZEOconnect [5609366560](https://github.com/rodriveracom/org-zeroemployeeorg/issues/668#issuecomment-5609366560) accepts the ratification and retains its consumption-boundary review; Steward [5609368502](https://github.com/rodriveracom/org-zeroemployeeorg/issues/668#issuecomment-5609368502) confirms all six S rows and explicitly endorses bootstrap/session redemption. No newer comment was present at the final pre-filing check. Runtime's concrete wire agreement remains outstanding.

## Durable candidate

Work repository: `profrodai/zeocore`. Base: `75c0270396aaf1489396406d81f9e1159e88e048`. Branch: `principal/zcp4/runtime-host-20260909`. Worktree: `/Users/rodbot/code/zeroemployeeorg/zeocore-worktrees/principal-zcp4-runtime-host-20260909`.

The complete 26-file change is preserved in `projects/zeocore/evidence/runtime-host-implementation-20260910/implementation-v1.patch.json`. Its `patch_lines` joined without a separator reproduce a Git binary patch with SHA-256 `91a49864b7e0f6790643d5cc1cba4dfdda224a02c454e52a2cd44160b1163170`. It includes the lockfile change and every new source, test and schema file. Applying it to an isolated index at the recorded base succeeded, and the restored bytes of all 26 files matched the active worktree. JSON encapsulation preserves intentional patch whitespace without relaxing the org whitespace check.

To restore into a clean checkout of that base, decode the `patch_lines` list with Python `''.join(json.load(handle)['patch_lines'])`, verify the recorded SHA-256, then use `git apply --check` followed by `git apply`. Do not apply over the active worktree, which already contains the candidate. This evidence commit preserves a candidate; it is not a Core code landing, release or acceptance.

## Implemented behavior and ownership

- `src/zeo_core/contracts/runtime.py` defines strict version-1 binding, launch, invocation, effect, reply and result models. Protocol versions are required and reject booleans, floats, strings and unsupported integers. Existing business outcomes and redacted audit digests retain their semantics.
- `adapters/runtime_host/canonical.py` supplies RFC 8785 bytes with duplicate-key, non-finite, unsafe-integer and lone-surrogate refusal. It sorts only declared manifest set fields. The committed literal vectors and three fresh hash-seed processes exercise canonical stability.
- `catalogue.py` validates static schemas/examples, identity and projection uniqueness, then builds an executable registry privately and publishes one generation. Executable request schemas must match the admitted inventory. Identity-based disposal cannot remove a replacement generation. Static discovery does not import providers.
- `channel.py` uses an inherited connected Unix stream socket with bounded length-prefixed JSON, exact attempt/request/sequence/nonce correlation, whole-exchange deadlines and no automatic retry. The trusted Runtime launcher authenticates the child/session, verifies the environment digest and durably redeems bootstrap; a context document does not confer authority by itself.
- `host.py` reuses the typed capability invoker, rejects excluded scope before factory import, validates/default-materializes requests, checks the exact request binding, and rechecks live admission before invoking. Success requires Runtime to accept the bound immutable artifact. Unsupported services/filesystem bindings return unavailable, with no ambient client fallback.
- The injected `runtime.effects` port preserves logical-effect identity and ambiguity. Changed-input reuse refuses; lost replies cannot imply zero dispatch or authorize a new effect. Runtime owns the durable budget/operation ledger; ZEOconnect owns exact authorization consumption, credential custody, connector revisions and receipts.
- `__main__.py` implements `zeo-capability` discovery and invocation through the same host path. Provider Python/native stdout and stderr writes are isolated from the bounded machine envelope. Parsing and binding checks apply independently of exit status.
- The irreversible managed-mode latch in `core/managed_execution.py` makes the member/device hosted transport refuse, including its two-attempt invocation path and artifact retrieval. The latch and trusted provider allowlist are not a Python security sandbox. Runtime still must enforce process/workspace/egress boundaries and counted provider dispatches.
- The four retained legacy defects are repaired in `modules/registry.py` and `modules/discovery.py`: failed callbacks cannot publish partial registration, unloading restores the latest surviving shadowed contribution, cleanup uses registered snapshots rather than re-enumerating a mutated plugin, and ambiguous selected entry points refuse before import. Existing strict-load rollback now preserves prior contribution owners. Legacy registration remains separate from managed-host admission.

The executable contract packet is `docs/how-to/runtime-host.md`, six generated schemas under `contracts/runtime-host-v1`, and the canonical vectors there. `tools/export-runtime-host-contract-v1.py --check` verifies schema currency. Installation is the optional `zeocore[runtime-host]` extra; `make setup` now includes it. The one new runtime package, `rfc8785==0.1.4`, was verified against PyPI and Trail of Bits before installation; `jsonschema==4.26.0` was already locked.

## Validation and actual obstruction

The accompanying `verification-v1.json` records exact commands, results and lossless log references. The focused host and plugin suite passed 128 tests, including real CLI subprocesses. The final candidate wheel builds, the installed entry point emits the expected invalid-request envelope, generated schemas match, and the strict documentation build passes.

The initial full gate was terminated with signal 15 at approximately 81 percent during the connection incident; it is not a pass. The next unrestricted gate completed with 4076 passes, three real macOS Keychain failures and coverage 89.91 percent. The three failures report `/usr/bin/security` exit 36, `User interaction is not allowed`. They are credential/session prerequisites, not waived regressions. No blind authentication retries were made. The Operator has been asked to unlock the Mini's login keychain in Keychain Access and report completion, without sending a password.

Real Python subprocess coverage is now collected using coverage's documented subprocess patch. This measures the host CLI that the tests execute; it does not exclude host code or lower the 90 percent gate. A diagnostic gate excluding the entire real-Keychain class passed 4084 tests with four skips, five deselections and 90.57 percent coverage. That selector excluded two more tests than intended; this was explicitly corrected in chat and narrowed to the exact three failures for the final supplemental run. Its precise final result is in the verification record. A gate with deselections is supplemental evidence, not an unrestricted `make verify` pass.

Current environment matrix: macOS on the Mini with CPython 3.14.3 is the exercised host environment. Core declares Python >=3.14 and its existing CI matrix is Python 3.14 on Linux; this candidate has not run that CI matrix. The inherited AF_UNIX protocol requires a Unix launcher. No Windows support or cross-language acceptance is claimed. The wheel retains the current development version 0.10.0; building it did not publish a release.

## Carry-forward and next acts

1. After the Operator confirms the login keychain is unlocked, run the exact three failed tests once, then unrestricted `make verify PYTEST_ARGS=-q` on the unchanged candidate. Only after the gate passes, commit the host and legacy repair concerns with explicit pathspecs and create a review PR. No protected merge or independent acceptance is self-issued.
2. Runtime and ZEOconnect review this executable packet, accepting the concrete framing, normalization, identity, consumption/revocation and result rules or naming exact deltas. Runtime implements the matching Go launcher, durable state transitions, scoped artifact handling and shared byte vectors. A labelled IPC test simulator is not Runtime interoperability proof.
3. Creator's owner updates its real Core dependency: the inspected Creator 0.5.3 pins Core 0.9.0. Do not override that pin in a proof. The actual `creator.plan_content_portfolio@1.0.0` is the first end-to-end target, through real Go supervision and accepted immutable artifact, without a connection.
4. Complete Newsroom service admission/restart parity, a real scoped agent turn, then one independently observed connection effect with lost-response reconciliation and exact receipt/revision linkage. SOW-02's S-1 through S-6 and C-1 through C-6 remain the full acceptance requirements; local tests do not close Runtime/ZEOconnect-owned rows.

The external authentication obstruction makes this revision BLOCKED. The concrete wire review is a separate sequencing hold. Neither is abandonment or scope reduction. All independent Core implementation and review-packet preparation possible without those prerequisites has been preserved here.
