# Operator execution continuity repair — 16 September 2026

## Evidence and scope

The generation-2 Principal's console round trip succeeded after local recovery c2956236150342077924b65ea787060aeb74593e. The active provider session remains 1eaf588d-c639-4917-930f-7bd670938915 and endpoint endpoint_886ec5b7f9a95080a59b. The coordinator is still the V4 9446498 repair until this installer activates a new build.

This package builds from the supplied main ce13119c03eb950316542530a762f88dc1d7e881 and includes all prior console/relay recovery changes and their corrected fixtures. It does not reset the Operator worktree, repeat managed rotation, replace the Principal identity, or rerun ce13119c qualification. It creates an isolated checkout with a new local commit and patch for independent delivery review.

## Implemented changes

1. OUTCOME_OCCURRENCE now admits COMMAND_COMPLETED using the same identity, binding, epoch, endpoint, provider-session and provider-turn checks as other command kinds. This fixes the prompt/validator disagreement. Receipt acceptance reports command completion, not independent business-outcome acceptance.
2. Claude's unresolved dispatched turn is polled until the absolute command deadline. The acknowledgment timer never reinjects the instruction. At expiry, Runtime retains EXPIRED and can collect a later response as evidence; it does not release execution authority by rewriting history. Codex's existing non-reinjection behavior remains.
3. Validly parsed prose is retained before receipt validation, including rejected receipts. HELD/EXPIRED Claude turns are observed through an existing-session-only driver method. Late results have an observation time, recorded injection identity, source label and digest. They appear in status and /show or /last, separately from accepted receipts. Repeated collection is idempotent.
4. Historical transcript output can be retained through `actor control retain-result --runtime-root ROOT --command ID --file ABSOLUTE_TEXT_FILE`. Command, endpoint, binding, epoch, session and recorded turn must match. The import is labelled operator-supplied-transcript, and never turns HELD/EXPIRED into COMPLETED. The installer attempts this for the two known failed commands using the existing local transcript; a refused import is retained as a diagnostic and does not undo activation.
5. Generic `control issue --kind OUTCOME_OCCURRENCE` now refuses missing admission. The explicit `prepare-outcome` / `issue-admitted` path binds a dispatch lease to the entire immutable command: exact instruction, authority reference, endpoint, epoch, deadlines and request identity. Admission uses a durable per-request allowance record, so an identical retry does not consume twice or issue another command. Changed bytes, wrong scope, expiry and revoked dispatch leases refuse. Runtime rechecks the lease at injection time. The existing autonomy dispatcher supplies its already-authorized lease facts; its four-plane isolation gate remains intact.

## What a dispatch lease means

The real operation introduced here is `lifecycle.outcome.dispatch`. Its resource is `lifecycle-command-sha256:<digest>` and its allowance counts dispatched work requests, not shell commands. It admits one exact model-turn instruction. It does **not** establish permission for arbitrary repository writes, publication, credentials or provider changes, and it does not provide filesystem/network/credential/tool sandboxing. Normal effect-specific authorization and independent review requirements remain in force. Neither this package nor its resume script creates a fictitious `repository.write`, `delivery.review-request`, `ci.qualification`, or `console.install` lease.

The user-directed path is not an autonomous loop and does not change the current session's permission mode. Generic COORDINATION_UPDATE and STATUS_PROBE remain read-only. Unattended autonomy admission and post-rotation automatic continuation are still separate work. If the bounded Principal turn encounters a genuinely missing effect admission, it must identify the actual enforcement point and supported remedy rather than treating a dispatch lease or the seat binding as permission.

## Installation and resumption

Download `zeo-execution-continuity-v1.sh`. Run with `--activate --resume` to test/build, restore the same sessions through supported daemon stop/start, then admit one exact Operator work request. Without `--activate`, it only prepares. Without `--resume`, activation prints a separate `resume-work.sh`.

The installer checks the exact original V4 deployment and recovered generation-2 relay. Before stop it requires no nonterminal lifecycle command in the root, verifies unchanged endpoint identities and saves configuration, command and provider evidence. It refuses to start another Claude process if the original remains. It atomically updates the LaunchAgent executable and uses supported start, then reads back unchanged session/binding/generation/epoch identities and the unchanged canonical relay. The process restarts; the provider session identity is resumed. Successful endpoint readback is not proof of completion of any project assignment.

The local queue belongs to the terminal client and is not durable. Inspect /draft and /queue, then /quit before changing clients. Use the newly printed console after upgrade.

Resume preparation writes a private instruction file, dispatch lease and exact command JSON. The lease is valid only until the command deadline (at most 30 minutes and no later than endpoint expiry). The resume shell creates its request directory exclusively, so rerunning it cannot silently mint another request. If issuing times out, inspect `resume-request/command.json` and query its exact command id; do not generate another instruction. The printed resume operation asks Principal to reconcile evidence, deliver the local fixes through independent review, and continue SOW43 using existing authorized paths. Remaining migration/Actions retirement and issue693 inference survive as obligations. This turn may complete with an actionable authority blocker; the installer does not claim those tasks have run.

If any activation step fails, inspect `activation-state.json` and the logs. There is no automatic rollback, authority-file restoration, duplicate provider or historical replay. Earlier recovery directories are preserved.

## Validation and delivery limits

Included tests cover actual controller outcome completion, missing/revoked dispatch admission, no Claude reinjection, late evidence with unchanged historical event counts, forged turn rejection, existing-session-only observation, exact instruction/epoch resource binding, durable dispatch retry across store reload, and service admission idempotency. Existing console/relay and selected lifecycle regressions also run with the race detector. No real model is launched by these tests.

This environment has no Go toolchain. Source syntax, installer syntax and patch applicability can be verified here; Go type checking, execution and race tests must pass on the Mac before activation. The installer writes the local commit, full patch, binary digest, test/build logs and activation evidence. No remote publication, independent approval, merge or signed qualification is implied by local installation.

Remaining limitations: command polling is not live tool-output streaming; historical transcript import is evidence, not accepted execution; generic Bash tools are not mechanically scoped by this dispatch grant; the provider's same-user access to the local host remains unchanged; and four-plane isolation is not claimed. Future context rotation, lease renewal and supported effect admission must still be reconciled with actual Runtime state.
